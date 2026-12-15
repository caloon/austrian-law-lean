import AustrianLawLean.StGB.Gemeingefaehrdung

/-!
# Strafbare Handlungen gegen die Umwelt (§§ 180 bis 183b StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 180 (`NOR40077302`), § 181 (`NOR40173681`), § 181a (`NOR12029727`), § 181b (`NOR40173682`),
§ 181c (`NOR40173683`), § 181d (`NOR40173684`), § 181e (`NOR40173685`), § 181f (`NOR40173686`), § 181g (`NOR40173687`), § 181h (`NOR40173688`),
§ 181i (`NOR40173689`), § 182 (`NOR40173690`), § 183 (`NOR12029730`), § 183a (`NOR40173691`), § 183b (`NOR12029732`). Keine kundgemachte künftige Fassung gelesen.

Das Modul baut auf `StGB.Gemeingefaehrdung` auf (Umweltgefahr, Umwelterfolg, Wertgrenze von 50 000 Euro, Folgenstufen, Stufenwahl). Die Verweise auf § 169 Abs 3 (Folgen) und
§ 167 Abs 4 (tätige Reue durch Dritte) sind Verweise auf Paragraphen anderer Pakete; ihr Wortlaut ist hier nicht zitiert.

Zitate:
* **§ 180 Abs 1:** „Wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag ein Gewässer, den Boden oder die Luft so verunreinigt oder sonst beeinträchtigt, dass dadurch […] eine Gefahr für das Leben oder einer schweren Körperverletzung (§ 84 Abs. 1) eines anderen oder sonst für die Gesundheit oder körperliche Sicherheit einer größeren Zahl von Menschen, […] eine Gefahr für den Tier- oder Pflanzenbestand in erheblichem Ausmaß, […] eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder […] ein Beseitigungsaufwand oder sonst ein Schaden an einer fremden Sache, an einem unter Denkmalschutz stehenden Gegenstand oder an einem Naturdenkmal, der 50 000 Euro übersteigt, […] entstehen kann, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 180 Abs 2:** „Wird durch die Tat der Tier- oder Pflanzenbestand erheblich geschädigt, eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft bewirkt oder ein Beseitigungsaufwand oder sonst ein Schaden an einer fremden Sache, an einem unter Denkmalschutz stehenden Gegenstand oder an einem Naturdenkmal, der 50 000 Euro übersteigt, herbeigeführt, so ist der Täter mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Hat die Tat eine der im § 169 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 181 Abs 1:** „Wer fahrlässig entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag eine der im § 180 mit Strafe bedrohten Handlungen begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 181 Abs 2:** „Wird durch die Tat der Tier- oder Pflanzenbestand erheblich geschädigt, eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft bewirkt oder ein Beseitigungsaufwand oder sonst ein Schaden an einer fremden Sache, an einem unter Denkmalschutz stehenden Gegenstand oder an einem Naturdenkmal, der 50 000 Euro übersteigt, herbeigeführt, so ist der Täter mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. Hat die Tat eine der im § 170 Abs. 2 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 181a:** „Wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag Lärm in einem solchen Ausmaß oder unter solchen Umständen erzeugt, daß die Tat eine nachhaltige und schwere Beeinträchtigung des körperlichen Befindens vieler Menschen nach sich zieht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 181b Abs 1:** „Wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag Abfälle so sammelt, befördert, verwertet, beseitigt, diese Tätigkeiten betrieblich überwacht oder so kontrolliert, dass dadurch […] eine Gefahr für das Leben oder einer schweren Körperverletzung (§ 84 Abs. 1) eines anderen oder sonst für die Gesundheit oder körperliche Sicherheit einer größeren Zahl von Menschen, […] eine Gefahr für den Tier- oder Pflanzenbestand in erheblichem Ausmaß, […] eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder […] ein Beseitigungsaufwand, der 50 000 Euro übersteigt, […] entstehen kann, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 181b Abs 2:** „Wird durch die Tat der Tier- oder Pflanzenbestand erheblich geschädigt, eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder einen Beseitigungsaufwand, der 50 000 Euro übersteigt, bewirkt, so ist der Täter mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. Hat die Tat eine der im § 169 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 181b Abs 3:** „Wer außer dem Fall des Abs. 2 Abfälle entgegen Art. 2 Nummer 35 der Verordnung 1013/2006/EG über die Verbringung von Abfällen in nicht unerheblicher Menge verbringt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 181c Abs 1:** „Wer fahrlässig entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag eine der im § 181b mit Strafe bedrohten Handlungen begeht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 181c Abs 2:** „Wird durch die Tat der Tier- oder Pflanzenbestand erheblich geschädigt, eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder ein Beseitigungsaufwand, der 50 000 Euro übersteigt, bewirkt, so ist der Täter mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. Hat die Tat eine der im § 170 Abs. 2 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 181c Abs 3:** „Wer außer den Fällen der Abs. 1 und 2 grob fahrlässig (§ 6 Abs. 3) Abfälle entgegen Art. 2 Nummer 35 der Verordnung 1013/2006/EG über die Verbringung von Abfällen in nicht unerheblicher Menge verbringt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 181d Abs 1:** „Wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag eine Anlage, in der eine gefährliche Tätigkeit durchgeführt wird, so betreibt, dass dadurch […] eine Gefahr für das Leben oder einer schweren Körperverletzung (§ 84 Abs. 1) eines anderen oder sonst für die Gesundheit oder körperliche Sicherheit einer größeren Zahl von Menschen, […] eine Gefahr für den Tier- oder Pflanzenbestand in erheblichem Ausmaß, […] eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder […] ein Beseitigungsaufwand, der 50 000 Euro übersteigt, […] entstehen kann, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 181d Abs 2:** „Wird durch die Tat der Tier- oder Pflanzenbestand erheblich geschädigt, eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder ein Beseitigungsaufwand, der 50 000 Euro übersteigt, bewirkt, so ist der Täter mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. Hat die Tat eine der im § 169 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 181e Abs 1:** „Wer grob fahrlässig (§ 6 Abs. 3) entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag die im § 181d Abs. 1 mit Strafe bedrohte Handlung begeht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 181e Abs 2:** „Wird durch die Tat der Tier- oder Pflanzenbestand erheblich geschädigt, eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder ein Beseitigungsaufwand, der 50 000 Euro übersteigt, bewirkt, so ist der Täter mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. Hat die Tat eine der im § 170 Abs. 2 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 181f Abs 1:** „Wer Exemplare einer geschützten wildlebenden Tierart entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag tötet, besitzt oder deren Entwicklungsformen zerstört oder aus der Natur entnimmt oder Exemplare einer geschützten wildlebenden Pflanzenart zerstört, besitzt oder aus der Natur entnimmt, ist mit Freiheitsstrafe bis zu zwei Jahren zu betrafen, es sei denn, dass die Handlung eine nur unerhebliche Menge der Exemplare betrifft und auf den Erhaltungszustand der Art nur unerhebliche Auswirkungen hat.“
* **§ 181f Abs 2:** „Geschützte wildlebende Tierarten sind die in Anhang IV lit. a) der Richtlinie 92/43/EWG zur Erhaltung der natürlichen Lebensräume sowie der wildlebenden Tiere und Pflanzen oder des Anhangs I der Richtlinie 2009/147/EG über die Erhaltung der wildlebenden Vogelarten aufgezählten Arten; geschützte wildlebende Pflanzenarten sind die in Anhang IV lit. b) der Richtlinie 92/43/EWG zur Erhaltung der natürlichen Lebensräume sowie der wildlebenden Tiere und Pflanzen aufgezählten Arten.“
* **§ 181g:** „Wer grob fahrlässig (§ 6 Abs. 3) entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag eine der im § 181f mit Strafe bedrohten Handlungen begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 181h Abs 1:** „Wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag einen Lebensraum innerhalb eines geschützten Gebiets erheblich schädigt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 181h Abs 2:** „Lebensraum innerhalb eines geschützten Gebiets ist jeder Lebensraum einer Art, für die ein Gebiet durch Gesetz oder Verordnung zu einem Schutzgebiet gemäß Art. 4 Abs. 2 oder Anhang I der Richtlinie 2009/147/EG über die Erhaltung der wildlebenden Vogelarten erklärt wurde oder jeder natürliche Lebensraum oder Lebensraum einer Art, für die ein Gebiet durch Gesetz oder Verordnung zu einem besonderen Schutzgebiet gemäß Art. 4 Abs. 4 der Richtlinie 92/43/EWG zur Erhaltung der natürlichen Lebensräume sowie der wildlebenden Tiere und Pflanzen erklärt wurde.“
* **§ 181i:** „Wer grob fahrlässig (§ 6 Abs. 3) entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag die im § 181h mit Strafe bedrohte Handlung begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 182 Abs 1:** „Wer eine Handlung begeht, die geeignet ist, […] die Gefahr der Verbreitung einer Seuche unter Tieren herbeizuführen oder […] die Gefahr der Verbreitung eines für den Tier- oder Pflanzenbestand gefährlichen Krankheitserregers oder Schädlings herbeizuführen, […] ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 182 Abs 2:** „Ebenso ist zu bestrafen, wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag auf andere als die im § 180 bezeichnete Weise eine Gefahr für den Tier- oder Pflanzenbestand in erheblichem Ausmaß herbeiführt.“
* **§ 183:** „Wer eine der im § 182 mit Strafe bedrohten Handlungen fahrlässig begeht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 183a Abs 1:** „Hat sich der Täter in den Fällen der §§ 180, 181a, 181b, 181d, 181f, 181h und 182 mit einer Rechtsvorschrift oder einem behördlichen Auftrag nicht bekannt gemacht, obwohl er seinem Beruf, seiner Beschäftigung oder sonst den Umständen nach dazu verpflichtet gewesen wäre, oder ist ihm ein Irrtum über die Rechtsvorschrift oder den behördlichen Auftrag sonst vorzuwerfen, so ist er, wenn er im übrigen vorsätzlich handelt, gleichwohl nach diesen Bestimmungen zu bestrafen.“
* **§ 183a Abs 2:** „Abs. 1 gilt in den Fällen der §§ 181, 181c Abs. 1 und 2 und 183 entsprechend, wenn der Täter fahrlässig handelt, in den Fällen der §§ 181c Abs. 3, 181e, 181g und 181i, wenn er grob fahrlässig (§ 6 Abs. 3) handelt.“
* **§ 183b Abs 1:** „Wegen einer der in den §§ 180, 181 und 181b bis 183 mit Strafe bedrohten Handlungen ist nicht zu bestrafen, wer freiwillig und bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, die von ihm herbeigeführten Gefahren, Verunreinigungen und sonstigen Beeinträchtigungen beseitigt, sofern es nicht schon zu einer Schädigung eines Menschen oder des Tier- oder Pflanzenbestandes gekommen ist.“
* **§ 183b Abs 2:** „§ 167 Abs. 4 ist dem Sinne nach anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 180 (13 Treffer, zehn gelesen, die übrigen nicht), § 181 (7), § 181a (0), § 181b (2), §§ 181c, 181d, 181e (je 0), § 181f (1), §§ 181g, 181h, 181i (je 0),
§ 182 (2), § 183 (0), § 183a (0), § 183b (1). Nicht abgefragt: VwGH und VfGH. Eingeordnet:

* § 180, OGH **RS0128999** (`ECLI:AT:OGH0002:2013:RS0128999`): »Bei den Z 1 bis 4 des § 180 Abs 1 StGB handelt es sich um rechtlich gleichwertige Varianten der Tatbestandsverwirklichung (alternativer Mischtatbestand).« Das trägt `Umweltgefahr.moeglich` (Z 1 bis Z 4 als Alternativen, „oder“).
* § 180, OGH **RS0094892** (`ECLI:AT:OGH0002:1991:RS0094892`) und **RS0094928** (`ECLI:AT:OGH0002:1991:RS0094928`): Der Begriff des „größeren Gebietes“ hängt von der ökologischen Relevanz ab; die Rechtssätze sind lang; sie erklären die Wertung `Umweltgefahr.tierPflanzenbestand` und ihre Entscheidung bleibt beim Aufrufer.
  Aus **RS0094892**: »Der Begriff des "größeren Gebietes" hat mit der erforderlichen ökologischen Relevanz des gefährdeten Tierbestandes oder Pflanzenbestandes für die Fauna oder Flora des bezüglichen Lebensraumes in Wechselwirkung zu stehen. Je größer die (ökologische) Bedeutung des gefährdeten Tierbestandes oder Pflanzenbestandes für das Zusammenspiel der Natur, umso geringere Anforderungen hinsichtlich seiner Ausdehnung wird man an das betroffene Gebiet zu stellen haben, um es schon als "größer" im Sinne des Gesetzes einstufen zu können. Wie sich schon aus der eigentümlichen Bedeutung des im Gesetz verwendeten Begriffes "Gebiet" ergibt, führt das jedoch nicht so weit, daß der strafrechtliche Schutz Biotopen jeder Größe, also jedem Lebensraum eines Ökosystems, zuteil wird. Selbst wenn durch ein an sich tatbestandsmäßiges Verhalten ein Tierbestand oder Pflanzenbestand gefährdet wird, dessen Bedeutung für die Erhaltung des ökologischen Gleichgewichts außer Zweifel steht, wird eine Strafbarkeit nach dem § 180 Abs 1 Z 2 StGB dann nicht eintreten, wenn das (bedrohte) Biotop nur eine Fläche von wenigen Quadratmetern umfaßt. Die Grenze erst bei Gebieten von unwesentlich unter einem Quadratkilometer zu ziehen, würde allerdings dem vom Gesetzgeber angestrebten Schutz die praktische Bedeutung nehmen.«
* § 180, OGH **RS0094847** (`ECLI:AT:OGH0002:1991:RS0094847`): »In konsequenter Auslegung des einheitlichen potentiellen Gefahrenbegriffes ist in Ansehung der Gesundheitsgefährdung keine qualifizierte statistische Wahrscheinlichkeitsanalyse zu verlangen: Die ernstliche Möglichkeit einer Beeinträchtigung der menschlichen Gesundheit reicht zur Tatbestandsverwirklichung aus.« **RS0094855** (`ECLI:AT:OGH0002:1991:RS0094855`): »Unter der weiteren Bedingung der Gefährdung einer größeren Anzahl von Menschen gilt das Deliktserfordernis einer - als solche unrechtsbegründenden - potentiellen (im weiteren Sinn abstrakten) Gefährdung für Leib oder Leben auch für den Umweltstraftatbestand der §§ 180 Abs 1 Z 1, 181 StGB idF StRÄG 1987.« **RS0094941** (`ECLI:AT:OGH0002:1991:RS0094941`): »§ 180 Abs 2 aF StGB gehört zu den sogenannten potentiellen oder abstrakt-konkreten Gefährdungsdelikten. Das Wesen dieser Delikte besteht darin, daß nur die typische Eignung eines Verhaltens zur Herbeiführung einer konkreten Gefahr im Einzelfall festgestellt werden muß, nicht aber deren tatsächliche Herbeiführung. OLG Linz vom 20.04.1989, 8 Bs 275/89; Veröff: JBl 1990,463 (Kienapfel)« Das trägt das Merkmal „kann entstehen“: ein potentielles (abstrakt-konkretes) Gefährdungsdelikt, die ernstliche Möglichkeit genügt (Z 1; zum Teil zur alten Fassung ergangen).
* § 180, OGH **RS0094923** (`ECLI:AT:OGH0002:1991:RS0094923`): »Unwesentlich ist, ob der maßgebliche Landschaftsteil künstlich gestaltet wurde oder nicht. Mit der Anlegung eines künstlichen (Fischteiches) Teiches wird die Natur zwar in diesem Bereich gestaltlich verändert, bleibt aber dennoch ein Teil der Umwelt und verliert allein wegen solcher Umgestaltung bei Eintreten der übrigen gesetzlichen Voraussetzungen ebensowenig den strafrechtlichen Schutz wie etwa ein neu angelegter Wald.« **RS0094920** (`ECLI:AT:OGH0002:1991:RS0094920`) und **RS0094938** (`ECLI:AT:OGH0002:1991:RS0094938`) nennen ein Beispiel (Fischteich) und den Zweck; **RS0094866** (`ECLI:AT:OGH0002:1991:RS0094866`) und **RL0000013** (OLG, `ECLI:AT:OLG0459:1996:RL0000013`) betreffen die alte Fassung beziehungsweise einen Einzelfall der Sorgfaltswidrigkeit; sie sind nicht modelliert.
* § 181, OGH **RS0094948** (`ECLI:AT:OGH0002:1991:RS0094948`): »Bei der Beurteilung der Frage, ob eine Schadstoffemission gesundheitsgefährdend ist, sind konstante Faktoren wie die Lage einer Anlage, die Höhe eines Schornsteins und die Entfernung zu Wohngebieten zu berücksichtigen, nicht aber variable wie die konkreten Wetterverhältnisse oder die Tatsache, daß sich zur Tatzeit keine Risikopersonen im Immissionsbereich aufgehalten haben. OLG Linz vom 20.04.1989, 8 Bs 275/89; Veröff: JBl 1990,463 (Kienapfel)« **RS0094945** (`ECLI:AT:OGH0002:1991:RS0094945`) ist ein Einzelfall (Sorgfaltswidrigkeit in der chemischen Industrie), nicht modelliert.
* § 181b, OGH **RS0129135** (`ECLI:AT:OGH0002:2013:RS0129135`): »Der Grundtatbestand des § 181b StGB regelt ein abstraktes Gefährdungsdelikt, Abs 2 setzt hingegen tatsächlichen Erfolgseintritt voraus.« Das trägt die Trennung von Abs 1 (Gefahr) und Abs 2 (Erfolg) in `Umweltrahmen.pruefe`.
* § 181b, OGH **RS0107259** (`ECLI:AT:OGH0002:1997:RS0107259`): »Diese Bestimmung schützt nicht das Vermögen künftiger Erwerber einer verunreinigten Liegenschaft.« (Zivilrecht, Schutzzweck; nicht modelliert.)
* § 181f, OGH **RS0131154** (`ECLI:AT:OGH0002:2016:RS0131154`): »Geschütztes Rechtsgut des § 181f StGB ist die Umwelt in ihren Erscheinungsformen als geschützte wildlebende Tier- oder Pflanzenart. Das Töten geschützter Tierarten ist aber nicht nur deshalb rechtswidrig, weil ein ideelles Interesse der Allgemeinheit an der Erhaltung dieser Tierarten besteht, sondern auch deshalb weil die – sowohl auf nationaler als auch auf internationaler Ebene bestehende – Verpflichtung zur Setzung von Maßnahmen zum Schutz dieser Tierarten für die öffentliche Hand einen nicht unwesentlichen finanziellen Aufwand bedeutet. Insoweit dient § 181f StGB daher auch dem Schutz finanzieller Interessen derjenigen, die diesen Aufwand zu tragen hatten (hier: Betreibergesellschaft eines Nationalparks).« (Schutzgut, auch finanzielle Interessen; keine Rechenregel.)
* § 182, OGH **RS0094962** (`ECLI:AT:OGH0002:1988:RS0094962`): »Das Vergehen nach dem § 182 Abs 1 Z 1 StGB stellt ein abstraktes Gefährdungsdelikt dar, dessen Begehung weder die Ansteckung von Tieren, noch eine konkret gewordene Ansteckungsgefahr erfordert.« Das trägt `Artengefahr.verbreitungsgefahr` als potentielles Gefährdungsdelikt ohne Ansteckung. **RS0094961** (`ECLI:AT:OGH0002:1988:RS0094961`): »Auf der subjektiven Tatseite ist der maßgebende Gefährdungswille weder aus tatsächlichen, noch aus rechtlichen Gründen davon abhängig, ob die Verbreitung einer besonders schwerwiegenden oder besonders leicht übertragbaren Infektionskrankheit droht.«
* § 183b, OGH **RS0132045** (`ECLI:AT:OGH0002:2018:RS0132045`): »Der Strafaufhebungsgrund der tätigen Reue nach § 183b Abs 1 StGB verlangt vom Täter die Beseitigung der von ihm herbeigeführten Gefahren, Verunreinigungen oder sonstigen Beeinträchtigungen. Das Fortsetzen umweltgefährdenden Verhaltens und Ignorieren behördlicher Anordnungen bis zur Beendigung der Gefahr durch natürliche Verrottungsprozesse genügt daher zur Erlangung der Straffreiheit nicht. An der von § 183b Abs 1 StGB zusätzlich geforderten Freiwilligkeit fehlt es, wenn die Maßnahmen verwaltungsbehördlich aufgetragen werden.« Das trägt `Reue.behoerdlichAufgetragen` und `Reue.beseitigt`.

## Spannungen

Keine belegten. Der Wortlaut „Hat die Tat eine der im § 169 Abs. 3 genannten Folgen“ (§§ 180 Abs 2 Satz 2, 181b, 181d) lässt offen, ob sich „die Tat“ auf die Tat des Abs 1 oder auf die des Abs 2 Satz 1 bezieht; das Modell führt beide Lesarten (`FolgenBezug`).

## Befunde

* **Gestufte Strafdrohungen (`rahmen_grenzen`):** Je Norm Grundrahmen (Gefahr, Abs 1), Rahmen bei Erfolg (Abs 2 Satz 1) und bei den Folgen des § 169 Abs 3 beziehungsweise § 170 Abs 2 (Abs 2 Satz 2); die strengste erfüllte Stufe bestimmt den Rahmen, eine offene strengere lässt das Ergebnis offen.
* **Die Grenze von 50 000 Euro (`grenze_50000_in_180`):** „übersteigt“ ist streng; genau 50 000 Euro genügen nicht, ein Cent mehr genügt.
* **Irrtum über Rechtsvorschriften (§ 183a, `schuld_fall`, `cover183a`):** Wer sich nicht bekannt gemacht hat, obwohl er dazu verpflichtet war, oder dem der Irrtum vorzuwerfen ist, bleibt vorsätzlich (beziehungsweise fahrlässig) strafbar; ein entschuldbarer Irrtum nimmt den Vorsatz. Alle vierzehn Normen dieses Moduls liegen in einer der Listen des § 183a.
* **Tätige Reue (§ 183b, `reue_faelle`):** Sie gilt für §§ 180, 181 und 181b bis 183, nicht für § 181a; ohne tatsächliche Beseitigung, bei behördlichem Auftrag (OGH RS0132045), nach Kenntnis der Behörde oder nach schon eingetretener Schädigung greift sie nicht.
* **Fahrlässig nie strenger (`fahrlaessig_nie_strenger`):** Jede fahrlässige Norm hat in jeder Stufe eine niedrigere Obergrenze als ihr vorsätzliches Gegenstück.
* **Annahmen:** Alle Merkmale sind Wertungen (Voreinstellung `offen`); die Schuld (Vorsatz, Fahrlässigkeit, grobe Fahrlässigkeit nach § 6 Abs 3) ist als Wertung `Schuld.uebrige` ein Parameter. Die Verweise auf § 167 Abs 4 (Abs 2 des § 183b „dem Sinne nach“) bildet das Modell als Beseitigung durch Dritte mit ernstlichem Bemühen des Täters nach; wie weit „dem Sinne nach“ geht, steht im Gesetz nicht.
  Abs 1 Z 4 des § 180 nennt „Beseitigungsaufwand oder sonst ein Schaden“ (Betrag in Cent, `Umweltgefahr.betragCent`).

## Nicht modelliert

* @nicht-modelliert p181f/abs2: Begriffsbestimmung der geschützten wildlebenden Tier- und Pflanzenarten durch Verweis auf die Anhänge der Richtlinien 92/43/EWG und 2009/147/EG; die Arten sind Wertung `Tierart.geschuetzteArt`.
* @nicht-modelliert p181h/abs2: Begriffsbestimmung des Lebensraums innerhalb eines geschützten Gebiets durch Verweis auf die Richtlinien; der Lebensraum ist Wertung `Lebensraum.imGeschuetztenGebiet`.
* Konkurrenzen, Versuch, Strafzumessung, Verjährung, die verwaltungsrechtlichen Vorschriften und Aufträge, gegen die gehandelt wird (Wertung `entgegen`), „Abfälle“, „gefährliche Tätigkeit“, „Anlage“ und „nicht unerhebliche Menge“ im Einzelnen, Verordnung 1013/2006/EG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Umwelt

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.GefahrRahmen (Rahmen Ergebnis aus)
open AustrianLawLean.StGB.AllgemeinerTeil (deliktsart Deliktsart)
open AustrianLawLean.StGB.Gemeingefaehrdung

/-! ## Schuld und § 183a: Irrtum über Rechtsvorschriften und behördliche Aufträge -/

/-- Die Schuldseite einer Umweltnorm samt § 183a: der übrige Vorsatz beziehungsweise die (grobe) Fahrlässigkeit und der Irrtum über Rechtsvorschrift oder Auftrag. -/
structure Schuld where
  /-- Der Täter handelt im Übrigen vorsätzlich (bei den vorsätzlichen Normen), fahrlässig (bei den fahrlässigen) oder grob fahrlässig (§ 6 Abs 3; bei den grob fahrlässigen); Wertung. -/
  uebrige : Wertung := .offen
  /-- Der Täter hat sich über die Rechtsvorschrift oder den behördlichen Auftrag geirrt oder sie nicht gekannt (Wertung). -/
  irrtum : Wertung := .offen
  /-- Der Täter hat sich mit der Vorschrift oder dem Auftrag nicht bekannt gemacht, obwohl er seinem Beruf, seiner Beschäftigung oder sonst den Umständen nach dazu verpflichtet gewesen wäre (Wertung). -/
  nichtBekanntGemacht : Wertung := .offen
  /-- Der Irrtum ist dem Täter sonst vorzuwerfen (Wertung). -/
  irrtumSonstVorzuwerfen : Wertung := .offen

/-- **§ 183a StGB:** Die Schuld ist wirksam, wenn der übrige Vorsatz (die Fahrlässigkeit) vorliegt und entweder kein Irrtum besteht oder er vorzuwerfen ist (nicht bekannt gemacht
    oder sonst vorzuwerfen). Ein entschuldbarer Irrtum nimmt die Schuld.
    @key p183a/abs1
    @key p183a/abs2 -/
def Schuld.wirksam (s : Schuld) : Wertung :=
  und s.uebrige (oder (nicht s.irrtum) (oder s.nichtBekanntGemacht s.irrtumSonstVorzuwerfen))

/-- Die Normen dieses Moduls, für die § 183a (Abs 1 oder Abs 2) und § 183b gelten oder nicht gelten. -/
inductive Norm where
  | n180 | n181 | n181a | n181b | n181c12 | n181c3 | n181d | n181e | n181f | n181g | n181h | n181i | n182 | n183
  deriving DecidableEq, Repr

/-- Die Schuldform, mit der § 183a die jeweilige Norm erweitert: Abs 1 (vorsätzlich), Abs 2 (fahrlässig) oder Abs 2 (grob fahrlässig); `none`, wenn § 183a die Norm nicht nennt. -/
inductive Schuldform where
  | vorsaetzlich
  | fahrlaessig
  | grobFahrlaessig
  deriving DecidableEq, Repr

/-- Die Zuordnung nach § 183a Abs 1 (§§ 180, 181a, 181b, 181d, 181f, 181h, 182 vorsätzlich) und Abs 2 (§§ 181, 181c Abs 1 und 2, 183 fahrlässig; §§ 181c Abs 3, 181e, 181g, 181i grob fahrlässig). -/
def Norm.form183a : Norm → Option Schuldform
  | .n180 | .n181a | .n181b | .n181d | .n181f | .n181h | .n182 => some .vorsaetzlich
  | .n181 | .n181c12 | .n183 => some .fahrlaessig
  | .n181c3 | .n181e | .n181g | .n181i => some .grobFahrlaessig

/-- Die Zuordnung nach § 183b Abs 1: tätige Reue für §§ 180, 181 und 181b bis 183 (nicht für § 181a). -/
def Norm.reue183b : Norm → Bool
  | .n181a => false
  | _ => true

/-! ## Gemeinsame Prüfung: Grund, Erfolg, Folgen -/

/-- Wortlautfrage zu „Hat die Tat eine der im § 169 Abs. 3 genannten Folgen“: Ist die Tat des Abs 1 (Gefahr) oder nur die des Abs 2 Satz 1 (Erfolg) gemeint? -/
inductive FolgenBezug where
  /-- Die Tat nach Abs 1 oder Abs 2 Satz 1. -/
  | anTat
  /-- Nur die Tat nach Abs 2 Satz 1 (mit Erfolg). -/
  | anErfolg
  deriving DecidableEq, Repr

/-- Die Rahmen einer Norm: Grundrahmen (Abs 1), Rahmen bei Erfolg (Abs 2 Satz 1) und bei den Folgen (Abs 2 Satz 2). -/
structure Umweltrahmen where
  grund : Rahmen
  erfolg : Rahmen
  erste : Rahmen
  zweite : Rahmen
  deriving DecidableEq, Repr

/-- Prüfung: Die Tat ist die Tat des Abs 1 (`grundTat`: Handlung und Gefahr), die des Abs 2 (`erfolgTat`: Handlung und Erfolg) oder (§ 181b, § 181c) die Verbringung (`zusatz`, eigener Rahmen
    `zusatzRahmen`); mit der Schuld (§ 183a). Die strengste erfüllte Stufe gilt, eine offene strengere lässt das Ergebnis offen. -/
def Umweltrahmen.pruefe (u : Umweltrahmen) (l : FolgenBezug) (grundTat erfolgTat schuld : Wertung) (f : Folgen)
    (zusatz : Wertung) (zusatzRahmen : Rahmen) : Ergebnis :=
  let bezug := match l with
    | .anTat => oder grundTat erfolgTat
    | .anErfolg => erfolgTat
  beurteileWahl (und (oder (oder grundTat erfolgTat) zusatz) schuld)
    (waehleStufe zusatzRahmen
      [(und bezug f.todGroesserZahl, u.zweite), (und bezug f.erste, u.erste), (erfolgTat, u.erfolg), (grundTat, u.grund)])

/-- Die Rahmen des § 180: bis zu drei Jahren; bei Erfolg sechs Monate bis fünf Jahre; Folgen nach § 169 Abs 3. -/
def rahmen180 : Umweltrahmen := ⟨Rahmen.bis' 36, Rahmen.vonBis 6 60, vorsatzFolgen.erste, vorsatzFolgen.zweite⟩
/-- Die Rahmen des § 181: bis zu einem Jahr oder 720 Tagessätze; bei Erfolg bis zu zwei Jahren; Folgen nach § 170 Abs 2. -/
def rahmen181 : Umweltrahmen := ⟨Rahmen.bisOderGeld 12 720, Rahmen.bis' 24, fahrlaessigFolgen.erste, fahrlaessigFolgen.zweite⟩
/-- Die Rahmen des § 181b: bis zu zwei Jahren; bei Erfolg bis zu drei Jahren; Folgen nach § 169 Abs 3. -/
def rahmen181b : Umweltrahmen := ⟨Rahmen.bis' 24, Rahmen.bis' 36, vorsatzFolgen.erste, vorsatzFolgen.zweite⟩
/-- Die Rahmen des § 181c: bis zu sechs Monaten oder 360 Tagessätzen; bei Erfolg bis zu einem Jahr oder 720 Tagessätzen; Folgen nach § 170 Abs 2. -/
def rahmen181c : Umweltrahmen := ⟨Rahmen.bisOderGeld 6 360, Rahmen.bisOderGeld 12 720, fahrlaessigFolgen.erste, fahrlaessigFolgen.zweite⟩
/-- Die Rahmen des § 181d: wie § 181b. -/
def rahmen181d : Umweltrahmen := rahmen181b
/-- Die Rahmen des § 181e: wie § 181c. -/
def rahmen181e : Umweltrahmen := rahmen181c

/-! ## §§ 180 und 181: Beeinträchtigung der Umwelt -/

/-- Sachverhalt zu §§ 180 und 181. -/
structure Beeintraechtigung where
  /-- Entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag (Wertung). -/
  entgegen : Wertung := .offen
  /-- Ein Gewässer, der Boden oder die Luft wird verunreinigt oder sonst beeinträchtigt (Wertung). -/
  beeintraechtigt : Wertung := .offen
  /-- Abs 1: die Gefahr, die entstehen kann (Z 1 bis Z 4; bei Z 4 auch sonst ein Schaden an einer fremden Sache, einem unter Denkmalschutz stehenden Gegenstand oder einem Naturdenkmal). -/
  gefahr : Umweltgefahr
  /-- Abs 2 Satz 1: der eingetretene Erfolg. -/
  erfolg : Umwelterfolg
  /-- Abs 2 Satz 2: die Folgen. -/
  folgen : Folgen

/-- Die Tat des Abs 1: Handlung und mögliche Gefahr. -/
def Beeintraechtigung.grundTat (b : Beeintraechtigung) : Wertung := und b.entgegen (und b.beeintraechtigt b.gefahr.moeglich)

/-- Die Tat des Abs 2 Satz 1: Handlung und Erfolg (mit Betrag). -/
def Beeintraechtigung.erfolgTat (b : Beeintraechtigung) : Wertung := und b.entgegen (und b.beeintraechtigt b.erfolg.mitBetrag)

/-- **§ 180 StGB:** vorsätzlich.
    @key p180/abs1
    @key p180/abs2 -/
def beurteile180 (l : FolgenBezug) (b : Beeintraechtigung) (s : Schuld) : Ergebnis :=
  rahmen180.pruefe l b.grundTat b.erfolgTat s.wirksam b.folgen .nein rahmen180.grund

/-- **§ 181 StGB:** fahrlässig.
    @key p181/abs1
    @key p181/abs2 -/
def beurteile181 (l : FolgenBezug) (b : Beeintraechtigung) (s : Schuld) : Ergebnis :=
  rahmen181.pruefe l b.grundTat b.erfolgTat s.wirksam b.folgen .nein rahmen181.grund

/-! ## § 181a: Schwere Beeinträchtigung durch Lärm -/

/-- Sachverhalt zu § 181a. -/
structure Laerm where
  /-- Lärm entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag in einem solchen Ausmaß oder unter solchen Umständen (Wertung). -/
  entgegenUndAusmass : Wertung := .offen
  /-- Die Tat zieht eine nachhaltige und schwere Beeinträchtigung des körperlichen Befindens vieler Menschen nach sich (Wertung). -/
  beeintraechtigungVieler : Wertung := .offen

/-- Strafdrohung des § 181a: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen181a : Rahmen := Rahmen.bisOderGeld 6 360

/-- **§ 181a StGB:** vorsätzlich.
    @key p181a/t1 -/
def beurteile181a (l : Laerm) (s : Schuld) : Ergebnis := aus (und l.entgegenUndAusmass (und l.beeintraechtigungVieler s.wirksam)) rahmen181a

/-! ## §§ 181b und 181c: Abfälle -/

/-- Sachverhalt zu §§ 181b und 181c. -/
structure Abfaelle where
  /-- Entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag (Wertung). -/
  entgegen : Wertung := .offen
  /-- Abfälle werden gesammelt, befördert, verwertet, beseitigt, diese Tätigkeiten betrieblich überwacht oder kontrolliert (Wertung). -/
  behandelt : Wertung := .offen
  /-- Abs 1: die Gefahr, die entstehen kann (Z 1 bis Z 4). -/
  gefahr : Umweltgefahr
  /-- Abs 2: der eingetretene Erfolg (Tier- oder Pflanzenbestand, Verschlechterung, Beseitigungsaufwand über 50 000 Euro). -/
  erfolg : Umwelterfolg
  /-- Abs 3: Abfälle werden entgegen Art 2 Nummer 35 der Verordnung 1013/2006/EG in nicht unerheblicher Menge verbracht (Wertung). -/
  verbringungNichtUnerheblich : Wertung := .offen
  /-- Folgen (Abs 2 Satz 2). -/
  folgen : Folgen

/-- Die Tat des Abs 1. -/
def Abfaelle.grundTat (a : Abfaelle) : Wertung := und a.entgegen (und a.behandelt a.gefahr.moeglich)

/-- Die Tat des Abs 2 Satz 1. -/
def Abfaelle.erfolgTat (a : Abfaelle) : Wertung := und a.entgegen (und a.behandelt a.erfolg.mitBetrag)

/-- Die Verbringung (Abs 3), „außer dem Fall des Abs 2“: Nur, wenn nicht schon die Tat des Abs 2 vorliegt. -/
def Abfaelle.verbringung (a : Abfaelle) : Wertung := und a.verbringungNichtUnerheblich (nicht a.erfolgTat)

/-- Strafdrohung des § 181b Abs 3: bis zu einem Jahr oder 720 Tagessätzen. -/
def rahmen181bAbs3 : Rahmen := Rahmen.bisOderGeld 12 720
/-- Strafdrohung des § 181c Abs 3: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen181cAbs3 : Rahmen := Rahmen.bisOderGeld 6 360

/-- **§ 181b StGB:** vorsätzlich; Abs 1 Gefahr, Abs 2 Erfolg und Folgen, Abs 3 Verbringung außer dem Fall des Abs 2.
    @key p181b/abs1
    @key p181b/abs2
    @key p181b/abs3 -/
def beurteile181b (l : FolgenBezug) (a : Abfaelle) (s : Schuld) : Ergebnis :=
  rahmen181b.pruefe l a.grundTat a.erfolgTat s.wirksam a.folgen a.verbringung rahmen181bAbs3

/-- **§ 181c StGB:** fahrlässig die Handlungen des § 181b (Abs 1 und 2, mit Erfolg und Folgen); Abs 3 grob fahrlässig die Verbringung außer den Fällen der Abs 1 und 2.
    @key p181c/abs1
    @key p181c/abs2
    @key p181c/abs3 -/
def beurteile181c (l : FolgenBezug) (a : Abfaelle) (fahrlaessig grob : Schuld) : Ergebnis :=
  let hauptfall := rahmen181c.pruefe l a.grundTat a.erfolgTat fahrlaessig.wirksam a.folgen .nein rahmen181c.grund
  match hauptfall with
  | .nichtErfuellt =>
    -- Abs 3: außer den Fällen der Abs 1 und 2 (auch wenn dort nicht erfüllt, weil ohne Fahrlässigkeit), nur grob fahrlässig
    beurteileWahl (und a.verbringungNichtUnerheblich (und (nicht (oder a.grundTat a.erfolgTat)) grob.wirksam)) (some rahmen181cAbs3)
  | e => e

/-! ## §§ 181d und 181e: Anlagen -/

/-- Sachverhalt zu §§ 181d und 181e. -/
structure Anlage where
  /-- Entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag (Wertung). -/
  entgegen : Wertung := .offen
  /-- Eine Anlage, in der eine gefährliche Tätigkeit durchgeführt wird, wird betrieben (Wertung). -/
  betrieben : Wertung := .offen
  /-- Abs 1: die Gefahr, die entstehen kann (Z 1 bis Z 4). -/
  gefahr : Umweltgefahr
  /-- Abs 2: der eingetretene Erfolg. -/
  erfolg : Umwelterfolg
  /-- Folgen (Abs 2 Satz 2). -/
  folgen : Folgen

/-- Die Tat des Abs 1. -/
def Anlage.grundTat (a : Anlage) : Wertung := und a.entgegen (und a.betrieben a.gefahr.moeglich)

/-- Die Tat des Abs 2 Satz 1. -/
def Anlage.erfolgTat (a : Anlage) : Wertung := und a.entgegen (und a.betrieben a.erfolg.mitBetrag)

/-- **§ 181d StGB:** vorsätzlich.
    @key p181d/abs1
    @key p181d/abs2 -/
def beurteile181d (l : FolgenBezug) (a : Anlage) (s : Schuld) : Ergebnis :=
  rahmen181d.pruefe l a.grundTat a.erfolgTat s.wirksam a.folgen .nein rahmen181d.grund

/-- **§ 181e StGB:** grob fahrlässig (§ 6 Abs 3).
    @key p181e/abs1
    @key p181e/abs2 -/
def beurteile181e (l : FolgenBezug) (a : Anlage) (s : Schuld) : Ergebnis :=
  rahmen181e.pruefe l a.grundTat a.erfolgTat s.wirksam a.folgen .nein rahmen181e.grund

/-! ## §§ 181f bis 181i: Tier- und Pflanzenbestand, Lebensräume -/

/-- Sachverhalt zu §§ 181f und 181g. -/
structure Tierart where
  /-- Es handelt sich um Exemplare einer geschützten wildlebenden Tier- oder Pflanzenart (Abs 2; Wertung). -/
  geschuetzteArt : Wertung := .offen
  /-- Töten, Besitzen, Zerstören der Entwicklungsformen, Entnehmen aus der Natur (bei Pflanzen: Zerstören, Besitzen, Entnehmen; Wertung). -/
  handlung : Wertung := .offen
  /-- Entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag (Wertung). -/
  entgegen : Wertung := .offen
  /-- Die Handlung betrifft eine nur unerhebliche Menge der Exemplare **und** hat auf den Erhaltungszustand der Art nur unerhebliche Auswirkungen (Ausnahme; Wertung). -/
  unerheblich : Wertung := .offen

/-- Strafdrohung des § 181f: bis zu zwei Jahren. -/
def rahmen181f : Rahmen := Rahmen.bis' 24
/-- Strafdrohung des § 181g: bis zu einem Jahr oder 720 Tagessätzen. -/
def rahmen181g : Rahmen := Rahmen.bisOderGeld 12 720

/-- Die Tat der §§ 181f, 181g: Handlung entgegen der Vorschrift an geschützter Art, es sei denn, sie ist unerheblich. -/
def Tierart.tat (t : Tierart) : Wertung := und t.geschuetzteArt (und t.handlung (und t.entgegen (nicht t.unerheblich)))

/-- **§ 181f StGB:** vorsätzlich.
    @key p181f/abs1 -/
def beurteile181f (t : Tierart) (s : Schuld) : Ergebnis := aus (und t.tat s.wirksam) rahmen181f

/-- **§ 181g StGB:** grob fahrlässig (§ 6 Abs 3).
    @key p181g/t1 -/
def beurteile181g (t : Tierart) (s : Schuld) : Ergebnis := aus (und t.tat s.wirksam) rahmen181g

/-- Sachverhalt zu §§ 181h und 181i. -/
structure Lebensraum where
  /-- Es ist ein Lebensraum innerhalb eines geschützten Gebiets im Sinn des Abs 2 (Wertung). -/
  imGeschuetztenGebiet : Wertung := .offen
  /-- Er wird erheblich geschädigt (Wertung). -/
  erheblichGeschaedigt : Wertung := .offen
  /-- Entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag (Wertung). -/
  entgegen : Wertung := .offen

/-- Strafdrohung des § 181h: bis zu zwei Jahren. -/
def rahmen181h : Rahmen := Rahmen.bis' 24
/-- Strafdrohung des § 181i: bis zu einem Jahr oder 720 Tagessätzen. -/
def rahmen181i : Rahmen := Rahmen.bisOderGeld 12 720

/-- Die Tat der §§ 181h, 181i. -/
def Lebensraum.tat (l : Lebensraum) : Wertung := und l.imGeschuetztenGebiet (und l.erheblichGeschaedigt l.entgegen)

/-- **§ 181h StGB:** vorsätzlich.
    @key p181h/abs1 -/
def beurteile181h (l : Lebensraum) (s : Schuld) : Ergebnis := aus (und l.tat s.wirksam) rahmen181h

/-- **§ 181i StGB:** grob fahrlässig (§ 6 Abs 3).
    @key p181i/t1 -/
def beurteile181i (l : Lebensraum) (s : Schuld) : Ergebnis := aus (und l.tat s.wirksam) rahmen181i

/-! ## §§ 182 und 183: Andere Gefährdungen des Tier- oder Pflanzenbestandes -/

/-- Sachverhalt zu §§ 182 und 183. -/
structure Artengefahr where
  /-- Abs 1 Z 1: Die Handlung ist geeignet, die Gefahr der Verbreitung einer Seuche unter Tieren herbeizuführen (abstraktes Gefährdungsdelikt, OGH RS0094962; Wertung). -/
  verbreitungsgefahr : Wertung := .offen
  /-- Abs 1 Z 2: Die Handlung ist geeignet, die Gefahr der Verbreitung eines für den Tier- oder Pflanzenbestand gefährlichen Krankheitserregers oder Schädlings herbeizuführen (Wertung). -/
  erregerGefahr : Wertung := .offen
  /-- Abs 2: Entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag auf andere als die im § 180 bezeichnete Weise eine Gefahr für den Tier- oder Pflanzenbestand in erheblichem Ausmaß (Wertung). -/
  andereGefahr : Wertung := .offen

/-- Strafdrohung des § 182: bis zu zwei Jahren. -/
def rahmen182 : Rahmen := Rahmen.bis' 24
/-- Strafdrohung des § 183: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen183 : Rahmen := Rahmen.bisOderGeld 6 360

/-- Die Tat des § 182: eine der Alternativen. -/
def Artengefahr.tat (a : Artengefahr) : Wertung := oder (oder a.verbreitungsgefahr a.erregerGefahr) a.andereGefahr

/-- **§ 182 StGB:** vorsätzlich.
    @key p182/abs1
    @key p182/abs2 -/
def beurteile182 (a : Artengefahr) (s : Schuld) : Ergebnis := aus (und a.tat s.wirksam) rahmen182

/-- **§ 183 StGB:** fahrlässig.
    @key p183/t1 -/
def beurteile183 (a : Artengefahr) (s : Schuld) : Ergebnis := aus (und a.tat s.wirksam) rahmen183

/-! ## § 183b: Tätige Reue -/

/-- Sachverhalt zu § 183b. -/
structure Reue where
  /-- Der Täter handelt freiwillig (Wertung). -/
  freiwillig : Wertung := .offen
  /-- Die Maßnahmen wurden verwaltungsbehördlich aufgetragen (OGH RS0132045: dann fehlt die Freiwilligkeit; Wertung). -/
  behoerdlichAufgetragen : Wertung := .offen
  /-- Die Behörde (§ 151 Abs 3) hat noch nicht vom Verschulden erfahren (Wertung). -/
  behoerdeNochNichtInformiert : Wertung := .offen
  /-- Die herbeigeführten Gefahren, Verunreinigungen und sonstigen Beeinträchtigungen sind beseitigt (OGH RS0132045: Fortsetzen und Abwarten natürlicher Prozesse genügt nicht; Wertung). -/
  beseitigt : Wertung := .offen
  /-- Es ist schon zu einer Schädigung eines Menschen oder des Tier- oder Pflanzenbestandes gekommen (Wertung). -/
  schonGeschaedigt : Wertung := .offen
  /-- Abs 2 (§ 167 Abs 4 dem Sinne nach): Der Täter hat sich ernstlich bemüht und ein Dritter oder Mitwirkender hat unter den Voraussetzungen beseitigt (Wertung). -/
  beseitigtDurchDritte : Wertung := .offen

/-- **§ 183b Abs 1 StGB:** freiwillig, bevor die Behörde vom Verschulden erfahren hat, beseitigt, sofern es nicht schon zu einer Schädigung gekommen ist; die Freiwilligkeit fehlt bei behördlichem Auftrag (OGH RS0132045).
    @key p183b/abs1 -/
def Reue.abs1 (r : Reue) : Wertung :=
  und (und r.freiwillig (nicht r.behoerdlichAufgetragen)) (und r.behoerdeNochNichtInformiert (und r.beseitigt (nicht r.schonGeschaedigt)))

/-- **§ 183b Abs 2 StGB:** § 167 Abs 4 ist dem Sinne nach anzuwenden: Beseitigung durch einen Dritten oder Mitwirkenden bei ernstlichem Bemühen des Täters (Annahme: unter denselben Voraussetzungen wie Abs 1).
    @key p183b/abs2 -/
def Reue.abs2 (r : Reue) (ernstlichBemueht : Wertung) : Wertung :=
  und ernstlichBemueht (und r.beseitigtDurchDritte (und r.behoerdeNochNichtInformiert (nicht r.schonGeschaedigt)))

/-- Der Strafaufhebungsgrund: Abs 1 oder Abs 2. -/
def Reue.aufhebung (r : Reue) (ernstlichBemueht : Wertung) : Wertung := oder r.abs1 (r.abs2 ernstlichBemueht)

/-- Der Ausgang einer Norm mit tätiger Reue: Ist der Tatbestand erfüllt und gilt § 183b für die Norm, entscheidet die Reue (`ja`: nicht zu bestrafen; `nein`: strafbar; `offen`: offen); sonst bleibt der Ausgang. -/
def mitReue (n : Norm) (e : Ergebnis) (aufhebung : Wertung) : Ergebnis :=
  if n.reue183b then
    match e with
    | .strafbar r =>
      match aufhebung with
      | .ja => .strafaufgehoben r
      | .nein => .strafbar r
      | .offen => .offen
    | x => x
  else e

/-! ## Sätze -/

/-- Beispiel: Beeinträchtigung entgegen der Vorschrift, nur ein Erfolg-Betrag; alle Gefahr-Alternativen verneint (ausdrücklich gesetzt). -/
def beispielBeeintraechtigung : Beeintraechtigung :=
  { entgegen := .ja, beeintraechtigt := .ja,
    gefahr := { leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 0 },
    erfolg := { gefahr171 := .nein, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .nein, betragCent := some 0 },
    folgen := keineFolgen }

/-- Beispiel: vorwerfbare, vorsätzliche Schuld ohne Irrtum. -/
def schuldVorsatz : Schuld := ⟨.ja, .nein, .nein, .nein⟩

/-- **Satz (Strafdrohungen, beide Grenzen):** Die Rahmen der Normen dieses Moduls. -/
theorem rahmen_grenzen :
    rahmen180 = ⟨⟨0, .monate 36, none⟩, ⟨6, .monate 60, none⟩, ⟨60, .monate 180, none⟩, ⟨120, .monate 240, none⟩⟩ ∧
    rahmen181 = ⟨⟨0, .monate 12, some 720⟩, ⟨0, .monate 24, none⟩, ⟨0, .monate 36, none⟩, ⟨6, .monate 60, none⟩⟩ ∧
    rahmen181b = ⟨⟨0, .monate 24, none⟩, ⟨0, .monate 36, none⟩, ⟨60, .monate 180, none⟩, ⟨120, .monate 240, none⟩⟩ ∧
    rahmen181c = ⟨⟨0, .monate 6, some 360⟩, ⟨0, .monate 12, some 720⟩, ⟨0, .monate 36, none⟩, ⟨6, .monate 60, none⟩⟩ ∧
    rahmen181a = ⟨0, .monate 6, some 360⟩ ∧ rahmen181bAbs3 = ⟨0, .monate 12, some 720⟩ ∧ rahmen181cAbs3 = ⟨0, .monate 6, some 360⟩ ∧
    rahmen181f = ⟨0, .monate 24, none⟩ ∧ rahmen181g = ⟨0, .monate 12, some 720⟩ ∧ rahmen181h = ⟨0, .monate 24, none⟩ ∧
    rahmen181i = ⟨0, .monate 12, some 720⟩ ∧ rahmen182 = ⟨0, .monate 24, none⟩ ∧ rahmen183 = ⟨0, .monate 6, some 360⟩ := by decide

/-- **Satz (fahrlässig nie strenger):** In jeder Stufe liegt die Obergrenze der fahrlässigen Norm unter der des vorsätzlichen Gegenstücks (und bei den grob fahrlässigen Normen ebenso). -/
theorem fahrlaessig_nie_strenger :
    rahmen181.grund.bis.zahl < rahmen180.grund.bis.zahl ∧ rahmen181.erfolg.bis.zahl < rahmen180.erfolg.bis.zahl ∧
    rahmen181.erste.bis.zahl < rahmen180.erste.bis.zahl ∧ rahmen181.zweite.bis.zahl < rahmen180.zweite.bis.zahl ∧
    rahmen181c.grund.bis.zahl < rahmen181b.grund.bis.zahl ∧ rahmen181c.erfolg.bis.zahl < rahmen181b.erfolg.bis.zahl ∧
    rahmen181cAbs3.bis.zahl < rahmen181bAbs3.bis.zahl ∧ rahmen181g.bis.zahl < rahmen181f.bis.zahl ∧
    rahmen181i.bis.zahl < rahmen181h.bis.zahl ∧ rahmen183.bis.zahl < rahmen182.bis.zahl := by decide

/-- **Satz (Verbrechen und Vergehen, § 17):** § 180 Abs 1 ist ein Vergehen (drei Jahre, genau auf der Grenze), bei Erfolg ein Verbrechen (fünf Jahre); § 181b Abs 2 (drei Jahre) bleibt ein Vergehen. -/
theorem verbrechen_oder_vergehen :
    deliktsart true rahmen180.grund.strafdrohung = .vergehen ∧ deliktsart true rahmen180.erfolg.strafdrohung = .verbrechen ∧
    deliktsart true rahmen181b.erfolg.strafdrohung = .vergehen ∧ deliktsart true rahmen181b.erste.strafdrohung = .verbrechen ∧
    deliktsart false rahmen181.zweite.strafdrohung = .vergehen := by decide

/-- **Satz (Stufen des § 180):** Gefahr allein ergibt bis zu drei Jahren, der Erfolg sechs Monate bis fünf Jahre, die Folgen fünf bis fünfzehn und zehn bis zwanzig Jahre. Fehlt die Handlung, die Vorschriftswidrigkeit oder die
    Schuld, ist die Tat nicht erfüllt; eine offene strengere Stufe lässt das Ergebnis offen. -/
theorem stufen180 :
    let b := beispielBeeintraechtigung
    let s := schuldVorsatz
    let g : Umweltgefahr := { b.gefahr with tierPflanzenbestand := .ja }
    let e : Umwelterfolg := { b.erfolg with verschlechterungBewirkt := .ja }
    beurteile180 .anTat { b with gefahr := g } s = .strafbar (Rahmen.bis' 36) ∧
    beurteile180 .anTat { b with erfolg := e } s = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile180 .anTat { b with gefahr := g, erfolg := e } s = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile180 .anTat { b with gefahr := g, folgen := { keineFolgen with todEinesMenschen := .ja } } s = .strafbar (Rahmen.vonBis 60 180) ∧
    beurteile180 .anTat { b with gefahr := g, folgen := { keineFolgen with todGroesserZahl := .ja } } s = .strafbar (Rahmen.vonBis 120 240) ∧
    beurteile180 .anTat { b with gefahr := g, entgegen := .nein } s = .nichtErfuellt ∧
    beurteile180 .anTat { b with gefahr := g, beeintraechtigt := .nein } s = .nichtErfuellt ∧
    beurteile180 .anTat { b with gefahr := g } { s with uebrige := .nein } = .nichtErfuellt ∧
    beurteile180 .anTat b s = .nichtErfuellt ∧
    beurteile180 .anTat { b with gefahr := g, erfolg := { e with verschlechterungBewirkt := .offen } } s = .offen ∧
    beurteile180 .anTat { b with gefahr := g, folgen := { keineFolgen with todEinesMenschen := .offen } } s = .offen := by decide

/-- **Satz (Lesarten zu „die Tat“, § 180 Abs 2 Satz 2):** Tod eines Menschen als Folge einer Tat mit Gefahr, aber ohne Erfolg: nach `anTat` fünf bis fünfzehn Jahre, nach `anErfolg` nur der Grundrahmen. -/
theorem folgenBezug_lesarten :
    let b := beispielBeeintraechtigung
    let g : Umweltgefahr := { b.gefahr with tierPflanzenbestand := .ja }
    let b' : Beeintraechtigung := { b with gefahr := g, folgen := { keineFolgen with todEinesMenschen := .ja } }
    beurteile180 .anTat b' schuldVorsatz = .strafbar (Rahmen.vonBis 60 180) ∧
    beurteile180 .anErfolg b' schuldVorsatz = .strafbar (Rahmen.bis' 36) ∧
    beurteile180 .anErfolg { b' with erfolg := { b.erfolg with verschlechterungBewirkt := .ja } } schuldVorsatz = .strafbar (Rahmen.vonBis 60 180) := by decide

/-- **Satz (Grenze 50 000 Euro in § 180 Abs 1 Z 4 und Abs 2):** Genau 50 000 Euro Beseitigungsaufwand oder Schaden genügen nicht, ein Cent mehr genügt; ein unbekannter Betrag lässt den Ausgang offen. -/
theorem grenze_50000_in_180 :
    let b := beispielBeeintraechtigung
    beurteile180 .anTat { b with gefahr := { b.gefahr with betragCent := some 5000000 } } schuldVorsatz = .nichtErfuellt ∧
    beurteile180 .anTat { b with gefahr := { b.gefahr with betragCent := some 5000001 } } schuldVorsatz = .strafbar (Rahmen.bis' 36) ∧
    beurteile180 .anTat { b with gefahr := { b.gefahr with betragCent := none } } schuldVorsatz = .offen ∧
    beurteile180 .anTat { b with erfolg := { b.erfolg with betragCent := some 5000001 } } schuldVorsatz = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile180 .anTat { b with erfolg := { b.erfolg with betragCent := some 5000000 } } schuldVorsatz = .nichtErfuellt := by decide

/-- **Satz (fahrlässig, § 181):** Gefahr bis zu einem Jahr oder 720 Tagessätze, Erfolg bis zu zwei Jahren, Folgen bis zu drei Jahren beziehungsweise sechs Monate bis fünf Jahre. Ohne Vorsatz ist § 180 nicht erfüllt, aber § 181 kann es sein. -/
theorem stufen181 :
    let b := beispielBeeintraechtigung
    let g : Umweltgefahr := { b.gefahr with verschlechterung := .ja }
    let s : Schuld := schuldVorsatz
    beurteile181 .anTat { b with gefahr := g } s = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile181 .anTat { b with erfolg := { b.erfolg with tierPflanzenGeschaedigt := .ja } } s = .strafbar (Rahmen.bis' 24) ∧
    beurteile181 .anTat { b with gefahr := g, folgen := { keineFolgen with vieleInNot := .ja } } s = .strafbar (Rahmen.bis' 36) ∧
    beurteile181 .anTat { b with gefahr := g, folgen := { keineFolgen with todGroesserZahl := .ja } } s = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile180 .anTat { b with gefahr := g } { s with uebrige := .nein } = .nichtErfuellt ∧
    beurteile181 .anTat { b with gefahr := g } s = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile181 .anTat b s = .nichtErfuellt ∧
    beurteile181 .anTat { b with gefahr := g } { s with uebrige := .nein } = .nichtErfuellt := by decide

/-- **Satz (§ 183a, Schuld):** Ohne Irrtum zählt die Schuld; ein Irrtum über die Vorschrift nimmt sie, wenn er nicht vorzuwerfen ist; ist er vorzuwerfen (nicht bekannt gemacht oder sonst), bleibt sie; offener
    Irrtum bei feststehendem Vorwurf hindert die Schuld nicht. -/
theorem schuld_fall :
    ({ uebrige := .ja, irrtum := .nein, nichtBekanntGemacht := .nein, irrtumSonstVorzuwerfen := .nein } : Schuld).wirksam = .ja ∧
    ({ uebrige := .ja, irrtum := .ja, nichtBekanntGemacht := .nein, irrtumSonstVorzuwerfen := .nein } : Schuld).wirksam = .nein ∧
    ({ uebrige := .ja, irrtum := .ja, nichtBekanntGemacht := .ja, irrtumSonstVorzuwerfen := .nein } : Schuld).wirksam = .ja ∧
    ({ uebrige := .ja, irrtum := .ja, nichtBekanntGemacht := .nein, irrtumSonstVorzuwerfen := .ja } : Schuld).wirksam = .ja ∧
    ({ uebrige := .ja, irrtum := .offen, nichtBekanntGemacht := .ja, irrtumSonstVorzuwerfen := .nein } : Schuld).wirksam = .ja ∧
    ({ uebrige := .ja, irrtum := .offen, nichtBekanntGemacht := .nein, irrtumSonstVorzuwerfen := .nein } : Schuld).wirksam = .offen ∧
    ({ uebrige := .nein, irrtum := .ja, nichtBekanntGemacht := .ja, irrtumSonstVorzuwerfen := .ja } : Schuld).wirksam = .nein ∧
    ({ uebrige := .offen, irrtum := .nein, nichtBekanntGemacht := .nein, irrtumSonstVorzuwerfen := .nein } : Schuld).wirksam = .offen := by decide

/-- **Satz (§ 183a deckt alle Normen des Moduls):** Jede der vierzehn Normen ist in einer der Listen des § 183a genannt (die vorsätzlichen in Abs 1, die fahrlässigen und grob fahrlässigen in Abs 2). -/
theorem cover183a :
    Norm.form183a .n180 = some .vorsaetzlich ∧ Norm.form183a .n181a = some .vorsaetzlich ∧ Norm.form183a .n181b = some .vorsaetzlich ∧
    Norm.form183a .n181d = some .vorsaetzlich ∧ Norm.form183a .n181f = some .vorsaetzlich ∧ Norm.form183a .n181h = some .vorsaetzlich ∧
    Norm.form183a .n182 = some .vorsaetzlich ∧
    Norm.form183a .n181 = some .fahrlaessig ∧ Norm.form183a .n181c12 = some .fahrlaessig ∧ Norm.form183a .n183 = some .fahrlaessig ∧
    Norm.form183a .n181c3 = some .grobFahrlaessig ∧ Norm.form183a .n181e = some .grobFahrlaessig ∧
    Norm.form183a .n181g = some .grobFahrlaessig ∧ Norm.form183a .n181i = some .grobFahrlaessig := by decide

/-- **Satz (§ 181a, Lärm):** Alle Merkmale nötig; die Schuld auch. -/
theorem laerm_faelle :
    let l : Laerm := ⟨.ja, .ja⟩
    beurteile181a l schuldVorsatz = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    beurteile181a { l with entgegenUndAusmass := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181a { l with beeintraechtigungVieler := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181a l { schuldVorsatz with uebrige := .nein } = .nichtErfuellt ∧
    beurteile181a { l with beeintraechtigungVieler := .offen } schuldVorsatz = .offen := by decide

/-- Beispiel zu §§ 181b bis 181c: Abfälle entgegen der Vorschrift behandelt, nur die Verbringung nicht unerheblich. -/
def beispielAbfaelle : Abfaelle :=
  { entgegen := .ja, behandelt := .nein,
    gefahr := { leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 0 },
    erfolg := { gefahr171 := .nein, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .nein, betragCent := some 0 },
    verbringungNichtUnerheblich := .ja, folgen := keineFolgen }

/-- **Satz (§§ 181b und 181c):** Abs 3 gilt nur außer dem Fall des Abs 2; die fahrlässige Behandlung ergibt bis zu sechs Monaten, die grob fahrlässige Verbringung nach Abs 3 ebenso; ohne grobe Fahrlässigkeit nichts nach Abs 3. -/
theorem abfaelle_faelle :
    let a := beispielAbfaelle
    let a1 : Abfaelle := { a with behandelt := .ja, gefahr := { a.gefahr with leibLebenGesundheit := .ja }, verbringungNichtUnerheblich := .nein }
    let a2 : Abfaelle := { a with behandelt := .ja, erfolg := { a.erfolg with verschlechterungBewirkt := .ja } }
    beurteile181b .anTat a schuldVorsatz = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile181b .anTat a1 schuldVorsatz = .strafbar (Rahmen.bis' 24) ∧
    beurteile181b .anTat a2 schuldVorsatz = .strafbar (Rahmen.bis' 36) ∧
    beurteile181b .anTat { a with verbringungNichtUnerheblich := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181c .anTat a1 schuldVorsatz schuldVorsatz = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    beurteile181c .anTat a2 schuldVorsatz schuldVorsatz = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile181c .anTat a { schuldVorsatz with uebrige := .nein } schuldVorsatz = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    beurteile181c .anTat a schuldVorsatz { schuldVorsatz with uebrige := .nein } = .nichtErfuellt ∧
    beurteile181c .anTat a1 { schuldVorsatz with uebrige := .nein } { schuldVorsatz with uebrige := .nein } = .nichtErfuellt ∧
    beurteile181b .anTat { a with behandelt := .ja, verbringungNichtUnerheblich := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181b .anTat { a with gefahr := { a.gefahr with leibLebenGesundheit := .ja }, verbringungNichtUnerheblich := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181c .anTat { a1 with verbringungNichtUnerheblich := .ja } { schuldVorsatz with uebrige := .nein } schuldVorsatz = .nichtErfuellt := by decide

/-- Beispiel zu §§ 181d, 181e. -/
def beispielAnlage : Anlage :=
  { entgegen := .ja, betrieben := .ja,
    gefahr := { leibLebenGesundheit := .ja, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 0 },
    erfolg := { gefahr171 := .nein, tierPflanzenGeschaedigt := .nein, verschlechterungBewirkt := .nein, betragCent := some 0 },
    folgen := keineFolgen }

/-- **Satz (§§ 181d und 181e):** Gefahr bis zu zwei Jahren, Erfolg bis zu drei, grob fahrlässig bis zu sechs Monaten oder 360 Tagessätzen beziehungsweise bis zu einem Jahr oder 720 Tagessätzen; ohne Betrieb nicht erfüllt. -/
theorem anlage_faelle :
    let a := beispielAnlage
    let a2 : Anlage := { a with erfolg := { a.erfolg with tierPflanzenGeschaedigt := .ja } }
    beurteile181d .anTat a schuldVorsatz = .strafbar (Rahmen.bis' 24) ∧ beurteile181d .anTat a2 schuldVorsatz = .strafbar (Rahmen.bis' 36) ∧
    beurteile181e .anTat a schuldVorsatz = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    beurteile181e .anTat a2 schuldVorsatz = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile181d .anTat { a with betrieben := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181e .anTat { a with entgegen := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181d .anTat a { schuldVorsatz with uebrige := .nein } = .nichtErfuellt := by decide

/-- **Satz (§§ 181f bis 181i, 182, 183):** Alle Merkmale; die unerhebliche Menge nimmt § 181f und § 181g; Alternativen des § 182. -/
theorem tier_und_lebensraum :
    let t : Tierart := ⟨.ja, .ja, .ja, .nein⟩
    let l : Lebensraum := ⟨.ja, .ja, .ja⟩
    let a : Artengefahr := ⟨.nein, .nein, .nein⟩
    beurteile181f t schuldVorsatz = .strafbar (Rahmen.bis' 24) ∧ beurteile181g t schuldVorsatz = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile181f { t with unerheblich := .ja } schuldVorsatz = .nichtErfuellt ∧
    beurteile181f { t with unerheblich := .offen } schuldVorsatz = .offen ∧
    beurteile181f { t with geschuetzteArt := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181f { t with entgegen := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181h l schuldVorsatz = .strafbar (Rahmen.bis' 24) ∧ beurteile181i l schuldVorsatz = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile181h { l with erheblichGeschaedigt := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181h { l with imGeschuetztenGebiet := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181i { l with entgegen := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile182 { a with verbreitungsgefahr := .ja } schuldVorsatz = .strafbar (Rahmen.bis' 24) ∧
    beurteile182 { a with erregerGefahr := .ja } schuldVorsatz = .strafbar (Rahmen.bis' 24) ∧
    beurteile182 { a with andereGefahr := .ja } schuldVorsatz = .strafbar (Rahmen.bis' 24) ∧
    beurteile183 { a with andereGefahr := .ja } schuldVorsatz = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    beurteile182 a schuldVorsatz = .nichtErfuellt ∧
    beurteile182 { a with erregerGefahr := .offen } schuldVorsatz = .offen ∧
    beurteile182 { a with andereGefahr := .ja } { schuldVorsatz with uebrige := .nein } = .nichtErfuellt ∧
    beurteile181g { t with geschuetzteArt := .nein } schuldVorsatz = .nichtErfuellt ∧
    beurteile181g t { schuldVorsatz with uebrige := .nein } = .nichtErfuellt ∧
    beurteile183 a schuldVorsatz = .nichtErfuellt ∧
    beurteile183 { a with andereGefahr := .ja } { schuldVorsatz with uebrige := .nein } = .nichtErfuellt := by decide

/-- **Satz (tätige Reue, § 183b, OGH RS0132045):** Mit Freiwilligkeit, vor Kenntnis der Behörde, Beseitigung und ohne frühere Schädigung ist die Tat nicht zu bestrafen; ohne eine dieser Voraussetzungen, bei behördlichem Auftrag oder
    bei einer Norm ohne § 183b (§ 181a) bleibt sie strafbar; Offenes bleibt offen; ein nicht erfüllter Tatbestand bleibt es. -/
theorem reue_faelle :
    let r : Reue := ⟨.ja, .nein, .ja, .ja, .nein, .nein⟩
    let e : Ergebnis := .strafbar (Rahmen.bis' 36)
    r.abs1 = .ja ∧
    mitReue .n180 e r.abs1 = .strafaufgehoben (Rahmen.bis' 36) ∧
    mitReue .n180 e { r with freiwillig := .nein }.abs1 = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n180 e { r with behoerdlichAufgetragen := .ja }.abs1 = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n180 e { r with behoerdeNochNichtInformiert := .nein }.abs1 = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n180 e { r with beseitigt := .nein }.abs1 = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n180 e { r with schonGeschaedigt := .ja }.abs1 = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n180 e { r with beseitigt := .offen }.abs1 = .offen ∧
    mitReue .n181a e r.abs1 = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n180 .nichtErfuellt r.abs1 = .nichtErfuellt ∧
    mitReue .n180 .offen r.abs1 = .offen ∧
    mitReue .n183 e { r with freiwillig := .nein, beseitigtDurchDritte := .ja }.abs1 = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n183 e (Reue.aufhebung { r with freiwillig := .nein, beseitigtDurchDritte := .ja } .ja) = .strafaufgehoben (Rahmen.bis' 36) ∧
    mitReue .n183 e (Reue.aufhebung { r with freiwillig := .nein, beseitigtDurchDritte := .ja } .nein) = .strafbar (Rahmen.bis' 36) ∧
    mitReue .n183 e (Reue.aufhebung { r with freiwillig := .nein, beseitigtDurchDritte := .ja, schonGeschaedigt := .ja } .ja) = .strafbar (Rahmen.bis' 36) := by decide

/-- **Satz:** § 183b gilt für alle Normen dieses Moduls außer § 181a. -/
theorem reue_gilt_ausser_181a :
    Norm.reue183b .n181a = false ∧ Norm.reue183b .n180 = true ∧ Norm.reue183b .n181 = true ∧ Norm.reue183b .n181b = true ∧
    Norm.reue183b .n181c12 = true ∧ Norm.reue183b .n181d = true ∧ Norm.reue183b .n181e = true ∧ Norm.reue183b .n181f = true ∧
    Norm.reue183b .n181g = true ∧ Norm.reue183b .n181h = true ∧ Norm.reue183b .n181i = true ∧ Norm.reue183b .n182 = true ∧
    Norm.reue183b .n183 = true := by decide

end AustrianLawLean.StGB.Umwelt
