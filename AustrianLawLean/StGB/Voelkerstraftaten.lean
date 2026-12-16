import AustrianLawLean.Grundlagen.Wertung

/-!
# Völkerstraftaten (§§ 321 bis 321g StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 321 (`NOR40281267`), § 321a (`NOR40166565`), § 321b (`NOR40166566`), § 321c (`NOR40281268`), § 321d (`NOR40166568`), § 321e (`NOR40166569`), § 321f (`NOR40281269`), § 321g (`NOR40166571`).

Das Modul bildet nur die Strafrahmen-Stufen der Völkerstraftaten ab: Völkermord (§ 321), Verbrechen gegen die Menschlichkeit (§ 321a), Kriegsverbrechen (§§ 321b bis 321f) und die Verantwortlichkeit des Vorgesetzten (§ 321g). Die Handlungsarten der einzelnen Ziffern sind nicht einzeln geprüft: Je Absatz steht eine Wertung `tatbestand` für die Aussage, dass mindestens eine der genannten Handlungsarten verwirklicht ist und die Eingangsmerkmale (Angriff gegen die Zivilbevölkerung, Zusammenhang mit einem bewaffneten Konflikt) vorliegen. Dazu kommt die Wertung der schwereren Folge. Das Ergebnis trennt Tatbestand nicht erfüllt, strafbar mit Rahmen und offen; „Tatbestand nicht erfüllt“ ist nie „straflos“.

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 321 Abs 1 StGB:** „Wer in der Absicht, eine durch ihre Zugehörigkeit zu einer Kirche oder Religionsgesellschaft, zu einer Rasse, einem Volk, einem Volksstamm oder einem Staat bestimmte Gruppe als solche ganz oder teilweise zu vernichten, Mitglieder der Gruppe tötet, ihnen schwere körperliche (§ 84 Abs. 1) oder seelische Schäden zufügt, die Gruppe Lebensbedingungen unterwirft, die geeignet sind, den Tod aller Mitglieder oder eines Teiles der Gruppe herbeizuführen, Maßnahmen verhängt, die auf die Geburtenverhinderung innerhalb der Gruppe gerichtet sind, oder Kinder der Gruppe mit Gewalt oder durch Drohung mit Gewalt in eine andere Gruppe überführt, ist mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 321 Abs 2 StGB:** „Wer mit einem anderen die gemeinsame Ausführung einer der im Abs. 1 bezeichneten strafbaren Handlungen verabredet, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 321a Abs 1 StGB:** „Wer im Rahmen eines ausgedehnten oder systematischen Angriffs gegen eine Zivilbevölkerung 1. eine Person tötet (§ 75) oder 2. in der Absicht, eine Bevölkerung ganz oder teilweise zu vernichten, diese oder Teile hiervon unter Lebensbedingungen stellt, die geeignet sind, deren Vernichtung ganz oder teilweise herbeizuführen, ist mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 321a Abs 2 StGB:** „Wer im Rahmen eines in Abs. 1 bezeichneten Angriffs Sklaverei (§ 104) treibt, ist mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe, hat die Tat den Tod einer Person zur Folge, mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 321a Abs 3 StGB:** „Wer im Rahmen eines in Abs.1 bezeichneten Angriffs 1. Menschenhandel (§ 104a) ausübt, 2. die Bevölkerung unter Verstoß gegen das Völkerrecht aus dem Gebiet, in dem sie sich rechtmäßig aufhält, vertreibt oder zwangsweise in ein anderes Gebiet überführt, 3. einer Person, die sich in seinem Gewahrsam oder in sonstiger Weise unter seiner Kontrolle befindet, große körperliche oder seelische Schmerzen oder Leiden zufügt, sofern sich diese nicht lediglich aus einer rechtlich zulässigen Sanktion ergeben, dazu gehören oder damit verbunden sind, 4. eine Person vergewaltigt (§ 201) oder geschlechtlich nötigt (§ 202), sie zur Prostitution nötigt (§ 106 Abs. 3), der Fortpflanzungsfähigkeit beraubt (§ 85 Z 1) oder in der Absicht, die ethnische Zusammensetzung einer Bevölkerung zu beeinflussen oder andere schwere Verstöße gegen das Völkerrecht zu begehen, eine unter Anwendung von Zwang geschwängerte Frau gefangen hält oder 5. eine Person verschwinden lässt (§ 312b) ist mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat die Tat den Tod einer Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 321a Abs 4 StGB:** „Wer im Rahmen eines in Abs. 1 bezeichneten Angriffs 1. einer Person eine schwere Körperverletzung (§ 84 Abs. 1) zufügt, 2. einer Person unter Verstoß gegen das Völkerrecht in schwerwiegender Weise die persönliche Freiheit entzieht oder 3. eine identifizierbare Gruppe oder Gemeinschaft verfolgt, indem er ihr aus politischen, rassischen, nationalen, ethnischen, kulturellen oder religiösen Gründen, aus Gründen des Geschlechts oder aus anderen nach dem Völkerrecht als unzulässig anerkannten Gründen grundlegende Menschenrechte entzieht oder diese wesentlich einschränkt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren, hat die Tat den Tod einer Person zur Folge oder wird sie in der Absicht begangen, ein institutionalisiertes Regime der systematischen Unterdrückung und Beherrschung einer rassischen Gruppe durch eine andere aufrechtzuerhalten, mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu bestrafen.“
* **§ 321b Abs 1 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt eine nach dem humanitären Völkerrecht zu schützende Person tötet (§ 75), ist mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 321b Abs 2 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt eine nach dem humanitären Völkerrecht zu schützende Person als Geisel nimmt, ist mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen, hat die Tat den Tod des Opfers zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe.“
* **§ 321b Abs 3 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt 1. einer nach dem humanitären Völkerrecht zu schützenden Person, die sich in seinem Gewahrsam oder in sonstiger Weise unter seiner Kontrolle befindet, große körperliche oder seelische Schmerzen oder Leiden zufügt, sofern sich diese nicht lediglich aus einer rechtlich zulässigen Sanktion ergeben, dazu gehören oder damit verbunden sind, oder 2. eine nach dem humanitären Völkerrecht zu schützende Person vergewaltigt (§ 201) oder geschlechtlich nötigt (§ 202), sie zur Prostitution nötigt (§ 106 Abs. 3), der Fortpflanzungsfähigkeit beraubt (§ 85 Z 1) oder in der Absicht, die ethnische Zusammensetzung einer Bevölkerung zu beeinflussen, eine unter Anwendung von Zwang geschwängerte Frau gefangen hält, ist mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat die Tat den Tod des Opfers zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 321b Abs 4 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt 1. einer nach dem humanitären Völkerrecht zu schützenden Person große körperliche oder seelische Qualen oder eine schwere Körperverletzung (§ 84 Abs. 1) zufügt, 2. Personen unter 15 Jahren für Streitkräfte zwangsverpflichtet oder in diese eingliedert oder Personen unter 18 Jahren für bewaffnete Gruppen zwangsverpflichtet oder in diese eingliedert oder Personen unter 18 Jahren zur aktiven Teilnahme an Feindseligkeiten verwendet, 3. die Gesamtheit oder einen Teil der Zivilbevölkerung vertreibt oder zwangsweise in ein anderes Gebiet überführt oder diese Vertreibung oder Überführung anordnet, sofern es sich nicht um eine vorübergehende Verlegung handelt, die im Hinblick auf die Sicherheit der betreffenden Zivilpersonen oder aus zwingenden militärischen Gründen geboten ist, 4. gegen eine nach dem humanitären Völkerrecht zu schützende Person eine erhebliche Strafe verhängt oder vollstreckt, ohne dass diese Person in einem unparteiischen ordentlichen Gerichtsverfahren, das die völkerrechtlich erforderlichen Rechtsgarantien bietet, abgeurteilt worden ist, 5. eine nach dem humanitären Völkerrecht zu schützende Person, die sich in der Gewalt einer anderen Konfliktpartei befindet, in die Gefahr des Todes oder einer schweren Gesundheitsschädigung bringt, indem er selbst mit deren Einwilligung a) an einer solchen Person Versuche vornimmt, die weder medizinisch notwendig sind noch in ihrem Interesse durchgeführt werden, b) einer solchen Person Gewebe oder Organe für Übertragungszwecke entnimmt, sofern es sich nicht um die Entnahme von Blut oder Haut zu therapeutischen Zwecken im Einklang mit den allgemein anerkannten medizinischen Grundsätzen handelt, in welche die Person zuvor freiwillig und ausdrücklich eingewilligt hat, oder c) eine solche Person auf sonstige Weise einem medizinischen Verfahren unterzieht, das nicht durch ihren Gesundheitszustand geboten ist und das nicht mit den allgemein anerkannten medizinischen Grundsätzen im Einklang steht, oder 6. eine nach dem humanitären Völkerrecht zu schützende Person in schwerwiegender Weise entwürdigend oder erniedrigend behandelt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren, hat die Tat den Tod des Opfers zur Folge, mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu bestrafen.“
* **§ 321b Abs 5 StGB:** „Wer im Zusammenhang mit einem internationalen bewaffneten Konflikt 1. eine nach dem humanitären Völkerrecht zu schützende Person widerrechtlich verschleppt oder gefangenhält (§ 99) oder ihre Heimschaffung ungerechtfertigt verzögert, 2. als Angehöriger einer Besatzungsmacht einen Teil der eigenen Zivilbevölkerung in das besetzte Gebiet überführt oder die Gesamtheit oder einen Teil der Bevölkerung des besetzten Gebiets innerhalb desselben oder aus diesem Gebiet vertreibt oder überführt, 3. eine nach dem humanitären Völkerrecht zu schützende Person zum Dienst in den Streitkräften einer feindlichen Macht nötigt (§ 105) oder 4. einen Angehörigen der gegnerischen Partei nötigt (§ 105), an Kriegshandlungen gegen sein eigenes Land teilzunehmen, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 321b Abs 6 StGB:** „Nach dem humanitären Völkerrecht zu schützende Personen sind geschützte Personen im Sinne der Genfer Abkommen zum Schutze der Opfer des Krieges, BGBl. Nr. 155/1953 , und deren Zusatzprotokolle I und II (Zusatzprotokoll zu den Genfer Abkommen über den Schutz der Opfer internationaler bewaffneter Konflikte (Protokoll I) samt Anhängen und Zusatzprotokoll zu den Genfer Abkommen über den Schutz der Opfer nicht internationaler bewaffneter Konflikte (Protokoll II) samt Erklärung und Vorbehalten, BGBl. Nr. 527/1982 ) insbesondere Verwundete, Kranke, Schiffbrüchige, Angehörige der Streitkräfte und Kämpfer der gegnerischen Partei, die sich bedingungslos ergeben haben oder sonst außer Gefecht sind, Kriegsgefangene und Zivilpersonen, sofern und solange letztere nicht unmittelbar an Feindseligkeiten teilnehmen.“
* **§ 321c StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt 1. plündert oder, ohne dass dies durch die Erfordernisse des bewaffneten Konflikts geboten ist, sonst in großem Ausmaß völkerrechtswidrig Sachen der gegnerischen Partei oder von deren Angehörigen zerstört, sich aneignet oder beschlagnahmt, 2. Kulturgut im Sinne der Konvention zum Schutz von Kulturgut bei bewaffneten Konflikten, BGBl. Nr. 58/1964 , in großem Ausmaß zerstört oder sich aneignet, oder 3. völkerrechtswidrig anordnet, dass Rechte und Forderungen aller oder eines Teils der Angehörigen der gegnerischen Partei aufgehoben oder ausgesetzt werden oder vor Gericht nicht einklagbar sind, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 321d Abs 1 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt 1. einen Angriff gegen Personen, Einrichtungen, Material, Einheiten oder Fahrzeuge richtet, die an einer humanitären Hilfsmission oder an einer friedenssichernden Mission in Übereinstimmung mit der Satzung der Vereinten Nationen beteiligt sind, solange sie Anspruch auf den Schutz haben, der Zivilpersonen oder zivilen Objekten nach dem humanitären Völkerrecht gewährt wird, oder 2. einen Angriff gegen Personen, Gebäude, Material, Sanitätseinheiten oder Sanitätstransportmittel richtet, die in Übereinstimmung mit dem humanitären Völkerrecht mit den Schutzzeichen der Genfer Abkommen zum Schutze der Opfer des Krieges oder deren Zusatzprotokolle I und II (Zusatzprotokoll zu den Genfer Abkommen über den Schutz der Opfer internationaler bewaffneter Konflikte - Protokoll I samt Anhängen und Zusatzprotokoll zu den Genfer Abkommen über den Schutz der Opfer nicht internationaler bewaffneter Konflikte - Protokoll II samt Erklärung und Vorbehalten) sowie des Zusatzprotokolls zu den Genfer Abkommen vom 12. August 1949 über die Annahme eines zusätzlichen Schutzzeichens (Protokoll III), BGBl. III Nr. 137/2009 , gekennzeichnet sind, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 321d Abs 2 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt die durch die Genfer Abkommen zum Schutze der Opfer des Krieges oder deren Protokoll III anerkannten Schutzzeichen, die Parlamentärflagge oder die Flagge, die militärischen Abzeichen oder die Uniform des Feindes, neutraler oder anderer nicht am Konflikt beteiligter Staaten, oder der Vereinten Nationen missbraucht und dadurch die schwere Verletzung einer Person (§ 84 Abs. 1) verursacht, ist mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat die Tat den Tod einer Person zu Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 321e Abs 1 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt 1. einen Angriff gegen die Zivilbevölkerung als solche oder gegen einzelne Zivilpersonen richtet, die an den Feindseligkeiten nicht unmittelbar teilnehmen, 2. einen Angriff gegen zivile Objekte, einschließlich Kulturgut, richtet, solange sie durch das humanitäre Völkerrecht als solche geschützt sind, 3. einen Angriff auf unverteidigte Orte oder entmilitarisierte Zonen durchführt, 4. Kulturgut unter verstärktem Schutz oder dessen unmittelbare Umgebung zur Unterstützung militärischer Handlungen verwendet, 5. einen Angriff durchführt, wobei er weiß (§ 5 Abs. 3), dass der Angriff die Tötung oder Verletzung von Zivilpersonen oder die Beschädigung ziviler Objekte in einem Ausmaß verursachen wird, das in keinem Verhältnis zu dem insgesamt erwarteten konkreten und unmittelbaren militärischen Vorteil steht, 6. einen Angriff gegen Staudämme, Deiche und Kernkraftwerke richtet, sofern sie nicht zivile Objekte im Sinne der Z 2 sind, in Kenntnis davon, dass der Angriff die Tötung oder Verletzung von Zivilpersonen oder die Beschädigung ziviler Objekte in einem Ausmaß verursachen wird, das in keinem Verhältnis zu dem insgesamt erwarteten konkreten und unmittelbaren militärischen Vorteil steht, 7. einen Angriff durchführt, in Kenntnis davon, dass der Angriff weitreichende, langfristige und schwere Schäden an der natürlichen Umwelt verursachen wird, 8. eine nach dem humanitären Völkerrecht zu schützende Person (§ 321b Abs. 6) als Schutzschild benutzt, um den Gegner von Kriegshandlungen gegen bestimmte Ziele abzuhalten, 9. das Aushungern von Zivilpersonen als Methode der Kriegsführung einsetzt, indem er ihnen die für sie lebensnotwendigen Gegenstände vorenthält oder Hilfslieferungen unter Verstoß gegen das humanitäre Völkerrecht behindert, 10. als Vorgesetzter (§ 321g Abs. 2) einem Untergebenen, der seiner tatsächlichen Befehls- oder Führungsgewalt und Kontrolle untersteht, anordnet oder erklärt, dass kein Pardon gegeben wird, oder 11. einen Angehörigen der gegnerischen Streitkräfte oder einen Kämpfer der gegnerischen Partei heimtückisch tötet oder verwundet, ist in den Fällen der Z 1 bis 10 mit Freiheitsstrafe von einem bis zu zehn Jahren und im Fall der Z 11 mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu bestrafen.“
* **§ 321e Abs 2 StGB:** „Hat eine Tat nach Abs. 1 Z 1 bis 10 die schwere Verletzung (§ 84 Abs. 1) einer nach dem humanitären Völkerrecht zu schützenden Person (§ 321b Abs. 6) zur Folge, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie den Tod einer solchen Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 321f Abs 1 StGB:** „Wer im Zusammenhang mit einem bewaffneten Konflikt 1. Gift oder vergiftete Kampfmittel verwendet, 2. biologische oder chemische Kampfmittel verwendet, 3. Geschosse verwendet, die sich leicht im Körper des Menschen ausdehnen oder flachdrücken, insbesondere Geschosse mit einem harten Mantel, der den Kern nicht ganz umschließt oder mit Einschnitten versehen ist, 4. Waffen verwendet, deren Hauptwirkung darin besteht, durch Splitter zu verletzen, die im menschlichen Körper durch Röntgenstrahlen nicht entdeckt werden können, oder 5. Laserwaffen verwendet, die eigens dazu entworfen sind, die dauerhafte Erblindung zu verursachen, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 321f Abs 2 StGB:** „Hat die Tat die schwere Körperverletzung einer Person (§ 84 Abs. 1) zur Folge, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie den Tod einer Person zur Folge oder sind die verwendeten Mittel (Abs. 1) zur Massenvernichtung bestimmt und geeignet, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 321g Abs 1 StGB:** „Wer es als Vorgesetzter (Abs. 2) unterlässt, einen Untergebenen, der seiner tatsächlichen Befehls- oder Führungsgewalt und Kontrolle untersteht, daran zu hindern, eine Tat nach diesem Abschnitt zu begehen, ist wie ein Täter der von dem Untergebenen begangenen Tat zu bestrafen.“
* **§ 321g Abs 2 StGB:** „Vorgesetzte sind militärische oder zivile Vorgesetzte sowie Personen, die ohne militärischer oder ziviler Vorgesetzter zu sein, in einer Truppe, in einer zivilen Organisation oder in einem Unternehmen tatsächliche Führungsgewalt und Kontrolle ausüben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 321 (3 Treffer, alle gelesen), §§ 321a bis 321g (jeweils 0 Treffer). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 321, OGH **RS0089815** (`ECLI:AT:OGH0002:1994:RS0089815`): »Gewalttaten gegen unbewaffnete Zivilpersonen können durch kein "Kriegsrecht" gerechtfertigt werden (Bosnien-Herzegowina).« Das Modell hat keinen Rechtfertigungsgrund »Kriegsrecht«.
* § 321, OGH **RS0092389** (`ECLI:AT:OGH0002:1994:RS0092389`): »Die österreichische Gerichtsbarkeit zur Verfolgung eines bosnischen Staatsangehörigen wegen Völkermord, Mord und Brandstiftung ist gegeben« unter der Voraussetzung einer nicht möglichen Auslieferung. Die Gerichtsbarkeit gehört zum Geltungsbereich und ist nicht modelliert.
* § 321, OGH **RS0074103** (`ECLI:AT:OGH0002:1994:RS0074103`): Die Genozid-Konvention setze voraus, »daß im Tatortstaat eine funktionierende Strafgerichtsbarkeit (und darauf basierend die Möglichkeit einer justizförmigen Auslieferung des Verdächtigen dorthin) gegeben ist«. Ebenfalls Geltungsbereich, nicht modelliert.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 321b Abs 2 beschreibt die Folge Tod mit „von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe“; die Grundstrafe ist ebenfalls zehn bis zwanzig Jahre. Das Modell bildet beides ab; die Stufe unterscheidet sich nur in der zusätzlichen Möglichkeit lebenslanger Strafe.
* § 321e Abs 1 nennt die Z 1 bis 10 gemeinsam; für Z 11 gilt ein höherer Rahmen. Das Modell trennt beide.

## Befunde

* **Schwerere Folge (`folge_wirkt_nur_bei_tatbestand`):** Die Folge wirkt nur, wenn der Tatbestand erfüllt ist; fehlt er, ist das Ergebnis `keinTatbestand`, gleich wie die Folge steht.
* **Vorgesetzter (`vorgesetzter_wie_taeter`):** § 321g Abs 1 übernimmt den Rahmen der Untergebenen-Tat.
* **Verabredung (`verabredung_milder`):** Die Verabredung des § 321 Abs 2 hat einen fristgebundenen Rahmen, der Völkermord selbst lebenslang.
* **Annahmen:** Wertungen mit Voreinstellung `offen`; Rahmen in ganzen Monaten (ein Jahr = 12); „Tod einer Person zur Folge“ und die weiteren Folgen sind in einer Wertung zusammengefasst.

## Nicht modelliert

* @nicht-modelliert p321a/abs1/satz1, p321a/abs1/z1, p321a/abs1/z2: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321a/abs3/satz1, p321a/abs3/z1, p321a/abs3/z2, p321a/abs3/z3, p321a/abs3/z4, p321a/abs3/z5: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321a/abs4/satz1, p321a/abs4/z1, p321a/abs4/z2, p321a/abs4/z3: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321b/abs3/satz1, p321b/abs3/z1, p321b/abs3/z2: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321b/abs4/satz1, p321b/abs4/z1, p321b/abs4/z2, p321b/abs4/z3, p321b/abs4/z4, p321b/abs4/z5/satz1, p321b/abs4/z5/lita, p321b/abs4/z5/litb, p321b/abs4/z5/litc, p321b/abs4/z6: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321b/abs5/satz1, p321b/abs5/z1, p321b/abs5/z2, p321b/abs5/z3, p321b/abs5/z4: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321c/t1/satz1: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321c/z1: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321c/z2: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321c/z3: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321d/abs1/satz1, p321d/abs1/z1, p321d/abs1/z2: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321e/abs1/satz1, p321e/abs1/z1, p321e/abs1/z2, p321e/abs1/z3, p321e/abs1/z4, p321e/abs1/z5, p321e/abs1/z6, p321e/abs1/z7, p321e/abs1/z8, p321e/abs1/z9, p321e/abs1/z10, p321e/abs1/z11: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321f/abs1/satz1, p321f/abs1/z1, p321f/abs1/z2, p321f/abs1/z3, p321f/abs1/z4, p321f/abs1/z5: Eingangsmerkmale und Handlungsarten dieses Absatzes sind in der Wertung `Waffen.tatbestand` zusammengefasst und nicht einzeln geprüft.
* @nicht-modelliert p321g/abs2: Begriffsbestimmung der Vorgesetzten; sie steht hinter der Wertung `Vorgesetzter.vorgesetzter` und wird nicht geprüft.
* @nicht-modelliert p321b/abs6: Begriffsbestimmung der geschützten Person (Verweis auf die Genfer Abkommen und Zusatzprotokolle); sie steht hinter der Wertung `tatbestand` und wird nicht geprüft.
* Die einzelnen Handlungsarten der Ziffern (je Absatz in der Wertung `tatbestand` zusammengefasst), der Begriff der geschützten Person (§ 321b Abs 6), die Begriffsbestimmung der Vorgesetzten (§ 321g Abs 2, Wertung `vorgesetzter`), Gerichtsbarkeit und Auslieferung, Beteiligung, Konkurrenzen, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 321 bis 321g StGB (Völkerstraftaten, nur Strafrahmenstufen), OGH RS0074103, RS0089815, RS0092389 | `folge_wirkt_nur_bei_tatbestand`, `vorgesetzter_wie_taeter`, `verabredung_milder`

namespace AustrianLawLean.StGB.Voelkerstraftaten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen (lokal, schmal), in ganzen Monaten. -/
inductive Rahmen where
  /-- Freiheitsstrafe von … bis … Monaten. -/
  | frist (vonMonate bisMonate : Nat)
  /-- Freiheitsstrafe von … bis … Monaten oder lebenslang. -/
  | fristOderLebenslang (vonMonate bisMonate : Nat)
  /-- Lebenslange Freiheitsstrafe. -/
  | lebenslang
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Gemeinsame Prüfung: Ohne Tatbestand kein Ergebnis aus der Folge; sonst entscheidet die Folge zwischen Grundrahmen und höherem Rahmen. Feststehend schlägt offen. -/
def mitFolge (tatbestand folge : Wertung) (grund hoeher : Rahmen) : Ergebnis :=
  match tatbestand with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match folge with
    | ja => .strafbar hoeher
    | nein => .strafbar grund
    | offen => .offen

/-- Prüfung ohne Folgenstaffel. -/
def ohneFolge (tatbestand : Wertung) (r : Rahmen) : Ergebnis :=
  mitFolge tatbestand .nein r r

/-- Gemeinsamer Sachverhalt: Tatbestand und schwerere Folge als Wertungen. -/
structure Vorwurf where
  /-- Mindestens eine der Handlungsarten ist verwirklicht und die Eingangsmerkmale liegen vor (Wertung). -/
  tatbestand : Wertung := .offen
  /-- Die schwerere Folge (je nach Absatz: Tod, schwere Verletzung, besondere Absicht oder Massenvernichtung) liegt vor (Wertung). -/
  folge : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 321 Abs 1: Völkermord, lebenslang.
    @key p321/abs1 -/
def beurteile321Abs1 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand .lebenslang

/-- § 321 Abs 2: Verabredung, ein bis zehn Jahre.
    @key p321/abs2 -/
def beurteile321Abs2 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand (.frist 12 120)

/-- § 321a Abs 1: Tötung oder Vernichtungsabsicht im Rahmen eines Angriffs, lebenslang.
    @key p321a/abs1/s1 -/
def beurteile321aAbs1 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand .lebenslang

/-- § 321a Abs 2: Sklaverei; bei Tod lebenslang.
    @key p321a/abs2 -/
def beurteile321aAbs2 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.fristOderLebenslang 120 240) .lebenslang

/-- § 321a Abs 3: fünf bis fünfzehn Jahre; bei Tod zehn bis zwanzig Jahre oder lebenslang.
    @key p321a/abs3/s1 -/
def beurteile321aAbs3 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.frist 60 180) (.fristOderLebenslang 120 240)

/-- § 321a Abs 4: ein bis zehn Jahre; bei Tod oder besonderer Absicht fünf bis fünfzehn Jahre.
    @key p321a/abs4/s1 -/
def beurteile321aAbs4 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.frist 12 120) (.frist 60 180)

/-- § 321b Abs 1: Tötung einer geschützten Person, lebenslang.
    @key p321b/abs1 -/
def beurteile321bAbs1 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand .lebenslang

/-- § 321b Abs 2: Geiselnahme; bei Tod auch lebenslang.
    @key p321b/abs2 -/
def beurteile321bAbs2 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.frist 120 240) (.fristOderLebenslang 120 240)

/-- § 321b Abs 3: fünf bis fünfzehn Jahre; bei Tod zehn bis zwanzig Jahre oder lebenslang.
    @key p321b/abs3/s1 -/
def beurteile321bAbs3 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.frist 60 180) (.fristOderLebenslang 120 240)

/-- § 321b Abs 4: ein bis zehn Jahre; bei Tod fünf bis fünfzehn Jahre.
    @key p321b/abs4/s1 -/
def beurteile321bAbs4 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.frist 12 120) (.frist 60 180)

/-- § 321b Abs 5 (internationaler bewaffneter Konflikt): ein bis zehn Jahre.
    @key p321b/abs5/s1 -/
def beurteile321bAbs5 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand (.frist 12 120)

/-- § 321c: ein bis zehn Jahre.
    @key p321c/s1 -/
def beurteile321c (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand (.frist 12 120)

/-- § 321d Abs 1: Angriff auf Hilfs- oder Sanitätseinrichtungen, ein bis zehn Jahre.
    @key p321d/abs1/s1 -/
def beurteile321dAbs1 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand (.frist 12 120)

/-- § 321d Abs 2: Missbrauch von Schutzzeichen mit schwerer Verletzung, fünf bis fünfzehn Jahre; bei Tod zehn bis zwanzig Jahre.
    @key p321d/abs2 -/
def beurteile321dAbs2 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.frist 60 180) (.frist 120 240)

/-- § 321e Abs 1 Z 1 bis 10: ein bis zehn Jahre.
    @key p321e/abs1/s1 -/
def beurteile321eAbs1Z1bis10 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand (.frist 12 120)

/-- § 321e Abs 1 Z 11 (heimtückisch töten oder verwunden): fünf bis fünfzehn Jahre.
    @key p321e/abs1/s1 -/
def beurteile321eAbs1Z11 (v : Vorwurf) : Ergebnis := ohneFolge v.tatbestand (.frist 60 180)

/-- § 321e Abs 2: bei schwerer Verletzung fünf bis fünfzehn Jahre, bei Tod zehn bis zwanzig Jahre. Die Wertung `tatbestand` steht hier für die Tat nach Abs 1 mit mindestens schwerer Verletzung der geschützten Person, die Wertung `folge` für den Tod.
    @key p321e/abs2 -/
def beurteile321eAbs2 (v : Vorwurf) : Ergebnis :=
  mitFolge v.tatbestand v.folge (.frist 60 180) (.frist 120 240)

/-- Sachverhalt zu § 321f. -/
structure Waffen where
  /-- Die Tat nach Abs 1 ist verwirklicht (Wertung, Handlungsarten der Z 1 bis 5 zusammengefasst). -/
  tatbestand : Wertung := .offen
  /-- Die Tat hat die schwere Körperverletzung einer Person zur Folge (Abs 2; Wertung). -/
  schwereKoerperverletzung : Wertung := .offen
  /-- Die Tat hat den Tod einer Person zur Folge (Abs 2; Wertung). -/
  tod : Wertung := .offen
  /-- Die verwendeten Mittel sind zur Massenvernichtung bestimmt und geeignet (Abs 2; Wertung). Sie hebt den Rahmen unabhängig von einer Verletzungsfolge. -/
  massenvernichtung : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 321f: ein bis zehn Jahre (Abs 1); bei schwerer Körperverletzung fünf bis fünfzehn Jahre; bei Tod oder bei Mitteln zur Massenvernichtung zehn bis zwanzig Jahre (Abs 2). Die höchste feststehende Stufe gilt; ist eine höhere Stufe noch offen, ist das Ergebnis offen.
    @key p321f/abs1/s1, p321f/abs2 -/
def beurteile321f (w : Waffen) : Ergebnis :=
  match w.tatbestand with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match oder w.tod w.massenvernichtung with
    | ja => .strafbar (.frist 120 240)
    | offen => .offen
    | nein =>
      match w.schwereKoerperverletzung with
      | ja => .strafbar (.frist 60 180)
      | nein => .strafbar (.frist 12 120)
      | offen => .offen

/-- Sachverhalt zu § 321g. -/
structure Vorgesetzter where
  /-- Die Person ist Vorgesetzter im Sinn des Abs 2 (Wertung). -/
  vorgesetzter : Wertung := .offen
  /-- Der Untergebene untersteht der tatsächlichen Befehls- oder Führungsgewalt und Kontrolle (Wertung). -/
  untersteht : Wertung := .offen
  /-- Der Vorgesetzte unterlässt es, den Untergebenen an einer Tat nach diesem Abschnitt zu hindern (Wertung). -/
  unterlassen : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 321g: Der Vorgesetzte wird wie ein Täter der vom Untergebenen begangenen Tat bestraft; der Rahmen ist der der Untergebenen-Tat (Eingabe `tat`).
    @key p321g/abs1 -/
def beurteile321g (v : Vorgesetzter) (tat : Ergebnis) : Ergebnis :=
  match und v.vorgesetzter (und v.untersteht v.unterlassen) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => tat

/-- Ein Sachverhalt, in dem Tatbestand und Folge erfüllt sind (Beispiel). -/
def musterJa : Vorwurf := ⟨.ja, .ja⟩

/-- Befund (Völkermord und Verabredung, alle Ausgänge). -/
theorem beispiele321 :
    beurteile321Abs1 musterJa = .strafbar .lebenslang ∧
    beurteile321Abs1 ⟨.nein, .ja⟩ = .keinTatbestand ∧
    beurteile321Abs1 ⟨.offen, .ja⟩ = .offen ∧
    beurteile321Abs2 musterJa = .strafbar (.frist 12 120) ∧
    beurteile321Abs2 ⟨.nein, .nein⟩ = .keinTatbestand ∧
    beurteile321Abs2 ⟨.offen, .nein⟩ = .offen := by
  decide

/-- Befund (§ 321a, alle Ausgänge). -/
theorem beispiele321a :
    beurteile321aAbs1 musterJa = .strafbar .lebenslang ∧
    beurteile321aAbs2 ⟨.ja, .ja⟩ = .strafbar .lebenslang ∧
    beurteile321aAbs2 ⟨.ja, .nein⟩ = .strafbar (.fristOderLebenslang 120 240) ∧
    beurteile321aAbs2 ⟨.ja, .offen⟩ = .offen ∧
    beurteile321aAbs2 ⟨.nein, .ja⟩ = .keinTatbestand ∧
    beurteile321aAbs3 ⟨.ja, .nein⟩ = .strafbar (.frist 60 180) ∧
    beurteile321aAbs3 ⟨.ja, .ja⟩ = .strafbar (.fristOderLebenslang 120 240) ∧
    beurteile321aAbs3 ⟨.nein, .nein⟩ = .keinTatbestand ∧
    beurteile321aAbs4 ⟨.ja, .nein⟩ = .strafbar (.frist 12 120) ∧
    beurteile321aAbs4 ⟨.ja, .ja⟩ = .strafbar (.frist 60 180) ∧
    beurteile321aAbs4 ⟨.offen, .ja⟩ = .offen := by
  decide

/-- Befund (§ 321b, alle Ausgänge). -/
theorem beispiele321b :
    beurteile321bAbs1 musterJa = .strafbar .lebenslang ∧
    beurteile321bAbs2 ⟨.ja, .nein⟩ = .strafbar (.frist 120 240) ∧
    beurteile321bAbs2 ⟨.ja, .ja⟩ = .strafbar (.fristOderLebenslang 120 240) ∧
    beurteile321bAbs3 ⟨.ja, .nein⟩ = .strafbar (.frist 60 180) ∧
    beurteile321bAbs3 ⟨.ja, .ja⟩ = .strafbar (.fristOderLebenslang 120 240) ∧
    beurteile321bAbs4 ⟨.ja, .nein⟩ = .strafbar (.frist 12 120) ∧
    beurteile321bAbs4 ⟨.ja, .ja⟩ = .strafbar (.frist 60 180) ∧
    beurteile321bAbs5 musterJa = .strafbar (.frist 12 120) ∧
    beurteile321bAbs5 ⟨.nein, .ja⟩ = .keinTatbestand ∧
    beurteile321bAbs2 ⟨.offen, .nein⟩ = .offen := by
  decide

/-- Befund (§§ 321c bis 321f, alle Ausgänge). -/
theorem beispiele321c_f :
    beurteile321c musterJa = .strafbar (.frist 12 120) ∧
    beurteile321c ⟨.nein, .nein⟩ = .keinTatbestand ∧
    beurteile321dAbs1 musterJa = .strafbar (.frist 12 120) ∧
    beurteile321dAbs2 ⟨.ja, .nein⟩ = .strafbar (.frist 60 180) ∧
    beurteile321dAbs2 ⟨.ja, .ja⟩ = .strafbar (.frist 120 240) ∧
    beurteile321eAbs1Z1bis10 musterJa = .strafbar (.frist 12 120) ∧
    beurteile321eAbs1Z11 musterJa = .strafbar (.frist 60 180) ∧
    beurteile321eAbs2 ⟨.ja, .nein⟩ = .strafbar (.frist 60 180) ∧
    beurteile321eAbs2 ⟨.ja, .ja⟩ = .strafbar (.frist 120 240) ∧
    beurteile321f ⟨.ja, .nein, .nein, .nein⟩ = .strafbar (.frist 12 120) ∧
    beurteile321f ⟨.ja, .ja, .nein, .nein⟩ = .strafbar (.frist 60 180) ∧
    beurteile321f ⟨.ja, .ja, .ja, .nein⟩ = .strafbar (.frist 120 240) ∧
    beurteile321f ⟨.ja, .nein, .nein, .ja⟩ = .strafbar (.frist 120 240) ∧
    beurteile321f ⟨.ja, .nein, .nein, .offen⟩ = .offen ∧
    beurteile321f ⟨.ja, .offen, .nein, .nein⟩ = .offen ∧
    beurteile321f ⟨.nein, .nein, .nein, .ja⟩ = .keinTatbestand ∧
    beurteile321f ⟨.offen, .nein, .nein, .nein⟩ = .offen := by
  decide

/-- **Satz (Folge wirkt nur bei Tatbestand):** Steht der Tatbestand nicht fest, ist das Ergebnis unabhängig von der Folge `keinTatbestand` (bei `nein`) beziehungsweise `offen`. -/
theorem folge_wirkt_nur_bei_tatbestand (f : Wertung) (g h : Rahmen) :
    mitFolge .nein f g h = .keinTatbestand ∧ mitFolge .offen f g h = .offen := by
  constructor <;> rfl

/-- Nicht-Leerheit von `folge_wirkt_nur_bei_tatbestand`: Auch bei feststehender Folge bleibt ohne Tatbestand nur `keinTatbestand`. -/
example : mitFolge .nein .ja (.frist 12 120) (.frist 60 180) = .keinTatbestand := by decide

/-- **Satz (Vorgesetzter wie Täter):** Sind die drei Merkmale des § 321g Abs 1 erfüllt, ist das Ergebnis das der Untergebenen-Tat; fehlt eines nachweislich, gibt es keinen Tatbestand, gleich wie die Untergebenen-Tat ausgeht. -/
theorem vorgesetzter_wie_taeter (tat : Ergebnis) :
    beurteile321g ⟨.ja, .ja, .ja⟩ tat = tat ∧
    ∀ v : Vorgesetzter, (v.vorgesetzter = .nein ∨ v.untersteht = .nein ∨ v.unterlassen = .nein) →
      beurteile321g v tat = .keinTatbestand := by
  refine ⟨rfl, ?_⟩
  rintro ⟨a, b, c⟩ h
  simp only at h
  cases a <;> cases b <;> cases c <;> simp_all [beurteile321g, und]

/-- Nicht-Leerheit von `vorgesetzter_wie_taeter`: Bei einer lebenslang bedrohten Untergebenen-Tat gilt dasselbe. -/
example : beurteile321g ⟨.ja, .ja, .ja⟩ (.strafbar .lebenslang) = .strafbar .lebenslang ∧
    beurteile321g ⟨.ja, .ja, .ja⟩ (.strafbar (.frist 12 120)) = .strafbar (.frist 12 120) ∧
    beurteile321g ⟨.ja, .ja, .ja⟩ .keinTatbestand = .keinTatbestand := by decide

/-- Befund (§ 321g, übrige Ausgänge). -/
theorem beispiele321g :
    beurteile321g ⟨.nein, .ja, .ja⟩ (.strafbar .lebenslang) = .keinTatbestand ∧
    beurteile321g ⟨.ja, .nein, .ja⟩ (.strafbar .lebenslang) = .keinTatbestand ∧
    beurteile321g ⟨.ja, .ja, .nein⟩ (.strafbar .lebenslang) = .keinTatbestand ∧
    beurteile321g ⟨.ja, .ja, .offen⟩ (.strafbar .lebenslang) = .offen := by
  decide

/-- **Satz (Verabredung milder):** Steht der Tatbestand fest, hat die Verabredung des § 321 Abs 2 nie den Rahmen des Völkermordes selbst. -/
theorem verabredung_milder (v : Vorwurf) (h : v.tatbestand = .ja) :
    beurteile321Abs2 v ≠ beurteile321Abs1 v := by
  obtain ⟨t, f⟩ := v
  simp only at h
  subst h
  cases f <;> decide

/-- Nicht-Leerheit von `verabredung_milder`: Bei feststehendem Tatbestand und offener Folge. -/
example : beurteile321Abs2 ⟨.ja, .offen⟩ ≠ beurteile321Abs1 ⟨.ja, .offen⟩ := by decide

end AustrianLawLean.StGB.Voelkerstraftaten
