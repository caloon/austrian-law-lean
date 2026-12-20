import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.PersFrBVG.Festnahme

/-!
# Anzeigepflicht, Anzeige- und Anhalterecht, Bekanntmachung und Zustellung (§§ 78 bis 83, 85 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 78 (`NOR40050537`), § 79 (`NOR40050538`), § 80 (`NOR40217878`), § 81 (`NOR40050540`), § 82 (`NOR40105982`), § 83 (`NOR40124597`), § 85 (`NOR40050544`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84), den Fristenlauf nach der Beigebung eines Verteidigers `StPO.Verteidiger` (§ 63).

Das Modul rechnet, **wann Behörden Straftaten anzuzeigen haben und wer anzeigen und anhalten darf** (§§ 78 bis 80), **wie Erledigungen bekanntgemacht werden** (§ 81) und **wie zugestellt wird** (§§ 82, 83); § 85 bestimmt den Geltungsbereich des folgenden Abschnitts.

Zitate:
* **§ 78 StPO:**
  * § 78 Abs 1: „Wird einer Behörde oder öffentlichen Dienststelle der Verdacht einer Straftat bekannt, die ihren gesetzmäßigen Wirkungsbereich betrifft, so ist sie zur Anzeige an Kriminalpolizei oder Staatsanwaltschaft verpflichtet.“
  * § 78 Abs 2: „Eine Pflicht zur Anzeige nach Abs. 1 besteht nicht,“ (Z 1) „wenn die Anzeige eine amtliche Tätigkeit beeinträchtigen würde, deren Wirksamkeit eines persönlichen Vertrauensverhältnisses bedarf, oder“ (Z 2) „wenn und solange hinreichende Gründe für die Annahme vorliegen, die Strafbarkeit der Tat werde binnen kurzem durch schadensbereinigende Maßnahmen entfallen.“
  * § 78 Abs 3: „Die Behörde oder öffentliche Dienststelle hat jedenfalls alles zu unternehmen, was zum Schutz des Opfers oder anderer Personen vor Gefährdung notwendig ist; erforderlichenfalls ist auch in den Fällen des Abs. 2 Anzeige zu erstatten.“
* **§ 79 StPO:**
  * § 79 Satz 1: „Soweit eine gesetzliche Anzeigepflicht besteht, sind der Kriminalpolizei, den Staatsanwaltschaften und den Gerichten zur Aufklärung einer Straftat einer bestimmten Person von Amts wegen oder auf Grund von Ersuchen Ablichtungen der Akten und sonstigen schriftlichen Aufzeichnungen zu übermitteln oder Akteneinsicht zu gewähren.“
  * § 79 Satz 2: „Eine Berufung auf bestehende gesetzliche Verschwiegenheitspflichten ist insoweit unzulässig.“
* **§ 80 StPO:**
  * § 80 Abs 1 Satz 1: „Wer von der Begehung einer strafbaren Handlung Kenntnis erlangt, ist zur Anzeige an Kriminalpolizei oder Staatsanwaltschaft berechtigt.“
  * § 80 Abs 1 Satz 2: „Einem Opfer (§ 65 Z 1), das Anzeige erstattet hat, ist eine schriftliche Bestätigung der Anzeige gebührenfrei auszufolgen.“
  * § 80 Abs 2: „Wer auf Grund bestimmter Tatsachen annehmen kann, dass eine Person eine strafbare Handlung ausführe, unmittelbar zuvor ausgeführt habe oder dass wegen der Begehung einer strafbaren Handlung nach ihr gefahndet werde, ist berechtigt, diese Person auf verhältnismäßige Weise anzuhalten, jedoch zur unverzüglichen Anzeige an das nächst erreichbare Organ des öffentlichen Sicherheitsdienstes verpflichtet.“
* **§ 81 StPO:**
  * § 81 Abs 1: „Die Bekanntmachung von Erledigungen des Gerichts und der Staatsanwaltschaft hat durch mündliche Verkündung, durch Zustellung einer Ausfertigung (§ 79 GOG), durch Telefax oder im elektronischen Rechtsverkehr nach Maßgabe des § 89a GOG zu erfolgen.“
  * § 81 Abs 2 Satz 1: „Mündliche Verkündungen sind zu protokollieren.“
  * § 81 Abs 2 Satz 2: „Jeder Person, der mündlich verkündet wurde, ist der Inhalt der Erledigung auf Verlangen schriftlich oder elektronisch zu übermitteln.“
  * § 81 Abs 3 Satz 1: „Der Staatsanwaltschaft und dem Gericht können die Akten zur Einsicht in die Erledigung übermittelt werden.“
  * § 81 Abs 3 Satz 2: „In diesem Fall hat die Staatsanwaltschaft oder das Gericht den Tag des Einlangens der Akten und den Tag der Einsichtnahme nachvollziehbar in den Akten zu beurkunden.“
* **§ 82 StPO:**
  * § 82 Abs 1: „Soweit in diesem Gesetz nichts anderes bestimmt wird, gelten für Zustellungen das Zustellgesetz, BGBl. Nr. 200/1982, und die §§ 87, 89, 91 und 100 der Zivilprozessordnung sinngemäß.“
  * § 82 Abs 2: „Die §§ 8, 9 Abs. 2 erster Satz und Abs. 3 sowie 10 des Zustellgesetzes und § 98 ZPO sind außer im Fall des § 180 Abs. 4 nur auf Subsidiarankläger, Privatankläger, Opfer, Privatbeteiligte, Haftungsbeteiligte und auf Bevollmächtigte dieser Personen anzuwenden.“
  * § 82 Abs 3 Satz 1: „Zustellungen haben durch unmittelbare Übergabe oder durch Zustelldienste (§ 2 Zustellgesetz) zu erfolgen.“
  * § 82 Abs 3 Satz 2: „Die Kriminalpolizei ist nur dann um eine Zustellung zu ersuchen, wenn dies im Interesse der Strafrechtspflege unbedingt erforderlich ist.“
* **§ 83 StPO:**
  * § 83 Abs 1: „Soweit im Einzelnen nichts anderes bestimmt wird, ist die Zustellung ohne Zustellnachweis vorzunehmen.“
  * § 83 Abs 2 Satz 1: „Eine Übermittlung durch Telefax, im elektronischen Rechtsverkehr nach Maßgabe des § 89a GOG oder durch elektronische Zustelldienste nach den Bestimmungen des 3. Abschnitts des Zustellgesetzes ist einer Zustellung mit Zustellnachweis gleichzuhalten.“
  * § 83 Abs 2 Satz 2: „Durch Telefax übermittelte Dokumente gelten als zugestellt, sobald seine Daten in den elektronischen Verfügungsbereich des Empfängers gelangt sind.“
  * § 83 Abs 2 Satz 3: „Im Zweifel sind die Tatsache und der Zeitpunkt des Einlangens von Amts wegen festzustellen.“
  * § 83 Abs 2 Satz 4: „Die Zustellung gilt nicht als bewirkt, wenn sich ergibt, dass der Empfänger oder dessen Vertreter im Sinne des § 13 Abs. 3 ZustG wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen konnte, doch wird die Zustellung mit dem der Rückkehr an die Abgabestelle folgenden Tag wirksam.“
  * § 83 Abs 3 Satz 1: „Ladungen und Aufforderungen, deren Befolgung durch Beugemittel oder auf andere Weise durchgesetzt werden kann, Erledigungen, deren Zustellung die Frist zur Einbringung eines Rechtsmittels oder eines Rechtsbehelfs an das Gericht auslöst, sowie Ladungen von Privatbeteiligten, Privatanklägern und Subsidiaranklägern zur Hauptverhandlung sind zu eigenen Handen (§ 21 des Zustellgesetzes) zuzustellen.“
  * § 83 Abs 3 Satz 2: „Verteidigern und Rechtsanwälten kann anstatt zu eigenen Handen immer auch mit Zustellnachweis (§§ 13 bis 20 des Zustellgesetzes) zugestellt werden.“
  * § 83 Abs 4 Satz 1: „Soweit der Beschuldigte oder ein anderer Beteiligter des Verfahrens durch einen Verteidiger oder eine andere Person vertreten wird, ist diesem Verteidiger oder Vertreter zuzustellen.“
  * § 83 Abs 4 Satz 2: „Die Ladung zur Hauptverhandlung in erster Instanz, das Abwesenheitsurteil sowie Verständigungen und Mitteilungen nach den §§ 200 Abs. 4, 201 Abs. 1 und 4 sowie 203 Abs. 1 und 3 sind dem Angeklagten oder Beschuldigten jedoch immer selbst und zu eigenen Handen zuzustellen.“
  * § 83 Abs 5 Satz 1: „Opfern kann durch öffentliche Bekanntmachung zugestellt werden, soweit die Voraussetzungen des § 25 des Zustellgesetzes vorliegen oder schon deren Ausforschung oder die Aufforderung zur Namhaftmachung eines Zustellungsbevollmächtigten (§ 82 Abs. 2) einen dem Beschleunigungsgebot (§ 9) widerstreitenden Verfahrensaufwand bedeuten würde.“
  * § 83 Abs 5 Satz 2: „Die Bekanntmachung ist in die Ediktsdatei (§ 89j Abs. 1 GOG) aufzunehmen, wodurch die Zustellung als bewirkt gilt.“
* **§ 85 StPO:** „Soweit im Einzelnen nicht etwas anderes bestimmt wird, gelten für Erledigungen von Anträgen gemäß § 101 Abs. 2, gerichtliche Beschlüsse (§ 35) und dagegen erhobene Beschwerden sowie das dabei einzuhaltende Verfahren die Bestimmungen dieses Abschnitts.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 78 (15 Treffer), § 79 (58), § 80 (24), § 81 (7), § 82 (17), § 83 (8), § 85 (0). Nicht abgefragt: VwGH und VfGH. Es fehlen 5 (§ 78), 48 (§ 79), 14 (§ 80) und 7 (§ 82) Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: Die Rechtssätze zu § 79, § 80 und teilweise § 78 in der **früheren Gliederung** (Auskunfts- und Zeugnispflicht, Zustellung, Ausschluss und Ablehnung von Richtern); RS0131321 (§ 84 StPO in der Fassung BGBl I Nr 108/2000, Schutzzweck der damaligen Anzeigepflicht), RS0054660 (§ 151 Z 2 StPO), RS0127791 (Unterscheidung von Anzeige und Ermitteln, § 191), RS0132497 (§ 91 GOG, Fristsetzung), RS0117254 (zur Anzeige durch Exekutivorgane unter Verweis auf den früheren Untersuchungsrichter), RS0125951 (Disziplinarrecht, Sachlichkeitsgebot), RS0127512 (§ 195 Fortführungsantrag und Ausschluss von Richtern), RS0124547 (Disziplinarstatut, sinngemäße Anwendung früher gezählter Absätze); RS0134798 (§ 83 und § 89d GOG, steht in `StPO.Verteidiger`).

* **OGH RS0131652** (`ECLI:AT:OGH0002:2017:RS0131652`, 17Os12/17v, Norm StPO § 78 Abs 1): »§ 78 Abs 1 StPO schränkt die Anzeigepflicht auf Straftaten, die den „gesetzmäßigen Wirkungsbereich“ einer Behörde oder öffentlichen Dienststelle betreffen, also auf Wahrnehmungen im Rahmen ihrer hoheitlichen Befugnisse, ein.« Das bildet `anzeigepflichtNachAbs1` ab (hoheitliche Befugnisse als Maßstab des Wirkungsbereichs).
* **OGH RS0129442** (`ECLI:AT:OGH0002:2014:RS0129442`, 12Os31/14x, Norm StPO § 81): »Die Rechtsmittelfrist für die Staatsanwaltschaft wird bereits durch gerichtlich verfügte Zustellung einer Beschlussausfertigung und nicht erst durch Einlangen des Aktes ausgelöst.« Das bildet `loestRechtsmittelfristAus` ab: Der Rechtssatz sagt, die Zustellung der Ausfertigung löst die Frist aus; zur bloßen Übermittlung der Akten zur Einsicht (§ 81 Abs 3) sagt er nichts (Lesart, kein Umkehrschluss).
* **OGH RS0132383** (`ECLI:AT:OGH0002:2019:RS0132383`, 13Os152/18d, Norm StPO § 82 Abs 2): »Der (einschränkende) Verweis des § 82 Abs 2 StPO erfasst nicht die in § 9 Abs 3 zweiter Satz ZustG vorgesehene Heilungsmöglichkeit.« Das bildet `zustellvorschriftAnwendbar` ab: Die Beschränkung des Abs 2 gilt für die Heilung nicht, Abs 2 sagt dazu nichts (`nichtGeregelt`); ob die Heilung anzuwenden ist, folgt aus § 82 Abs 1 (Zustellgesetz sinngemäß), nicht aus Abs 2.
* **OGH RS0128157** (`ECLI:AT:OGH0002:2012:RS0128157`, 12Os65/12v, Norm StPO § 83 Abs 4): »Die Zustellung des Abwesenheitsurteils, die die Frist zur Einbringung eines Einspruchs und einer Berufung auslöst, hat gemäß § 83 Abs 4 StPO zu eigenen Handen (§ 21 ZustG) zu erfolgen.« Das bildet `empfaengerDerZustellung` ab (Abwesenheitsurteil).

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit‘ und ‚insoweit‘ (§ 79):** Die Übermittlung und das Verbot der Berufung auf die Verschwiegenheit gelten, soweit eine gesetzliche Anzeigepflicht besteht; wo sie nicht besteht, sagt § 79 nichts (`nichtGeregelt`).
* **‚Jedenfalls‘ und ‚erforderlichenfalls‘ (§ 78 Abs 3):** Der Schutz des Opfers geht der Ausnahme des Abs 2 vor: Ist die Anzeige zum Schutz erforderlich, besteht die Pflicht auch dann, wenn ein Fall des Abs 2 vorliegt (`anzeigeZuErstatten`).
* **‚Nur auf … anzuwenden‘ (§ 82 Abs 2):** Notwendige Bedingung für die Anwendung der dort genannten Vorschriften des Zustellgesetzes; im Fall des § 180 Abs 4 gilt die Beschränkung nicht, der Absatz sagt dann nichts über die Anwendung (`nichtGeregelt`). Die Heilung nach § 9 Abs 3 zweiter Satz ZustG erfasst der Verweis nicht (RS0132383): Für sie ist Abs 2 für jeden Empfänger `nichtGeregelt`, nicht `ausgeschlossen`; die Anwendung ergibt sich, wenn überhaupt, aus Abs 1.
* **Nicht genannte Arten der Bekanntmachung und der Zustellung (§ 81 Abs 1, § 82 Abs 3 Satz 1):** Der Wortlaut nennt Wege (mündliche Verkündung, Zustellung, Telefax, elektronischer Rechtsverkehr; Übergabe, Zustelldienste), schließt aber andere nicht ausdrücklich aus; das Modul selbst lässt Edikt (§ 83 Abs 5) und Telefax (§ 83 Abs 2) als Zustellung zu. Für andere Wege ist das Ergebnis `nichtGeregelt`, nicht `ausgeschlossen`.
* **‚Wodurch die Zustellung als bewirkt gilt‘ (§ 83 Abs 5 Satz 2) und ‚sobald‘ (§ 83 Abs 2 Satz 2):** Die Aufnahme in die Ediktsdatei ist hinreichend für die Fiktion; ohne Aufnahme sagt der Satz nichts (`nichtGeregelt`). Bei Telefax gilt die Fiktion ab Einlangen; ohne festgestelltes Einlangen sagt der Satz nichts, die Feststellung ordnet Satz 3 an.
* **‚Anstatt zu eigenen Handen immer auch mit Zustellnachweis‘ (§ 83 Abs 3 Satz 2):** Befugnis (‚kann‘) bei Verteidigern und Rechtsanwälten; für andere Empfänger sagt der Satz nichts.
* **‚Folgenden Tag‘ (§ 83 Abs 2 Satz 4):** Die Zustellung wird am Tag nach der Rückkehr an die Abgabestelle wirksam (`zustellungWirksamAm`); der Satz steht im Absatz über Telefax, elektronischen Rechtsverkehr und elektronische Zustelldienste und wird hier für diese Übermittlungen gerechnet.

## Befunde

* **Anzeigepflicht (`strafanzeige_beispiele`):** Behörden müssen Straftaten im gesetzmäßigen Wirkungsbereich anzeigen, außer bei Beeinträchtigung einer Vertrauenstätigkeit oder bevorstehender Schadensbereinigung; ist die Anzeige zum Schutz des Opfers erforderlich, besteht die Pflicht auch dann. Jeder ist berechtigt anzuzeigen; Opfer erhalten die Bestätigung gebührenfrei; Anhalten ist bei Tatverdacht verhältnismäßig erlaubt, mit unverzüglicher Anzeige.
* **Bekanntmachung (`bekanntmachung_beispiele`):** Mündlich, durch Zustellung, Telefax oder elektronischen Rechtsverkehr; für die Staatsanwaltschaft löst die Zustellung der Ausfertigung die Rechtsmittelfrist aus, nicht die Übermittlung des Aktes.
* **Zustellung (`zustellung_beispiele`, `wirksamkeit_beispiele`):** Zustellung ohne Zustellnachweis, wo nichts anderes bestimmt ist; Telefax gilt als zugestellt, sobald die Daten einlangen; bei Abwesenheit wird die Zustellung am Tag nach der Rückkehr wirksam; bestimmte Erledigungen zu eigenen Handen; bei Vertretung dem Verteidiger, bestimmte Schriftstücke immer dem Beschuldigten selbst; Opfern durch Edikt.

**Annahmen:** Alle Wertungen sind Eingaben. Das Zustellgesetz, die ZPO, das GOG und die genannten Verfahrensvorschriften werden nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

Nichts; alle Absätze und Sätze der §§ 78 bis 83 und des § 85 sind einer Rechenregel zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 78, 79, 80, 81, 82, 83, 85 StPO, OGH RS0131652, RS0129442, RS0132383, RS0128157 | `strafanzeige_beispiele`, `bekanntmachung_beispiele`, `zustellung_beispiele`, `wirksamkeit_beispiele`, `abschnitt_beispiele`

namespace AustrianLawLean.StPO.AnzeigeBekanntmachung

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 78: Anzeigepflicht -/

/-- § 78 Abs 1 mit RS0131652: Wird einer Behörde oder öffentlichen Dienststelle der Verdacht einer Straftat bekannt, die ihren gesetzmäßigen Wirkungsbereich betrifft (Wahrnehmungen im Rahmen ihrer hoheitlichen Befugnisse), ist sie zur Anzeige an Kriminalpolizei oder
    Staatsanwaltschaft verpflichtet. Hinreichend: Behörde, Verdacht bekannt, Wirkungsbereich betroffen; sonst sagt der Absatz nichts.
    * @key p78/abs1 -/
def anzeigepflichtNachAbs1 (behoerdeOderOeffentlicheDienststelle : Bool) (verdachtBekannt wirkungsbereichBetroffen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool behoerdeOderOeffentlicheDienststelle) (Wertung.und verdachtBekannt wirkungsbereichBetroffen))

/-- § 78 Abs 2 Z 1 und 2: Die Pflicht zur Anzeige besteht nicht, wenn die Anzeige eine amtliche Tätigkeit beeinträchtigen würde, deren Wirksamkeit eines persönlichen Vertrauensverhältnisses bedarf (Z 1), oder wenn und solange hinreichende Gründe für die Annahme vorliegen,
    die Strafbarkeit der Tat werde binnen kurzem durch schadensbereinigende Maßnahmen entfallen (Z 2). Eine der beiden Voraussetzungen genügt.
    * @key p78/abs2/satz1
    * @key p78/abs2/z1
    * @key p78/abs2/z2 -/
def ausnahmeVonDerAnzeigepflicht (beeintraechtigtVertrauensTaetigkeit schadensbereinigungBinnenKurzem : Wertung) : Wertung :=
  Wertung.oder beeintraechtigtVertrauensTaetigkeit schadensbereinigungBinnenKurzem

/-- § 78 Abs 1 bis 3: Anzeige ist zu erstatten, wenn die Pflicht nach Abs 1 besteht und kein Fall des Abs 2 vorliegt oder die Anzeige zum Schutz des Opfers oder anderer Personen vor Gefährdung erforderlich ist (Abs 3: erforderlichenfalls auch in den Fällen des Abs 2).
    Besteht die Pflicht nach Abs 1 nicht, sagt § 78 nichts (`nichtGeregelt`).
    * @key p78/abs3 -/
def anzeigeZuErstatten (abs1 : Ausgang) (ausnahme anzeigeZumSchutzErforderlich : Wertung) : Ausgang :=
  match abs1 with
  | .besteht => vonWertungAusloesend (Wertung.oder (Wertung.nicht ausnahme) anzeigeZumSchutzErforderlich)
  | .offen => .offen
  | _ => .nichtGeregelt

/-- § 78 Abs 3 erster Teil: Die Behörde oder öffentliche Dienststelle hat jedenfalls alles zu unternehmen, was zum Schutz des Opfers oder anderer Personen vor Gefährdung notwendig ist. Ist Schutz notwendig, `besteht` die Pflicht; sonst sagt der Absatz nichts.
    * @key p78/abs3 -/
def schutzmassnahmenZuTreffen (schutzNotwendig : Wertung) : Ausgang := vonWertungHinreichend schutzNotwendig

/-! ## § 79: Übermittlung von Akten -/

/-- § 79 Satz 1: Soweit eine gesetzliche Anzeigepflicht besteht, sind der Kriminalpolizei, den Staatsanwaltschaften und den Gerichten zur Aufklärung einer Straftat einer bestimmten Person Ablichtungen der Akten zu übermitteln oder Akteneinsicht zu gewähren, von Amts wegen oder auf
    Ersuchen. Hinreichend: Anzeigepflicht und Straftat einer bestimmten Person; sonst sagt der Satz nichts.
    * @key p79/t1/satz1 -/
def aktenZuUebermitteln (gesetzlicheAnzeigepflichtBesteht straftatEinerBestimmtenPerson : Bool) : Ausgang :=
  if gesetzlicheAnzeigepflichtBesteht && straftatEinerBestimmtenPerson then .besteht else .nichtGeregelt

/-- § 79 Satz 2: Eine Berufung auf bestehende gesetzliche Verschwiegenheitspflichten ist insoweit unzulässig (`ausgeschlossen`), als nach Satz 1 zu übermitteln ist; sonst sagt der Satz nichts.
    * @key p79/t1/satz2 -/
def berufungAufVerschwiegenheit (aktenZuUebermitteln : Ausgang) : Ausgang := if aktenZuUebermitteln = .besteht then .ausgeschlossen else .nichtGeregelt

/-! ## § 80: Anzeigerecht und Anhalterecht -/

/-- § 80 Abs 1 Satz 1: Wer von der Begehung einer strafbaren Handlung Kenntnis erlangt, ist zur Anzeige an Kriminalpolizei oder Staatsanwaltschaft berechtigt.
    * @key p80/abs1/satz1 -/
def anzeigeBerechtigt (kenntnisErlangt : Bool) : Ausgang := if kenntnisErlangt then .besteht else .nichtGeregelt

/-- § 80 Abs 1 Satz 2: Einem Opfer (§ 65 Z 1), das Anzeige erstattet hat, ist eine schriftliche Bestätigung der Anzeige gebührenfrei auszufolgen. Ist das Opfer und hat es angezeigt, `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p80/abs1/satz2 -/
def anzeigebestaetigungAuszufolgen (opfer anzeigeErstattet : Bool) : Ausgang := if opfer && anzeigeErstattet then .besteht else .nichtGeregelt

/-- § 80 Abs 2 erster Teil: Wer auf Grund bestimmter Tatsachen annehmen kann, dass eine Person eine strafbare Handlung ausführe, unmittelbar zuvor ausgeführt habe oder dass wegen der Begehung einer strafbaren Handlung nach ihr gefahndet werde, ist berechtigt, diese Person
    auf verhältnismäßige Weise anzuhalten. Hinreichend: Annahme auf Grund bestimmter Tatsachen (`Wertung`), einer der drei Fälle und Verhältnismäßigkeit; sonst sagt der Absatz nichts.
    * @key p80/abs2 -/
def anhalteberechtigt (annahmeAufBestimmteTatsachen : Wertung) (ausfuehrungOderUnmittelbarZuvorOderGefahndet : Bool) (verhaeltnismaessig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und annahmeAufBestimmteTatsachen (Wertung.und (Wertung.ofBool ausfuehrungOderUnmittelbarZuvorOderGefahndet) verhaeltnismaessig))

/-- § 80 Abs 2 zweiter Teil: Wer jemanden anhält, ist zur unverzüglichen Anzeige an das nächst erreichbare Organ des öffentlichen Sicherheitsdienstes verpflichtet. Wer angehalten hat, `besteht` die Pflicht; sonst sagt der Absatz nichts.
    * @key p80/abs2 -/
def anzeigeNachAnhaltung (hatAngehalten : Bool) : Ausgang := if hatAngehalten then .besteht else .nichtGeregelt

theorem strafanzeige_beispiele :
    anzeigepflichtNachAbs1 true .ja .ja = .besteht ∧ anzeigepflichtNachAbs1 true .ja .nein = .nichtGeregelt ∧ anzeigepflichtNachAbs1 true .nein .ja = .nichtGeregelt ∧
    anzeigepflichtNachAbs1 false .ja .ja = .nichtGeregelt ∧ anzeigepflichtNachAbs1 true .ja .offen = .offen ∧
    ausnahmeVonDerAnzeigepflicht .ja .nein = .ja ∧ ausnahmeVonDerAnzeigepflicht .nein .ja = .ja ∧ ausnahmeVonDerAnzeigepflicht .nein .nein = .nein ∧
    ausnahmeVonDerAnzeigepflicht .nein .offen = .offen ∧
    anzeigeZuErstatten .besteht .nein .nein = .besteht ∧ anzeigeZuErstatten .besteht .ja .nein = .ausgeschlossen ∧ anzeigeZuErstatten .besteht .ja .ja = .besteht ∧
    anzeigeZuErstatten .besteht .offen .nein = .offen ∧ anzeigeZuErstatten .nichtGeregelt .nein .ja = .nichtGeregelt ∧ anzeigeZuErstatten .offen .nein .nein = .offen ∧
    schutzmassnahmenZuTreffen .ja = .besteht ∧ schutzmassnahmenZuTreffen .nein = .nichtGeregelt ∧ schutzmassnahmenZuTreffen .offen = .offen ∧
    aktenZuUebermitteln true true = .besteht ∧ aktenZuUebermitteln false true = .nichtGeregelt ∧ aktenZuUebermitteln true false = .nichtGeregelt ∧
    berufungAufVerschwiegenheit .besteht = .ausgeschlossen ∧ berufungAufVerschwiegenheit .nichtGeregelt = .nichtGeregelt ∧
    anzeigeBerechtigt true = .besteht ∧ anzeigeBerechtigt false = .nichtGeregelt ∧
    anzeigebestaetigungAuszufolgen true true = .besteht ∧ anzeigebestaetigungAuszufolgen true false = .nichtGeregelt ∧ anzeigebestaetigungAuszufolgen false true = .nichtGeregelt ∧
    anhalteberechtigt .ja true .ja = .besteht ∧ anhalteberechtigt .ja true .nein = .nichtGeregelt ∧ anhalteberechtigt .ja false .ja = .nichtGeregelt ∧
    anhalteberechtigt .nein true .ja = .nichtGeregelt ∧ anhalteberechtigt .offen true .ja = .offen ∧
    anzeigeNachAnhaltung true = .besteht ∧ anzeigeNachAnhaltung false = .nichtGeregelt := by
  decide

/-! ## § 81: Bekanntmachung -/

/-- Die Art der Bekanntmachung einer Erledigung (§ 81). -/
inductive Bekanntmachung where
  | muendlicheVerkuendung
  | zustellungEinerAusfertigung
  | telefax
  | elektronischerRechtsverkehr
  /-- Abs 3: Übermittlung der Akten zur Einsicht in die Erledigung (nur an Staatsanwaltschaft und Gericht). -/
  | aktenuebermittlungZurEinsicht
  | sonstige
  deriving DecidableEq, Repr

/-- § 81 Abs 1: Die Bekanntmachung von Erledigungen des Gerichts und der Staatsanwaltschaft hat durch mündliche Verkündung, durch Zustellung einer Ausfertigung, durch Telefax oder im elektronischen Rechtsverkehr zu erfolgen; Abs 3: Der Staatsanwaltschaft und dem Gericht
    können die Akten zur Einsicht in die Erledigung übermittelt werden. Der Wortlaut nennt diese Arten; zu anderen Arten (`sonstige`) und zur Aktenübermittlung an andere Empfänger sagt er nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p81/abs1
    * @key p81/abs3/satz1 -/
def bekanntmachungZulaessig (b : Bekanntmachung) (empfaengerStaatsanwaltschaftOderGericht : Bool) : Ausgang :=
  match b with
  | .muendlicheVerkuendung | .zustellungEinerAusfertigung | .telefax | .elektronischerRechtsverkehr => .besteht
  | .aktenuebermittlungZurEinsicht => if empfaengerStaatsanwaltschaftOderGericht then .besteht else .nichtGeregelt
  | .sonstige => .nichtGeregelt

/-- § 81 Abs 2 Satz 1: Mündliche Verkündungen sind zu protokollieren. Bei mündlicher Verkündung `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p81/abs2/satz1 -/
def zuProtokollieren (b : Bekanntmachung) : Ausgang := if b = .muendlicheVerkuendung then .besteht else .nichtGeregelt

/-- § 81 Abs 2 Satz 2: Jeder Person, der mündlich verkündet wurde, ist der Inhalt der Erledigung auf Verlangen schriftlich oder elektronisch zu übermitteln. Mündlich verkündet und verlangt: `besteht`; sonst sagt der Satz nichts.
    * @key p81/abs2/satz2 -/
def inhaltAufVerlangenZuUebermitteln (muendlichVerkuendet verlangt : Bool) : Ausgang := if muendlichVerkuendet && verlangt then .besteht else .nichtGeregelt

/-- § 81 Abs 3 Satz 2: Werden die Akten zur Einsicht in die Erledigung übermittelt, hat die Staatsanwaltschaft oder das Gericht den Tag des Einlangens der Akten und den Tag der Einsichtnahme nachvollziehbar in den Akten zu beurkunden.
    * @key p81/abs3/satz2 -/
def einlangenZuBeurkunden (b : Bekanntmachung) : Ausgang := if b = .aktenuebermittlungZurEinsicht then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0129442): Die Rechtsmittelfrist für die Staatsanwaltschaft wird bereits durch gerichtlich verfügte Zustellung einer Beschlussausfertigung und nicht erst durch Einlangen des Aktes ausgelöst. Die Zustellung der Ausfertigung löst aus (`besteht`);
    der Rechtssatz betrifft den Fall, dass eine Beschlussausfertigung zugestellt wurde. Ob die bloße Übermittlung des Aktes zur Einsicht (§ 81 Abs 3, mit Beurkundung des Einlangens und der Einsichtnahme nach Satz 2 eine eigene Bekanntmachung) die Frist auslöst, sagt er nicht
    (`nichtGeregelt`; Lesart, kein Umkehrschluss).
    * Rechtsprechung zu § 81. -/
def loestRechtsmittelfristAus (b : Bekanntmachung) : Ausgang :=
  match b with
  | .zustellungEinerAusfertigung => .besteht
  | _ => .nichtGeregelt

theorem bekanntmachung_beispiele :
    bekanntmachungZulaessig .muendlicheVerkuendung false = .besteht ∧ bekanntmachungZulaessig .telefax false = .besteht ∧ bekanntmachungZulaessig .elektronischerRechtsverkehr false = .besteht ∧
    bekanntmachungZulaessig .zustellungEinerAusfertigung false = .besteht ∧ bekanntmachungZulaessig .aktenuebermittlungZurEinsicht true = .besteht ∧
    bekanntmachungZulaessig .aktenuebermittlungZurEinsicht false = .nichtGeregelt ∧ bekanntmachungZulaessig .sonstige true = .nichtGeregelt ∧ bekanntmachungZulaessig .sonstige false = .nichtGeregelt ∧
    zuProtokollieren .muendlicheVerkuendung = .besteht ∧ zuProtokollieren .telefax = .nichtGeregelt ∧
    inhaltAufVerlangenZuUebermitteln true true = .besteht ∧ inhaltAufVerlangenZuUebermitteln true false = .nichtGeregelt ∧ inhaltAufVerlangenZuUebermitteln false true = .nichtGeregelt ∧
    einlangenZuBeurkunden .aktenuebermittlungZurEinsicht = .besteht ∧ einlangenZuBeurkunden .telefax = .nichtGeregelt ∧
    loestRechtsmittelfristAus .zustellungEinerAusfertigung = .besteht ∧ loestRechtsmittelfristAus .aktenuebermittlungZurEinsicht = .nichtGeregelt ∧ loestRechtsmittelfristAus .sonstige = .nichtGeregelt ∧
    loestRechtsmittelfristAus .telefax = .nichtGeregelt := by
  decide

/-! ## § 82: Zustellung -/

/-- § 82 Abs 1: Soweit in der StPO nichts anderes bestimmt wird (`anderesBestimmt`), gelten für Zustellungen das Zustellgesetz und die §§ 87, 89, 91 und 100 ZPO sinngemäß. Ist nichts anderes bestimmt, `besteht` die Geltung; sonst entscheidet die andere Bestimmung (`nichtGeregelt`).
    * @key p82/abs1 -/
def zustellgesetzGilt (anderesBestimmt : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht anderesBestimmt)

/-- Die Vorschriften des Zustellgesetzes und der ZPO, die § 82 Abs 2 nennt. -/
inductive Zustellvorschrift where
  /-- § 8 ZustG. -/
  | par8
  /-- § 9 Abs 2 erster Satz ZustG. -/
  | par9Abs2Satz1
  /-- § 9 Abs 3 ZustG (erster Satz). -/
  | par9Abs3Satz1
  /-- § 9 Abs 3 zweiter Satz ZustG (Heilung); vom Verweis nicht erfasst (RS0132383). -/
  | par9Abs3Satz2Heilung
  /-- § 10 ZustG. -/
  | par10
  /-- § 98 ZPO. -/
  | par98Zpo
  deriving DecidableEq, Repr

/-- Die Empfänger, auf die § 82 Abs 2 die Vorschriften beschränkt. -/
inductive Empfaenger where
  | subsidiaranklaeger
  | privatanklaeger
  | opfer
  | privatbeteiligter
  | haftungsbeteiligter
  | bevollmaechtigterDieserPersonen
  | beschuldigter
  | sonstiger
  deriving DecidableEq, Repr

/-- § 82 Abs 2 mit RS0132383: Die §§ 8, 9 Abs 2 erster Satz und Abs 3 sowie 10 ZustG und § 98 ZPO sind außer im Fall des § 180 Abs 4 nur auf Subsidiarankläger, Privatankläger, Opfer, Privatbeteiligte, Haftungsbeteiligte und auf Bevollmächtigte dieser Personen anzuwenden. Für sie
    `besteht` die Anwendung, für andere Empfänger ist sie `ausgeschlossen`; im Fall des § 180 Abs 4 gilt die Beschränkung nicht (`nichtGeregelt`). Die Heilung nach § 9 Abs 3 zweiter Satz ZustG erfasst der (einschränkende) Verweis nicht (RS0132383): Abs 2 sagt für sie
    zu keinem Empfänger etwas (`nichtGeregelt`); die Anwendung der Heilung folgt, wenn überhaupt, aus Abs 1 (Zustellgesetz sinngemäß), nicht aus Abs 2.
    * @key p82/abs2 -/
def zustellvorschriftAnwendbar (v : Zustellvorschrift) (e : Empfaenger) (imFallDesParagraph180Abs4 : Bool) : Ausgang :=
  if v = .par9Abs3Satz2Heilung then .nichtGeregelt
  else if imFallDesParagraph180Abs4 then .nichtGeregelt
  else match e with
    | .beschuldigter | .sonstiger => .ausgeschlossen
    | _ => .besteht

/-- Der Weg einer Zustellung (§ 82 Abs 3). -/
inductive Zustellweg where
  | unmittelbareUebergabe
  | zustelldienst
  | durchKriminalpolizei
  | sonstiger
  deriving DecidableEq, Repr

/-- § 82 Abs 3 Satz 1: Zustellungen haben durch unmittelbare Übergabe oder durch Zustelldienste (§ 2 Zustellgesetz) zu erfolgen. Diese Wege bestehen (`besteht`); zu anderen Wegen sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss), die Zustellung durch die Kriminalpolizei regelt Satz 2 (`nichtGeregelt`).
    * @key p82/abs3/satz1 -/
def zustellwegZulaessig (w : Zustellweg) : Ausgang :=
  match w with
  | .unmittelbareUebergabe | .zustelldienst => .besteht
  | .durchKriminalpolizei | .sonstiger => .nichtGeregelt

/-- § 82 Abs 3 Satz 2: Die Kriminalpolizei ist nur dann um eine Zustellung zu ersuchen, wenn dies im Interesse der Strafrechtspflege unbedingt erforderlich ist. Notwendige Bedingung: Ist es nicht unbedingt erforderlich, ist das Ersuchen ausgeschlossen.
    * @key p82/abs3/satz2 -/
def kriminalpolizeiErsuchen (imInteresseDerStrafrechtspflegeUnbedingtErforderlich : Wertung) : Ausgang := vonWertungNotwendig imInteresseDerStrafrechtspflegeUnbedingtErforderlich

/-! ## § 83: Arten der Zustellung -/

/-- § 83 Abs 1: Soweit im Einzelnen nichts anderes bestimmt wird (`anderesBestimmt`), ist die Zustellung ohne Zustellnachweis vorzunehmen. Ist nichts anderes bestimmt, `besteht` das; sonst entscheidet die andere Bestimmung.
    * @key p83/abs1 -/
def zustellungOhneZustellnachweis (anderesBestimmt : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht anderesBestimmt)

/-- Die Übermittlungsart nach § 83 Abs 2 Satz 1. -/
inductive Uebermittlungsart where
  | telefax
  | elektronischerRechtsverkehr
  | elektronischerZustelldienst
  | post
  deriving DecidableEq, Repr

/-- § 83 Abs 2 Satz 1: Eine Übermittlung durch Telefax, im elektronischen Rechtsverkehr oder durch elektronische Zustelldienste ist einer Zustellung mit Zustellnachweis gleichzuhalten; für andere Übermittlungen sagt der Satz nichts.
    * @key p83/abs2/satz1 -/
def einerZustellungMitNachweisGleich (u : Uebermittlungsart) : Ausgang :=
  match u with
  | .telefax | .elektronischerRechtsverkehr | .elektronischerZustelldienst => .besteht
  | .post => .nichtGeregelt

/-- § 83 Abs 2 Satz 2: Durch Telefax übermittelte Dokumente gelten als zugestellt, sobald seine Daten in den elektronischen Verfügungsbereich des Empfängers gelangt sind. Ab dem Zeitpunkt des Einlangens (`einlangen`) gilt es als zugestellt (`besteht`); vor dem Einlangen gilt die Fiktion noch nicht (`ausgeschlossen`: ‚sobald‘ nennt den Beginn). Steht das Einlangen nicht fest (`none`), sagt der Satz nichts
    (`nichtGeregelt`); die Feststellung von Tatsache und Zeitpunkt im Zweifel ordnet Satz 3 an (`einlangenFeststellen`).
    * @key p83/abs2/satz2 -/
def telefaxZugestellt (einlangen : Option Zeitpunkt) (jetzt : Zeitpunkt) : Ausgang :=
  match einlangen with
  | some e => if e.minuten ≤ jetzt.minuten then .besteht else .ausgeschlossen
  | none => .nichtGeregelt

/-- § 83 Abs 2 Satz 3: Im Zweifel sind die Tatsache und der Zeitpunkt des Einlangens von Amts wegen festzustellen. Besteht ein Zweifel, `besteht` die Pflicht; sonst sagt der Satz nichts.
    * @key p83/abs2/satz3 -/
def einlangenFeststellen (zweifel : Wertung) : Ausgang := vonWertungHinreichend zweifel

/-- § 83 Abs 2 Satz 4: Die Zustellung gilt nicht als bewirkt, wenn sich ergibt, dass der Empfänger oder dessen Vertreter im Sinne des § 13 Abs 3 ZustG wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen konnte, doch wird die Zustellung
    mit dem der Rückkehr an die Abgabestelle folgenden Tag wirksam. Ohne Abwesenheit: der Tag der Zustellung; bei Abwesenheit: der Tag nach der Rückkehr (`none`, solange die Rückkehr nicht feststeht).
    * @key p83/abs2/satz4 -/
def zustellungWirksamAm (zugestelltAm : Tag) (abwesendOhneRechtzeitigeKenntnis : Bool) (rueckkehrAnDieAbgabestelle : Option Tag) : Option Tag :=
  if abwesendOhneRechtzeitigeKenntnis then (match rueckkehrAnDieAbgabestelle with | some r => some (r + 1) | none => none) else some zugestelltAm

/-- Die Gegenstände, die nach § 83 Abs 3 und 4 zugestellt werden. -/
inductive Zustellgegenstand where
  /-- Abs 3: Ladung oder Aufforderung, die durch Beugemittel oder auf andere Weise durchgesetzt werden kann. -/
  | durchsetzbareLadungOderAufforderung
  /-- Abs 3: Erledigung, deren Zustellung die Frist zur Einbringung eines Rechtsmittels oder Rechtsbehelfs an das Gericht auslöst. -/
  | fristausloesendeErledigung
  /-- Abs 3: Ladung von Privatbeteiligten, Privatanklägern und Subsidiaranklägern zur Hauptverhandlung. -/
  | ladungPrivatbeteiligteZurHauptverhandlung
  /-- Abs 4: Ladung zur Hauptverhandlung in erster Instanz. -/
  | ladungZurHauptverhandlungErsterInstanz
  /-- Abs 4: Abwesenheitsurteil. -/
  | abwesenheitsurteil
  /-- Abs 4: Verständigungen und Mitteilungen nach den §§ 200 Abs 4, 201 Abs 1 und 4 sowie 203 Abs 1 und 3. -/
  | verstaendigungNachDiversion
  | sonstiger
  deriving DecidableEq, Repr

/-- § 83 Abs 3 Satz 1: Ladungen und Aufforderungen, die durchgesetzt werden können, fristauslösende Erledigungen sowie Ladungen von Privatbeteiligten, Privatanklägern und Subsidiaranklägern zur Hauptverhandlung sind zu eigenen Handen zuzustellen; und die in Abs 4 Satz 2
    genannten Schriftstücke dem Beschuldigten selbst zu eigenen Handen. Für andere Gegenstände sagt der Absatz nichts (`nichtGeregelt`).
    * @key p83/abs3/satz1 -/
def zuEigenenHandenZuzustellen (g : Zustellgegenstand) : Ausgang :=
  match g with
  | .durchsetzbareLadungOderAufforderung | .fristausloesendeErledigung | .ladungPrivatbeteiligteZurHauptverhandlung => .besteht
  | .ladungZurHauptverhandlungErsterInstanz | .abwesenheitsurteil | .verstaendigungNachDiversion => .besteht
  | .sonstiger => .nichtGeregelt

/-- § 83 Abs 3 Satz 2: Verteidigern und Rechtsanwälten kann anstatt zu eigenen Handen immer auch mit Zustellnachweis zugestellt werden. Bei Verteidigern und Rechtsanwälten `besteht` die Befugnis; für andere Empfänger sagt der Satz nichts.
    * @key p83/abs3/satz2 -/
def zustellnachweisGenuegt (verteidigerOderRechtsanwalt : Bool) : Ausgang := if verteidigerOderRechtsanwalt then .besteht else .nichtGeregelt

/-- Der Empfänger einer Zustellung nach § 83 Abs 4. -/
inductive Zustellempfang where
  /-- Dem Verteidiger oder Vertreter (Satz 1). -/
  | verteidigerOderVertreter
  /-- Dem Beschuldigten oder Angeklagten selbst und zu eigenen Handen (Satz 2). -/
  | beschuldigterSelbstZuEigenenHanden
  /-- Der Absatz sagt in dieser Lage nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 83 Abs 4 und RS0128157: Wird der Beschuldigte oder ein anderer Beteiligter durch einen Verteidiger oder eine andere Person vertreten, ist diesem zuzustellen (Satz 1); die Ladung zur Hauptverhandlung in erster Instanz, das Abwesenheitsurteil sowie Verständigungen und Mitteilungen nach
    den §§ 200 Abs 4, 201 Abs 1 und 4 sowie 203 Abs 1 und 3 sind dem Angeklagten oder Beschuldigten jedoch immer selbst und zu eigenen Handen zuzustellen (Satz 2; das Abwesenheitsurteil: RS0128157). Ist niemand vertreten, sagt Satz 1 nichts.
    * @key p83/abs4/satz1
    * @key p83/abs4/satz2 -/
def empfaengerDerZustellung (vertreten : Bool) (g : Zustellgegenstand) : Zustellempfang :=
  match g with
  | .ladungZurHauptverhandlungErsterInstanz | .abwesenheitsurteil | .verstaendigungNachDiversion => .beschuldigterSelbstZuEigenenHanden
  | _ => if vertreten then .verteidigerOderVertreter else .nichtGeregelt

/-- § 83 Abs 5 Satz 1: Opfern kann durch öffentliche Bekanntmachung zugestellt werden, soweit die Voraussetzungen des § 25 ZustG vorliegen oder schon deren Ausforschung oder die Aufforderung zur Namhaftmachung eines Zustellungsbevollmächtigten einen dem Beschleunigungsgebot
    widerstreitenden Verfahrensaufwand bedeuten würde. Befugnis bei Opfern, wenn eine der beiden Voraussetzungen vorliegt; sonst sagt der Satz nichts.
    * @key p83/abs5/satz1 -/
def oeffentlicheBekanntmachung (opfer : Bool) (voraussetzungenNach25ZustG widerstreitenderVerfahrensaufwand : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool opfer) (Wertung.oder voraussetzungenNach25ZustG widerstreitenderVerfahrensaufwand))

/-- § 83 Abs 5 Satz 2: Die Bekanntmachung ist in die Ediktsdatei aufzunehmen, wodurch die Zustellung als bewirkt gilt. Mit der Aufnahme gilt die Zustellung als bewirkt (`besteht`); ohne Aufnahme sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss: die Zustellung kann auf anderem Weg bewirkt sein).
    * @key p83/abs5/satz2 -/
def zustellungDurchEdikt (inEdiktsdateiAufgenommen : Bool) : Ausgang := if inEdiktsdateiAufgenommen then .besteht else .nichtGeregelt

/-- Beispiele zur Zustellung: Zustellung am Montag, dem 14. Dezember 2026; Rückkehr der Abwesenden am Freitag, dem 18. Dezember; wirksam am Samstag, dem 19. Dezember (der folgende Tag); Telefax langt um 10:00 Uhr ein: um 9:59 Uhr gilt die Fiktion noch nicht, um 10:00 Uhr ist zugestellt; steht das Einlangen nicht fest, sagt der Satz nichts. -/
theorem wirksamkeit_beispiele :
    zustellungWirksamAm (AustrianLawLean.AVG.Fristen.tagNr 2026 12 14) false none = some (AustrianLawLean.AVG.Fristen.tagNr 2026 12 14) ∧
    zustellungWirksamAm (AustrianLawLean.AVG.Fristen.tagNr 2026 12 14) true (some (AustrianLawLean.AVG.Fristen.tagNr 2026 12 18)) = some (AustrianLawLean.AVG.Fristen.tagNr 2026 12 19) ∧
    zustellungWirksamAm (AustrianLawLean.AVG.Fristen.tagNr 2026 12 14) true none = none ∧
    telefaxZugestellt (some (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0)) (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 59) = .ausgeschlossen ∧
    telefaxZugestellt (some (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0)) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) = .besteht ∧
    telefaxZugestellt none (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) = .nichtGeregelt := by
  decide +kernel

theorem zustellung_beispiele :
    zustellgesetzGilt .nein = .besteht ∧ zustellgesetzGilt .ja = .nichtGeregelt ∧ zustellgesetzGilt .offen = .offen ∧
    zustellvorschriftAnwendbar .par8 .opfer false = .besteht ∧ zustellvorschriftAnwendbar .par10 .bevollmaechtigterDieserPersonen false = .besteht ∧
    zustellvorschriftAnwendbar .par98Zpo .beschuldigter false = .ausgeschlossen ∧ zustellvorschriftAnwendbar .par8 .beschuldigter true = .nichtGeregelt ∧
    zustellvorschriftAnwendbar .par9Abs3Satz2Heilung .opfer false = .nichtGeregelt ∧ zustellvorschriftAnwendbar .par9Abs3Satz2Heilung .beschuldigter false = .nichtGeregelt ∧ zustellvorschriftAnwendbar .par9Abs3Satz2Heilung .sonstiger true = .nichtGeregelt ∧ zustellvorschriftAnwendbar .par9Abs3Satz1 .opfer false = .besteht ∧
    zustellwegZulaessig .unmittelbareUebergabe = .besteht ∧ zustellwegZulaessig .zustelldienst = .besteht ∧ zustellwegZulaessig .sonstiger = .nichtGeregelt ∧
    zustellwegZulaessig .durchKriminalpolizei = .nichtGeregelt ∧
    kriminalpolizeiErsuchen .ja = .nichtGeregelt ∧ kriminalpolizeiErsuchen .nein = .ausgeschlossen ∧ kriminalpolizeiErsuchen .offen = .offen ∧
    zustellungOhneZustellnachweis .nein = .besteht ∧ zustellungOhneZustellnachweis .ja = .nichtGeregelt ∧
    einerZustellungMitNachweisGleich .telefax = .besteht ∧ einerZustellungMitNachweisGleich .elektronischerRechtsverkehr = .besteht ∧
    einerZustellungMitNachweisGleich .elektronischerZustelldienst = .besteht ∧ einerZustellungMitNachweisGleich .post = .nichtGeregelt ∧
    einlangenFeststellen .ja = .besteht ∧ einlangenFeststellen .nein = .nichtGeregelt ∧ einlangenFeststellen .offen = .offen ∧
    zuEigenenHandenZuzustellen .fristausloesendeErledigung = .besteht ∧ zuEigenenHandenZuzustellen .ladungPrivatbeteiligteZurHauptverhandlung = .besteht ∧
    zuEigenenHandenZuzustellen .sonstiger = .nichtGeregelt ∧ zustellnachweisGenuegt true = .besteht ∧ zustellnachweisGenuegt false = .nichtGeregelt ∧
    empfaengerDerZustellung true .fristausloesendeErledigung = .verteidigerOderVertreter ∧ empfaengerDerZustellung false .fristausloesendeErledigung = .nichtGeregelt ∧
    empfaengerDerZustellung true .abwesenheitsurteil = .beschuldigterSelbstZuEigenenHanden ∧ empfaengerDerZustellung true .ladungZurHauptverhandlungErsterInstanz = .beschuldigterSelbstZuEigenenHanden ∧
    empfaengerDerZustellung false .verstaendigungNachDiversion = .beschuldigterSelbstZuEigenenHanden ∧
    oeffentlicheBekanntmachung true .ja .nein = .besteht ∧ oeffentlicheBekanntmachung true .nein .ja = .besteht ∧ oeffentlicheBekanntmachung true .nein .nein = .nichtGeregelt ∧
    oeffentlicheBekanntmachung false .ja .ja = .nichtGeregelt ∧ oeffentlicheBekanntmachung true .offen .nein = .offen ∧
    zustellungDurchEdikt true = .besteht ∧ zustellungDurchEdikt false = .nichtGeregelt := by
  decide

/-! ## § 85: Geltungsbereich des 5. Abschnitts -/

/-- Die Gegenstände, für die der 5. Abschnitt (Beschlüsse und Beschwerden) gilt. -/
inductive Erledigungsart where
  | antragsErledigungNachParagraph101Abs2
  | gerichtlicherBeschluss
  | beschwerdeGegenBeschluss
  | sonstige
  deriving DecidableEq, Repr

/-- § 85: Soweit im Einzelnen nicht etwas anderes bestimmt wird, gelten für Erledigungen von Anträgen gemäß § 101 Abs 2, gerichtliche Beschlüsse (§ 35) und dagegen erhobene Beschwerden sowie das dabei einzuhaltende Verfahren die Bestimmungen dieses Abschnitts. Für diese Gegenstände,
    wenn nichts anderes bestimmt ist, `besteht` die Geltung; sonst sagt der Paragraph nichts.
    * @key p85/t1 -/
def abschnittGilt (e : Erledigungsart) (anderesBestimmt : Wertung) : Ausgang :=
  match e with
  | .sonstige => .nichtGeregelt
  | _ => vonWertungHinreichend (Wertung.nicht anderesBestimmt)

theorem abschnitt_beispiele :
    abschnittGilt .gerichtlicherBeschluss .nein = .besteht ∧ abschnittGilt .beschwerdeGegenBeschluss .nein = .besteht ∧
    abschnittGilt .antragsErledigungNachParagraph101Abs2 .nein = .besteht ∧ abschnittGilt .gerichtlicherBeschluss .ja = .nichtGeregelt ∧
    abschnittGilt .gerichtlicherBeschluss .offen = .offen ∧ abschnittGilt .sonstige .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AnzeigeBekanntmachung
