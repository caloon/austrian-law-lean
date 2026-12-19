import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende

/-!
# Errichtung der GmbH: Zweck, Gesellschaft vor der Eintragung, Handelndenhaftung, Schuldübernahme, Eintragungsvoraussetzungen (§§ 1 bis 3 GmbHG)

Das Modul erfasst, zu welchem Zweck und durch wie viele Personen eine GmbH errichtet werden kann und wovon sie ausgeschlossen ist (§ 1),
dass die Gesellschaft vor der Eintragung als solche nicht besteht, die persönliche Haftung der Handelnden, die Schuldübernahme ohne Zustimmung
des Gläubigers binnen drei Monaten nach der Eintragung und den Ausschluss für Verpflichtungen aus Sacheinlagevereinbarungen (§ 2), die
Eintragungsvoraussetzungen und die Einpersonengründung durch Errichtungserklärung (§ 3). Der Inhalt des Gesellschaftsvertrags (§§ 4 bis 8) steht
im Modul `Gesellschaftsvertrag4`. Bausteine: `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` (`Revisionszulaessigkeit502`), `Regel` und
`Ende` (`Grundlagen.Fristende`), `Datum.plusMonate` (`Grundlagen.Datum`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 1 (`NOR12038605`), § 2 (`NOR12022987`), § 3 (`NOR12038606`).

Zitate:
* **§ 1 GmbHG:**
  * § 1 Abs 1: „Gesellschaften mit beschränkter Haftung können nach Maßgabe der Bestimmungen dieses Gesetzes zu jedem gesetzlich zulässigen Zweck durch eine oder mehrere Personen errichtet werden.“
  * § 1 Abs 2: „Von dem Betriebe von Versicherungsgeschäften sowie von der Tätigkeit als politische Vereine sind solche Gesellschaften jedoch ausgeschlossen.“
* **§ 2 GmbHG:**
  * § 2 Abs 1 Satz 1: „Vor der Eintragung in das Firmenbuch besteht die Gesellschaft als solche nicht.“
  * § 2 Abs 1 Satz 2: „Wird vorher im Namen der Gesellschaft gehandelt, so haften die Handelnden persönlich zur ungeteilten Hand (Gesamtschuldner).“
  * § 2 Abs 2: „Übernimmt die Gesellschaft eine vor ihrer Eintragung in ihrem Namen eingegangene Verpflichtung durch Vertrag mit dem Schuldner in der Weise, daß sie an die Stelle des bisherigen Schuldners tritt, so bedarf es zur Wirksamkeit der Schuldübernahme der Zustimmung des Gläubigers nicht, wenn die Schuldübernahme binnen drei Monaten nach der Eintragung der Gesellschaft vereinbart und dem Gläubiger von der Gesellschaft oder dem Schuldner mitgeteilt wird.“
  * § 2 Abs 3: „Verpflichtungen aus Vereinbarungen über Sacheinlagen können nicht übernommen werden.“
* **§ 3 GmbHG:**
  * § 3 Abs 1 Satz 1: „Die Eintragung einer Gesellschaft mit beschränkter Haftung in das Firmenbuch hat zur Voraussetzung:“
  * § 3 Abs 1 Z 1: „den Abschluß des Gesellschaftsvertrages;“
  * § 3 Abs 1 Z 2: „die Bestellung der Geschäftsführer (des Vorstandes).“
  * § 3 Abs 2 Satz 1: „Wird die Gesellschaft nur durch eine Person errichtet, so wird der Gesellschaftsvertrag durch die Erklärung über die Errichtung der Gesellschaft ersetzt.“
  * § 3 Abs 2 Satz 2: „Auf diese Erklärung sind die Vorschriften über den Gesellschaftsvertrag sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026 (`tools/ris.py judikatur`, Justiz, mit Text): § 1 (12 Treffer), § 2 (63 Treffer), § 3 (5 Treffer). Bei § 1 und § 2
sind nur die ersten zehn Treffer gelesen, die übrigen (2 und 53) sind nicht gelesen; bei § 3 sind alle fünf gelesen. Nicht abgefragt: VwGH und VfGH.
Rechtssätze im Wortlaut:
* § 1, OGH **RS0059354** (`ECLI:AT:OGH0002:1977:RS0059354`, 6Ob575/77; 5Ob526/79; 2Ob596/79; 5Ob521/84; 3Ob549/86; 7Ob539/90; 1Ob617/91; 6Ob1039/95; 3Ob217/11z; 9ObA53/15g; 11Os56/22b; 2022-11-15): »Die Parteien des Geschäftsführungsvertrages sind die Gesellschaft und der Geschäftsführer, nicht der Gesellschafter und der Geschäftsführer.« Einordnung: Die Parteien des Geschäftsführungsvertrags sind die Gesellschaft und der Geschäftsführer (Entscheidungen von 1977 bis 2022); betrifft den Anstellungsvertrag des Geschäftsführers, keine Aussage zu § 1; nicht einschlägig, nicht modelliert.
* § 1, OGH **RS0059382** (`ECLI:AT:OGH0002:1987:RS0059382`, 4Ob382/87; 3Ob77/92; 5Ob34/03s; 2003-06-02): »Eine GmbH kann zu jedem gesetzlich zulässigen Zweck, also auch zur Verfolgung ideeller Zwecke im Sinne der Durchführung gesellschaftlicher, humanitärer und wohltätiger Aufgaben errichtet werden; ist aber der Unternehmensgegenstand mit der "Ausübung des Reisebürogewerbes" umschrieben, schließt dies von vornherein die Verfolgung ideeller Zwecke aus.« Einordnung: Bestätigt den Wortlaut ‚zu jedem gesetzlich zulässigen Zweck‘ und nennt als Beispiel ideelle Zwecke; ein Unternehmensgegenstand ‚Ausübung des Reisebürogewerbes‘ schließt ideelle Zwecke aus (Entscheidungen von 1987 bis 2003). Quelle zum Wortlaut; die Zulässigkeit des Zwecks ist Eingabe von `errichtung1` (Wertung), die Auslegung des Gegenstands ist nicht modelliert.
* § 1, OGH **RS0035239** (`ECLI:AT:OGH0002:1975:RS0035239`, 1Ob83/75; 8Ob527/90; 1991-03-13): »Keine Parteiidentität zwischen einer OHG und einer GmbH, auch wenn die Gesellschafter zum Teil ident sind und die Gesellschaftsanschrift übereinstimmen.« Einordnung: Keine Parteiidentität zwischen einer OHG und einer GmbH (Entscheidungen von 1975 bis 1991); Prozessrecht, nicht einschlägig, nicht modelliert.
* § 1, OGH **RS0059374** (`ECLI:AT:OGH0002:1986:RS0059374`, 3Ob598/86; 1986-12-10): »Ein Gesellschaftsvertrag, nach dessen Bestimmungen es vor allem um die Erhaltung einer bestimmten Struktur der Gesellschaft geht, nämlich eine tunlichste Beschränkung der Aufnahme familienfremder Gesellschafter ist nicht nur nach dem Wortlaut auszulegen; hier ist auch auf den erkennbaren Parteiwillen der Gründungsmitglieder Bedacht zu nehmen.« Einordnung: Auslegung eines Gesellschaftsvertrags, der die Aufnahme familienfremder Gesellschafter beschränken will, auch nach dem Parteiwillen (eine Entscheidung von 1986); Vertragsauslegung, nicht modelliert.
* § 1, OGH **RS0035112** (`ECLI:AT:OGH0002:1978:RS0035112`, 3Ob53/78; 1978-09-05): »Eine GmbH hat eigene Rechtspersönlichkeit, mag sie auch wirtschaftlich die Bedeutung einer Zweigniederlassung haben.« Einordnung: Die GmbH hat eigene Rechtspersönlichkeit (eine Entscheidung von 1978); bestätigt, was § 2 Abs 1 Satz 1 für die Zeit vor der Eintragung verneint, ohne Rechenregel; nicht modelliert.
* § 1, OGH **RS0059173** (`ECLI:AT:OGH0002:1969:RS0059173`, 6Ob79/69; 6Ob4/73; 1973-02-01): »Wird bei Abschluß eines Gesellschaftsvertrages zur Gründung einer GmbH durch eine Genossenschaft durch einen weitergehenden Betriebsgegenstand eine kommerzielle Betätigung angestrebt, die über den satzungsgemäßen genossenschaftlichen Zweck hinausgeht, dann bedeutet dies eine Umgehung des § 1 GenG und damit einen nicht erlaubten Zweck im Sinne des § 1 GmbHG. Die Eintragung in das Handelsregister ist dann abzulehnen.« Einordnung: Die Umgehung des § 1 GenG durch eine GmbH einer Genossenschaft ist ein nicht erlaubter Zweck im Sinn des § 1 GmbHG; die Eintragung ist dann abzulehnen (Entscheidungen von 1969 und 1973). Geht über den Wortlaut hinaus, der nur den zulässigen Zweck nennt: Lesart `LesartZweck1.rechtssatzRS0059173` in `errichtung1` (siehe Spannungen); die Fassung von 1969 nannte noch das Handelsregister.
* § 1, OGH **RS0059370** (`ECLI:AT:OGH0002:1969:RS0059370`, 6Ob79/69; 1969-06-04): »Ist der Gesellschaftsvertrag zur Gründung einer GmbH inhaltlich undeutlich, dann ist dem Eintragungserfordernis des § 3 Z 1 GmbH nicht entsprochen.« Einordnung: Ein inhaltlich undeutlicher Gesellschaftsvertrag entspricht dem Eintragungserfordernis des ‚§ 3 Z 1‘ nicht (eine Entscheidung von 1969, frühere Gliederung: heute § 3 Abs 1 Z 1). Lesart `LesartVertrag3.rechtssatzRS0059370` in `eintragungsvoraussetzungen3` (siehe Spannungen).
* § 1, OGH **RS0059360** (`ECLI:AT:OGH0002:1962:RS0059360`, 8Ob255/62; 1Ob64/67; 1967-05-18): »Zur Zulässigkeit, Firma und Zeichnung einer GmbH & Co.« Einordnung: Der Rechtssatz lautet nur ‚Zur Zulässigkeit, Firma und Zeichnung einer GmbH & Co.‘ (Entscheidungen von 1962 und 1967); keine modellierbare Aussage.
* § 1, OGH **RS0059349** (`ECLI:AT:OGH0002:1960:RS0059349`, 3Ob6/60; 1960-01-20): »Eine EinmanngmbH ist eine selbständige juristische Person. Die Eintragung der Auflösung und der Bestellung eines Liquidators im Handelsregister bedeutet noch nicht das Erlöschen der Gesellschaft.« Einordnung: Die Einmann-GmbH ist eine selbständige juristische Person; Eintragung der Auflösung bedeutet noch nicht das Erlöschen (eine Entscheidung von 1960); Auflösung ist nicht Gegenstand dieses Moduls, nicht modelliert.
* § 1, ausländisches Gericht (ECLI-Kennung AUSL000, kein österreichisches Gericht) **RS0103264** (`ECLI:AT:AUSL000:1956:RS0103264`, IIZB11/56; 1956-10-09): »Ist eine GmbH von zwei für einen und denselben Dritten handelnden Mittelspersonen gegründet, aber ins Handelsregister eingetragen worden, so kann sie nicht von Amts wegen gelöscht werden, gleichviel, ob es sich um eine Scheingründung oder um die eine Gründung durch Personen handelt, die für Rechnung eines und desselben Dritten tätig geworden sind (sogenannte Strohmänner).« Einordnung: Eine eingetragene Strohmanngründung kann nicht von Amts wegen gelöscht werden (eine Entscheidung von 1956); keine österreichische Rechtsprechung, Löschung nicht modelliert.
* § 2, OGH **RS0059513** (`ECLI:AT:OGH0002:1986:RS0059513`, 3Ob534/86; 2Ob575/87; 3Ob571/89; 1Ob616/94; 7Ob1516/95; 6Ob164/21t; 2021-11-15): »Die Verständigung des anderen Vertragsteils ("Gläubiger") kann konkludent selbst durch schlüssig erkennbares Stillschweigen erfolgen. Gerade der Fall des § 2 Abs 2 GmbHG neu wird bei Dauerschuldverhältnissen wie einem Bestandverhältnis in der Zeit nach der Eintragung der Gesellschaft der Regel sein.« Einordnung: Die Verständigung des Gläubigers kann konkludent, selbst durch schlüssig erkennbares Stillschweigen erfolgen; bei Dauerschuldverhältnissen sei der Fall des § 2 Abs 2 die Regel (Entscheidungen von 1986 bis 2021). Auslegung von ‚mitgeteilt‘: Ob ein Verhalten Mitteilung ist, ist die Wertung ‚Mitteilung an den Gläubiger‘ von `zustimmungEntbehrlichNach2` (ohne Voreinstellung).
* § 2, OGH **RS0059530** (`ECLI:AT:OGH0002:1991:RS0059530`, 1Ob625/90; 6Ob185/97t; 3Ob247/16v; 2017-01-26): »Der Begriff des "Handelnden" ist auf den Geschäftsführer der Vorgesellschaft einzuschränken. Handelnder ist, wer als Geschäftsführer tätig wird, auch wenn er sich dabei durch einen Bevollmächtigten vertreten läßt, nicht hingegen unterhalb der Geschäftsführerebene als Bevollmächtigte tätige Personen, zB Handlungsbevollmächtigte oder sonstige Machthaber, die nicht als Organ der Gesellschaft aufgetreten sind. Handeln diese Personen mit Vertretungsmacht, ist ihr Handeln dem Geschäftsführer zuzurechnen, handeln sie ohne Vertretungsmacht haften sie in den Grenzen des Art 8 Nr 11 der 3.EVHGB.« Einordnung: ‚Handelnder‘ ist nur, wer als Geschäftsführer der Vorgesellschaft tätig wird, nicht ein Bevollmächtigter unterhalb der Geschäftsführerebene (Entscheidungen von 1991 bis 2017). Schränkt den Wortlaut ‚die Handelnden‘ ein: Lesart `LesartHandelnde2.rechtsprechung` in `handelndenhaftung2` (siehe Spannungen); die Haftung nach Art 8 Nr 11 der 3. EVHGB ist nicht modelliert.
* § 2, OGH **RS0111555** (`ECLI:AT:OGH0002:1998:RS0111555`, 1Ob188/98y; 8Ob100/12g; 2013-03-04): »Die Vorgesellschaft ist die werdende Gesellschaft mbH im Zeitraum zwischen Abschluß des Gesellschaftsvertrags und Eintragung im Firmenbuch. Sie ist - als Gründergemeinschaft - eine Gesellschaft sui generis, auf die das GmbH-Recht anzuwenden ist, soweit es nicht die Eintragung der Gesellschaft voraussetzt oder nicht spezielle Gründungsvorschriften eingreifen.« Einordnung: Die Vorgesellschaft ist die werdende GmbH zwischen Abschluss des Gesellschaftsvertrags und Eintragung, eine Gesellschaft sui generis, auf die GmbH-Recht anzuwenden ist, soweit es nicht die Eintragung voraussetzt (Entscheidungen von 1998 bis 2013); begründet die Abgrenzung nach dem Abschluss des Gesellschaftsvertrags in `handelndenhaftung2`; die Anwendung des GmbH-Rechts auf die Vorgesellschaft ist nicht modelliert.
* § 2, OGH **RS0109826** (`ECLI:AT:OGH0002:1998:RS0109826`, 2Ob2254/96a; 8ObS162/98a; 1Ob70/99x; 9Ob198/99d; 8ObS49/00i; 5Ob82/04a; 8Ob100/12g; 2013-03-04): »Der erkennende Senat schließt sich der in der deutschen Lehre und Rsp (zum Folgenden: Ulmer in Hachenburg, dGmbHG8 Rz 104) vertretenen Ansicht an, dass die Handelndenhaftung des § 2 Abs 1 GmbHG im Stadium der Vorgründungsgesellschaft, für welche noch kein GmbH-Recht gilt, nicht in Betracht kommt. Eine Vorgründungsgesellschaft, die auf keinem formgültigen Vorgründungsvertrag beruht und die kein Vollhandelsgewerbe betreibt, ist als GesBR zu beurteilen (so schon GesRZ 1981, 178 <zust Ostheim>; SZ 54/69; 7 Ob 530/90). Ihre Gesellschafter müssen nicht zwingend mit den Gesellschaftern der zukünftigen GmbH ident sein (Baumbach/Hueck, dGmbHG16 Rz 32); als Gesellschafter kommen auch juristische Personen in Betracht (Strasser in Rummel ABGB Rz 3 zu § 1175). Nimmt diese GesBR als Außengesellschaft am Rechtsverkehr teil, indem sie mit Dritten Rechtsgeschäfte im Namen der zu gründenden Gesellschaft mit beschränkter Haftung abschließt, haften ihre Gesellschafter für die eingegangenen Verbindlichkeiten persönlich, unbeschränkt und solidarisch (Strasser in Rummel Rz 6 zu §§ 1202, 1203 mwN aus der Rsp zur Solidarverpflichtung bei Abschluß eines einheitlichen Vertrages durch eine GesBR).« Einordnung: Die Handelndenhaftung des § 2 Abs 1 kommt im Stadium der Vorgründungsgesellschaft (vor dem Gesellschaftsvertrag) nicht in Betracht; deren Gesellschafter haften als GesBR (Entscheidungen von 1998 bis 2013). Schränkt das Wort ‚vorher‘ ein: Lesart `LesartHandelnde2.rechtsprechung` verlangt den abgeschlossenen Gesellschaftsvertrag (siehe Spannungen); die Haftung als GesBR ist nicht modelliert.
* § 2, OGH **RS0059428** (`ECLI:AT:OGH0002:1990:RS0059428`, 9ObA200/90; 2Ob65/08k; 6Ob97/12a; 2012-06-22): »Im Stadium zwischen der Errichtung und dem sogenannten Entstehen der Gesellschaft (Vorgesellschaft) sind die Geschäftsführer zu bestellen, soweit sie nicht schon im Gesellschaftsvertrag bestellt wurden, sind die Bareinlagen und Sacheinlagen zu leisten, die Gesellschaftssteuer zu zahlen und die errichtete Gesellschaft im Handelsregister anzumelden. Die werdende GmbH wird von den Geschäftsführern vertreten.« Einordnung: Was im Stadium der Vorgesellschaft zu geschehen hat (Bestellung der Geschäftsführer, Leistung der Einlagen, Anmeldung); die werdende GmbH wird von den Geschäftsführern vertreten (Entscheidungen von 1990 bis 2012); stützt die Rolle des Geschäftsführers in `handelndenhaftung2`; sonst nicht modelliert.
* § 2, OGH **RS0059405** (`ECLI:AT:OGH0002:1989:RS0059405`, 9ObA292/88; 9ObA110/08d; 2008-08-20): »Der Abschluss des Anstellungsvertrages mit dem Geschäftsführer erfolgt auch im Gründungsstadium durch Beschluss der Gesellschafter, die insoferne mangels anderer Organe der Gesellschaft als Handelnde im Sinne des § 2 Abs 1 GmbHG anzusehen sind.« Einordnung: Den Anstellungsvertrag des Geschäftsführers schließen im Gründungsstadium die Gesellschafter durch Beschluss; sie sind insoweit Handelnde im Sinn des § 2 Abs 1 (Entscheidungen von 1989 und 2008); Rolle `Rolle2.gesellschafterBeimAnstellungsvertrag` in `handelndenhaftung2` (Lesart Rechtsprechung).
* § 2, OGH **RS0111557** (`ECLI:AT:OGH0002:1998:RS0111557`, 1Ob188/98y; 2Ob65/08k; 2008-04-10): »Die Vorgesellschaft wird durch ihre "Geschäftsführer" vertreten. Sie haftet demnach als Vertragspartnerin für Erklärungen, die vertretungsbefugte "Geschäftsführer" in ihrem Namen abgeben, und überdies nach allgemeinen Rechtsscheingrundsätzen, wenn selbst unbefugtes Erklärungsverhalten der Geschäftsführung von den Gesellschaftern geduldet wird.« Einordnung: Die Vorgesellschaft wird durch ihre Geschäftsführer vertreten und haftet als Vertragspartnerin sowie nach Rechtsscheingrundsätzen (Entscheidungen von 1998 und 2008); Haftung der Vorgesellschaft selbst, nicht modelliert.
* § 2, OGH **RS0052720** (`ECLI:AT:OGH0002:1995:RS0052720`, 6Ob570/94; 4Ob27/99w; 5Ob74/05a; 2005-09-20): »Im Innenverhältnis entstehen durch den Abschluß des Gesellschaftsvertrages zwischen den Gründern besondere Schutzpflichten und Treuepflichten, deren Verletzung zum Schadenersatz verpflichtet. Die wesentlichste Gründerpflicht ist die Mitwirkung bei den zur Entstehung der GmbH erforderlichen Handlungen. Die Gründer sind daher vor allem zur Erbringung der vor der Anmeldung der Gesellschaft zu leistenden Einlagen an die Vorgesellschaft zu Handen ihrer Geschäftsführer verpflichtet und müssen an der Vollendung der juristischen Person durch Beseitigung etwaiger Eintragungshindernisse mitwirken.« Einordnung: Treue- und Schutzpflichten der Gründer, insbesondere zur Leistung der Einlagen und Mitwirkung an der Eintragung (Entscheidungen von 1995 bis 2005); Innenverhältnis, nicht modelliert.
* § 2, OGH **RS0022293** (`ECLI:AT:OGH0002:1981:RS0022293`, 5Ob570/81; 7Ob530/90; 8ObS162/98a; 80bS49/00i; 5Ob82/04a; 2004-12-07): »Nehmen Personen, die zu einem bestimmten Zweck eine Gesellschaft mit eigener Rechtspersönlichkeit gründen wollen, eine diesem Zweck dienende Geschäftstätigkeit auf, bevor sie noch einen formgültigen Vorgründungsvertrag oder Gesellschaftsvertrag abgeschlossen haben, so entsteht eine Gesellschaft bürgerlichen Rechts oder offene Handelsgesellschaft, auf die im Innenverhältnis - soweit möglich und soweit nicht abweichendes vereinbart ist - die für die geplante Gesellschaft gesetzlich vorgesehene oder in Aussicht genommene besondere Regelung anzuwenden ist.« Einordnung: Geschäftstätigkeit vor einem formgültigen Vorgründungs- oder Gesellschaftsvertrag begründet eine GesBR oder OHG (Entscheidungen von 1981 bis 2004); Vorgründungsstadium, nicht modelliert (siehe RS0109826).
* § 2, OGH **RS0039389** (`ECLI:AT:OGH0002:1994:RS0039389`, 9ObA219/94; 8ObS162/98a; 8ObS49/00i; 10Ob2/04y; 2004-03-16): »Wurden die gemäß § 2 Abs 1 GmbHG "Handelnden" geklagt, ist die Änderung der Parteienbezeichnung auf die GmbH zulässig und zweckmäßig. Dies gilt auch für den gegenteiligen Fall.« Einordnung: Berichtigung der Parteibezeichnung zwischen den Handelnden und der GmbH ist zulässig (Entscheidungen von 1994 bis 2004); Prozessrecht, nicht modelliert.
* § 3, OLG Wien (zweite Instanz, Kennung RW…; nicht OGH) **RW0001078** (`ECLI:AT:OLG0009:2023:RW0001078`, 6R273/23w; 2023-12-04): »Zur Zulässigkeit der Vereinbarung eines Abfindungsausschlusses für den Todesfall zwischen GmbH-Gesellschaftern im Gesellschaftsvertrag« Einordnung: Der Rechtssatz lautet nur ‚Zur Zulässigkeit der Vereinbarung eines Abfindungsausschlusses für den Todesfall‘ (eine Entscheidung von 2023); keine modellierbare Aussage zu § 3.
* § 3, OGH **RS0018376** (`ECLI:AT:OGH0002:1991:RS0018376`, 1Ob685/90; 8Ob12/93; 8Ob39/95; 5Ob2267/96k; 8ObS315/97z; 4Ob233/00v; 7Ob77/10i; 6Ob220/20a; 9Ob49/20a; 9Ob58/20z; 2020-12-17): »Mängel des Gesellschaftsvertrages können regelmäßig nur für die Zukunft, somit mit Wirkung ex nunc, geltend gemacht werden.« Einordnung: Mängel des Gesellschaftsvertrags können regelmäßig nur für die Zukunft geltend gemacht werden (Entscheidungen von 1991 bis 2020); Folgen von Mängeln nach der Eintragung, nicht modelliert.
* § 3, OGH **RS0032632** (`ECLI:AT:OGH0002:1973:RS0032632`, 5Ob69/73; 1973-05-30): »Da eine GmbH, die nach dem im Gesellschaftsvertrag angegebenen Gegenstand ihres Unternehmens Factoringgeschäfte abzuschließen, also Bankgeschäfte zu betreiben in der Lage ist, vor ihrer Eintragung in das Handelsregister einer staatlichen Genehmigung ihres Gesellschaftsvertrages bedarf, entspricht ihre Eintragung in das Handelsregister solange nicht dem Gesetz, als sie weder die Erteilung dieser staatlichen Genehmigung ihres Gesellschaftsvertrages nachweisen noch eine Bestätigung der zuständigen Aufsichtsbehörde vorlegen kann, daß der im Gesellschaftsvertrag angegebene Gegenstand ihres Unternehmens im besonderen Fall nicht den Betrieb von Bankgeschäften umfasse, weshalb die Genehmigung des Gesellschaftsvertrages gemäß § 3 Abs 3 GmbHG nicht erforderlich ist. Da der nach § 3 GmbHG im Gesellschaftsvertrag anzuführende Gegenstand des Unternehmens nur eindeutig den Bereich zu bezeichnen hat, in dem die Gesellschaft tätig werden soll, ohne daß es notwendig wäre, die einzelnen Geschäfte anzuführen, die die Gesellschaft abzuschließen beabsichtigt (vgl Baumbach - Hueck, GmbHG 13.Auflage, 23, Hachenburg, GmbHG 6.Auflage, 157, Gellis, Kommentar zum GmbHG, 18) kann es nicht zweifelhaft sein, daß eine GmbH, deren Gegenstand des Unternehmens nach dem Gesellschaftsvertrag der "Ankauf von Rechnungen, deren Geltendmachung und Eintreibung" ist, auch berechtigt wäre, Finanzierungsgeschäfte zu betreiben und Factoringverträge abzuschließen. Begriff des Factoringgeschäftes.« Einordnung: Rechtssatz zu früherer Fassung (geltender Text anders): Er nennt eine staatliche Genehmigung nach ‚§ 3 Abs 3 GmbHG‘, den es heute nicht mehr gibt (§ 3 hat zwei Absätze); dazu: Der Gegenstand des Unternehmens muss nur eindeutig den Tätigkeitsbereich bezeichnen (eine Entscheidung von 1973). Nicht modelliert; der Gegenstand ist im Modul `Gesellschaftsvertrag4` eine Wertung.
* § 3, OGH **RS0059370** (`ECLI:AT:OGH0002:1969:RS0059370`, 6Ob79/69; 1969-06-04): »Ist der Gesellschaftsvertrag zur Gründung einer GmbH inhaltlich undeutlich, dann ist dem Eintragungserfordernis des § 3 Z 1 GmbH nicht entsprochen.« Einordnung: Wie zu § 1 (derselbe Rechtssatz): Lesart `LesartVertrag3.rechtssatzRS0059370` in `eintragungsvoraussetzungen3`.
* § 3, OGH **RS0059727** (`ECLI:AT:OGH0002:1962:RS0059727`, 2Ob192/62; 1962-06-29): »Im Zeitpunkte der Eintragung einer GmbH in das Handelsregister müssen mindestens zwei Gesellschafter vorhanden sein.« Einordnung: Rechtssatz zu früherer Fassung (geltender Text anders): Im Zeitpunkt der Eintragung müssten mindestens zwei Gesellschafter vorhanden sein (eine Entscheidung von 1962). Der geltende § 1 Abs 1 („durch eine oder mehrere Personen“) und § 3 Abs 2 lassen die Gründung durch eine Person zu; das Modell folgt dem Wortlaut (`einpersonengruendung1_3`, siehe Spannungen).

## Spannungen

### Handelnder im Sinn des § 2 Abs 1 ist nur der Geschäftsführer der Vorgesellschaft
**Art:** Einschränkung

**Wortlaut:** § 2 Abs 1 Satz 2 GmbHG: „Wird vorher im Namen der Gesellschaft gehandelt, so haften die Handelnden persönlich zur ungeteilten Hand (Gesamtschuldner).“ (`NOR12022987`)

**Rechtsprechung:** OGH RS0059530, Entscheidungen von 1991 bis 2017: »Der Begriff des "Handelnden" ist auf den Geschäftsführer der Vorgesellschaft einzuschränken.« Dazu OGH RS0059405 (1989 und 2008): Beim Anstellungsvertrag des Geschäftsführers sind die Gesellschafter »mangels anderer Organe der Gesellschaft als Handelnde im Sinne des § 2 Abs 1 GmbHG anzusehen«.

**Modell:** Die Lesart ist Eingabe (`LesartHandelnde2`). `handelndenhaftung2` rechnet nach dem Wortlaut jede handelnde Person, nach der Rechtsprechung nur den Geschäftsführer und die Gesellschafter beim Anstellungsvertrag; ein Bevollmächtigter unterhalb der Geschäftsführerebene haftet dort nicht nach § 2 (‚nicht geregelt‘). Satz `handelnde2_beispiele`.

### Keine Handelndenhaftung im Stadium der Vorgründungsgesellschaft
**Art:** Einschränkung

**Wortlaut:** § 2 Abs 1 Satz 2 GmbHG: „Wird vorher im Namen der Gesellschaft gehandelt, so haften die Handelnden persönlich zur ungeteilten Hand (Gesamtschuldner).“ (‚vorher‘: vor der Eintragung, § 2 Abs 1 Satz 1)

**Rechtsprechung:** OGH RS0109826, Entscheidungen von 1998 bis 2013: »dass die Handelndenhaftung des § 2 Abs 1 GmbHG im Stadium der Vorgründungsgesellschaft, für welche noch kein GmbH-Recht gilt, nicht in Betracht kommt.«

**Modell:** In der Lesart `LesartHandelnde2.rechtsprechung` setzt `handelndenhaftung2` den Abschluss des Gesellschaftsvertrags voraus (sonst ‚nicht geregelt‘), nach dem Wortlaut genügt jedes Handeln vor der Eintragung. Satz `handelnde2_beispiele`.

### Unerlaubter Zweck: Die Eintragung ist abzulehnen
**Art:** Ergänzung

**Wortlaut:** § 1 Abs 1 GmbHG: „Gesellschaften mit beschränkter Haftung können nach Maßgabe der Bestimmungen dieses Gesetzes zu jedem gesetzlich zulässigen Zweck durch eine oder mehrere Personen errichtet werden.“ (`NOR12038605`)

**Rechtsprechung:** OGH RS0059173, Entscheidungen von 1969 und 1973: »dann bedeutet dies eine Umgehung des § 1 GenG und damit einen nicht erlaubten Zweck im Sinne des § 1 GmbHG. Die Eintragung in das Handelsregister ist dann abzulehnen.«

**Modell:** Der Wortlaut sagt nur, wozu die Errichtung möglich ist; zum unzulässigen Zweck schweigt er. `errichtung1` gibt dafür nach dem Wortlaut ‚nicht geregelt‘, nach der Lesart `LesartZweck1.rechtssatzRS0059173` `ausgeschlossen`. Satz `zweck1_beispiele`.

### Mindestens zwei Gesellschafter bei der Eintragung (Rechtssatz zu einer früheren Fassung)
**Art:** Novelle

**Wortlaut:** § 1 Abs 1 GmbHG: „durch eine oder mehrere Personen errichtet werden.“ § 3 Abs 2 Satz 1 GmbHG: „Wird die Gesellschaft nur durch eine Person errichtet, so wird der Gesellschaftsvertrag durch die Erklärung über die Errichtung der Gesellschaft ersetzt.“ (`NOR12038606`)

**Rechtsprechung:** OGH RS0059727, 2Ob192/62 vom 29. 6. 1962: »Im Zeitpunkte der Eintragung einer GmbH in das Handelsregister müssen mindestens zwei Gesellschafter vorhanden sein.«

**Modell:** Wortlaut und Rechtssatz widersprechen sich; der Rechtssatz erging zu einer früheren Fassung (die Fassungsgeschichte ist nicht geprüft). Das Modell folgt dem geltenden Wortlaut: Satz `einpersonengruendung1_3`.

### Ein inhaltlich undeutlicher Gesellschaftsvertrag erfüllt die Eintragungsvoraussetzung nicht
**Art:** Ergänzung

**Wortlaut:** § 3 Abs 1 GmbHG: „Die Eintragung einer Gesellschaft mit beschränkter Haftung in das Firmenbuch hat zur Voraussetzung:“ Z 1: „den Abschluß des Gesellschaftsvertrages;“

**Rechtsprechung:** OGH RS0059370, 6Ob79/69 vom 4. 6. 1969: »Ist der Gesellschaftsvertrag zur Gründung einer GmbH inhaltlich undeutlich, dann ist dem Eintragungserfordernis des § 3 Z 1 GmbH nicht entsprochen.« (frühere Gliederung ‚§ 3 Z 1‘, heute § 3 Abs 1 Z 1)

**Modell:** Die Lesart ist Eingabe (`LesartVertrag3`); `eintragungsvoraussetzungen3` verlangt in der Lesart des Rechtssatzes zusätzlich, dass der Vertrag nicht inhaltlich undeutlich ist (Wertung). Satz `eintragung3_beispiele`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rahmen der Verschiebung (§ 2 Abs 2):** Endet die Frist von drei Monaten an einem Samstag, Sonntag oder Feiertag, sagt weder der Text noch ein gelesener Rechtssatz, ob sie sich verlängert (Art 5 EuFrÜb, § 903 Satz 3 ABGB) oder nicht. `fristende2` rechnet das Ende ohne Verschiebung und nach `Regel.zivilrecht` und gibt dazwischen `offen` (Satz `frist2_fristende`; Feiertag 8. 12. 2026, Christtag 25. 12. 2026, Samstag 19. 12. 2026, Karfreitag 3. 4. 2026).
* **Bezug von ‚binnen drei Monaten‘ (§ 2 Abs 2):** Ob die Frist auch für die Mitteilung an den Gläubiger gilt oder nur für die Vereinbarung, sagt der Satzbau nicht eindeutig. `zustimmungEntbehrlich2` rechnet beide Lesarten (`LesartFrist2`) und gibt `offen`, wo sie auseinandergehen (Satz `schulduebernahme2_beispiele`).
* **Tag der Eintragung (§ 2 Abs 1 und 2):** Ob ein Handeln oder eine Vereinbarung am Tag der Eintragung ‚vorher‘ oder ‚nach der Eintragung‘ liegt, hängt an der Uhrzeit; das Modell zählt den Tag der Eintragung als ‚nach der Eintragung‘ (Annahme in `vorDerEintragung2`).

## Befunde

Das Modul `Errichtung1` bildet §§ 1 bis 3 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Zweck und Ausschluss (`zweck1_beispiele`, `ausschluss1_fuer_alle`):** Versicherungsgeschäfte und politischer Verein schließen die Errichtung bei jedem Zweck und in jeder Lesart aus (Allsatz); zum unzulässigen Zweck schweigt der Wortlaut, nach RS0059173 ist die Eintragung abzulehnen.
* **Einpersonengründung (`einpersonengruendung1_3`, `grundlage3_beispiele`):** Eine Person kann errichten, die Grundlage ist dann die Errichtungserklärung; der Rechtssatz RS0059727 (mindestens zwei Gesellschafter) erging zu einer früheren Fassung.
* **Gesellschaft vor der Eintragung, Handelnde (`bestehen2_beispiele`, `handelnde2_beispiele`):** Vor der Eintragung besteht die Gesellschaft als solche nicht; die Handelndenhaftung trifft nach dem Wortlaut jeden, nach der Rechtsprechung nur den Geschäftsführer (und die Gesellschafter beim Anstellungsvertrag), und nicht vor dem Gesellschaftsvertrag.
* **Schuldübernahme binnen drei Monaten (`frist2_fristende`, `frist2_grenze`, `fristende2_frueh`, `binnenFrist2_bis_rechnerisch`, `schulduebernahme2_beispiele`, `sacheinlage2_ausgeschlossen`):** Bis zum rechnerischen Ende ist jeder Tag ab der Eintragung binnen der Frist (Allsatz); ein Ende auf einem Samstag, Sonntag oder Feiertag ist offen bis zum nächsten Werktag. Ob die Frist auch die Mitteilung erfasst, ist offen; eine Verpflichtung aus einer Sacheinlagevereinbarung kann nie übernommen werden (Allsatz).
* **Eintragungsvoraussetzungen (`eintragung3_beispiele`):** Vertrag (bzw. Erklärung) und Bestellung der Geschäftsführer sind notwendige Bedingungen; sind sie erfüllt, folgt daraus allein keine Eintragung.

**Annahmen:**

* Kodierung: `besteht` = die Rechtsfolge tritt ein oder die Norm lässt zu, `ausgeschlossen` = die Norm schließt aus, ‚nicht geregelt‘ = die Norm sagt zum Fall nichts (kein Umkehrschluss), `offen` = eine Wertung oder Lesart ist offen. ‚Hat zur Voraussetzung‘ (§ 3 Abs 1) ist eine notwendige Bedingung.
* Unbestimmte Begriffe sind Wertungen ohne Voreinstellung, je Merkmal eine: gesetzlich zulässiger Zweck, Versicherungsgeschäfte, Tätigkeit als politischer Verein (§ 1), Handeln im Namen der Gesellschaft (§ 2 Abs 1), Vertrag mit dem Schuldner an dessen Stelle und Mitteilung an den Gläubiger (§ 2 Abs 2), Abschluss des Vertrags, Bestellung der Geschäftsführer und inhaltliche Undeutlichkeit (§ 3 Abs 1).
* Frist des § 2 Abs 2: rechnerisches Ende mit `Datum.plusMonate` (Tag gleicher Zahl im dritten Folgemonat, sonst Monatsletzter, § 902 Abs 2 ABGB als Annahme); der Tag der Eintragung zählt als ‚nach der Eintragung‘; die Mitteilung muss am oder nach dem Tag der Vereinbarung liegen. Rahmen der Verschiebung offen (siehe Wortlautfragen). Die Beispiele rechnen mit `kalender2026` (Feiertage 2026 und 2027, Notifikation des Karfreitags offen).
* § 3 Abs 1 Z 1 gilt bei der Einpersonengründung für die Erklärung über die Errichtung (§ 3 Abs 2 Satz 1); die Eingabe heißt darum ‚Vertrag abgeschlossen bzw. Erklärung abgegeben‘.
* Der Rechtssatz RS0059173 erging zum ‚Handelsregister‘, RS0059370 zur Gliederung ‚§ 3 Z 1‘, RS0059727 und RS0032632 zu früheren Fassungen; die Fassungsgeschichte ist nicht geprüft.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, `~/scratch/mut/gmbhg/Errichtung1`): 70 Mutanten, 59 gültig, 54 getötet, 5 überlebt, 11 ungültig (Fehler in einer Definition).

* **Sätze ohne brechenden Mutanten (0/13):** keine.
* **Definitionen ohne Killer:** keine.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** keine.
* **Überlebende (5), alle gleichwertig:** In `errichtung1` (Zeile mit `ausschlussAbs2`) sind die Argumente von `Wertung.oder` vertauscht, in `zustimmungEntbehrlichNach2` (zweimal) und `eintragungsvoraussetzungen3` (zweimal) die Argumente von `Wertung.und`. `Wertung.und` und `Wertung.oder` sind kommutativ (in Lean für alle Wertungen durch Fallunterscheidung bewiesen, Hilfsdatei außerhalb des Repos), die Mutanten berechnen also für jede Eingabe dasselbe.


## Nicht modelliert

Nicht abgebildet sind die Haftung der Vorgesellschaft selbst und nach Rechtsscheingrundsätzen (RS0111557), die Haftung der Gesellschafter der Vorgründungsgesellschaft als GesBR (RS0109826, RS0022293), die Haftung von Bevollmächtigten nach Art 8 Nr 11 der 3. EVHGB (RS0059530), die Gründerpflichten im Innenverhältnis (RS0052720), die Folgen von Mängeln des Gesellschaftsvertrags nach der Eintragung (RS0018376), das allgemeine Recht der Schuldübernahme ohne die Voraussetzungen des § 2 Abs 2 und die Auslegung des Gesellschaftsvertrags (RS0059374). Alle Stellen der §§ 1 bis 3 sind modelliert (keine `@nicht-modelliert`-Zeile).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 GmbHG, OGH RS0059173, RS0059530, RS0059405, RS0109826, RS0059513, RS0059370, RS0059727 | `ausschluss1_fuer_alle`, `handelnde2_beispiele`, `frist2_fristende`, `binnenFrist2_bis_rechnerisch`, `schulduebernahme2_beispiele`, `sacheinlage2_ausgeschlossen`, `eintragung3_beispiele`

namespace AustrianLawLean.GmbHG.Errichtung1

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)

/-! ## Zweck und ausgeschlossene Tätigkeiten (§ 1) -/

/-- Lesart zum unzulässigen Zweck: der Wortlaut des § 1 Abs 1 (er nennt nur den zulässigen Zweck und sagt zum unzulässigen nichts) oder der
    Rechtssatz OGH RS0059173 (ein nicht erlaubter Zweck im Sinn des § 1: die Eintragung ist abzulehnen). -/
inductive LesartZweck1 where
  | wortlaut
  | rechtssatzRS0059173
  deriving DecidableEq, Repr

/-- **§ 1 Abs 1 und 2:** Eine GmbH kann nach Maßgabe der Bestimmungen des GmbHG zu jedem gesetzlich zulässigen Zweck durch eine oder mehrere
    Personen errichtet werden (Abs 1); vom Betrieb von Versicherungsgeschäften und von der Tätigkeit als politische Vereine ist sie ausgeschlossen
    (Abs 2). Kodierung: `besteht` heißt, § 1 lässt die Errichtung zu (die übrigen Voraussetzungen ‚nach Maßgabe der Bestimmungen dieses Gesetzes‘
    rechnet dieses Ergebnis nicht); `ausgeschlossen`, wenn der Gegenstand feststehend Versicherungsgeschäfte oder die Tätigkeit als politischer
    Verein umfasst (Abs 2) oder, nur in der Lesart `LesartZweck1.rechtssatzRS0059173`, der Zweck feststehend nicht gesetzlich zulässig ist;
    ‚nicht geregelt‘ ohne Errichter (null Personen) und, in der Lesart des Wortlauts, bei unzulässigem Zweck (der Text schweigt dazu);
    `offen`, wo eine Wertung offen ist. Die Zulässigkeit des Zwecks ist eine Wertung ohne Voreinstellung (unbestimmter Begriff ‚gesetzlich
    zulässiger Zweck‘), ebenso die beiden Tätigkeiten des Abs 2.
    * @key p1/abs1
    * @key p1/abs2 -/
def errichtung1 (l : LesartZweck1) (anzahlErrichter : Nat)
    (zweckGesetzlichZulaessig betriebVonVersicherungsgeschaeften taetigkeitAlsPolitischerVerein : Wertung) : Ausgang :=
  let ausschlussAbs2 := Wertung.oder betriebVonVersicherungsgeschaeften taetigkeitAlsPolitischerVerein
  if anzahlErrichter = 0 then .nichtGeregelt
  else if ausschlussAbs2 = .ja then .ausgeschlossen
  else if zweckGesetzlichZulaessig = .nein ∧ l = .rechtssatzRS0059173 then .ausgeschlossen
  else if ausschlussAbs2 = .offen then .offen
  else
    match zweckGesetzlichZulaessig with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-! ## Die Gesellschaft vor der Eintragung (§ 2 Abs 1) -/

/-- Liegt der Tag `tag` vor der Eintragung? Ohne Eintragung (`none`) immer; sonst, wenn er vor dem Tag der Eintragung liegt. Annahme: Der Tag der
    Eintragung selbst zählt als ‚nach der Eintragung‘ (die Uhrzeit wird nicht modelliert).
    * Keine Stelle des Gesetzes; Baustein für § 2. -/
def vorDerEintragung2 (eintragung : Option Datum) (tag : Datum) : Bool :=
  match eintragung with
  | none => true
  | some e => decide (tag.toTag < e.toTag)

/-- **§ 2 Abs 1 Satz 1:** Vor der Eintragung in das Firmenbuch besteht die Gesellschaft als solche nicht: Das Bestehen als Gesellschaft ist
    am Tag `tag` vor der Eintragung `ausgeschlossen`; ab der Eintragung sagt der Satz nichts (‚nicht geregelt‘, kein Umkehrschluss).
    * @key p2/abs1/satz1 -/
def bestehenAlsGesellschaft2 (eintragung : Option Datum) (tag : Datum) : Ausgang :=
  if vorDerEintragung2 eintragung tag then .ausgeschlossen else .nichtGeregelt

/-- Lesart des Begriffs ‚die Handelnden‘ in § 2 Abs 1 Satz 2: nach dem Wortlaut jeder, der vor der Eintragung im Namen der Gesellschaft
    handelt; nach der Rechtsprechung nur der Geschäftsführer der Vorgesellschaft (OGH RS0059530), im Gründungsstadium beim Abschluss des
    Anstellungsvertrags auch die Gesellschafter (OGH RS0059405), und nicht im Stadium der Vorgründungsgesellschaft vor dem Gesellschaftsvertrag
    (OGH RS0109826). -/
inductive LesartHandelnde2 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- In welcher Rolle eine Person im Namen der Gesellschaft gehandelt hat. -/
inductive Rolle2 where
  /-- Als Geschäftsführer der Vorgesellschaft (auch über einen Bevollmächtigten, OGH RS0059530). -/
  | geschaeftsfuehrer
  /-- Als Gesellschafter beim Beschluss über den Anstellungsvertrag des Geschäftsführers im Gründungsstadium (OGH RS0059405). -/
  | gesellschafterBeimAnstellungsvertrag
  /-- Als Bevollmächtigter unterhalb der Geschäftsführerebene, der nicht als Organ aufgetreten ist (OGH RS0059530). -/
  | bevollmaechtigterUnterhalbDerGeschaeftsfuehrer
  /-- In einer anderen Rolle. -/
  | anderePerson
  deriving DecidableEq, Repr

/-- **§ 2 Abs 1 Satz 2:** Wird vor der Eintragung im Namen der Gesellschaft gehandelt, so haften die Handelnden persönlich zur ungeteilten Hand
    (Gesamtschuldner). Kodierung: `besteht` ist die persönliche Haftung des Handelnden zur ungeteilten Hand; ‚nicht geregelt‘, wenn am Tag der
    Handlung schon eingetragen ist, wenn feststehend nicht im Namen der Gesellschaft gehandelt wurde, oder wenn die Person nach der Lesart kein
    Handelnder ist (ein Rechtssatz, der nur sagt, wer kein Handelnder ist, macht daraus keinen Ausschluss); `offen`, wenn offen ist, ob im Namen
    der Gesellschaft gehandelt wurde. Lesart `LesartHandelnde2.wortlaut`: jede Person; `LesartHandelnde2.rechtsprechung`: nur nach Abschluss des
    Gesellschaftsvertrags (RS0109826) und nur als Geschäftsführer oder als Gesellschafter beim Anstellungsvertrag (RS0059530, RS0059405).
    * @key p2/abs1/satz2 -/
def handelndenhaftung2 (l : LesartHandelnde2) (eintragung : Option Datum) (handlungstag : Datum) (gesellschaftsvertragAbgeschlossen : Bool)
    (rolle : Rolle2) (imNamenDerGesellschaftGehandelt : Wertung) : Ausgang :=
  if !vorDerEintragung2 eintragung handlungstag then .nichtGeregelt
  else
    match l with
    | .wortlaut => folgeWenn imNamenDerGesellschaftGehandelt
    | .rechtsprechung =>
      if !gesellschaftsvertragAbgeschlossen then .nichtGeregelt
      else
        match rolle with
        | .geschaeftsfuehrer | .gesellschafterBeimAnstellungsvertrag => folgeWenn imNamenDerGesellschaftGehandelt
        | .bevollmaechtigterUnterhalbDerGeschaeftsfuehrer | .anderePerson => .nichtGeregelt

/-! ## Schuldübernahme nach der Eintragung (§ 2 Abs 2 und 3) -/

/-- **§ 2 Abs 2 (Frist, ein Rahmen):** Das Ende der Frist ‚binnen drei Monaten nach der Eintragung‘ nach dem Rahmen `r` der Verschiebung: das
    rechnerische Ende `Datum.plusMonate` der Eintragung um drei Monate (Zählweise: der Tag mit derselben Zahl im dritten Folgemonat, fehlt er,
    der letzte Tag dieses Monats; Annahme nach § 902 Abs 2 ABGB, der Tag der Eintragung zählt nicht mit), dann `Regel.ende`. Ob und nach welchem Rahmen
    sich ein Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht; das rechnet erst `fristende2`.
    * @key p2/abs2 -/
def fristendeNach2 (r : Regel) (k : Fristkalender) (eintragung : Datum) : Ende :=
  r.ende k (eintragung.plusMonate 3).toTag

/-- **§ 2 Abs 2 (Frist, offene Lesart des Rahmens):** Das Ende der Frist von drei Monaten nach der Eintragung, wenn offen ist, ob es sich auf den
    nächsten Werktag verschiebt: `Ende.aus` des Endes ohne Verschiebung (`Regel.keine`) und des Endes nach der Voreinstellung des Zivilrechts
    (`Regel.zivilrecht`, Art 5 EuFrÜb: Samstag, Sonntag, Feiertag, Karfreitag offen), `offen` dazwischen, wenn sie sich unterscheiden. Die Frist
    ist eine Frist für eine Handlung (Vereinbarung und Mitteilung), aber weder der Text noch ein gelesener Rechtssatz sagt, ob Art 5 EuFrÜb oder
    § 903 Satz 3 ABGB sie verlängert; § 903 Satz 3 ABGB (`Regel.abgb903`) liegt zwischen beiden Enden.
    * @key p2/abs2 -/
def fristende2 (k : Fristkalender) (eintragung : Datum) : Ende :=
  let a := fristendeNach2 .keine k eintragung
  let b := fristendeNach2 Regel.zivilrecht k eintragung
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- **§ 2 Abs 2 (binnen der Frist):** Liegt der Tag `tag` binnen drei Monaten nach der Eintragung? `nein` vor dem Tag der Eintragung (der Text
    sagt ‚nach der Eintragung‘), sonst `Ende.rechtzeitig` zu `fristende2`: `ja` bis zum rechnerischen Ende, `nein` nach dem spätesten Ende,
    `offen` dazwischen.
    * @key p2/abs2 -/
def binnenFrist2 (k : Fristkalender) (eintragung tag : Datum) : Wertung :=
  if tag.toTag < eintragung.toTag then .nein else (fristende2 k eintragung).rechtzeitig tag.toTag

/-- **§ 2 Abs 3:** Verpflichtungen aus Vereinbarungen über Sacheinlagen können nicht übernommen werden: Die Übernahme ist `ausgeschlossen`,
    wenn die Verpflichtung aus einer Vereinbarung über Sacheinlagen stammt; sonst sagt Abs 3 nichts (‚nicht geregelt‘).
    * @key p2/abs3 -/
def uebernahmeAusgeschlossen2 (ausVereinbarungUeberSacheinlagen : Bool) : Ausgang :=
  if ausVereinbarungUeberSacheinlagen then .ausgeschlossen else .nichtGeregelt

/-- Wer dem Gläubiger die Schuldübernahme mitteilt. -/
inductive Mitteilender2 where
  | gesellschaft
  | schuldner
  | andererMitteilender
  deriving DecidableEq, Repr

/-- Ist der Mitteilende einer der beiden, die § 2 Abs 2 nennt (die Gesellschaft oder der Schuldner)?
    * Keine Stelle des Gesetzes; Baustein für § 2 Abs 2. -/
def mitteilenderGenannt2 (m : Mitteilender2) : Bool :=
  match m with
  | .gesellschaft | .schuldner => true
  | .andererMitteilender => false

/-- Lesart des Bezugs von ‚binnen drei Monaten‘ in § 2 Abs 2 (Wortlautfrage ohne Rechtssatz): Die Frist gilt für die Vereinbarung und die
    Mitteilung (‚binnen drei Monaten … vereinbart und … mitgeteilt wird‘) oder nur für die Vereinbarung. -/
inductive LesartFrist2 where
  | fristFuerVereinbarungUndMitteilung
  | fristNurFuerVereinbarung
  deriving DecidableEq, Repr

/-- **§ 2 Abs 2 und 3 (eine Lesart des Fristbezugs):** Übernimmt die Gesellschaft eine vor ihrer Eintragung in ihrem Namen eingegangene
    Verpflichtung durch Vertrag mit dem Schuldner so, dass sie an seine Stelle tritt, bedarf es zur Wirksamkeit der Schuldübernahme der Zustimmung
    des Gläubigers nicht, wenn sie binnen drei Monaten nach der Eintragung vereinbart und dem Gläubiger von der Gesellschaft oder dem Schuldner
    mitgeteilt wird. Kodierung: `besteht` heißt, die Zustimmung des Gläubigers ist entbehrlich; `ausgeschlossen` bei einer Verpflichtung aus einer
    Vereinbarung über Sacheinlagen (Abs 3, `uebernahmeAusgeschlossen2`); ‚nicht geregelt‘, wenn eine Voraussetzung feststehend fehlt (dann gilt das
    allgemeine Recht der Schuldübernahme, das hier nicht modelliert ist); `offen`, wo eine Wertung oder das Fristende offen ist. Die Mitteilung ist
    der Tag und der Mitteilende (`none`: keine Mitteilung); sie muss am oder nach dem Tag der Vereinbarung liegen (Annahme: mitgeteilt wird die
    vereinbarte Übernahme). Ob ein Verhalten Mitteilung ist, auch konkludent (OGH RS0059513), ist die Wertung `mitteilungAnDenGlaeubiger`.
    * @key p2/abs2
    * @key p2/abs3 -/
def zustimmungEntbehrlichNach2 (l : LesartFrist2) (k : Fristkalender) (eintragung vereinbarung : Datum)
    (mitteilung : Option (Datum × Mitteilender2)) (vorDerEintragungImNamenEingegangen ausVereinbarungUeberSacheinlagen : Bool)
    (vertragMitDemSchuldnerAnDessenStelle mitteilungAnDenGlaeubiger : Wertung) : Ausgang :=
  if uebernahmeAusgeschlossen2 ausVereinbarungUeberSacheinlagen = .ausgeschlossen then .ausgeschlossen
  else if !vorDerEintragungImNamenEingegangen then .nichtGeregelt
  else
    let mitteilungW : Wertung :=
      match mitteilung with
      | none => .nein
      | some (tag, m) =>
        let zeit : Wertung :=
          match l with
          | .fristFuerVereinbarungUndMitteilung => binnenFrist2 k eintragung tag
          | .fristNurFuerVereinbarung => .ja
        Wertung.und (Wertung.ofBool (mitteilenderGenannt2 m && decide (vereinbarung.toTag ≤ tag.toTag)))
          (Wertung.und zeit mitteilungAnDenGlaeubiger)
    folgeWenn (Wertung.und vertragMitDemSchuldnerAnDessenStelle (Wertung.und (binnenFrist2 k eintragung vereinbarung) mitteilungW))

/-- **§ 2 Abs 2 und 3 (offene Lesart des Fristbezugs):** wie `zustimmungEntbehrlichNach2`, aber ohne die Lesart zu entscheiden: Stimmen beide
    Lesarten (`LesartFrist2`) überein, ist das ihr Ergebnis, sonst `offen` (nur wenn die Mitteilung nach dem Ende der Frist liegt).
    * @key p2/abs2
    * @key p2/abs3 -/
def zustimmungEntbehrlich2 (k : Fristkalender) (eintragung vereinbarung : Datum) (mitteilung : Option (Datum × Mitteilender2))
    (vorDerEintragungImNamenEingegangen ausVereinbarungUeberSacheinlagen : Bool)
    (vertragMitDemSchuldnerAnDessenStelle mitteilungAnDenGlaeubiger : Wertung) : Ausgang :=
  let a := zustimmungEntbehrlichNach2 .fristFuerVereinbarungUndMitteilung k eintragung vereinbarung mitteilung
    vorDerEintragungImNamenEingegangen ausVereinbarungUeberSacheinlagen vertragMitDemSchuldnerAnDessenStelle mitteilungAnDenGlaeubiger
  let b := zustimmungEntbehrlichNach2 .fristNurFuerVereinbarung k eintragung vereinbarung mitteilung
    vorDerEintragungImNamenEingegangen ausVereinbarungUeberSacheinlagen vertragMitDemSchuldnerAnDessenStelle mitteilungAnDenGlaeubiger
  if a = b then a else .offen

/-! ## Eintragungsvoraussetzungen und Einpersonengründung (§ 3) -/

/-- Lesart zum Abschluss des Gesellschaftsvertrags (§ 3 Abs 1 Z 1): der Wortlaut oder der Rechtssatz OGH RS0059370 (ein inhaltlich undeutlicher
    Gesellschaftsvertrag entspricht dem Eintragungserfordernis nicht; zur früheren Gliederung ‚§ 3 Z 1‘). -/
inductive LesartVertrag3 where
  | wortlaut
  | rechtssatzRS0059370
  deriving DecidableEq, Repr

/-- **§ 3 Abs 1:** Die Eintragung hat zur Voraussetzung den Abschluss des Gesellschaftsvertrags (Z 1; bei der Einpersonengründung die Erklärung
    über die Errichtung, Abs 2 Satz 1) und die Bestellung der Geschäftsführer (Z 2). ‚Hat zur Voraussetzung‘ ist eine notwendige Bedingung: Fehlt
    eine Voraussetzung feststehend, ist die Eintragung `ausgeschlossen`; sind beide erfüllt, folgt daraus allein nichts (‚nicht geregelt‘, weitere
    Voraussetzungen stehen in anderen Bestimmungen); `offen` sonst. In der Lesart `LesartVertrag3.rechtssatzRS0059370` ist Z 1 nur erfüllt, wenn der
    Vertrag nicht inhaltlich undeutlich ist (Wertung ohne Voreinstellung).
    * @key p3/abs1/satz1
    * @key p3/abs1/z1
    * @key p3/abs1/z2 -/
def eintragungsvoraussetzungen3 (l : LesartVertrag3) (vertragAbgeschlossenBzwErklaerungAbgegeben geschaeftsfuehrerBestellt
    vertragInhaltlichUndeutlich : Wertung) : Ausgang :=
  let z1 : Wertung :=
    match l with
    | .wortlaut => vertragAbgeschlossenBzwErklaerungAbgegeben
    | .rechtssatzRS0059370 => Wertung.und vertragAbgeschlossenBzwErklaerungAbgegeben (Wertung.nicht vertragInhaltlichUndeutlich)
  notwendigeBedingung (Wertung.und z1 geschaeftsfuehrerBestellt)

/-- Die Grundlage der Gesellschaft: der Gesellschaftsvertrag oder die Erklärung über die Errichtung (§ 3 Abs 2 Satz 1). -/
inductive Grundlage3 where
  | gesellschaftsvertrag
  | errichtungserklaerung
  deriving DecidableEq, Repr

/-- **§ 3 Abs 2 Satz 1:** Wird die Gesellschaft nur durch eine Person errichtet, so wird der Gesellschaftsvertrag durch die Erklärung über die
    Errichtung ersetzt: bei einer Person die Errichtungserklärung, bei mehreren der Gesellschaftsvertrag; ohne Person `none`.
    * @key p3/abs2/satz1 -/
def grundlage3 (anzahlErrichter : Nat) : Option Grundlage3 :=
  if anzahlErrichter = 0 then none
  else if anzahlErrichter = 1 then some .errichtungserklaerung
  else some .gesellschaftsvertrag

/-- Passt die Grundlage `g` zur Zahl der Errichter (§ 3 Abs 2 Satz 1)? Gebraucht im Modul `Gesellschaftsvertrag4` für ‚jeden Gesellschafter‘.
    * @key p3/abs2/satz1 -/
def passtZurGrundlage3 (g : Grundlage3) (anzahlErrichter : Nat) : Bool :=
  grundlage3 anzahlErrichter == some g

/-- Wie die Vorschriften über den Gesellschaftsvertrag anzuwenden sind. -/
inductive Anwendung3 where
  | unmittelbar
  | sinngemaess
  deriving DecidableEq, Repr

/-- **§ 3 Abs 2 Satz 2:** Auf die Errichtungserklärung sind die Vorschriften über den Gesellschaftsvertrag sinngemäß anzuwenden: auf den Vertrag
    unmittelbar, auf die Erklärung sinngemäß. Die Wirkung im Einzelnen zeigen die Sätze im Modul `Gesellschaftsvertrag4` (dieselben Anforderungen
    an Inhalt, Form und Vollmacht für beide Grundlagen; ‚jeder Gesellschafter‘ ist bei der Erklärung der eine).
    * @key p3/abs2/satz2 -/
def anwendungDerVertragsvorschriften3 (g : Grundlage3) : Anwendung3 :=
  match g with
  | .gesellschaftsvertrag => .unmittelbar
  | .errichtungserklaerung => .sinngemaess

/-! ## Sätze -/

/-- § 1: Bei zulässigem Zweck und ohne die Tätigkeiten des Abs 2 lässt § 1 die Errichtung zu, durch eine Person ebenso wie durch zwei; ohne Person
    ‚nicht geregelt‘. Versicherungsgeschäfte oder politischer Verein schließen aus, in jeder Lesart; offen gebliebene Tätigkeiten machen das
    Ergebnis offen. Ein unzulässiger Zweck: nach dem Wortlaut ‚nicht geregelt‘, nach RS0059173 ausgeschlossen; offener Zweck bleibt offen. -/
theorem zweck1_beispiele :
    errichtung1 .wortlaut 1 .ja .nein .nein = .besteht ∧ errichtung1 .wortlaut 2 .ja .nein .nein = .besteht ∧
    errichtung1 .wortlaut 0 .ja .nein .nein = .nichtGeregelt ∧
    errichtung1 .wortlaut 2 .ja .ja .nein = .ausgeschlossen ∧ errichtung1 .wortlaut 2 .ja .nein .ja = .ausgeschlossen ∧
    errichtung1 .rechtssatzRS0059173 2 .ja .ja .offen = .ausgeschlossen ∧
    errichtung1 .wortlaut 2 .ja .offen .nein = .offen ∧ errichtung1 .wortlaut 2 .ja .nein .offen = .offen ∧
    errichtung1 .wortlaut 2 .nein .nein .nein = .nichtGeregelt ∧ errichtung1 .rechtssatzRS0059173 2 .nein .nein .nein = .ausgeschlossen ∧
    errichtung1 .rechtssatzRS0059173 2 .nein .offen .nein = .ausgeschlossen ∧ errichtung1 .wortlaut 2 .nein .offen .nein = .offen ∧
    errichtung1 .wortlaut 2 .offen .nein .nein = .offen ∧ errichtung1 .rechtssatzRS0059173 2 .offen .nein .nein = .offen ∧
    errichtung1 .rechtssatzRS0059173 2 .ja .nein .nein = .besteht := by decide

/-- § 1 Abs 2 für alle Eingaben: Steht fest, dass die Gesellschaft Versicherungsgeschäfte betreiben oder als politischer Verein tätig sein soll, ist
    die Errichtung bei mindestens einem Errichter ausgeschlossen, in jeder Lesart und bei jedem Zweck. -/
theorem ausschluss1_fuer_alle (l : LesartZweck1) (n : Nat) (hn : 0 < n) (z w : Wertung) :
    errichtung1 l n z .ja w = .ausgeschlossen ∧ errichtung1 l n z w .ja = .ausgeschlossen := by
  have h : n ≠ 0 := by omega
  cases w <;> simp [errichtung1, Wertung.oder, h]

/-- § 1 Abs 1 und § 3 Abs 2 gegen OGH RS0059727 (1962, mindestens zwei Gesellschafter bei der Eintragung): Nach dem geltenden Wortlaut lässt § 1
    die Errichtung durch eine Person zu, und die Grundlage ist dann die Errichtungserklärung. -/
theorem einpersonengruendung1_3 :
    errichtung1 .wortlaut 1 .ja .nein .nein = .besteht ∧ grundlage3 1 = some .errichtungserklaerung ∧
    passtZurGrundlage3 .errichtungserklaerung 1 = true ∧ passtZurGrundlage3 .gesellschaftsvertrag 1 = false := by decide

/-- § 2 Abs 1 Satz 1: Vor der Eintragung am 16. 9. 2026 (am 15. 9.) besteht die Gesellschaft als solche nicht, am Tag der Eintragung und danach
    sagt der Satz nichts; ohne Eintragung besteht sie nicht. -/
theorem bestehen2_beispiele :
    bestehenAlsGesellschaft2 (some ⟨2026, 9, 16⟩) ⟨2026, 9, 15⟩ = .ausgeschlossen ∧
    bestehenAlsGesellschaft2 (some ⟨2026, 9, 16⟩) ⟨2026, 9, 16⟩ = .nichtGeregelt ∧
    bestehenAlsGesellschaft2 (some ⟨2026, 9, 16⟩) ⟨2026, 9, 17⟩ = .nichtGeregelt ∧
    bestehenAlsGesellschaft2 none ⟨2026, 9, 17⟩ = .ausgeschlossen := by decide

/-- § 2 Abs 1 Satz 2: Der Geschäftsführer, der am Tag vor der Eintragung im Namen der Gesellschaft handelt, haftet in beiden Lesarten; am Tag der
    Eintragung sagt der Satz nichts. Ein Bevollmächtigter unterhalb der Geschäftsführerebene haftet nach dem Wortlaut, nach der Rechtsprechung
    nicht nach § 2 (‚nicht geregelt‘); ebenso eine andere Person. Vor dem Abschluss des Gesellschaftsvertrags (Vorgründungsgesellschaft) haftet
    nach dem Wortlaut jeder Handelnde, nach RS0109826 keiner nach § 2. Offenes Handeln im Namen bleibt offen. -/
theorem handelnde2_beispiele :
    handelndenhaftung2 .wortlaut (some ⟨2026, 9, 16⟩) ⟨2026, 9, 15⟩ true .geschaeftsfuehrer .ja = .besteht ∧
    handelndenhaftung2 .rechtsprechung (some ⟨2026, 9, 16⟩) ⟨2026, 9, 15⟩ true .geschaeftsfuehrer .ja = .besteht ∧
    handelndenhaftung2 .wortlaut (some ⟨2026, 9, 16⟩) ⟨2026, 9, 16⟩ true .geschaeftsfuehrer .ja = .nichtGeregelt ∧
    handelndenhaftung2 .rechtsprechung (some ⟨2026, 9, 16⟩) ⟨2026, 9, 16⟩ true .geschaeftsfuehrer .ja = .nichtGeregelt ∧
    handelndenhaftung2 .wortlaut none ⟨2026, 9, 15⟩ true .bevollmaechtigterUnterhalbDerGeschaeftsfuehrer .ja = .besteht ∧
    handelndenhaftung2 .rechtsprechung none ⟨2026, 9, 15⟩ true .bevollmaechtigterUnterhalbDerGeschaeftsfuehrer .ja = .nichtGeregelt ∧
    handelndenhaftung2 .rechtsprechung none ⟨2026, 9, 15⟩ true .anderePerson .ja = .nichtGeregelt ∧
    handelndenhaftung2 .wortlaut none ⟨2026, 9, 15⟩ true .anderePerson .ja = .besteht ∧
    handelndenhaftung2 .rechtsprechung none ⟨2026, 9, 15⟩ true .gesellschafterBeimAnstellungsvertrag .ja = .besteht ∧
    handelndenhaftung2 .wortlaut none ⟨2026, 9, 15⟩ false .geschaeftsfuehrer .ja = .besteht ∧
    handelndenhaftung2 .rechtsprechung none ⟨2026, 9, 15⟩ false .geschaeftsfuehrer .ja = .nichtGeregelt ∧
    handelndenhaftung2 .wortlaut none ⟨2026, 9, 15⟩ true .geschaeftsfuehrer .nein = .nichtGeregelt ∧
    handelndenhaftung2 .rechtsprechung none ⟨2026, 9, 15⟩ true .geschaeftsfuehrer .offen = .offen ∧
    handelndenhaftung2 .wortlaut none ⟨2026, 9, 15⟩ true .anderePerson .offen = .offen := by decide

/-- § 2 Abs 2, Fristende: Eintragung am 16. 9. 2026, Ende am Mittwoch, 16. 12. 2026 (fest). Eintragung am 8. 9. 2026: rechnerisches Ende am
    Feiertag 8. 12. 2026 (Dienstag), ohne Verschiebung dieser Tag, nach Art 5 EuFrÜb der 9. 12.: `offen` dazwischen. Ende am Samstag, 19. 12. 2026:
    offen bis Montag, 21. 12.; Ende am Christtag, 25. 12. 2026: offen bis Montag, 28. 12. (Stefanitag, Sonntag). Eintragung am 30. 11. 2026: Klemmregel,
    rechnerisches Ende Sonntag, 28. 2. 2027, offen bis 1. 3. 2027. Eintragung am 3. 1. 2026: Ende am Karfreitag, 3. 4. 2026, nach Art 5 EuFrÜb wegen der
    offenen Notifikation des Karfreitags bis Dienstag, 7. 4. 2026 offen. Ohne Verschiebung bleibt jedes Ende das rechnerische. -/
theorem frist2_fristende :
    fristende2 kalender2026 ⟨2026, 9, 16⟩ = .am (tagNr 2026 12 16) ∧
    fristende2 kalender2026 ⟨2026, 9, 8⟩ = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    fristende2 kalender2026 ⟨2026, 9, 19⟩ = .offen (tagNr 2026 12 19) (tagNr 2026 12 21) ∧
    fristende2 kalender2026 ⟨2026, 9, 25⟩ = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    fristende2 kalender2026 ⟨2026, 11, 30⟩ = .offen (tagNr 2027 2 28) (tagNr 2027 3 1) ∧
    fristende2 kalender2026 ⟨2026, 1, 3⟩ = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    fristendeNach2 .keine kalender2026 ⟨2026, 9, 8⟩ = .am (tagNr 2026 12 8) ∧
    fristendeNach2 Regel.zivilrecht kalender2026 ⟨2026, 9, 8⟩ = .am (tagNr 2026 12 9) ∧
    fristendeNach2 .abgb903 kalender2026 ⟨2026, 9, 19⟩ = .am (tagNr 2026 12 19) := by decide +kernel

/-- § 2 Abs 2, binnen der Frist an der Grenze: Eintragung 16. 9. 2026: am 16. 12. noch (`ja`), am 17. 12. nicht mehr (`nein`); am Tag der Eintragung
    `ja`, am Tag davor `nein`. Eintragung 8. 9. 2026 (Ende am Feiertag 8. 12.): am 8. 12. `ja`, am 9. 12. `offen`, am 10. 12. `nein`. -/
theorem frist2_grenze :
    binnenFrist2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 12, 16⟩ = .ja ∧ binnenFrist2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 12, 17⟩ = .nein ∧
    binnenFrist2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 9, 16⟩ = .ja ∧ binnenFrist2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 9, 15⟩ = .nein ∧
    binnenFrist2 kalender2026 ⟨2026, 9, 8⟩ ⟨2026, 12, 8⟩ = .ja ∧ binnenFrist2 kalender2026 ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ = .offen ∧
    binnenFrist2 kalender2026 ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ = .nein := by decide +kernel

/-- § 2 Abs 2 für alle Eingaben: Das früheste mögliche Ende ist das rechnerische Ende (drei Monate nach der Eintragung); keine Lesart verkürzt die
    Frist. -/
theorem fristende2_frueh (k : Fristkalender) (e : Datum) : (fristende2 k e).frueh = (e.plusMonate 3).toTag := by
  unfold fristende2 fristendeNach2
  rw [AustrianLawLean.Grundlagen.Fristende.ende_keine, AustrianLawLean.Grundlagen.Fristende.aus_frueh]
  simp only [Ende.frueh]
  exact Nat.min_eq_left (AustrianLawLean.Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _)

/-- § 2 Abs 2 für alle Eingaben: Ein Tag ab der Eintragung bis zum rechnerischen Ende liegt immer binnen der Frist (`ja`), unabhängig vom Rahmen der
    Verschiebung. -/
theorem binnenFrist2_bis_rechnerisch (k : Fristkalender) (e tag : Datum) (h1 : e.toTag ≤ tag.toTag)
    (h2 : tag.toTag ≤ (e.plusMonate 3).toTag) : binnenFrist2 k e tag = .ja := by
  unfold binnenFrist2
  have h3 : ¬ tag.toTag < e.toTag := by omega
  simp only [h3, ↓reduceIte]
  apply AustrianLawLean.Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh
  rw [fristende2_frueh]
  exact h2

/-- § 2 Abs 2 und 3: Eintragung 16. 9. 2026, Vereinbarung 1. 10. 2026, Mitteilung durch die Gesellschaft am 1. 12. 2026: Zustimmung entbehrlich.
    Mitteilung erst am 20. 12. (nach dem Fristende 16. 12.): nach der Lesart ‚Frist für beide‘ ‚nicht geregelt‘, nach ‚Frist nur für die
    Vereinbarung‘ entbehrlich, ohne Entscheidung der Lesart `offen`. Vereinbarung am 17. 12.: in beiden Lesarten ‚nicht geregelt‘. Mitteilung durch
    einen Dritten oder keine: ‚nicht geregelt‘. Verpflichtung aus einer Sacheinlagevereinbarung: ausgeschlossen. Offene Wertungen: offen. -/
theorem schulduebernahme2_beispiele :
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .gesellschaft)) true false .ja .ja = .besteht ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .schuldner)) true false .ja .ja = .besteht ∧
    zustimmungEntbehrlichNach2 .fristFuerVereinbarungUndMitteilung kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩
      (some (⟨2026, 12, 20⟩, .gesellschaft)) true false .ja .ja = .nichtGeregelt ∧
    zustimmungEntbehrlichNach2 .fristNurFuerVereinbarung kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩
      (some (⟨2026, 12, 20⟩, .gesellschaft)) true false .ja .ja = .besteht ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 20⟩, .gesellschaft)) true false .ja .ja = .offen ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 12, 16⟩ (some (⟨2026, 12, 16⟩, .gesellschaft)) true false .ja .ja = .besteht ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 12, 17⟩ (some (⟨2026, 12, 17⟩, .gesellschaft)) true false .ja .ja = .nichtGeregelt ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .andererMitteilender)) true false .ja .ja = .nichtGeregelt ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 9, 30⟩, .gesellschaft)) true false .ja .ja = .nichtGeregelt ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ none true false .ja .ja = .nichtGeregelt ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .gesellschaft)) false false .ja .ja = .nichtGeregelt ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .gesellschaft)) true true .ja .ja = .ausgeschlossen ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .gesellschaft)) true false .nein .ja = .nichtGeregelt ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .gesellschaft)) true false .offen .ja = .offen ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 10, 1⟩ (some (⟨2026, 12, 1⟩, .gesellschaft)) true false .ja .offen = .offen ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ (some (⟨2026, 12, 9⟩, .gesellschaft)) true false .ja .ja = .offen ∧
    zustimmungEntbehrlich2 kalender2026 ⟨2026, 9, 16⟩ ⟨2026, 9, 15⟩ (some (⟨2026, 9, 20⟩, .gesellschaft)) true false .ja .ja = .nichtGeregelt := by
  decide +kernel

/-- § 2 Abs 3 für alle Eingaben: Eine Verpflichtung aus einer Vereinbarung über Sacheinlagen kann nicht (auch nicht nach Abs 2) übernommen werden,
    in beiden Lesarten des Fristbezugs und bei allen übrigen Eingaben. -/
theorem sacheinlage2_ausgeschlossen (k : Fristkalender) (e v : Datum) (m : Option (Datum × Mitteilender2)) (b : Bool) (w1 w2 : Wertung) :
    zustimmungEntbehrlich2 k e v m b true w1 w2 = .ausgeschlossen := by
  simp [zustimmungEntbehrlich2, zustimmungEntbehrlichNach2, uebernahmeAusgeschlossen2]

/-- § 3 Abs 1: Beide Voraussetzungen erfüllt: ‚nicht geregelt‘ (notwendige Bedingung, keine Eintragungspflicht daraus); fehlt der Vertrag oder die
    Bestellung der Geschäftsführer, ist die Eintragung ausgeschlossen; offen bleibt offen. Ein inhaltlich undeutlicher Vertrag genügt nach dem
    Wortlaut, nach RS0059370 nicht. -/
theorem eintragung3_beispiele :
    eintragungsvoraussetzungen3 .wortlaut .ja .ja .nein = .nichtGeregelt ∧ eintragungsvoraussetzungen3 .wortlaut .nein .ja .nein = .ausgeschlossen ∧
    eintragungsvoraussetzungen3 .wortlaut .ja .nein .nein = .ausgeschlossen ∧ eintragungsvoraussetzungen3 .wortlaut .offen .ja .nein = .offen ∧
    eintragungsvoraussetzungen3 .wortlaut .ja .offen .nein = .offen ∧
    eintragungsvoraussetzungen3 .wortlaut .ja .ja .ja = .nichtGeregelt ∧
    eintragungsvoraussetzungen3 .rechtssatzRS0059370 .ja .ja .ja = .ausgeschlossen ∧
    eintragungsvoraussetzungen3 .rechtssatzRS0059370 .ja .ja .nein = .nichtGeregelt ∧
    eintragungsvoraussetzungen3 .rechtssatzRS0059370 .ja .ja .offen = .offen ∧
    eintragungsvoraussetzungen3 .rechtssatzRS0059370 .ja .nein .offen = .ausgeschlossen := by decide

/-- § 3 Abs 2: Eine Person errichtet durch Erklärung, zwei oder mehr durch Vertrag, ohne Person keine Grundlage; die Vorschriften über den Vertrag
    gelten für die Erklärung sinngemäß. -/
theorem grundlage3_beispiele :
    grundlage3 0 = none ∧ grundlage3 1 = some .errichtungserklaerung ∧ grundlage3 2 = some .gesellschaftsvertrag ∧
    grundlage3 3 = some .gesellschaftsvertrag ∧
    passtZurGrundlage3 .gesellschaftsvertrag 2 = true ∧ passtZurGrundlage3 .errichtungserklaerung 2 = false ∧
    passtZurGrundlage3 .gesellschaftsvertrag 0 = false ∧ passtZurGrundlage3 .errichtungserklaerung 0 = false ∧
    anwendungDerVertragsvorschriften3 .gesellschaftsvertrag = .unmittelbar ∧
    anwendungDerVertragsvorschriften3 .errichtungserklaerung = .sinngemaess := by decide

end AustrianLawLean.GmbHG.Errichtung1
