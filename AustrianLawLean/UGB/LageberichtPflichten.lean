import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungBegriffe
import AustrianLawLean.UGB.JahresabschlussGliederung

/-!
# Lagebericht, Nachhaltigkeitsberichterstattung, Corporate-Governance-Bericht und Zahlungen an staatliche Stellen (§§ 243 bis 243d UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 243 (`NOR40275562`), § 243a (`NOR40195731`), § 243b (`NOR40275543`), § 243ba (`NOR40275586`), § 243c (`NOR40276907`), § 243d (`NOR40248503`).

Zitate:
* **§ 243 UGB:**
  * § 243 Abs 1: „Im Lagebericht sind der Geschäftsverlauf, einschließlich des Geschäftsergebnisses, und die Lage des Unternehmens so darzustellen, dass ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage vermittelt wird, und die wesentlichen Risiken und Ungewissheiten, denen das Unternehmen ausgesetzt ist, zu beschreiben.“
  * § 243 Abs 2 Satz 1: „Der Lagebericht hat eine ausgewogene und umfassende, dem Umfang und der Komplexität der Geschäftstätigkeit angemessene Analyse des Geschäftsverlaufs, einschließlich des Geschäftsergebnisses, und der Lage des Unternehmens zu enthalten.“
  * § 243 Abs 2 Satz 2: „Abhängig von der Größe des Unternehmens und von der Komplexität des Geschäftsbetriebs hat die Analyse auf die für die jeweilige Geschäftstätigkeit wichtigsten finanziellen Leistungsindikatoren einzugehen und sie unter Bezugnahme auf die im Jahresabschluss ausgewiesenen Beträge und Angaben zu erläutern.“
  * § 243 Abs 2a: „Bei Gesellschaften im Sinne des § 243b Abs. 1 erster Satz hat der Lagebericht Informationen über die wichtigsten immateriellen Ressourcen, das sind Ressourcen ohne physische Substanz, von denen das Geschäftsmodell des Unternehmens grundlegend abhängt und die eine Wertschöpfungsquelle für das Unternehmen darstellen, zu enthalten und diese Abhängigkeit zu erläutern.“
  * § 243 Abs 3 Satz 1: „Der Lagebericht hat auch einzugehen auf“
  * § 243 Abs 3 Z 1: „die voraussichtliche Entwicklung des Unternehmens;“
  * § 243 Abs 3 Z 2: „Tätigkeiten im Bereich Forschung und Entwicklung;“
  * § 243 Abs 3 Z 3 Satz 1: „den Bestand an eigenen Anteilen der Gesellschaft, die sie, ein verbundenes Unternehmen oder eine andere Person für Rechnung der Gesellschaft oder eines verbundenen Unternehmens erworben oder als Pfand genommen hat; dabei sind die Zahl dieser Anteile, der auf sie entfallende Betrag des Grundkapitals sowie ihr Anteil am Grundkapital, für erworbene Anteile ferner der Zeitpunkt des Erwerbs und die Gründe für den Erwerb anzugeben.“
  * § 243 Abs 3 Z 3 Satz 2: „Sind solche Anteile im Geschäftsjahr erworben oder veräußert worden, so ist auch über den Erwerb oder die Veräußerung unter Angabe der Zahl dieser Anteile, des auf sie entfallenden Betrags des Grundkapitals, des Anteils am Grundkapital und des Erwerbs- oder Veräußerungspreises sowie über die Verwendung des Erlöses zu berichten;“
  * § 243 Abs 3 Z 4: „bestehende Zweigniederlassungen der Gesellschaft;“
  * § 243 Abs 3 Z 5 Satz 1: „die Verwendung von Finanzinstrumenten, sofern dies für die Beurteilung der Vermögens-, Finanz- und Ertragslage wesentlich ist; diesfalls sind anzugeben“
  * § 243 Abs 3 Z 5 lit a: „die Risikomanagementziele und -methoden, einschließlich der Methoden zur Absicherung aller wichtigen Arten geplanter Transaktionen, die im Rahmen der Bilanzierung von Sicherungsgeschäften angewandt werden, und“
  * § 243 Abs 3 Z 5 lit b: „bestehende Preisänderungs-, Ausfall-, Liquiditäts- und Cashflow-Risiken.“
  * § 243 Abs 4: „Kleine Gesellschaften mit beschränkter Haftung (§ 221 Abs. 1) brauchen den Lagebericht nicht aufzustellen.“
  * § 243 Abs 5: „Für große Kapitalgesellschaften, die nicht der Pflicht nach § 243b unterliegen, umfasst die Analyse nach Abs. 2 letzter Satz auch die wichtigsten nichtfinanziellen Leistungsindikatoren, einschließlich Informationen über Umwelt- und Arbeitnehmerbelange. Abs. 3 bleibt unberührt.“
* **§ 243a UGB:**
  * § 243a Abs 1 Satz 1: „Eine Aktiengesellschaft, deren Aktien zum Handel auf einem geregelten Markt im Sinn des § 1 Z 2 Börsegesetz 2018 – BörseG 2018, BGBl. I Nr. 107/2017, zugelassen sind oder die ausschließlich andere Wertpapiere als Aktien auf einem solchen Markt emittiert und deren Aktien mit Wissen der Gesellschaft über ein multilaterales Handelssystem im Sinn des § 1 Z 24 Wertpapieraufsichtsgesetz 2018 – WAG 2018, BGBl. I Nr. 107/2017, gehandelt werden, hat im Lagebericht überdies anzugeben:“
  * § 243a Abs 1 Z 1: „die Zusammensetzung des Kapitals einschließlich der Aktien, die nicht auf einem geregelten Markt im Sinne des § 1 Z 2 Börsegesetz 2018 – BörseG 2018, BGBl. I Nr. 107/2017, gehandelt werden, sowie gegebenenfalls die Angabe der verschiedenen Aktiengattungen und zu jeder Aktiengattung die Angabe der mit dieser Gattung verbundenen Rechte und Pflichten sowie des Anteils dieser Gattung am Gesellschaftskapital;“
  * § 243a Abs 1 Z 2: „alle Beschränkungen, die Stimmrechte oder die Übertragung von Aktien betreffen, auch wenn sie in Vereinbarungen zwischen Gesellschaftern enthalten sind, soweit sie dem Vorstand der Gesellschaft bekannt sind;“
  * § 243a Abs 1 Z 3: „direkte oder indirekte Beteiligungen am Kapital, die zumindest 10 vom Hundert betragen;“
  * § 243a Abs 1 Z 4: „die Inhaber von Aktien mit besonderen Kontrollrechten und eine Beschreibung dieser Rechte;“
  * § 243a Abs 1 Z 5: „die Art der Stimmrechtskontrolle bei einer Kapitalbeteiligung der Arbeitnehmer, wenn sie das Stimmrecht nicht unmittelbar ausüben;“
  * § 243a Abs 1 Z 6: „die sich nicht unmittelbar aus dem Gesetz ergebenden Bestimmungen über die Ernennung und Abberufung der Mitglieder des Vorstands und des Aufsichtsrats und über die Änderung der Satzung der Gesellschaft;“
  * § 243a Abs 1 Z 7: „die sich nicht unmittelbar aus dem Gesetz ergebenden Befugnisse der Mitglieder des Vorstands, insbesondere hinsichtlich der Möglichkeit, Aktien auszugeben oder zurückzukaufen;“
  * § 243a Abs 1 Z 8: „alle bedeutenden Vereinbarungen, an denen die Gesellschaft beteiligt ist und die bei einem Kontrollwechsel in der Gesellschaft infolge eines Übernahmeangebots wirksam werden, sich ändern oder enden, sowie ihre Wirkungen; ausgenommen hiervon sind Vereinbarungen, deren Bekanntmachung der Gesellschaft erheblich schaden würde, es sei denn, die Gesellschaft ist zur Bekanntgabe derartiger Informationen aufgrund anderer Rechtsvorschriften ausdrücklich verpflichtet;“
  * § 243a Abs 1 Z 9: „Bestand und wesentlicher Inhalt von Entschädigungsvereinbarungen zwischen der Gesellschaft und ihren Vorstands- und Aufsichtsratsmitgliedern oder Arbeitnehmern für den Fall eines öffentlichen Übernahmeangebots.“
  * § 243a Abs 2: „Eine Gesellschaft nach § 189a Z 1 lit. a hat im Lagebericht darüber hinaus die wichtigsten Merkmale des internen Kontroll- und des Risikomanagementsystems im Hinblick auf den Rechnungslegungsprozess zu beschreiben.“
* **§ 243b UGB:**
  * § 243b Abs 1: „Große Gesellschaften nach § 221 Abs. 3 erster Satz, die Unternehmen von öffentlichem Interesse sind und am Abschlussstichtag das Kriterium erfüllen, im Jahresdurchschnitt (§ 221 Abs. 6) mehr als 500 Arbeitnehmer zu beschäftigen, haben in den Lagebericht Angaben zur Berichterstattung über Nachhaltigkeitsaspekte (Nachhaltigkeitsberichterstattung) klar erkennbar in einem dafür vorgesehenen Abschnitt aufzunehmen (Nachhaltigkeitserklärung).“
  * § 243b Abs 2 Satz 1: „Die Nachhaltigkeitsberichterstattung hat diejenigen Angaben zu enthalten, die für das Verständnis der Auswirkungen der Tätigkeiten der Gesellschaft auf Nachhaltigkeitsaspekte sowie das Verständnis der Auswirkungen von Nachhaltigkeitsaspekten auf Geschäftsverlauf, Geschäftsergebnis und Lage der Gesellschaft erforderlich sind.“
  * § 243b Abs 2 Satz 2: „Außerdem ist über das Verfahren zur Ermittlung der in den Lagebericht aufgenommenen Informationen zu berichten.“
  * § 243b Abs 3 Satz 1: „Die Nachhaltigkeitsberichterstattung hat zu umfassen:“
  * § 243b Abs 3 Z 1 Satz 1: „eine kurze Beschreibung von Geschäftsmodell und Strategie der Gesellschaft, einschließlich Angaben“
  * § 243b Abs 3 Z 1 lit a: „zur Widerstandsfähigkeit von Geschäftsmodell und Strategie gegenüber Risiken im Zusammenhang mit Nachhaltigkeitsaspekten;“
  * § 243b Abs 3 Z 1 lit b: „zu den Chancen im Zusammenhang mit Nachhaltigkeitsaspekten;“
  * § 243b Abs 3 Z 1 lit c: „zu der Art und Weise, einschließlich Durchführungsmaßnahmen und zugehörigen Finanz- und Investitionsplänen, wie die Gesellschaft beabsichtigt sicherzustellen, dass ihr Geschäftsmodell und ihre Strategie mit dem Übergang zu einer nachhaltigen Wirtschaft und der Begrenzung der Erderwärmung auf 1,5 °C im Einklang mit dem am 12. Dezember 2015 angenommenen Übereinkommen von Paris im Rahmen des Rahmenübereinkommens der Vereinten Nationen über Klimaänderungen (im Folgenden: Übereinkommen von Paris) und dem in der Verordnung (EU) 2021/1119 zur Schaffung des Rahmens für die Verwirklichung der Klimaneutralität und zur Änderung der Verordnungen (EG) Nr. 401/2009 und (EU) 2018/1999, ABl. Nr. L 243 vom 09.07.2021 S. 1, verankerten Ziel der Verwirklichung der Klimaneutralität bis 2050 vereinbar sind, und gegebenenfalls die Exposition der Gesellschaft gegenüber Aktivitäten mit Bezug zu Kohle, Öl und Gas;“
  * § 243b Abs 3 Z 1 lit d: „zu der Art und Weise, wie die Gesellschaft den Belangen ihrer Interessenträger und den Auswirkungen ihrer Tätigkeiten auf Nachhaltigkeitsaspekte in ihrem Geschäftsmodell und ihrer Strategie Rechnung trägt;“
  * § 243b Abs 3 Z 1 lit e: „zu der Art und Weise, wie die Strategie im Hinblick auf Nachhaltigkeitsaspekte umgesetzt wird;“
  * § 243b Abs 3 Z 2: „eine Beschreibung der zeitgebundenen Nachhaltigkeitsziele, die sich die Gesellschaft gesetzt hat, gegebenenfalls einschließlich der absoluten Ziele für die Verringerung der Treibhausgasemissionen mindestens für 2030 und 2050, eine Beschreibung der Fortschritte, die die Gesellschaft im Hinblick auf die Erreichung dieser Ziele erzielt hat, und eine Erklärung, ob die auf Umweltfaktoren bezogenen Ziele der Gesellschaft auf schlüssigen wissenschaftlichen Beweisen beruhen;“
  * § 243b Abs 3 Z 3: „eine Beschreibung der Rolle der Verwaltungs-, Leitungs- und Aufsichtsorgane im Zusammenhang mit Nachhaltigkeitsaspekten sowie ihres Fachwissens und ihrer Fähigkeiten zur Wahrnehmung dieser Rolle oder ihres Zugangs zu solchem Fachwissen und solchen Fähigkeiten;“
  * § 243b Abs 3 Z 4: „eine Beschreibung der Unternehmenspolitik in Bezug auf Nachhaltigkeitsaspekte;“
  * § 243b Abs 3 Z 5: „Angaben über das Vorhandensein von mit Nachhaltigkeitsaspekten verknüpften Anreizsystemen, die Mitgliedern der Verwaltungs-, Leitungs- und Aufsichtsorgane angeboten werden;“
  * § 243b Abs 3 Z 6 Satz 1: „eine Beschreibung“
  * § 243b Abs 3 Z 6 lit a: „des von der Gesellschaft mit Blick auf Nachhaltigkeitsaspekte durchgeführten Due-Diligence-Prozesses;“
  * § 243b Abs 3 Z 6 lit b: „der wichtigsten tatsächlichen oder potenziellen negativen Auswirkungen, die mit der eigenen Geschäftstätigkeit der Gesellschaft und mit ihrer Wertschöpfungskette, einschließlich ihrer Produkte und Dienstleistungen, ihrer Geschäftsbeziehungen und ihrer Lieferkette, verknüpft sind, und der Maßnahmen zur Ermittlung und Überwachung dieser Auswirkungen;“
  * § 243b Abs 3 Z 6 lit c: „jeglicher Maßnahmen der Gesellschaft zur Verhinderung, Minderung, Behebung oder Beendigung tatsächlicher oder potenzieller negativer Auswirkungen und des Erfolgs dieser Maßnahmen;“
  * § 243b Abs 3 Z 7: „eine Beschreibung der wichtigsten Risiken, denen die Gesellschaft im Zusammenhang mit Nachhaltigkeitsaspekten ausgesetzt ist, einschließlich einer Beschreibung der wichtigsten Abhängigkeiten in diesem Bereich, und der Handhabung dieser Risiken durch die Gesellschaft;“
  * § 243b Abs 3 Z 8: „Indikatoren, die für die unter Z 1 bis 7 genannten Angaben relevant sind.“
  * § 243b Abs 3 Schlussteil: „Die in diesem Absatz genannten Angaben haben gegebenenfalls Informationen über kurz-, mittel- und langfristige Zeiträume zu umfassen.“
  * § 243b Abs 4 Satz 1: „Die in Abs. 2 und 3 genannten Informationen haben gegebenenfalls Angaben zur eigenen Geschäftstätigkeit der Gesellschaft und – nach Maßgabe des § 243ba – zu ihrer Wertschöpfungskette, einschließlich Angaben zu ihren Produkten und Dienstleistungen, ihren Geschäftsbeziehungen und ihrer Lieferkette, zu enthalten.“
  * § 243b Abs 4 Satz 2: „Die Informationen haben gegebenenfalls auch Verweise auf andere gemäß § 243 in den Lagebericht aufgenommene Angaben und auf die im Jahresabschluss ausgewiesenen Beträge zu enthalten, einschließlich zusätzlicher Erläuterungen dazu.“
  * § 243b Abs 5 Satz 1: „In Ausnahmefällen können Informationen über künftige Entwicklungen oder Belange, über die Verhandlungen geführt werden, weggelassen werden, soweit“
  * § 243b Abs 5 Z 1: „eine solche Angabe nach vernünftiger unternehmerischer Beurteilung geeignet ist, der Geschäftslage der Gesellschaft ernsthaft zu schaden, und“
  * § 243b Abs 5 Z 2: „eine solche Nichtaufnahme ein den tatsächlichen Verhältnissen entsprechendes Verständnis des Geschäftsverlaufs, des Geschäftsergebnisses, der Lage der Gesellschaft sowie der Auswirkungen ihrer Tätigkeit nicht verhindert.“
  * § 243b Abs 6: „Die Gesellschaft hat die in Abs. 2 bis 4 genannten Informationen nach den von der Europäischen Kommission im Einklang mit Art. 29b der Bilanz-Richtlinie erlassenen delegierten Rechtsakten (Standards für die Nachhaltigkeitsberichterstattung) zu berichten.“
  * § 243b Abs 7 Satz 1: „Eine Gesellschaft ist von der Pflicht zur Nachhaltigkeitsberichterstattung befreit, wenn sie und ihre wesentlichen Tochterunternehmen einbezogen sind“
  * § 243b Abs 7 Z 1: „in den Konzernlagebericht eines Mutterunternehmens, das dem Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum unterliegt, der nach den Anforderungen der Art. 29 und Art. 29a der Bilanz-Richtlinie erstellt wurde, oder“
  * § 243b Abs 7 Z 2 Satz 1: „in die konsolidierte Nachhaltigkeitsberichterstattung eines in einem Drittland niedergelassenen Mutterunternehmens, die gemäß den nach Art. 29b der Bilanz-Richtlinie erlassenen Standards für die Nachhaltigkeitsberichterstattung oder in einer Weise erstellt wurde, die diesen Standards gleichwertig ist.“
  * § 243b Abs 7 Z 2 Satz 2: „Die Gleichwertigkeit muss in einem gemäß Art. 23 Abs. 4 Unterabsatz 3 der Richtlinie 2004/109/EG zur Harmonisierung der Transparenzanforderungen in Bezug auf Informationen über Emittenten, deren Wertpapiere zum Handel auf einem geregelten Markt zugelassen sind, und zur Änderung der Richtlinie 2001/34/EG, ABl. Nr. L 390 vom 31.12.2004 S. 38, erlassenen Durchführungsrechtsakt festgestellt sein.“
  * § 243b Abs 8 Satz 1: „Die Befreiung nach Abs. 7 tritt nur ein, wenn alle nachstehenden Voraussetzungen erfüllt sind:“
  * § 243b Abs 8 Z 1 Satz 1: „der Lagebericht der befreiten Tochtergesellschaft enthält folgende Informationen:“
  * § 243b Abs 8 Z 1 lit a: „Namen und Sitz des Mutterunternehmens, dessen Konzernlagebericht oder dessen konsolidierte Nachhaltigkeitsberichterstattung die in Abs. 7 genannten Informationen enthält, samt Weblinks zu diesen Dokumenten und zu dem Prüfungsurteil nach Art. 34 Abs. 1 Unterabsatz 2 lit. aa der Bilanz-Richtlinie oder zum Prüfungsurteil nach Z 2;“
  * § 243b Abs 8 Z 1 lit b: „die Information, dass die Gesellschaft von der Nachhaltigkeitsberichterstattung befreit ist;“
  * § 243b Abs 8 Z 2: „im Fall des Abs. 7 Z 2 hat ein nach dem anzuwendenden Recht dazu befugter Prüfer über die konsolidierte Nachhaltigkeitsberichterstattung ein Prüfungsurteil abgegeben;“
  * § 243b Abs 8 Z 3: „im Fall des Abs. 7 Z 2 wird die konsolidierte Nachhaltigkeitsberichterstattung samt dem Prüfungsurteil nach Z 2 unverzüglich gemäß § 280 Abs. 2 offengelegt;“
  * § 243b Abs 8 Z 4: „im Fall des Abs. 7 Z 2 sind die in Art. 8 der Verordnung (EU) 2020/852 über die Einrichtung eines Rahmens zur Erleichterung nachhaltiger Investitionen und zur Änderung der Verordnung (EU) 2019/2088, ABl. Nr. L 198 vom 22.06.2020 S. 13 (im Folgenden: Taxonomie-Verordnung), festgelegten Offenlegungen über die Tätigkeiten der befreiten Tochtergesellschaft und ihrer Tochterunternehmen entweder im Lagebericht der befreiten Tochtergesellschaft oder in der konsolidierten Nachhaltigkeitsberichterstattung des Mutterunternehmens aufgenommen.“
  * § 243b Abs 9: „Die Befreiung nach Abs. 7 darf von kapitalmarktorientierten Gesellschaften (§ 189a Z 1 lit. a), die groß im Sinne des § 221 Abs. 3 erster Satz sind, nicht in Anspruch genommen werden.“
  * § 243b Abs 10: „Gesellschaften, die zur Nachhaltigkeitsberichterstattung verpflichtet sind, haben ihren Lagebericht im in Art. 3 der Delegierten Verordnung (EU) 2019/815 der Kommission zur Ergänzung der Richtlinie 2004/109/EG des Europäischen Parlaments und des Rates im Hinblick auf technische Regulierungsstandards für die Spezifikation eines einheitlichen elektronischen Berichtsformats, ABl. Nr. L 143 vom 29.05.2019 S. 1, festgelegten einheitlichen elektronischen Berichtsformat aufzustellen und ihre Nachhaltigkeitsberichterstattung, einschließlich der Angaben nach Art. 8 der Taxonomie-Verordnung, gemäß dem in dieser Delegierten Verordnung festgelegten elektronischen Berichtsformat auszuzeichnen.“
* **§ 243ba UGB:**
  * § 243ba Abs 1: „Bei der Festlegung vertraglicher und sonstiger Vereinbarungen für die Berichterstattung über Nachhaltigkeitsinformationen darf ein Unternehmen ( … anfragendes Unternehmen … ) von einem Unternehmen in seiner Wertschöpfungskette, das am Abschlussstichtag das Kriterium erfüllt, im Jahresdurchschnitt (§ 221 Abs. 6) nicht mehr als 1.000 Arbeitnehmer zu beschäftigen ( … angefragtes Unternehmen … ), nicht verlangen, dass es Informationen bereitstellt, die über die in Anhang I der Empfehlung (EU) 2025/1710 der Kommission für einen Standard für die freiwillige Nachhaltigkeitsberichterstattung kleiner und mittlerer Unternehmen, ABl. L Nr. 2025/1710 vom 5.8.2025, geregelten Informationen hinausgehen.“
  * § 243ba Abs 2 Satz 1: „Vertragliche Bestimmungen, die Abs. 1 widersprechen, sind nicht bindend.“
  * § 243ba Abs 2 Satz 2: „Die Bindungswirkung des restlichen Vertrags bleibt davon unberührt.“
  * § 243ba Abs 3: „Ein anfragendes Unternehmen, das Informationen zum Zweck der Nachhaltigkeitsberichterstattung anfordert, die nicht unter die in Anhang I der in Abs. 1 genannten Empfehlung fallen, muss angefragte Unternehmen im Sinne des Abs. 1 darüber informieren, welche Informationen das sind und dass sie das Recht haben, die Bereitstellung dieser Informationen zu verweigern.“
  * § 243ba Abs 4: „Jedes angefragte Unternehmen im Sinne des Abs. 1 hat das Recht, die Bereitstellung von Informationen zu verweigern, die über die in Anhang I der in Abs. 1 genannten Empfehlung hinausgehen, wenn diese Informationen für die Zwecke der Nachhaltigkeitsberichterstattung angefordert werden.“
  * § 243ba Abs 5 Satz 1: „Die vorstehenden Absätze berühren nicht Informationsanfragen zu anderen Zwecken als der Nachhaltigkeitsberichterstattung, einschließlich der Anforderungen der Union an Unternehmen zur Durchführung eines Due-Diligence-Prozesses.“
  * § 243ba Abs 5 Satz 2: „Die vorstehenden Absätze erlegen Unternehmen in der Wertschöpfungskette weder eine Verpflichtung zur Bereitstellung von Informationen auf, die unter die in Anhang I der in Abs. 1 genannten Empfehlung fallen, noch implizieren sie eine solche Verpflichtung.“
  * § 243ba Abs 6: „Unternehmen, die Angaben zur Wertschöpfungskette machen, ohne Angaben von angefragten Unternehmen im Sinn des Abs. 1 einzuschließen, kommen damit ihrer Verpflichtung nach § 243b Abs. 4 nach.“
* **§ 243c UGB:**
  * § 243c Abs 1 Satz 1: „Eine Aktiengesellschaft, deren Aktien zum Handel auf einem geregelten Markt im Sinn des § 1 Z 2 BörseG 2018 zugelassen sind oder die ausschließlich andere Wertpapiere als Aktien auf einem solchen Markt emittiert und deren Aktien mit Wissen der Gesellschaft über ein multilaterales Handelssystem im Sinn des § 1 Z 24 WAG 2018 gehandelt werden, hat einen Corporate Governance-Bericht aufzustellen, der zumindest die folgenden Angaben enthält:“
  * § 243c Abs 1 Z 1: „die Nennung eines in Österreich oder am jeweiligen Börseplatz allgemein anerkannten Corporate Governance Kodex;“
  * § 243c Abs 1 Z 2: „die Angabe, wo dieser öffentlich zugänglich ist;“
  * § 243c Abs 1 Z 3: „soweit sie von diesem abweicht, eine Erklärung, in welchen Punkten und aus welchen Gründen diese Abweichung erfolgt;“
  * § 243c Abs 1 Z 4: „wenn sie beschließt, keinem Kodex im Sinn der Z 1 zu entsprechen, eine Begründung hiefür.“
  * § 243c Abs 2 Satz 1: „In diesem Bericht sind anzugeben:“
  * § 243c Abs 2 Z 1: „die Zusammensetzung und die Arbeitsweise des Vorstands und des Aufsichtsrats sowie seiner Ausschüsse;“
  * § 243c Abs 2 Z 2: „welche Maßnahmen zur Förderung von Frauen im Vorstand, im Aufsichtsrat und in leitenden Stellungen (§ 80 AktG) der Gesellschaft gesetzt wurden;“
  * § 243c Abs 2 Z 2a: „soweit es sich um eine börsenotierte Gesellschaft (§ 3 AktG) handelt, Informationen über die Fortschritte im Hinblick auf eine ausgewogenere Vertretung von Frauen und Männern in ihren Leitungsorganen;“
  * § 243c Abs 2 Z 3 Satz 1: „soweit es sich auch ohne Anwendung des § 221 Abs. 3 zweiter Satz um eine große Aktiengesellschaft handelt, eine Beschreibung des Diversitätskonzepts, das im Zusammenhang mit der Besetzung des Vorstands und des Aufsichtsrats der Gesellschaft in Bezug auf das Geschlecht sowie andere Aspekte wie beispielsweise Alter, Behinderungen oder Bildungs- und Berufshintergrund verfolgt wird, der Ziele dieses Diversitätskonzepts sowie der Art und Weise der Umsetzung dieses Konzepts und der Ergebnisse im Berichtszeitraum; wird kein derartiges Konzept angewendet, so ist dies zu begründen.“
  * § 243c Abs 2 Z 3 Satz 2: „Unternehmen, die der Pflicht zur Nachhaltigkeitsberichterstattung nach § 243b unterliegen, können diese Angaben in die Nachhaltigkeitsberichterstattung aufnehmen und im Corporate Governance-Bericht darauf verweisen.“
* **§ 243d UGB:**
  * § 243d Abs 1 Satz 1: „Große Gesellschaften und Unternehmen von öffentlichem Interesse, die in der mineralgewinnenden Industrie oder auf dem Gebiet des Holzeinschlags in Primärwäldern tätig sind, haben jährlich einen Bericht über Zahlungen an staatliche Stellen zu erstellen.“
  * § 243d Abs 1 Satz 2: „Gesellschaften, bei denen die Zahlungen an staatliche Stellen im konsolidierten Bericht eines Mutterunternehmens mit Sitz in einem Mitgliedstaat der Europäischen Union oder einem Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum enthalten sind, der nach den Anforderungen des Art. 44 der Bilanz-Richtlinie erstellt und offengelegt wurde, sind davon befreit, wenn sie im Anhang des Jahresabschlusses angeben, bei welchem Unternehmen sie in den konsolidierten Bericht einbezogen sind und wo dieser erhältlich ist.“
  * § 243d Abs 2 Satz 1: „Als Tätigkeit in der mineralgewinnenden Industrie ist eine Tätigkeit auf dem Gebiet der Exploration, Prospektion, Entdeckung, Weiterentwicklung und Gewinnung von Mineralien, Erdöl- oder Erdgasvorkommen oder anderen Stoffen in den Wirtschaftszweigen zu verstehen, die in Abschnitt B Abteilungen 05 bis 08 von Anhang I der Verordnung (EG) Nr. 1893/2006 des Europäischen Parlaments und des Rates vom 20. Dezember 2006 zur Aufstellung der statistischen Systematik der Wirtschaftszweige NACE Revision 2 und zur Änderung der Verordnung (EWG) Nr. 3037/90 des Rates sowie einiger Verordnungen der EG über bestimmte Bereiche der Statistik, ABl. Nr. L 393 vom 30. 12. 2006 S. 1, aufgeführt sind.“
  * § 243d Abs 2 Satz 2: „Primärwälder sind natürlich regenerierte Wälder mit einheimischen Arten, in denen es keine deutlich sichtbaren Anzeichen für menschliche Eingriffe gibt und die ökologischen Prozesse nicht wesentlich gestört sind.“
  * § 243d Abs 3 Satz 1: „Im Bericht sind Geld- und Sachleistungen auszuweisen, die für die Tätigkeit in der mineralgewinnenden Industrie oder auf dem Gebiet des Holzeinschlags in Primärwäldern an eine staatliche Stelle je Geschäftsjahr geleistet werden.“
  * § 243d Abs 3 Satz 2: „Staatliche Stellen sind nationale, regionale oder lokale staatliche Behörden oder von solchen kontrollierte Abteilungen, Agenturen oder im Sinn des § 244 beherrschte Unternehmen.“
  * § 243d Abs 3 Satz 3: „Es ist der Gesamtwert der Leistungen im Geschäftsjahr je staatlicher Stelle anzugeben und zusätzlich aufzugliedern, welcher Gesamtbetrag jeweils entfällt auf“
  * § 243d Abs 3 Z 1: „Produktionszahlungsansprüche,“
  * § 243d Abs 3 Z 2: „Steuern, die auf die Erträge, die Produktion oder die Gewinne von Unternehmen erhoben werden, ausgenommen Steuern, die auf den Verbrauch erhoben werden (wie etwa Umsatzsteuern), Lohnsteuern oder vom Umsatz abhängige Steuern,“
  * § 243d Abs 3 Z 3: „Nutzungsentgelte,“
  * § 243d Abs 3 Z 4: „Dividenden,“
  * § 243d Abs 3 Z 5: „Unterzeichnungs-, Entdeckungs- und Produktionsboni,“
  * § 243d Abs 3 Z 6: „Lizenz-, Miet- und Zugangsgebühren sowie sonstige Gegenleistungen für Lizenzen und/oder Konzessionen und“
  * § 243d Abs 3 Z 7: „Beiträge für die Verbesserung der Infrastruktur.“
  * § 243d Abs 4 Satz 1: „Wenn die Leistungen für ein bestimmtes Projekt gewidmet sind, ist anzugeben, welcher Teil der gemäß Abs. 3 anzugebenden Beträge auf das Projekt entfällt.“
  * § 243d Abs 4 Satz 2: „Zusätzlich ist der Gesamtwert der Leistungen für das Projekt anzugeben.“
  * § 243d Abs 4 Satz 3: „Als Projekt ist die Gesamtheit der operativen Tätigkeiten anzusehen, die sich nach einer einzigen Vereinbarung oder nach mehreren inhaltlich miteinander verbundenen Vereinbarungen richten, welche die Grundlage für die Leistungen nach Abs. 3 bildet oder bilden.“
  * § 243d Abs 5 Satz 1: „Leistungen, deren Gegenwert im Geschäftsjahr unter 100.000 Euro liegt, müssen nicht ausgewiesen werden.“
  * § 243d Abs 5 Satz 2: „Im Falle einer bestehenden Vereinbarung über regelmäßige Leistungen ist auf den Gesamtbetrag der verbundenen regelmäßigen Leistungen im Berichtszeitraum abzustellen.“
  * § 243d Abs 5 Satz 3: „Wenn bei einer Aufgliederung nach Art der Leistung und nach Projekten einzelne Leistungen wegen Unterschreitens der Grenze von 100.000 Euro nicht ausgewiesen werden, sodass die Summe der aufgegliederten Einzelleistungen den anzugebenden Gesamtbetrag nicht erreicht, so ist gesondert auf die Inanspruchnahme dieser Erleichterung hinzuweisen.“
  * § 243d Abs 5 Satz 4: „Hat eine zur Erstellung eines Berichts verpflichtete Gesellschaft in einem Berichtszeitraum an keine staatliche Stelle berichtspflichtige Zahlungen geleistet, so hat sie im Bericht nur anzugeben, dass eine Geschäftstätigkeit in der mineralgewinnenden Industrie oder auf dem Gebiet des Holzeinschlags in Primärwäldern ausgeübt wurde, ohne dass berichtspflichtige Zahlungen geleistet wurden.“
  * § 243d Abs 6 Satz 1: „Bei der Angabe der Leistungen wird auf den Inhalt der betreffenden Zahlung oder Tätigkeit und nicht auf deren Form Bezug genommen.“
  * § 243d Abs 6 Satz 2: „Zahlungen und Tätigkeiten dürfen nicht künstlich mit dem Ziel aufgeteilt oder zusammengefasst werden, die Anwendung dieser Bestimmung zu umgehen.“
  * § 243d Abs 6 Satz 3: „Soweit Sachleistungen erbracht werden, sind ihr Wert und, wenn möglich, ihr Umfang anzugeben.“
  * § 243d Abs 6 Satz 4: „Ergänzende Erläuterungen sind beizufügen, um darzulegen, wie ihr Wert festgelegt worden ist.“
  * § 243d Abs 7 Satz 1: „Ist eine staatliche Stelle stimmberechtigter Anteilsinhaber der Gesellschaft, so müssen gezahlte Dividenden oder Gewinnanteile nur berücksichtigt werden, wenn sie“
  * § 243d Abs 7 Z 1: „nicht unter denselben Bedingungen wie an andere Anteilsinhaber mit vergleichbaren Anteilen gleicher Gattung gezahlt wurden oder“
  * § 243d Abs 7 Z 2: „anstelle von Produktionsrechten oder Nutzungsentgelten gezahlt wurden.“
  * § 243d Abs 8 Satz 1: „Unternehmen, die einen Bericht nach gleichwertigen Berichtspflichten eines Drittlands erstellen und gemäß § 277 in deutscher Sprache oder in einer in internationalen Finanzkreisen gebräuchlichen Sprache offenlegen, sind von der Erstellung eines Berichts nach Abs. 1 ausgenommen.“
  * § 243d Abs 8 Satz 2: „Ob die Berichtspflichten eines Drittlands gleichwertig sind, ist nach den aufgrund des Art. 47 der Bilanz-Richtlinie ergangenen Durchführungsrechtsakten zu beurteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 243, 243a, 243b, 243ba, 243c, 243d (je 0 Treffer; 0 Treffer heißt nur, dass unter „UGB §…“ nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine: Es gibt keine Rechtsprechung zu diesen Paragraphen.

## Befunde

* **Pflicht oder Entlastung als `Regelungslage`:** Die Absätze des Lageberichts bestimmen meist, wer etwas angeben muss. Wo die Voraussetzung fehlt, sagt die Stelle nichts (`Regelungslage.nichtGeregelt`); nur wo der Text ausdrücklich ausnimmt, steht `Regelungslage.ausgeschlossen` (§ 243b Abs 9, § 243d Abs 1 Satz 2, Abs 8).
* **Große Gesellschaft nach § 221 Abs 3 erster Satz (§ 243b Abs 1, `nachhaltigkeitsberichtPflicht`):** Der erste Satz kennt nur die Merkmale; die Regel für Unternehmen von öffentlichem Interesse steht im zweiten Satz. Das Modell rechnet deshalb die Größenklasse mit `oeffentlichesInteresse := false` und verlangt das öffentliche Interesse gesondert.
* **Befreiung nach § 243b Abs 7 bis 9 (`befreiung`):** Abs 7 sagt „befreit, wenn“, Abs 8 „tritt nur ein, wenn alle nachstehenden Voraussetzungen erfüllt sind“, Abs 9 verbietet die Inanspruchnahme für große kapitalmarktorientierte Gesellschaften. Das Modell lässt die Befreiung nur zu, wenn Abs 7 und Abs 8 vollständig erfüllt sind und Abs 9 nicht eingreift; fehlt eine Voraussetzung des Abs 8, ist sie ausgeschlossen, fehlt Abs 7, sagt das Gesetz nichts.
* **Corporate-Governance-Bericht ohne Kodex (§ 243c Abs 1 Z 4, `kodexAngaben`):** Das Gesetz sagt nicht, ob bei einer Entscheidung gegen jeden Kodex die Angaben nach Z 1 bis 3 entfallen. Das Modell verlangt dann nur die Begründung; Z 1 und 2 setzen einen Kodex voraus, Z 3 eine Abweichung davon.
* **Dividenden an staatliche Stellen (§ 243d Abs 7, `dividendeBerichten`):** „nur … wenn“: Treffen weder Z 1 noch Z 2 zu, bleibt die Dividende unberücksichtigt (`nein`); treffen sie zu, folgt daraus allein nichts (`offen`).
* **Die Wertungen** („ausgewogen und umfassend“, „wesentlich“, „möglichst getreues Bild“, „künstlich aufgeteilt“) liefert der Aufrufer; Vorgabe ist nur `Wertung.offen`.

**Annahmen:** Beträge in Cent, die Grenze von § 243d Abs 5 sind 10 000 000 Cent (100 000 Euro). Die Größenklasse und die Merkmale (`Rechnungslegung.Merkmale`) liefert der Aufrufer. Ein Unternehmen von öffentlichem Interesse gilt nach § 221 Abs 3 zweiter Satz als groß (`Klasse.gross`). Die Rechtsform ist `Rechtsform.ag`, `Rechtsform.gmbh` oder `Rechtsform.andere`.

## Nicht modelliert

* Der Inhalt der geforderten Angaben (zum Beispiel was eine „ausgewogene Analyse“ oder die Nachhaltigkeitsangaben im Einzelnen enthalten): Das Modell sagt nur, ob und wann sie zu machen sind.
* Die Standards der Europäischen Kommission für die Nachhaltigkeitsberichterstattung (§ 243b Abs 6) und das einheitliche elektronische Berichtsformat (§ 243b Abs 10): Verweise auf Rechtsakte der Union.
* Die Begriffsbestimmungen des § 243d Abs 2 (mineralgewinnende Industrie, Primärwälder) und die Hinweise auf Inhalt, Wertangabe und Erläuterung in § 243d Abs 4 Satz 3 und Abs 6 Satz 1, 3 und 4.
* Klarstellungen ohne eigene Rechtsfolge (§ 243ba Abs 5).

@nicht-modelliert 10001702/p243b/abs6: Verweis auf delegierte Rechtsakte der Union (Standards für die Nachhaltigkeitsberichterstattung): Der Inhalt liegt außerhalb dieses Gesetzes.
@nicht-modelliert 10001702/p243b/abs10: Verweis auf die Delegierte Verordnung (EU) 2019/815 und das elektronische Berichtsformat: technische Vorgabe, nicht Teil dieses Gesetzes.
@nicht-modelliert 10001702/p243ba/abs5: Klarstellung, dass die Absätze andere Informationsanfragen nicht berühren und keine Verpflichtung für Unternehmen der Wertschöpfungskette begründen: keine eigene Rechtsfolge.
@nicht-modelliert 10001702/p243d/abs2: Begriffsbestimmungen (mineralgewinnende Industrie nach NACE, Primärwälder): Die Abgrenzung liefert der Aufrufer als Eingabe `taetig`.
@nicht-modelliert 10001702/p243d/abs4/satz3: Begriffsbestimmung des Projekts: Die Zuordnung liefert der Aufrufer.
@nicht-modelliert 10001702/p243d/abs6/satz1: Inhalt vor Form: Auslegungsregel ohne eigene Rechtsfolge.
@nicht-modelliert 10001702/p243d/abs6/satz3: Wert und Umfang von Sachleistungen: Inhalt der Angabe.
@nicht-modelliert 10001702/p243d/abs6/satz4: Erläuterungen zur Wertfestsetzung: Inhalt der Angabe.

## Mutationstest

Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen (`darstellungGenuegt`, `inhaltGenuegt`, `weglassenZulaessig`, `voraussetzungenAbs8`, `staatlicheStelle`), sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. Die Überlebenden in `pflichtbestandteile` und `aufgliederung` (ein Element durch ein anderes ersetzt) tötet jetzt `lagebericht_listen_ohne_doppelte`, die Überlebenden in `immaterielleRessourcen` und `kontrollsystemBeschreiben` der Satz `lagebericht_ressourcen_und_kontrollsystem`.

Für Definitionen ohne gültigen Werkzeugmutanten wurde je ein Mutant von Hand gebildet und geprüft, dass ein Satz bricht: `indikatorenAnalyse` (Wertung verneint), `eingehenPflicht` (Gegenstände Z 1 bis 4 nicht geregelt), `steuerBerichtspflichtig` (Ertragsteuern ausgeschlossen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 243 bis 243d UGB (Lagebericht, Nachhaltigkeitsberichterstattung, Corporate-Governance-Bericht, Zahlungen an staatliche Stellen) | `lagebericht_nachhaltigkeit_pflicht`, `lagebericht_befreiung`, `lagebericht_wertschoepfungskette`, `lagebericht_corporate_governance`, `lagebericht_zahlungen_pflicht`, `lagebericht_zahlungen_grenze`, `lagebericht_zahlungen_umgehung_dividende`


namespace AustrianLawLean.UGB.LageberichtPflichten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse Merkmale klasse)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage Rechtsform wennDann nurWenn nichtKlein)

/-! ## § 243: Lagebericht -/

/-- Abs 1: Der Geschäftsverlauf und die Lage sind so darzustellen, dass ein möglichst getreues Bild vermittelt wird, und die wesentlichen Risiken und Ungewissheiten sind zu beschreiben. Beide Anforderungen sind Wertungen des Aufrufers; das Ergebnis ist die Verbindung.
    @key 10001702/p243/abs1 -/
def darstellungGenuegt (getreuesBild risikenBeschrieben : Wertung) : Wertung := Wertung.und getreuesBild risikenBeschrieben

/-- Abs 2 Satz 1 und 2: Die Analyse ist ausgewogen und umfassend, dem Umfang und der Komplexität angemessen (Wertung des Aufrufers); die Pflicht, auf die wichtigsten finanziellen Leistungsindikatoren einzugehen, hängt von Größe und Komplexität ab (Wertung).
    @key 10001702/p243/abs2/satz1, 10001702/p243/abs2/satz2 -/
def indikatorenAnalyse (groesseUndKomplexitaetErfordern : Wertung) : Regelungslage := wennDann groesseUndKomplexitaetErfordern

/-- Die Gesellschaft nach § 243b Abs 1 erster Satz: große Gesellschaft nach § 221 Abs 3 erster Satz (also ohne die Regel des zweiten Satzes für Unternehmen von öffentlichem Interesse), Unternehmen von öffentlichem Interesse, im
    Jahresdurchschnitt mehr als 500 Arbeitnehmer.
    @key 10001702/p243b/abs1 -/
def nachhaltigkeitsberichtPflicht (m : Merkmale) (oeffentlichesInteresse : Bool) : Bool :=
  decide (klasse { m with oeffentlichesInteresse := false } = .gross) && oeffentlichesInteresse && decide (500 < m.arbeitnehmer)

/-- Abs 2a: Bei Gesellschaften nach § 243b Abs 1 erster Satz sind Informationen über die wichtigsten immateriellen Ressourcen zu geben, von denen das Geschäftsmodell grundlegend abhängt; für andere sagt die Stelle nichts.
    @key 10001702/p243/abs2a -/
def immaterielleRessourcen (m : Merkmale) (oeffentlichesInteresse : Bool) (geschaeftsmodellAbhaengig : Wertung) : Regelungslage :=
  if nachhaltigkeitsberichtPflicht m oeffentlichesInteresse then wennDann geschaeftsmodellAbhaengig else .nichtGeregelt

/-- Der Gegenstand, auf den der Lagebericht nach Abs 3 einzugehen hat. -/
inductive Gegenstand where
  /-- Z 1: die voraussichtliche Entwicklung. -/
  | entwicklung
  /-- Z 2: Forschung und Entwicklung. -/
  | forschung
  /-- Z 3: der Bestand an eigenen Anteilen (Satz 1) und Erwerb oder Veräußerung im Geschäftsjahr (Satz 2). -/
  | eigeneAnteile
  /-- Z 4: Zweigniederlassungen. -/
  | zweigniederlassungen
  /-- Z 5: Finanzinstrumente, sofern wesentlich. -/
  | finanzinstrumente
  deriving DecidableEq, Repr

/-- Abs 3: Der Lagebericht hat auf die Gegenstände Z 1 bis 4 einzugehen und auf die Verwendung von Finanzinstrumenten nur, sofern sie für die Beurteilung wesentlich ist (Z 5; dann sind Risikomanagementziele und -methoden und bestehende Risiken anzugeben).
    @key 10001702/p243/abs3 -/
def eingehenPflicht (wesentlichFuerBeurteilung : Wertung) : Gegenstand → Regelungslage
  | .finanzinstrumente => wennDann wesentlichFuerBeurteilung
  | _ => .besteht

/-- Abs 4: Kleine Gesellschaften mit beschränkter Haftung brauchen den Lagebericht nicht aufzustellen: Das gilt für `Rechtsform.gmbh` und die Klassen `Klasse.kleinst` und `Klasse.klein`; für Aktiengesellschaften und andere Rechtsformen sagt die Stelle nichts.
    @key 10001702/p243/abs4 -/
def lageberichtEntbehrlich (r : Rechtsform) (k : Klasse) : Regelungslage := if r = .gmbh ∧ ¬ nichtKlein k then .besteht else .nichtGeregelt

/-- Abs 5: Für große Kapitalgesellschaften, die nicht der Pflicht nach § 243b unterliegen, umfasst die Analyse auch die wichtigsten nichtfinanziellen Leistungsindikatoren, einschließlich Informationen über Umwelt- und Arbeitnehmerbelange; sonst sagt die Stelle nichts.
    @key 10001702/p243/abs5 -/
def nichtfinanzielleIndikatoren (k : Klasse) (unterliegtParagraph243b : Bool) : Regelungslage := if k = .gross && !unterliegtParagraph243b then .besteht else .nichtGeregelt

/-! ## § 243a: Börsennotierte Aktiengesellschaften -/

/-- Abs 1 Satz 1, die Gesellschaften, die zusätzliche Angaben im Lagebericht machen müssen (und nach § 243c Abs 1 einen Corporate-Governance-Bericht aufstellen): Aktiengesellschaften, deren Aktien zum Handel auf einem geregelten Markt zugelassen sind, oder die
    ausschließlich andere Wertpapiere als Aktien auf einem solchen Markt emittieren und deren Aktien mit Wissen der Gesellschaft über ein multilaterales Handelssystem gehandelt werden.
    @key 10001702/p243a/abs1/satz1, 10001702/p243c/abs1/satz1 -/
def boersenlage (r : Rechtsform) (aktienZugelassen ausschliesslichAndereWertpapiere aktienMultilateralGehandelt : Bool) : Bool :=
  decide (r = .ag) && (aktienZugelassen || (ausschliesslichAndereWertpapiere && aktienMultilateralGehandelt))

/-- Abs 1 Z 1 bis 9: Die Pflichtangaben im Lagebericht einer solchen Gesellschaft; für andere Gesellschaften sagt die Stelle nichts.
    @key 10001702/p243a/abs1/z1, 10001702/p243a/abs1/z2, 10001702/p243a/abs1/z3, 10001702/p243a/abs1/z4, 10001702/p243a/abs1/z5, 10001702/p243a/abs1/z6, 10001702/p243a/abs1/z7, 10001702/p243a/abs1/z9 -/
def boersenAngabenPflicht (boersenlage : Bool) : Regelungslage := if boersenlage then .besteht else .nichtGeregelt

/-- Abs 1 Z 3: Anzugeben sind direkte oder indirekte Beteiligungen am Kapital, die zumindest 10 vom Hundert (100 Promille) betragen.
    @key 10001702/p243a/abs1/z3 -/
def beteiligungAnzugeben (promille : Nat) : Bool := decide (100 ≤ promille)

/-- Abs 1 Z 8: Bedeutende Vereinbarungen für den Fall des Kontrollwechsels sind anzugeben, ausgenommen, deren Bekanntmachung der Gesellschaft erheblich schaden würde, es sei denn, die Gesellschaft ist zur Bekanntgabe aufgrund anderer Rechtsvorschriften ausdrücklich verpflichtet.
    @key 10001702/p243a/abs1/z8 -/
def kontrollwechselVereinbarungAnzugeben (schadenErheblich : Wertung) (anderweitigVerpflichtet : Bool) : Wertung :=
  if anderweitigVerpflichtet then .ja else Wertung.nicht schadenErheblich

/-- Abs 2: Eine Gesellschaft nach § 189a Z 1 lit a (zum Handel auf einem geregelten Markt zugelassen: `OeffentlichesInteresse.geregelterMarkt`) hat die wichtigsten Merkmale des internen Kontroll- und Risikomanagementsystems zu beschreiben; für andere sagt die Stelle nichts.
    @key 10001702/p243a/abs2 -/
def kontrollsystemBeschreiben (u : AustrianLawLean.UGB.RechnungslegungBegriffe.OeffentlichesInteresse) : Regelungslage := if u.geregelterMarkt then .besteht else .nichtGeregelt

/-! ## § 243b: Nachhaltigkeitsberichterstattung -/

/-- Die Pflichtbestandteile nach Abs 3 Z 1 bis 8. -/
inductive Bestandteil where
  | geschaeftsmodellStrategie
  | zeitgebundeneZiele
  | organe
  | unternehmenspolitik
  | anreizsysteme
  | dueDiligence
  | risiken
  | indikatoren
  deriving DecidableEq, Repr

/-- Abs 3 Satz 1: Die Nachhaltigkeitsberichterstattung hat die Bestandteile Z 1 bis 8 zu umfassen.
    @key 10001702/p243b/abs3/satz1, 10001702/p243b/abs3/z1, 10001702/p243b/abs3/z2, 10001702/p243b/abs3/z3, 10001702/p243b/abs3/z4, 10001702/p243b/abs3/z5, 10001702/p243b/abs3/z6, 10001702/p243b/abs3/z7, 10001702/p243b/abs3/z8, 10001702/p243b/abs3/s1 -/
def pflichtbestandteile : List Bestandteil :=
  [.geschaeftsmodellStrategie, .zeitgebundeneZiele, .organe, .unternehmenspolitik, .anreizsysteme, .dueDiligence, .risiken, .indikatoren]

/-- Abs 2 Satz 1 und 2 und Abs 4: Der Inhalt der Angaben (Verständnis der Auswirkungen, Verfahren der Ermittlung, Angaben zur Wertschöpfungskette) ist eine Wertung des Aufrufers: Alle Anforderungen müssen erfüllt sein.
    @key 10001702/p243b/abs2/satz1, 10001702/p243b/abs2/satz2, 10001702/p243b/abs4/satz1, 10001702/p243b/abs4/satz2 -/
def inhaltGenuegt (verstaendnis verfahren wertschoepfungskette : Wertung) : Wertung := Wertung.und (Wertung.und verstaendnis verfahren) wertschoepfungskette

/-- Abs 5: In Ausnahmefällen können Informationen über künftige Entwicklungen oder Belange, über die Verhandlungen geführt werden, weggelassen werden, soweit eine Angabe der Geschäftslage ernsthaft schaden würde (Z 1) und die Nichtaufnahme ein den tatsächlichen
    Verhältnissen entsprechendes Verständnis nicht verhindert (Z 2): Beide Voraussetzungen sind erforderlich, damit das Weglassen zulässig ist (`nein`, wenn eine fehlt; sonst nur `offen`, weil es sich um einen Ausnahmefall handeln muss).
    @key 10001702/p243b/abs5/satz1, 10001702/p243b/abs5/z1, 10001702/p243b/abs5/z2 -/
def weglassenZulaessig (ausnahmefall ernstlicherSchaden verstaendnisNichtVerhindert : Wertung) : Wertung :=
  nurWenn (Wertung.und ausnahmefall (Wertung.und ernstlicherSchaden verstaendnisNichtVerhindert))

/-- Abs 8: Die Voraussetzungen der Befreiung: Z 1 (Lagebericht der Tochtergesellschaft enthält die Angaben), im Fall des Abs 7 Z 2 außerdem Z 2 bis 4; alle vier gelten als zugleich erforderlich. -/
def voraussetzungenAbs8 (z1 z2 z3 z4 : Wertung) : Wertung := Wertung.und (Wertung.und z1 z2) (Wertung.und z3 z4)

/-- Abs 7 bis 9: Die Befreiung von der Nachhaltigkeitsberichterstattung. Nach Abs 9 darf sie von kapitalmarktorientierten Gesellschaften, die groß sind, nicht in Anspruch genommen werden (`ausgeschlossen`); nach Abs 8 tritt sie nur ein, wenn alle Voraussetzungen erfüllt sind
    (fehlt eine: `ausgeschlossen`); Abs 7 nennt die Einbeziehung in den Konzernlagebericht oder die konsolidierte Berichterstattung. Sind Abs 7 und Abs 8 erfüllt, besteht die Befreiung (`besteht`); ist Abs 7 nicht erfüllt, sagt das Gesetz nichts (`nichtGeregelt`).
    @key 10001702/p243b/abs7/satz1, 10001702/p243b/abs7/z1, 10001702/p243b/abs7/z2/satz1, 10001702/p243b/abs7/z2/satz2, 10001702/p243b/abs8/satz1, 10001702/p243b/abs8/z1/satz1, 10001702/p243b/abs8/z1/lita, 10001702/p243b/abs8/z1/litb, 10001702/p243b/abs8/z2, 10001702/p243b/abs8/z3, 10001702/p243b/abs8/z4, 10001702/p243b/abs9 -/
def befreiung (kapitalmarktorientiertUndGross : Bool) (abs7Erfuellt abs8Erfuellt : Wertung) : Regelungslage :=
  if kapitalmarktorientiertUndGross then .ausgeschlossen
  else if abs8Erfuellt = .nein then .ausgeschlossen
  else match abs7Erfuellt, abs8Erfuellt with
    | .ja, .ja => .besteht
    | .nein, _ => .nichtGeregelt
    | _, _ => .offen

/-! ## § 243ba: Begrenzung der Berichtspflicht über die Wertschöpfungskette -/

/-- Abs 1: Das anfragende Unternehmen darf von einem angefragten Unternehmen (am Abschlussstichtag im Jahresdurchschnitt nicht mehr als 1000 Arbeitnehmer) nicht verlangen, Informationen bereitzustellen, die über die Empfehlung (EU) 2025/1710 hinausgehen; sonst sagt die Stelle nichts.
    @key 10001702/p243ba/abs1 -/
def verlangenUnzulaessig (arbeitnehmerAngefragt : Nat) (gehtueberEmpfehlungHinaus : Bool) : Regelungslage :=
  if arbeitnehmerAngefragt ≤ 1000 ∧ gehtueberEmpfehlungHinaus = true then .ausgeschlossen else .nichtGeregelt

/-- Wirkung einer Vertragsbestimmung. -/
inductive Bindung where
  | bindend
  | nichtBindend
  deriving DecidableEq, Repr

/-- Abs 2: Vertragliche Bestimmungen, die Abs 1 widersprechen, sind nicht bindend; die Bindungswirkung des restlichen Vertrags bleibt unberührt.
    @key 10001702/p243ba/abs2/satz1, 10001702/p243ba/abs2/satz2 -/
def bestimmungBindung (widerspruchZuAbs1 : Bool) : Bindung := if widerspruchZuAbs1 then .nichtBindend else .bindend

/-- Abs 2 Satz 2: Der restliche Vertrag bleibt bindend, auch wenn eine Bestimmung nicht bindet.
    @key 10001702/p243ba/abs2/satz2 -/
def restvertragBindung (_widerspruchZuAbs1 : Bool) : Bindung := .bindend

/-- Abs 3: Ein anfragendes Unternehmen, das Informationen anfordert, die nicht unter Anhang I der Empfehlung fallen, muss das angefragte Unternehmen informieren, welche das sind und dass es das Recht hat, die Bereitstellung zu verweigern.
    @key 10001702/p243ba/abs3 -/
def informationspflicht (arbeitnehmerAngefragt : Nat) (nichtUnterAnhangI : Bool) : Regelungslage :=
  if arbeitnehmerAngefragt ≤ 1000 ∧ nichtUnterAnhangI = true then .besteht else .nichtGeregelt

/-- Abs 4: Jedes angefragte Unternehmen hat das Recht, die Bereitstellung von Informationen zu verweigern, die über Anhang I der Empfehlung hinausgehen, wenn sie für die Nachhaltigkeitsberichterstattung angefordert werden.
    @key 10001702/p243ba/abs4 -/
def verweigerungsrecht (arbeitnehmerAngefragt : Nat) (ueberAnhangI fuerNachhaltigkeitsberichterstattung : Bool) : Regelungslage :=
  if arbeitnehmerAngefragt ≤ 1000 ∧ ueberAnhangI = true ∧ fuerNachhaltigkeitsberichterstattung = true then .besteht else .nichtGeregelt

/-- Abs 6: Unternehmen, die Angaben zur Wertschöpfungskette machen, ohne Angaben von angefragten Unternehmen einzuschließen, kommen damit ihrer Verpflichtung nach § 243b Abs 4 nach.
    @key 10001702/p243ba/abs6 -/
def pflichtNachParagraph243bAbs4Erfuellt (angabenZurWertschoepfungskette : Bool) : Regelungslage := if angabenZurWertschoepfungskette then .besteht else .nichtGeregelt

/-! ## § 243c: Corporate Governance-Bericht -/

/-- Die Angaben des Berichts nach Abs 1 und 2. -/
inductive CgAngabe where
  | kodexNennung
  | kodexFundstelle
  | abweichungErklaerung
  | keinKodexBegruendung
  | zusammensetzungArbeitsweise
  | frauenfoerderung
  | fortschrittGeschlechter
  | diversitaetskonzept
  deriving DecidableEq, Repr

/-- Abs 1 Z 1 bis 4: Wenn die Gesellschaft einem Kodex folgt, nennt der Bericht den Kodex (Z 1) und die Fundstelle (Z 2), bei einer Abweichung die Punkte und Gründe (Z 3); beschließt sie, keinem Kodex zu entsprechen, begründet sie das (Z 4).
    @key 10001702/p243c/abs1/z1, 10001702/p243c/abs1/z2, 10001702/p243c/abs1/z3, 10001702/p243c/abs1/z4 -/
def kodexAngaben (folgtKodex weichtAb : Bool) : List CgAngabe :=
  if folgtKodex then [.kodexNennung, .kodexFundstelle] ++ (if weichtAb then [.abweichungErklaerung] else []) else [.keinKodexBegruendung]

/-- Abs 2: Anzugeben sind Z 1 (Zusammensetzung und Arbeitsweise) und Z 2 (Frauenförderung) immer, Z 2a (Fortschritte) bei börsenotierten Gesellschaften im Sinn des § 3 AktG, Z 3 (Diversitätskonzept) bei einer großen Aktiengesellschaft auch ohne Anwendung des § 221 Abs 3 zweiter Satz.
    @key 10001702/p243c/abs2/satz1, 10001702/p243c/abs2/z1, 10001702/p243c/abs2/z2, 10001702/p243c/abs2/z2a, 10001702/p243c/abs2/z3/satz1 -/
def berichtsangaben (boersenotiert grossOhneParagraph221Abs3Satz2 : Bool) : List CgAngabe :=
  [.zusammensetzungArbeitsweise, .frauenfoerderung] ++ (if boersenotiert then [.fortschrittGeschlechter] else []) ++ (if grossOhneParagraph221Abs3Satz2 then [.diversitaetskonzept] else [])

/-- Abs 2 Z 3 Satz 2: Unternehmen, die der Pflicht nach § 243b unterliegen, können diese Angaben in die Nachhaltigkeitsberichterstattung aufnehmen und im Bericht darauf verweisen.
    @key 10001702/p243c/abs2/z3/satz2 -/
def verweisZulaessig (unterliegtParagraph243b : Bool) : Regelungslage := if unterliegtParagraph243b then .besteht else .nichtGeregelt

/-! ## § 243d: Bericht über Zahlungen an staatliche Stellen -/

/-- Abs 1 Satz 1 und 2 und Abs 8: Große Gesellschaften und Unternehmen von öffentlichem Interesse (im Modell: `Klasse.gross`, da diese als groß gelten), die in der mineralgewinnenden Industrie oder auf dem Gebiet des Holzeinschlags in Primärwäldern tätig sind,
    haben jährlich einen Bericht zu erstellen. Befreit sind Gesellschaften, deren Zahlungen im konsolidierten Bericht eines Mutterunternehmens enthalten sind, wenn sie im Anhang angeben, wo dieser erhältlich ist (Satz 2), und Unternehmen mit einem gleichwertigen Drittlandsbericht (Abs 8); für andere sagt die Stelle nichts.
    @key 10001702/p243d/abs1/satz1, 10001702/p243d/abs1/satz2, 10001702/p243d/abs8/satz1, 10001702/p243d/abs8/satz2 -/
def zahlungsberichtPflicht (k : Klasse) (taetig befreitAbs1Satz2 befreitAbs8 : Bool) : Regelungslage :=
  if k = .gross ∧ taetig = true then (if befreitAbs1Satz2 || befreitAbs8 then .ausgeschlossen else .besteht) else .nichtGeregelt

/-- Abs 3 Satz 3 Z 1 bis 7: Die Aufgliederung der Gesamtwerte. -/
inductive Zahlungsart where
  | produktionszahlungsansprueche
  | ertragsteuern
  | nutzungsentgelte
  | dividenden
  | boni
  | lizenzgebuehren
  | infrastrukturbeitraege
  deriving DecidableEq, Repr

/-- Abs 3 Satz 1 bis 3 mit Z 1 bis 7: Der Gesamtwert je staatlicher Stelle, aufgegliedert nach den sieben Zahlungsarten.
    @key 10001702/p243d/abs3/satz1, 10001702/p243d/abs3/satz3, 10001702/p243d/abs3/z1, 10001702/p243d/abs3/z2, 10001702/p243d/abs3/z3, 10001702/p243d/abs3/z4, 10001702/p243d/abs3/z5, 10001702/p243d/abs3/z6, 10001702/p243d/abs3/z7 -/
def aufgliederung : List Zahlungsart :=
  [.produktionszahlungsansprueche, .ertragsteuern, .nutzungsentgelte, .dividenden, .boni, .lizenzgebuehren, .infrastrukturbeitraege]

/-- Abs 3 Satz 2: Staatliche Stellen sind staatliche Behörden oder von ihnen kontrollierte Abteilungen, Agenturen oder im Sinn des § 244 beherrschte Unternehmen: Die Beherrschung ist eine Wertung.
    @key 10001702/p243d/abs3/satz2 -/
def staatlicheStelle (behoerdeOderAbteilung beherrschtNachParagraph244 : Wertung) : Wertung := Wertung.oder behoerdeOderAbteilung beherrschtNachParagraph244

/-- Abs 3 Z 2: Steuern auf Erträge, Produktion oder Gewinne zählen; Verbrauchsteuern (zum Beispiel Umsatzsteuern), Lohnsteuern und vom Umsatz abhängige Steuern sind ausgenommen. -/
inductive Steuer where
  | ertragProduktionGewinn
  | verbrauch
  | lohn
  | umsatzabhaengig
  deriving DecidableEq, Repr

/-- Ob die Steuer unter Abs 3 Z 2 fällt: ja bei Steuern auf Erträge, Produktion oder Gewinne; die anderen sind ausgenommen (`ausgeschlossen`).
    @key 10001702/p243d/abs3/z2 -/
def steuerBerichtspflichtig : Steuer → Regelungslage
  | .ertragProduktionGewinn => .besteht
  | _ => .ausgeschlossen

/-- Abs 4 Satz 1 und 2: Sind Leistungen für ein bestimmtes Projekt gewidmet, ist der darauf entfallende Teil und zusätzlich der Gesamtwert der Leistungen für das Projekt anzugeben; sonst sagt die Stelle nichts.
    @key 10001702/p243d/abs4/satz1, 10001702/p243d/abs4/satz2 -/
def projektAngaben (gewidmet : Bool) : Regelungslage := if gewidmet then .besteht else .nichtGeregelt

/-- Der Grenzwert der Berichtspflicht: 100 000 Euro, in Cent. -/
def grenzeCent : Nat := 10000000

/-- Abs 5 Satz 1 und 2: Leistungen, deren Gegenwert im Geschäftsjahr unter 100 000 Euro liegt, müssen nicht ausgewiesen werden; bei einer Vereinbarung über regelmäßige Leistungen ist auf den Gesamtbetrag der verbundenen regelmäßigen Leistungen im Berichtszeitraum abzustellen. Ab der Grenze: ausweispflichtig.
    @key 10001702/p243d/abs5/satz1, 10001702/p243d/abs5/satz2 -/
def ausweispflichtig (regelmaessigeVereinbarung : Bool) (leistung : Nat) (verbundeneRegelmaessige : List Nat) : Bool :=
  decide (grenzeCent ≤ (if regelmaessigeVereinbarung then leistung + verbundeneRegelmaessige.foldl (· + ·) 0 else leistung))

/-- Abs 5 Satz 3: Erreicht die Summe der aufgegliederten Einzelleistungen wegen der Grenze nicht den anzugebenden Gesamtbetrag, ist gesondert auf die Inanspruchnahme der Erleichterung hinzuweisen.
    @key 10001702/p243d/abs5/satz3 -/
def hinweisAufErleichterung (summeAufgegliedert gesamtbetrag : Nat) : Regelungslage := if summeAufgegliedert < gesamtbetrag then .besteht else .nichtGeregelt

/-- Abs 5 Satz 4: Hat die Gesellschaft an keine staatliche Stelle berichtspflichtige Zahlungen geleistet, hat sie im Bericht nur anzugeben, dass die Tätigkeit ausgeübt wurde, ohne dass berichtspflichtige Zahlungen geleistet wurden (Nullbericht).
    @key 10001702/p243d/abs5/satz4 -/
def nullbericht (berichtspflichtigeZahlungen : Nat) : Regelungslage := if berichtspflichtigeZahlungen = 0 then .besteht else .nichtGeregelt

/-- Abs 6 Satz 2: Zahlungen und Tätigkeiten dürfen nicht künstlich mit dem Ziel aufgeteilt oder zusammengefasst werden, die Anwendung zu umgehen: Eine solche Aufteilung ist unzulässig (`nein`); sonst folgt aus dem Satz nichts (`offen`).
    @key 10001702/p243d/abs6/satz2 -/
def aufteilungZulaessig (kuenstlichMitUmgehungsziel : Wertung) : Wertung :=
  match kuenstlichMitUmgehungsziel with
  | .ja => .nein
  | _ => .offen

/-- Abs 7: Ist eine staatliche Stelle stimmberechtigter Anteilsinhaber, müssen gezahlte Dividenden oder Gewinnanteile nur berücksichtigt werden, wenn sie nicht unter denselben Bedingungen wie an andere Anteilsinhaber gleicher Gattung gezahlt wurden (Z 1) oder anstelle von Produktionsrechten oder Nutzungsentgelten gezahlt wurden (Z 2):
    Trifft keines zu, bleibt die Dividende unberücksichtigt (`nein`); sonst nur `offen`. Ist die staatliche Stelle nicht Anteilsinhaberin, gilt Abs 3 (`ja`).
    @key 10001702/p243d/abs7/satz1, 10001702/p243d/abs7/z1, 10001702/p243d/abs7/z2 -/
def dividendeBerichten (staatStimmberechtigterAnteilsinhaber nichtGleicheBedingungen anstelleVonNutzungsentgelten : Bool) : Wertung :=
  if staatStimmberechtigterAnteilsinhaber then nurWenn (Wertung.ofBool (nichtGleicheBedingungen || anstelleVonNutzungsentgelten)) else .ja

/-! ## Sätze -/

/-- § 243 Abs 1 und 2: Die Verbindung der Wertungen liefert nur dann `ja`, wenn beide `ja` sind, `nein`, sobald eine `nein` ist. -/
theorem lagebericht_darstellung :
    darstellungGenuegt .ja .ja = .ja ∧ darstellungGenuegt .ja .nein = .nein ∧ darstellungGenuegt .nein .offen = .nein ∧ darstellungGenuegt .ja .offen = .offen ∧
    indikatorenAnalyse .ja = .besteht ∧ indikatorenAnalyse .nein = .nichtGeregelt ∧ indikatorenAnalyse .offen = .offen := by decide

/-- § 243b Abs 1 und § 243 Abs 2a: Die Pflicht besteht nur bei „großen“ Gesellschaften ohne die Regel des zweiten Satzes (Unternehmen von öffentlichem Interesse gelten nach Satz 2 als groß), öffentlichem Interesse und mehr als 500 Arbeitnehmern;
    ein Unternehmen von öffentlichem Interesse, das nach den Merkmalen nur mittelgroß wäre, ist ausgenommen; genau 500 Arbeitnehmer genügen nicht. -/
theorem lagebericht_nachhaltigkeit_pflicht :
    nachhaltigkeitsberichtPflicht ⟨30000000, 60000000, 501, false, false⟩ true = true ∧ nachhaltigkeitsberichtPflicht ⟨30000000, 60000000, 500, false, false⟩ true = false ∧
    nachhaltigkeitsberichtPflicht ⟨30000000, 60000000, 501, false, false⟩ false = false ∧ nachhaltigkeitsberichtPflicht ⟨1, 1, 1000, false, false⟩ true = false ∧
    nachhaltigkeitsberichtPflicht ⟨10000000000, 10000000000, 501, false, true⟩ true = true := by decide

/-- § 243 Abs 3, 4, 5 und § 243a: Gegenstände, Entfallen bei kleinen Gesellschaften mit beschränkter Haftung, nichtfinanzielle Indikatoren, Börsenlage. -/
theorem lagebericht_pflichten :
    eingehenPflicht .nein .entwicklung = .besteht ∧ eingehenPflicht .nein .eigeneAnteile = .besteht ∧ eingehenPflicht .nein .finanzinstrumente = .nichtGeregelt ∧
    eingehenPflicht .ja .finanzinstrumente = .besteht ∧ eingehenPflicht .offen .finanzinstrumente = .offen ∧
    lageberichtEntbehrlich .gmbh .klein = .besteht ∧ lageberichtEntbehrlich .gmbh .kleinst = .besteht ∧ lageberichtEntbehrlich .gmbh .mittel = .nichtGeregelt ∧
    lageberichtEntbehrlich .ag .klein = .nichtGeregelt ∧ lageberichtEntbehrlich .andere .klein = .nichtGeregelt ∧
    nichtfinanzielleIndikatoren .gross false = .besteht ∧ nichtfinanzielleIndikatoren .gross true = .nichtGeregelt ∧ nichtfinanzielleIndikatoren .mittel false = .nichtGeregelt ∧
    boersenlage .ag true false false = true ∧ boersenlage .ag false true true = true ∧ boersenlage .ag false true false = false ∧ boersenlage .ag false false true = false ∧
    boersenlage .gmbh true false false = false ∧ boersenAngabenPflicht true = .besteht ∧ boersenAngabenPflicht false = .nichtGeregelt ∧
    beteiligungAnzugeben 100 = true ∧ beteiligungAnzugeben 99 = false ∧
    kontrollwechselVereinbarungAnzugeben .ja false = .nein ∧ kontrollwechselVereinbarungAnzugeben .ja true = .ja ∧ kontrollwechselVereinbarungAnzugeben .nein false = .ja ∧ kontrollwechselVereinbarungAnzugeben .offen false = .offen := by decide

/-- § 243b Abs 3 und 5: Acht Bestandteile; das Weglassen verlangt Ausnahmefall und beide Voraussetzungen. -/
theorem lagebericht_nachhaltigkeit_inhalt :
    pflichtbestandteile.length = 8 ∧ inhaltGenuegt .ja .ja .ja = .ja ∧ inhaltGenuegt .ja .nein .ja = .nein ∧
    weglassenZulaessig .ja .ja .ja = .offen ∧ weglassenZulaessig .nein .ja .ja = .nein ∧ weglassenZulaessig .ja .nein .ja = .nein ∧ weglassenZulaessig .ja .ja .nein = .nein ∧
    weglassenZulaessig .offen .ja .ja = .offen := by decide

/-- § 243b Abs 7 bis 9: Befreiung beidseitig. -/
theorem lagebericht_befreiung :
    befreiung true .ja .ja = .ausgeschlossen ∧ befreiung false .ja .ja = .besteht ∧ befreiung false .ja .nein = .ausgeschlossen ∧ befreiung false .nein .ja = .nichtGeregelt ∧
    befreiung false .offen .ja = .offen ∧ befreiung false .ja .offen = .offen ∧ befreiung false .nein .offen = .nichtGeregelt ∧
    voraussetzungenAbs8 .ja .ja .ja .ja = .ja ∧ voraussetzungenAbs8 .ja .ja .nein .ja = .nein ∧ voraussetzungenAbs8 .ja .offen .ja .ja = .offen := by decide

/-- § 243ba: Grenze 1000 Arbeitnehmer beidseitig; Bindung; Rechte der angefragten Unternehmen. -/
theorem lagebericht_wertschoepfungskette :
    verlangenUnzulaessig 1000 true = .ausgeschlossen ∧ verlangenUnzulaessig 1001 true = .nichtGeregelt ∧ verlangenUnzulaessig 1000 false = .nichtGeregelt ∧
    bestimmungBindung true = .nichtBindend ∧ bestimmungBindung false = .bindend ∧ restvertragBindung true = .bindend ∧
    informationspflicht 1000 true = .besteht ∧ informationspflicht 1001 true = .nichtGeregelt ∧ informationspflicht 1000 false = .nichtGeregelt ∧
    verweigerungsrecht 1000 true true = .besteht ∧ verweigerungsrecht 1000 true false = .nichtGeregelt ∧ verweigerungsrecht 1001 true true = .nichtGeregelt ∧
    verweigerungsrecht 1000 false true = .nichtGeregelt ∧
    pflichtNachParagraph243bAbs4Erfuellt true = .besteht ∧ pflichtNachParagraph243bAbs4Erfuellt false = .nichtGeregelt := by decide

/-- § 243c: Die Angaben des Berichts je nach Lage. -/
theorem lagebericht_corporate_governance :
    kodexAngaben true false = [.kodexNennung, .kodexFundstelle] ∧ kodexAngaben true true = [.kodexNennung, .kodexFundstelle, .abweichungErklaerung] ∧
    kodexAngaben false false = [.keinKodexBegruendung] ∧ kodexAngaben false true = [.keinKodexBegruendung] ∧
    berichtsangaben false false = [.zusammensetzungArbeitsweise, .frauenfoerderung] ∧
    berichtsangaben true false = [.zusammensetzungArbeitsweise, .frauenfoerderung, .fortschrittGeschlechter] ∧
    berichtsangaben false true = [.zusammensetzungArbeitsweise, .frauenfoerderung, .diversitaetskonzept] ∧
    berichtsangaben true true = [.zusammensetzungArbeitsweise, .frauenfoerderung, .fortschrittGeschlechter, .diversitaetskonzept] ∧
    verweisZulaessig true = .besteht ∧ verweisZulaessig false = .nichtGeregelt := by decide

/-- § 243d Abs 1, 3, 4: Pflicht nur bei großen Gesellschaften in der Branche; Befreiungen; sieben Zahlungsarten; Steuern; Projekt. -/
theorem lagebericht_zahlungen_pflicht :
    zahlungsberichtPflicht .gross true false false = .besteht ∧ zahlungsberichtPflicht .gross true true false = .ausgeschlossen ∧ zahlungsberichtPflicht .gross true false true = .ausgeschlossen ∧
    zahlungsberichtPflicht .gross false false false = .nichtGeregelt ∧ zahlungsberichtPflicht .mittel true false false = .nichtGeregelt ∧
    aufgliederung.length = 7 ∧ staatlicheStelle .ja .nein = .ja ∧ staatlicheStelle .nein .nein = .nein ∧ staatlicheStelle .nein .ja = .ja ∧ staatlicheStelle .nein .offen = .offen ∧
    steuerBerichtspflichtig .ertragProduktionGewinn = .besteht ∧ steuerBerichtspflichtig .verbrauch = .ausgeschlossen ∧ steuerBerichtspflichtig .lohn = .ausgeschlossen ∧
    steuerBerichtspflichtig .umsatzabhaengig = .ausgeschlossen ∧ projektAngaben true = .besteht ∧ projektAngaben false = .nichtGeregelt := by decide

/-- § 243d Abs 5: Grenze 100 000 Euro (10 000 000 Cent) beidseitig; regelmäßige Leistungen werden zusammengerechnet; Hinweis auf die Erleichterung; Nullbericht. -/
theorem lagebericht_zahlungen_grenze :
    ausweispflichtig false 10000000 [] = true ∧ ausweispflichtig false 9999999 [] = false ∧
    ausweispflichtig true 5000000 [5000000] = true ∧ ausweispflichtig true 5000000 [4999999] = false ∧ ausweispflichtig false 5000000 [5000000] = false ∧
    hinweisAufErleichterung 90 100 = .besteht ∧ hinweisAufErleichterung 100 100 = .nichtGeregelt ∧ nullbericht 0 = .besteht ∧ nullbericht 1 = .nichtGeregelt := by decide

/-- § 243d Abs 6 und 7: Künstliche Aufteilung unzulässig, sonst offen; Dividenden an staatliche Anteilsinhaber nur bei einer der beiden Voraussetzungen. -/
theorem lagebericht_zahlungen_umgehung_dividende :
    aufteilungZulaessig .ja = .nein ∧ aufteilungZulaessig .nein = .offen ∧ aufteilungZulaessig .offen = .offen ∧
    dividendeBerichten true false false = .nein ∧ dividendeBerichten true true false = .offen ∧ dividendeBerichten true false true = .offen ∧ dividendeBerichten false false false = .ja := by decide

/-- Die Ergebnisse, die von einer Wertung abhängen, sind monoton. -/
theorem lagebericht_monoton :
    Monoton indikatorenAnalyse ∧ Monoton (fun w => eingehenPflicht w .finanzinstrumente) ∧ Monoton aufteilungZulaessig := by
  refine ⟨?_, ?_, ?_⟩ <;> intro a a' h <;> rcases (h : Wertung.Verfeinert a a') with h | h <;> subst h <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- § 243 Abs 2a und § 243a Abs 2: Die Pflicht zu den immateriellen Ressourcen hängt an der Pflicht nach § 243b Abs 1 (hier: groß, öffentliches Interesse, mehr als 500 Arbeitnehmer); die Beschreibung des Kontrollsystems an der Zulassung zu einem geregelten Markt. -/
theorem lagebericht_ressourcen_und_kontrollsystem :
    immaterielleRessourcen ⟨30000000, 60000000, 501, false, false⟩ true .ja = .besteht ∧ immaterielleRessourcen ⟨30000000, 60000000, 501, false, false⟩ false .ja = .nichtGeregelt ∧
    immaterielleRessourcen ⟨30000000, 60000000, 500, false, false⟩ true .ja = .nichtGeregelt ∧ immaterielleRessourcen ⟨30000000, 60000000, 501, false, false⟩ true .nein = .nichtGeregelt ∧
    immaterielleRessourcen ⟨30000000, 60000000, 501, false, false⟩ true .offen = .offen ∧
    kontrollsystemBeschreiben ⟨true, false, false, false, false⟩ = .besteht ∧ kontrollsystemBeschreiben ⟨false, true, false, false, false⟩ = .nichtGeregelt ∧
    kontrollsystemBeschreiben ⟨false, false, false, false, false⟩ = .nichtGeregelt := by decide

/-- Die Listen der Bestandteile und der Aufgliederung enthalten jedes Element genau einmal. -/
theorem lagebericht_listen_ohne_doppelte : pflichtbestandteile.Nodup ∧ aufgliederung.Nodup := by decide

end AustrianLawLean.UGB.LageberichtPflichten
