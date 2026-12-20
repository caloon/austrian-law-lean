import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.AusschliessungBefangenheit
import AustrianLawLean.StPO.Rechtsschutzbeauftragter

/-!
# Sachverständige und Dolmetscher, Leichenbeschau und Obduktion (§§ 125, 126, 127, 128 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 125 (`NOR40050584`), § 126 (`NOR40267185`), § 127 (`NOR40270829`), § 128 (`NOR40181032`).

Das Modul rechnet, **was Sachverständige, Dolmetscher, Leichenbeschau und Obduktion sind** (§ 125), **wann und von wem Sachverständige und Dolmetscher bestellt werden, wann sie zu entheben sind und was der Beschuldigte beantragen kann** (§ 126), **welche Rechte und Pflichten sie haben, wann ein weiterer Sachverständiger beizuziehen ist und wann sie wegen Fristüberschreitung entheben oder bestraft werden können** (§ 127) sowie **die Leichenbeschau, die Obduktion und die Exhumierung** (§ 128). Die Befangenheitsgründe des § 47 Abs 1 stehen in `StPO.AusschliessungBefangenheit`, die Fristenrechnung in `StPO.Fristberechnung84`, die Gebühren der Sachverständigen im Verwaltungsverfahren in `AVG.SachverstaendigenGebuehren`.

Zitate:
* **§ 125 StPO:**
  * § 125 Satz 1: „Im Sinne dieses Gesetzes ist“
  * § 125 Z 1: „Sachverständiger … eine Person, die auf Grund besonderen Fachwissens in der Lage ist, beweiserhebliche Tatsachen festzustellen (Befundaufnahme) oder aus diesen rechtsrelevante Schlüsse zu ziehen und sie zu begründen (Gutachtenserstattung),“
  * § 125 Z 2: „Dolmetscher … eine Person, die auf Grund besonderer Kenntnisse in der Lage ist, aus der Verfahrenssprache in eine andere Sprache oder von einer anderen in die Verfahrenssprache zu übersetzen,“
  * § 125 Z 3: „Leichenbeschau … die Besichtigung der äußeren Beschaffenheit einer Leiche,“
  * § 125 Z 4: „Obduktion … die Öffnung einer Leiche durch einen Sachverständigen zum Zweck der Feststellung von Anlass und Ursache des Todes oder von anderen für die Aufklärung einer Straftat wesentlichen Umständen.“
* **§ 126 StPO:**
  * § 126 Abs 1 Satz 1: „Sachverständige sind zu bestellen, wenn für Ermittlungen oder für Beweisaufnahmen besonderes Fachwissen erforderlich ist, über welches die Strafverfolgungsbehörden durch ihre Organe, besondere Einrichtungen oder bei ihnen dauernd angestellte Personen nicht verfügen.“
  * § 126 Abs 1 Satz 2: „Dolmetscher sind im Rahmen der Übersetzungshilfe und dann zu bestellen, wenn eine Person vernommen wird, die der Verfahrenssprache nicht kundig ist (§ 56), oder für die Ermittlungen wesentliche Schriftstücke in die Verfahrenssprache zu übersetzen sind.“
  * § 126 Abs 2 Satz 1: „Als Sachverständige sind vor allem Personen zu bestellen, die in die Gerichtssachverständigen- und Gerichtsdolmetscherliste (§ 2 Abs. 1 des Bundesgesetzes über die allgemein beeideten und gerichtlichen zertifizierten Sachverständigen und Dolmetscher – SDG, BGBl. Nr. 137/1975) eingetragen sind.“
  * § 126 Abs 2 Satz 2: „Werden andere Personen bestellt, so sind sie zuvor über ihre wesentlichen Rechte und Pflichten zu informieren.“
  * § 126 Abs 2a Satz 1: „Als Dolmetscher ist von der Staatsanwaltschaft oder vom Gericht eine vom Bundesministerium für Justiz oder in dessen Auftrag von der Justizbetreuungsagentur zur Verfügung gestellte geeignete Person zu bestellen.“
  * § 126 Abs 2a Satz 2: „Zur Gewährleistung der Übersetzungshilfe durch die Kriminalpolizei hat diese eine vom Bundesministerium für Inneres oder in dessen Auftrag von einem Dienstleister zur Verfügung gestellte geeignete Person zu bestellen.“
  * § 126 Abs 2a Satz 3: „Für diese Dolmetscher gilt § 127 Abs. 1 erster Satz nicht.“
  * § 126 Abs 2b Satz 1: „Steht eine geeignete Person nach Abs. 2a nicht oder nicht rechtzeitig zur Verfügung oder besteht Grund zur Annahme, dass hinsichtlich aller nach Abs. 2a in Betracht kommenden Personen einer der Gründe des Abs. 4 vorliegt, so kann auch eine andere geeignete Person als Dolmetscher bestellt werden.“
  * § 126 Abs 2b Satz 2: „Dabei ist vorrangig eine in die Gerichtssachverständigen- und Gerichtsdolmetscherliste (§ 2 Abs. 1 SDG) eingetragene Person zu bestellen, im Übrigen jedoch nach Abs. 2 letzter Satz vorzugehen.“
  * § 126 Abs 2b Satz 3: „Wird eine solche Person durch die Kriminalpolizei als Dolmetscher bestellt, so richtet sich ihr Anspruch auf Abgeltung nach § 53b des Allgemeinen Verwaltungsverfahrensgesetzes (AVG), BGBl. Nr. 51/1991.“
  * § 126 Abs 2c: „Bei der Wahl von Sachverständigen oder Dolmetschern und der Bestimmung des Umfangs ihres Auftrags ist nach den Grundsätzen der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit vorzugehen.“
  * § 126 Abs 3 Satz 1: „Sachverständige sind von der Staatsanwaltschaft, für gerichtliche Ermittlungen oder Beweisaufnahmen (§§ 104, 105) und für das Hauptverfahren (§ 210 Abs. 2) jedoch vom Gericht zu bestellen.“
  * § 126 Abs 3 Satz 2: „Werden Angehörige des wissenschaftlichen Personals einer Universitätseinheit als Sachverständige bestellt, so ist eine Ausfertigung des Auftrags auch dem Leiter der Einheit zuzustellen.“
  * § 126 Abs 3 Satz 3: „Dem Beschuldigten ist eine Ausfertigung der Bestellung samt einer Information über seine Rechte nach Abs. 5 zuzustellen.“
  * § 126 Abs 3a Satz 1: „Sachverständige, die zum Zeitpunkt der Befassung oder der Bestellung durch die Staatsanwaltschaft oder das Gericht in mehr als zehn Verfahren die ihnen von der beauftragenden Stelle gesetzte oder bereits verlängerte Frist zur Erstattung eines schriftlichen Gutachtens überschritten haben, haben diesen Umstand der Staatsanwaltschaft oder dem Gericht unverzüglich mitzuteilen.“
  * § 126 Abs 3a Satz 2: „Der Sachverständige kann dennoch bestellt werden, wenn er glaubhaft macht, dass für die in Aussicht genommene Frist zur Erstattung des Gutachtens hinreichend vorgekehrt ist, wenn dem Erfordernis der Beiziehung eines Sachverständigen sonst mit vertretbarem Aufwand nicht entsprochen werden könnte oder wenn eine unverzügliche Befundaufnahme notwendig scheint, um eine erhebliche Beeinträchtigung der Ermittlungen oder von Beweismitteln abzuwenden.“
  * § 126 Abs 3b Satz 1: „Dem Sachverständigen oder Dolmetscher ist eine angemessene Frist für die Erstattung von Befund, Gutachten oder Übersetzung zu setzen.“
  * § 126 Abs 3b Satz 2: „Ist diesem die Einhaltung der Frist nicht möglich, so hat er dies der Staatsanwaltschaft oder dem Gericht binnen 14 Tagen ab Zustellung des Auftrags mitzuteilen und anzugeben, ob ihm eine Auftragserfüllung gegebenenfalls innerhalb einer längeren Frist möglich ist.“
  * § 126 Abs 3b Satz 3: „Die Staatsanwaltschaft oder das Gericht kann die Frist sodann angemessen verlängern.“
  * § 126 Abs 4 Satz 1: „Für Sachverständige und Dolmetscher gelten die Befangenheitsgründe des § 47 Abs. 1 sinngemäß.“
  * § 126 Abs 4 Satz 2: „Soweit sie befangen sind oder ihre Sachkunde in Zweifel steht, sind sie von der Staatsanwaltschaft, im Fall einer Bestellung durch das Gericht von diesem, von Amts wegen oder auf Grund von Einwänden ihres Amtes zu entheben, bei Vorliegen eines Befangenheitsgrundes gemäß § 47 Abs. 1 Z 1 und 2 bei sonstiger Nichtigkeit.“
  * § 126 Abs 4 Satz 3: „Im Hauptverfahren kann die Befangenheit eines Dolmetschers nicht bloß mit der Begründung geltend gemacht werden, dass er bereits im Ermittlungsverfahren tätig gewesen ist.“
  * § 126 Abs 5 Satz 1: „Im Ermittlungsverfahren hat der Beschuldigte das Recht, binnen 14 Tagen ab Zustellung (Abs. 3), Kenntnis eines Befangenheitsgrundes oder Vorliegen begründeter Zweifel an der Sachkunde des Sachverständigen einen Antrag auf dessen Enthebung zu stellen, er kann auch die Bestellung im Rahmen gerichtlicher Beweisaufnahme verlangen und eine andere, nach den Kriterien der Sachkunde (Abs. 2) besser qualifizierte Person zur Bestellung vorschlagen.“
  * § 126 Abs 5 Satz 2: „Will die Staatsanwaltschaft dem Begehren auf Umbestellung keine Folge geben oder wurde gerichtliche Beweisaufnahme verlangt, so hat sie den Antrag unverzüglich samt einer Stellungnahme dem Gericht vorzulegen.“
  * § 126 Abs 5 Satz 3: „Wurde der Sachverständige durch das Gericht bestellt, so entscheidet es über einen Antrag nach dem ersten Satz mit Beschluss.“
* **§ 127 StPO:**
  * § 127 Abs 1 Satz 1: „Sachverständige und Dolmetscher haben Anspruch auf Gebühren nach dem Gebührenanspruchsgesetz 1975. Sofern nicht besondere Gründe entgegen stehen, ist ihnen die Anwesenheit bei Vernehmungen zu gestatten und im erforderlichen Umfang Akteneinsicht zu gewähren.“
  * § 127 Abs 1 Satz 2: „Sie sind verpflichtet, die ihnen ausschließlich aufgrund ihrer Tätigkeit im Verfahren bekanntgewordenen Tatsachen geheim zu halten, soweit und solange dies aus den in § 6 Abs. 1 IFG genannten Gründen erforderlich und verhältnismäßig ist.“
  * § 127 Abs 2 Satz 1: „Sachverständige haben den Befund und das Gutachten nach bestem Wissen und Gewissen und nach den Regeln ihrer Wissenschaft oder Kunst oder ihres Gewerbes abzugeben.“
  * § 127 Abs 2 Satz 2: „Sie haben Ladungen der Staatsanwaltschaft und des Gerichts zu befolgen und bei Verhandlungen, Vernehmungen und Tatrekonstruktionen Fragen zu beantworten.“
  * § 127 Abs 3 Satz 1: „Ist der Befund unbestimmt oder das Gutachten widersprüchlich oder sonst mangelhaft oder weichen die Angaben zweier Sachverständiger über die von ihnen wahrgenommenen Tatsachen oder die hieraus gezogenen Schlüsse erheblich voneinander ab und lassen sich die Bedenken nicht durch Befragung beseitigen, so ist ein weiterer Sachverständiger beizuziehen.“
  * § 127 Abs 3 Satz 2: „Handelt es sich um eine Begutachtung psychischer Zustände und Entwicklungen, so ist in einem solchen Fall das Gutachten eines Sachverständigen mit Lehrbefugnis an einer in- oder ausländischen Universität einzuholen.“
  * § 127 Abs 4: „Dolmetscher haben nach bestem Wissen und Gewissen zu übersetzen, Ladungen der Staatsanwaltschaft und des Gerichts zu befolgen und bei Verhandlungen, Vernehmungen und Tatrekonstruktionen Fragen zu beantworten.“
  * § 127 Abs 5 Satz 1: „Wenn ein Sachverständiger oder ein Dolmetscher die ihm gesetzte Frist zur Erstattung des Befundes oder Gutachtens oder der Übersetzung trotz Mahnung wesentlich überschreitet, kann er seines Amtes enthoben werden.“
  * § 127 Abs 5 Satz 2: „Überdies kann das Gericht, wenn der Sachverständige oder Dolmetscher die Verzögerung verschuldet hat, über ihn eine Geldstrafe bis zu 10 000 Euro verhängen.“
* **§ 128 StPO:**
  * § 128 Abs 1: „Sofern nicht ein natürlicher Tod feststeht, hat die Kriminalpolizei einen Arzt beizuziehen und grundsätzlich am Ort der Auffindung die äußere Beschaffenheit der Leiche zu besichtigen, der Staatsanwaltschaft über das Ergebnis der Leichenbeschau zu berichten und dafür zu sorgen, dass die Leiche für den Fall der Obduktion zur Verfügung steht.“
  * § 128 Abs 2 Satz 1: „Eine Obduktion ist zulässig, wenn nicht ausgeschlossen werden kann, dass der Tod einer Person durch eine Straftat verursacht worden ist.“
  * § 128 Abs 2 Satz 2: „Sie ist von der Staatsanwaltschaft anzuordnen, die mit der Durchführung eine Universitätseinheit für Gerichtliche Medizin oder einen Sachverständigen aus dem Fachgebiet der Gerichtsmedizin, der kein Angehöriger des wissenschaftlichen Personals einer solchen Einrichtung ist, zu beauftragen hat.“
  * § 128 Abs 2a Satz 1: „Im Fall einer Beauftragung einer Universitätseinheit hat die Leitung dieser Einheit die persönliche Verantwortung für die Obduktion im Sinne des § 127 Abs. 2 einem Angehörigen des wissenschaftlichen Personals dieser Einheit zu übertragen, der die persönlichen und fachlichen Voraussetzungen für die Eintragung in die Liste der allgemein beeideten und gerichtlich zertifizierten Sachverständigen erfüllt.“
  * § 128 Abs 2a Satz 2: „Ersucht eine Staatsanwaltschaft oder ein Gericht um die Übertragung an eine bestimmte Person, so hat die Leitung diesem Ersuchen zu entsprechen, es sei denn, dass wichtige Gründe entgegenstehen.“
  * § 128 Abs 2a Satz 3: „Ist dies der Fall, so hat die Leitung die Zustimmung der Staatsanwaltschaft oder des Gerichts zu einer anderweitigen Übertragung einzuholen.“
  * § 128 Abs 2a Satz 4: „Die Universitätseinrichtung kann Gebühren in sinngemäßer Anwendung des Gebührensanspruchsgesetzes (GebAG), BGBl. Nr. 136/1975, geltend machen, wobei sie die Gebühr für Mühewaltung nach Abzug der Gebühren für die Nutzung der Untersuchungsräumlichkeiten, einschließlich der Infrastruktur der Person zu überweisen hat, der die Verantwortung für die Obduktion übertragen wurde.“
  * § 128 Abs 3 Satz 1: „Wenn dies zur Aufklärung einer Straftat erforderlich ist, ist auch die Exhumierung einer Leiche zum Zweck einer Obduktion (Abs. 2) zulässig.“
  * § 128 Abs 3 Satz 2: „Sie ist von der Staatsanwaltschaft anzuordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 125: 22 Treffer, § 126: 84 Treffer, § 127: 16 Treffer, § 128: 4 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: Es fehlen bei § 125 zwölf, bei § 126 vierundsiebzig und bei § 127 sechs Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: RS0117263, RS0102833, RS0097360 (Nichtigkeitsbeschwerde, Mängelrüge und Beweisantrag im Hauptverfahren; Rechtsmittelrecht, keine Rechenregel der §§ 125 bis 127), RS0097355 (Wahl der Untersuchungsmethoden allein beim Sachverständigen; Wertung ohne Rechenregel), RS0132319 und RS0131301 (Verlesungsverbot des § 252 Abs 1 und Privatgutachten; Hauptverhandlung), RS0120362 (Fragen an den Sachverständigen in der Hauptverhandlung; Rechtsprechung zu § 249), RS0105663 (EKMR, Recht auf faires Verfahren, kein weiterer Sachverständiger), RS0097358 (Begründungsmangel, Nichtigkeitsgrund), RS0097283 und RS0121297 (wann ein Sachverständiger beizuziehen ist: Einzelfallwertung, keine Rechenregel; zu § 126 Abs 1 Satz 1 nicht modelliert, siehe Nicht modelliert), RS0115712 (Hauptverfahren, Einwendungen gegen den Sachverständigen, Verfahren vor dem früheren Untersuchungsrichter), RS0045935 (zivilrechtliche Befangenheit des Richters, 9 ObA), RS0097433 (Verlässlichkeit des Gutachtens ist Beweiswürdigung), RL0000213 (OLG Linz: Beschwerde des bisherigen Sachverständigen gegen die Beiziehung eines weiteren; Rechtsmittelrecht), RS0123608 (Anwesenheit des Verteidigers bei der Befundaufnahme, frühere Fassung des § 127 Abs 2), RS0129690 (Antrag auf Aufhebung wegen Verfassungswidrigkeit, keine Aussage), RS0059177 (Gebühr nach § 28 Z 5 GebAG für die Leichenbeschau, Gebührenrecht), RS0097489 (kombinierter Augenschein, frühere Fassung).

* § 125, OGH **RS0120023** (`ECLI:AT:OGH0002:2005:RS0120023`, 12Os134/04; 12Os64/05m; 11Os90/05b; 11Os198/08i; 11Os141/10k; 15Os95/10z; 14Os2/12v; 12Os115/12x; 11Os51/13d; 17Os25/14a; 14Os30/14i; 12Os119/15i; 13Os66/16d; 14Os72/16v; 14Os19/19d; 12Os29/19k; 11Os68/19p; 13Os19/20y; 13Os66/21m; 12Os41/21b; 15Os22/22g; 15Os13/22h (15Os14/22f); 11Os40/23a; 15Os154/23w; 12Os94/25b; 13Os24/26t; 2026-06-24): »Widersprüche zwischen den Gutachten zweier Sachverständiger sind zunächst durch deren nochmalige Vernehmung zu beseitigen. Ein drittes Gutachten aus demselben Fachgebiet ist erst nach erfolglos gebliebenem Verbesserungsversuch einzuholen.«
* § 126, OGH **RS0124799** (`ECLI:AT:OGH0002:2009:RS0124799`, 15Os65/09m; 24Ds6/21y (24Ds7/21w); 11Os106/25k; 15Os29/26t; 2026-09-03): »Wenn eine Beeinträchtigung der unparteilichen Begutachtung durch den Sachverständigen zu befürchten ist, liegt Befangenheit (§ 47 Abs 1 StPO iVm § 126 Abs 4 erster Satz StPO) vor. Dabei ist nicht erst eine tatsächliche Unfähigkeit zu unvoreingenommener sowie unparteilicher Dienstverrichtung maßgeblich, sondern es sind dies auch bereits jene äußeren Umstände, die geeignet sind, bei einem verständig würdigenden objektiven Beurteiler naheliegende Zweifel an der unvoreingenommenen und unparteilichen Sachverständigentätigkeit zu wecken.«
* § 126, OGH **RS0126626** (`ECLI:AT:OGH0002:2010:RS0126626`, 14Os143/09z; 11Os101/13g (11Os139/13wq); 11Os51/13d; 15Os57/14t; 14Os119/14b (14Os120/14z); 15Os72/15z; 11Os53/15a (11Os141/15t); 15Os26/16m; 11Os26/16g; 11Os10/16d; 17Os19/16x; 12Os100/16x (12Os101/16v); 13Os80/17i; 14Os62/17z; 11Os76/17m; 13Os67/18d; 13Os80/18s; 13Os61/19y; 12Os34/18v; 13Os19/20y; 13Os66/21m; 15Os100/21a; 14Os32/22w; 12Os23/22g (12Os24/22d); 15Os22/22g; 11Os40/23a; 15Os62/23s; 12Os16/26h; 15Os29/26t; 15Os96/26w; 2026-10-19): »Eine auf mangelnde Sachkunde des Sachverständigen gegründete Einwendung gegen diesen ist nach Erstattung von Befund und Gutachten zufolge der Spezialregelung des § 127 Abs 3 erster Satz StPO nicht mehr zulässig. Da spätestens mit der Abgabe des schriftlichen Gutachtens die Meinungsbildung erfolgt ist, liegt Befangenheit im Sinn des § 47 Abs 1 Z 3 StPO (iVm § 126 Abs 4 StPO) in solchen Fällen nur vor, wenn die Annahme indiziert ist, der Sachverständige werde sein Gutachten auch dann nicht ändern, wenn die Beweisergebnisse dessen Unrichtigkeit aufzeigen.«
* § 127, OGH **RS0127941** (`ECLI:AT:OGH0002:2012:RS0127941`, 13Os141/11a (13Os160/11w); 13Os131/12g; 13Os22/13d; 15Os57/14t; 11Os26/16g; 12Os100/16x (12Os101/16v); 12Os22/17b; 15Os16/20x; 15Os51/20v; 14Os53/21g; 15Os10/22t; 14Os37/26m (14Os38/26h); 15Os38/26s; 2026-07-15): »Ein Befund ist unbestimmt, wenn die Erörterungen des Sachverständigen nicht verständlich oder nicht nachvollziehbar sind oder ihnen nicht zu entnehmen ist, welche Tatsachen der Sachverständige als erwiesen angenommen hat, wenn der Befund in sich widersprüchlich ist oder wenn er nicht erkennen lässt, aus welchen Gründen der Sachverständige zu den darin festgestellten Tatsachen kommt. Demgemäß kann der Befund im Sinn des § 127 Abs 3 erster Satz StPO nur aus sich selbst heraus, nicht aber durch den Vergleich mit einem eigenständig erhobenen Befund (zB jenem eines Privatgutachters) in Frage gestellt werden.«
* § 127, OGH **RS0127942** (`ECLI:AT:OGH0002:2012:RS0127942`, 13Os141/11a (13Os160/11w); 13Os131/12g; 13Os22/13d; 15Os57/14t; 11Os26/16g; 12Os100/16x (12Os101/16v); 15Os160/17v; 11Os153/18m; 15Os6/20a; 15Os51/20v; 13Os50/20g; 13Os87/21z; 14Os32/22w; 15Os10/22t; 12Os91/22g; 14Os66/25z (14Os67/25x); 2026-01-13): »Ein Gutachten ist dann (außer dem Fall der Widersprüchlichkeit) „sonst mangelhaft“ im Sinn des § 127 Abs 3 erster Satz StPO, wenn es unschlüssig, unklar oder unbegründet ist, den Gesetzen der Logik widerspricht oder nicht mit den gesicherten Erkenntnissen der Wissenschaft übereinstimmt.«
* § 128, OLG Linz **RL0000221** (`ECLI:AT:OLG0459:2022:RL0000221`, 9Bs143/22a; 2022-07-15): »Ein Kostenersatz für die Nutzung ihrer Obduktionsräumlichkeiten steht der vom Bund finanzierten Universität nicht zu.«

## Spannungen

### Wortlaut: „Soweit sie befangen sind oder ihre Sachkunde in Zweifel steht, … zu entheben“; Rechtssatz: nach Erstattung von Befund und Gutachten keine Einwendung wegen mangelnder Sachkunde, Befangenheit nach Z 3 nur bei Indiz für Unveränderlichkeit
**Art:** Einschränkung

**Wortlaut:** § 126 Abs 4 Satz 2 „Soweit sie befangen sind oder ihre Sachkunde in Zweifel steht, sind sie von der Staatsanwaltschaft, im Fall einer Bestellung durch das Gericht von diesem, von Amts wegen oder auf Grund von Einwänden ihres Amtes zu entheben, bei Vorliegen eines Befangenheitsgrundes gemäß § 47 Abs. 1 Z 1 und 2 bei sonstiger Nichtigkeit.“ (NOR40267185)

**Rechtsprechung:** OGH RS0126626 (`ECLI:AT:OGH0002:2010:RS0126626`), 2010: »Eine auf mangelnde Sachkunde des Sachverständigen gegründete Einwendung gegen diesen ist nach Erstattung von Befund und Gutachten zufolge der Spezialregelung des § 127 Abs 3 erster Satz StPO nicht mehr zulässig. Da spätestens mit der Abgabe des schriftlichen Gutachtens die Meinungsbildung erfolgt ist, liegt Befangenheit im Sinn des § 47 Abs 1 Z 3 StPO (iVm § 126 Abs 4 StPO) in solchen Fällen nur vor, wenn die Annahme indiziert ist, der Sachverständige werde sein Gutachten auch dann nicht ändern, wenn die Beweisergebnisse dessen Unrichtigkeit aufzeigen.« OGH RS0124799 (`ECLI:AT:OGH0002:2009:RS0124799`), 2009: »Dabei ist nicht erst eine tatsächliche Unfähigkeit zu unvoreingenommener sowie unparteilicher Dienstverrichtung maßgeblich, sondern es sind dies auch bereits jene äußeren Umstände, die geeignet sind, bei einem verständig würdigenden objektiven Beurteiler naheliegende Zweifel an der unvoreingenommenen und unparteilichen Sachverständigentätigkeit zu wecken.« (RS0124799 stellt den Maßstab für den Anschein der Befangenheit klar, der in `AusschliessungBefangenheit.organAusschlussZ3` bereits gerechnet wird.)

**Modell:** Beide Lesarten stehen nebeneinander: `enthebungsgrund` hat die Eingabe rechtssatzAnwenden (ja Rechtssatz, nein Wortlaut, offen). Nach dem Rechtssatz gilt, nachdem das Gutachten erstattet wurde, ein Zweifel an der Sachkunde nicht mehr als Enthebungsgrund, und der Befangenheitsgrund der Z 3 nur, wenn die Annahme indiziert ist, dass der Sachverständige sein Gutachten nicht ändern würde (`sachverstaendige_enthebung_beispiele`). Die Z 1 und 2 bleiben unberührt.

### Wortlaut: Gebühr für Mühewaltung „nach Abzug der Gebühren für die Nutzung der Untersuchungsräumlichkeiten“; Rechtssatz: kein Kostenersatz für die Nutzung der Obduktionsräume
**Art:** Einschränkung

**Wortlaut:** § 128 Abs 2a Satz 4 „Die Universitätseinrichtung kann Gebühren in sinngemäßer Anwendung des Gebührensanspruchsgesetzes (GebAG), BGBl. Nr. 136/1975, geltend machen, wobei sie die Gebühr für Mühewaltung nach Abzug der Gebühren für die Nutzung der Untersuchungsräumlichkeiten, einschließlich der Infrastruktur der Person zu überweisen hat, der die Verantwortung für die Obduktion übertragen wurde.“ (NOR40181032)

**Rechtsprechung:** OLG Linz RL0000221 (`ECLI:AT:OLG0459:2022:RL0000221`), 2022: »Ein Kostenersatz für die Nutzung ihrer Obduktionsräumlichkeiten steht der vom Bund finanzierten Universität nicht zu.« Der Rechtssatz sagt nicht ausdrücklich, ob der Abzug der Raumnutzung von der Mühewaltungsgebühr entfällt.

**Modell:** Beide Lesarten stehen nebeneinander: `ueberweisungsbetrag` hat die Eingabe rechtssatzAnwenden (ja: Kein Abzug, weil kein Kostenersatz für die Räume besteht; nein Wortlaut: Abzug; offen: kein Betrag). Der Betrag nach dem Rechtssatz ist nie kleiner als der nach dem Wortlaut (`ueberweisung_rechtssatz_nicht_weniger`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sinngemäß‘ in § 126 Abs 4 Satz 1:** Die Befangenheitsgründe des § 47 Abs 1 gelten sinngemäß; das Modell nimmt die Wertungen der Z 1 bis 3 als Eingabe (Z 1 und Z 3 nach `AusschliessungBefangenheit.organAusschlussZ1` und `organAusschlussZ3`; Z 2 betrifft Organe der Kriminalpolizei und der Staatsanwaltschaft und ist beim Sachverständigen eine Eingabe).
* **‚Binnen 14 Tagen ab Zustellung, Kenntnis eines Befangenheitsgrundes oder Vorliegen begründeter Zweifel‘ (§ 126 Abs 5 Satz 1):** Das Modell rechnet die 14 Tage ab dem jeweils maßgeblichen Ereignis, das der Aufrufer angibt; welches Ereignis bei mehreren zeitlich auseinanderliegenden gilt, sagt der Text nicht (antragRechtzeitig).
* **Fristen mit zwei Enden (§ 126 Abs 3b Satz 2, Abs 5 Satz 1):** Der Text nennt die 14 Tage eine Frist (‚binnen 14 Tagen‘), sagt aber nicht, ob § 84 Abs 1 Z 5 das Ende auf den nächsten Werktag rückt: Das Modell führt beide Enden (`mitteilungFristEnde`, `antragRechtzeitig`; zwischen beiden Enden ist die Rechtzeitigkeit `offen`).
* **‚Ist … zu bestellen‘, ‚sofern nicht‘, ‚soweit‘ ohne ‚nur‘ (§ 126 Abs 2a, § 127 Abs 1 Satz 1, Abs 3 Satz 2):** Sollvorschriften und Voraussetzungen ohne ‚nur‘ sind hinreichende Bedingungen; wer anders handelt, wird nicht ausgeschlossen, sondern der Satz sagt dazu nichts (‚nicht geregelt‘). So ist die Bestellung eines Dolmetschers aus einer anderen als der vorgesehenen Quelle ohne die Voraussetzungen des Abs 2b nicht `ausgeschlossen`, sondern nicht geregelt (`dolmetscherBestellbar`); ausgeschlossen ist nur, was der Text mit ‚nur‘, Anordnungsvorbehalten oder ‚darf nicht‘ ausdrückt (Abs 2 Satz 2 der Obduktion: Anordnung durch die Staatsanwaltschaft).
* **Begriffe (§ 125):** Die Begriffe sind Voraussetzung der Rechenregeln: `sachverstaendigerZuBestellen`, `dolmetscherZuBestellen`, `leichenbeschauPflicht` und `obduktionZulaessig` nehmen das Ergebnis von `istSachverstaendiger`, `istDolmetscher`, `istLeichenbeschau` und `istObduktion` als Eingabe; ist der Begriff nicht erfüllt, sagt der Absatz nichts (‚nicht geregelt‘).
* **‚Überdies … wenn die Verzögerung verschuldet ist‘ (§ 127 Abs 5 Satz 2):** Das Modell rechnet die Geldstrafe als Befugnis des Gerichts bei verschuldeter Verzögerung, ohne dass Mahnung und wesentliche Überschreitung (Satz 1) hinzukommen müssten; der Text nennt sie bei Satz 2 nicht ausdrücklich.
* **‚Grundsätzlich am Ort der Auffindung‘ (§ 128 Abs 1):** Das Modell rechnet die Besichtigung am Ort der Auffindung als Regel; liegt ein Ausnahmegrund vor (Eingabe), sagt der Satz nichts (nicht geregelt).
* **‚Eine Frist trotz Mahnung wesentlich überschreitet‘ (§ 127 Abs 5 Satz 1):** ‚Wesentlich‘ ist eine Eingabe (ohne Zahl).
* **‚In einem solchen Fall‘ (§ 127 Abs 3 Satz 2):** Das Modell liest es als den Fall des Satzes 1 (weiterer Sachverständiger ist beizuziehen), nicht als jede Begutachtung psychischer Zustände.
* **‚Unbestimmt‘ und ‚sonst mangelhaft‘ (§ 127 Abs 3 Satz 1, RS0127941, RS0127942):** Der Befund kann nach dem Rechtssatz nur aus sich selbst heraus, nicht durch einen Vergleich mit einem eigenständig erhobenen Befund in Frage gestellt werden (`befundUnbestimmt`).

## Befunde

* **Begriffe (`sachverstaendige_begriffe_beispiele`):** Leichenbeschau und Obduktion schließen einander aus (die Obduktion öffnet die Leiche, die Leichenbeschau besichtigt nur die äußere Beschaffenheit).
* **Bestellung (`sachverstaendige_bestellung_beispiele`):** Sachverständige bei erforderlichem Fachwissen, über das die Behörden nicht verfügen; Dolmetscher bei Übersetzungshilfe, Vernehmung einer nicht sprachkundigen Person oder erforderlicher Übersetzung; die Dolmetscher kommen von BMJ oder BMI, andere nur unter den Voraussetzungen des Abs 2b; die Bestellung trifft die Staatsanwaltschaft, im gerichtlichen Verfahren das Gericht.
* **Fristen (`sachverstaendige_fristen_beispiele`):** Der Sachverständige hat binnen 14 Tagen ab Zustellung mitzuteilen, wenn er die Frist nicht einhalten kann; der Beschuldigte hat 14 Tage für den Enthebungsantrag; beide Fristen führen das rechnerische und das nach § 84 Abs 1 Z 5 verschobene Ende.
* **Enthebung (`sachverstaendige_enthebung_beispiele`):** Befangenheit oder Zweifel an der Sachkunde; Nichtigkeit bei den Z 1 und 2.
* **Rechte und Pflichten (`sachverstaendige_pflichten_beispiele`):** Anwesenheit und Akteneinsicht, Geheimhaltung wie beim Rechtsschutzbeauftragten (Brücke `geheimhaltung_wie_47a`), Ladungen.
* **Weiterer Sachverständiger (`weiterer_sv_beispiele`):** Bei Mangel oder erheblicher Abweichung, wenn Befragung die Bedenken nicht beseitigt (RS0120023); bei psychischen Zuständen ein Sachverständiger mit Lehrbefugnis.
* **Fristüberschreitung (`ueberschreitung_beispiele`):** Enthebung nach Mahnung, Geldstrafe bis 10 000 Euro bei Verschulden.
* **Leichenbeschau und Obduktion (`leichenbeschau_beispiele`, `obduktion_beispiele`, `exhumierung_beispiele`):** Leichenbeschau, wenn der natürliche Tod nicht feststeht; Obduktion, wenn nicht ausgeschlossen ist, dass der Tod durch eine Straftat verursacht wurde; Anordnung durch die Staatsanwaltschaft; Beauftragung einer Universitätseinheit oder eines Sachverständigen ohne Angehörigkeit zum wissenschaftlichen Personal; Übertragung der Verantwortung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`). Beträge sind in Cent.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 151 Mutanten, 141 gültig, 127 getötet, 14 überlebt, 10 ungültig. Die 14 Überlebenden vertauschen oder gruppieren nur die Operanden von `Wertung.und` oder `Wertung.oder` neu (gleichwertig). Kein Satz ohne brechenden Mutanten.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`), außer der ausdrücklich als nicht modelliert angeführten. Nicht abgebildet sind innerhalb der Stellen:

* @nicht-modelliert p127/abs2/satz1: Die Pflicht, Befund und Gutachten nach bestem Wissen und Gewissen und nach den Regeln der Wissenschaft, Kunst oder des Gewerbes abzugeben, ist ein Maßstab ohne Rechenregel; eine Verletzung hätte nach dem Text keine bestimmte Rechtsfolge (die Enthebung nach Abs 5 hängt an der Fristüberschreitung).
* Ob für Ermittlungen besonderes Fachwissen ‚erforderlich‘ ist und die Behörden nicht darüber verfügen (§ 126 Abs 1 Satz 1), ist eine Einzelfallwertung (RS0097283, RS0121297); die Rechenregel beschränkt sich auf die Verknüpfung der beiden Eingaben (`sachverstaendigerZuBestellen`).
* Die Höhe der Gebühren nach dem GebAG und ihre sinngemäße Anwendung (§ 127 Abs 1 Satz 1, § 128 Abs 2a Satz 4), der Anspruch auf Abgeltung nach § 53b AVG (§ 126 Abs 2b Satz 3, siehe `AVG.SachverstaendigenGebuehren`) und die Eintragungsvoraussetzungen nach dem SDG (§ 126 Abs 2 Satz 1, § 128 Abs 2a Satz 1).
* ‚Unverzüglich‘ (§ 126 Abs 3a Satz 1, Abs 5 Satz 2), ‚angemessene Frist‘ (§ 126 Abs 3b), ‚im erforderlichen Umfang‘ (§ 127 Abs 1 Satz 1): ohne Zahl.
* Der Maßstab der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit (§ 126 Abs 2c) über die Eingaben hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 125, 126, 127, 128 StPO, OGH RS0120023, RS0124799, RS0126626, RS0127941, RS0127942, OLG Linz RL0000221 | `sachverstaendige_begriffe_beispiele`, `sachverstaendige_bestellung_beispiele`, `sachverstaendige_fristen_beispiele`, `sachverstaendige_enthebung_beispiele`, `sachverstaendige_pflichten_beispiele`, `geheimhaltung_wie_47a`, `weiterer_sv_beispiele`, `ueberschreitung_beispiele`, `leichenbeschau_beispiele`, `obduktion_beispiele`, `exhumierung_beispiele`, `ueberweisung_rechtssatz_nicht_weniger`

namespace AustrianLawLean.StPO.SachverstaendigeDolmetscherLeichenbeschau

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender Ende)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (tagesfristRechtzeitig)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 125: Begriffsbestimmungen -/

/-- § 125 Z 1: Sachverständiger ist eine Person, die auf Grund besonderen Fachwissens in der Lage ist, beweiserhebliche Tatsachen festzustellen (Befundaufnahme) oder aus diesen rechtsrelevante Schlüsse zu ziehen und sie zu begründen (Gutachtenserstattung): besonderes Fachwissen und eine der beiden Fähigkeiten.
    * @key p125/t1/satz1
    * @key p125/z1 -/
def istSachverstaendiger (besonderesFachwissen kannBefundaufnahmeOderGutachten : Bool) : Bool := besonderesFachwissen && kannBefundaufnahmeOderGutachten

/-- § 125 Z 2: Dolmetscher ist eine Person, die auf Grund besonderer Kenntnisse in der Lage ist, aus der Verfahrenssprache in eine andere Sprache oder von einer anderen in die Verfahrenssprache zu übersetzen.
    * @key p125/z2 -/
def istDolmetscher (besondereKenntnisse kannUebersetzen : Bool) : Bool := besondereKenntnisse && kannUebersetzen

/-- § 125 Z 3: Leichenbeschau ist die Besichtigung der äußeren Beschaffenheit einer Leiche (ohne Öffnung).
    * @key p125/z3 -/
def istLeichenbeschau (besichtigungDerAeusserenBeschaffenheit oeffnungDerLeiche : Bool) : Bool := besichtigungDerAeusserenBeschaffenheit && !oeffnungDerLeiche

/-- § 125 Z 4: Obduktion ist die Öffnung einer Leiche durch einen Sachverständigen zum Zweck der Feststellung von Anlass und Ursache des Todes oder von anderen für die Aufklärung einer Straftat wesentlichen Umständen.
    * @key p125/z4 -/
def istObduktion (oeffnungDerLeiche durchSachverstaendigen zumZweckDerFeststellungVonAnlassUrsacheOderAnderenUmstaenden : Bool) : Bool :=
  oeffnungDerLeiche && durchSachverstaendigen && zumZweckDerFeststellungVonAnlassUrsacheOderAnderenUmstaenden

/-- Beispiele zu den Begriffen; die Leichenbeschau und die Obduktion schließen einander aus (die eine öffnet die Leiche, die andere nicht). -/
theorem sachverstaendige_begriffe_beispiele :
    istSachverstaendiger true true = true ∧ istSachverstaendiger true false = false ∧ istSachverstaendiger false true = false ∧
    istDolmetscher true true = true ∧ istDolmetscher false true = false ∧
    istLeichenbeschau true false = true ∧ istLeichenbeschau true true = false ∧
    istObduktion true true true = true ∧ istObduktion true false true = false ∧ istObduktion false true true = false ∧
    (∀ b o s z, ¬ (istLeichenbeschau b o = true ∧ istObduktion o s z = true)) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro b o s z h
  cases o <;> simp [istLeichenbeschau, istObduktion] at h

/-! ## § 126: Bestellung -/

/-- § 126 Abs 1 Satz 1: Sachverständige (der Begriff des § 125 Z 1, `istSachverstaendiger`, ist Voraussetzung) sind zu bestellen, wenn für Ermittlungen oder Beweisaufnahmen besonderes Fachwissen erforderlich ist, über das die Strafverfolgungsbehörden durch ihre Organe, besondere Einrichtungen oder dauernd angestellte Personen nicht verfügen: Beides zusammen (Kleene-„und“); hinreichende Bedingung (`besteht`, sonst `nichtGeregelt`).
    * @key p126/abs1/satz1 -/
def sachverstaendigerZuBestellen (begriffSachverstaendigerErfuellt : Bool) (besonderesFachwissenErforderlich behoerdenVerfuegenDarueber : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool begriffSachverstaendigerErfuellt) (Wertung.und besonderesFachwissenErforderlich (Wertung.nicht behoerdenVerfuegenDarueber)))

/-- § 126 Abs 1 Satz 2: Dolmetscher (der Begriff des § 125 Z 2, `istDolmetscher`, ist Voraussetzung) sind im Rahmen der Übersetzungshilfe und dann zu bestellen, wenn eine Person vernommen wird, die der Verfahrenssprache nicht kundig ist (§ 56), oder für die Ermittlungen wesentliche Schriftstücke zu übersetzen sind: einer der drei Fälle genügt (Kleene-„oder“); hinreichende Bedingung.
    * @key p126/abs1/satz2 -/
def dolmetscherZuBestellen (begriffDolmetscherErfuellt : Bool) (imRahmenDerUebersetzungshilfe sprachunkundigePersonWirdVernommen wesentlichesSchriftstueckZuUebersetzen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool begriffDolmetscherErfuellt) (Wertung.oder imRahmenDerUebersetzungshilfe (Wertung.oder sprachunkundigePersonWirdVernommen wesentlichesSchriftstueckZuUebersetzen)))

/-- § 126 Abs 2 Satz 1: Als Sachverständige sind „vor allem“ Personen zu bestellen, die in die Gerichtssachverständigen- und Gerichtsdolmetscherliste eingetragen sind: Der Vorrang gilt für eingetragene Personen (`besteht`); für nicht eingetragene sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs2/satz1 -/
def vorrangDerListe (inListeEingetragen : Bool) : Ausgang := if inListeEingetragen then .besteht else .nichtGeregelt

/-- § 126 Abs 2 Satz 2: Werden andere Personen bestellt, so sind sie zuvor über ihre wesentlichen Rechte und Pflichten zu informieren: Pflicht (`besteht`) für nicht eingetragene Personen, für eingetragene sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs2/satz2 -/
def informationVorBestellung (inListeEingetragen : Bool) : Ausgang := if inListeEingetragen then .nichtGeregelt else .besteht

/-- Die Quelle, aus der ein Dolmetscher zur Verfügung gestellt wird (Abs 2a). -/
inductive Quelle where
  | justiz
  | inneres
  | sonstige
  deriving DecidableEq, Repr

/-- § 126 Abs 2b Satz 1: Steht eine geeignete Person nach Abs 2a nicht oder nicht rechtzeitig zur Verfügung oder besteht Grund zur Annahme, dass hinsichtlich aller nach Abs 2a in Betracht kommenden Personen einer der Gründe des Abs 4 vorliegt, so kann auch eine andere geeignete Person als Dolmetscher bestellt werden: einer von drei Fällen genügt; hinreichende Bedingung.
    * @key p126/abs2b/satz1 -/
def andereDolmetscherBestellbar (nichtZurVerfuegung nichtRechtzeitig befangenheitsgrundBeiAllen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder nichtZurVerfuegung (Wertung.oder nichtRechtzeitig befangenheitsgrundBeiAllen))

/-- § 126 Abs 2a Satz 1 und 2: Als Dolmetscher ist von der Staatsanwaltschaft oder vom Gericht eine vom Bundesministerium für Justiz (oder der Justizbetreuungsagentur) zur Verfügung gestellte geeignete Person zu bestellen; die Kriminalpolizei hat eine vom Bundesministerium für Inneres (oder einem Dienstleister) zur Verfügung gestellte geeignete Person zu bestellen. Ist die Person nicht aus der vorgesehenen Quelle,
    kann nach Abs 2b auch eine andere geeignete Person bestellt werden (`andereDolmetscherBestellbar`). Der Absatz hat kein „nur“ und nennt keine Rechtsfolge einer anderen Bestellung (Sollvorschrift): Die Bestellung aus der vorgesehenen Quelle oder nach Abs 2b erfüllt ihn (`besteht`); sonst sagt der Absatz nichts (`nichtGeregelt`, nicht `ausgeschlossen`); offen bleibt offen. Für andere Stellen sagt der Absatz nichts (`nichtGeregelt`).
    * @key p126/abs2a/satz1
    * @key p126/abs2a/satz2 -/
def dolmetscherBestellbar (s : Stelle) (q : Quelle) (abs2b : Ausgang) : Ausgang :=
  let weg (vorgesehen : Quelle) : Ausgang :=
    if q = vorgesehen then .besteht else if abs2b = .besteht then .besteht else if abs2b = .offen then .offen else .nichtGeregelt
  match s with
  | .staatsanwaltschaft | .gericht => weg .justiz
  | .kriminalpolizei => weg .inneres
  | _ => .nichtGeregelt

/-- § 126 Abs 2a Satz 3: Für diese Dolmetscher gilt § 127 Abs 1 erster Satz nicht (Gebührenanspruch nach dem GebAG, Anwesenheit bei Vernehmungen, Akteneinsicht): `ausgeschlossen` für die nach Abs 2a zur Verfügung gestellten Dolmetscher, sonst `nichtGeregelt`.
    * @key p126/abs2a/satz3 -/
def paragraph127Abs1Satz1GiltFuerDolmetscher (nachAbs2aZurVerfuegungGestellt : Bool) : Ausgang := if nachAbs2aZurVerfuegungGestellt then .ausgeschlossen else .nichtGeregelt

/-- § 126 Abs 2b Satz 2: Dabei ist vorrangig eine in die Gerichtssachverständigen- und Gerichtsdolmetscherliste eingetragene Person zu bestellen, im Übrigen nach Abs 2 letzter Satz vorzugehen: Der Vorrang gilt für eingetragene Personen (`besteht`), für andere ist nach Abs 2 Satz 2 zu informieren (`informationVorBestellung`).
    * @key p126/abs2b/satz2 -/
def vorrangBeiAbs2b (inListeEingetragen : Bool) : Ausgang := vorrangDerListe inListeEingetragen

/-- § 126 Abs 2b Satz 3: Wird eine solche Person durch die Kriminalpolizei als Dolmetscher bestellt, so richtet sich ihr Anspruch auf Abgeltung nach § 53b AVG (`AVG.SachverstaendigenGebuehren`): Der Anspruch richtet sich nach § 53b AVG (`besteht`) bei Bestellung durch die Kriminalpolizei; bei Bestellung durch eine andere Stelle sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs2b/satz3 -/
def abgeltungNachParagraph53bAvg (s : Stelle) : Ausgang := if s = .kriminalpolizei then .besteht else .nichtGeregelt

/-- § 126 Abs 2c: Bei der Wahl von Sachverständigen oder Dolmetschern und der Bestimmung des Umfangs ihres Auftrags ist nach den Grundsätzen der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit vorzugehen: Das Vorgehen entspricht, wenn alle drei Grundsätze gewahrt sind (Kleene-„und“); die Wertungen sind Eingaben.
    * @key p126/abs2c -/
def wahlEntspricht (sparsam wirtschaftlich zweckmaessig : Wertung) : Wertung := Wertung.und sparsam (Wertung.und wirtschaftlich zweckmaessig)

/-- § 126 Abs 3 Satz 1: Sachverständige sind von der Staatsanwaltschaft, für gerichtliche Ermittlungen oder Beweisaufnahmen (§§ 104, 105) und für das Hauptverfahren (§ 210 Abs 2) jedoch vom Gericht zu bestellen.
    * @key p126/abs3/satz1 -/
def bestellendeStelle (gerichtlicheErmittlungOderBeweisaufnahme hauptverfahren : Bool) : Stelle :=
  if gerichtlicheErmittlungOderBeweisaufnahme || hauptverfahren then .gericht else .staatsanwaltschaft

/-- § 126 Abs 3 Satz 2: Werden Angehörige des wissenschaftlichen Personals einer Universitätseinheit als Sachverständige bestellt, so ist eine Ausfertigung des Auftrags auch dem Leiter der Einheit zuzustellen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs3/satz2 -/
def zustellungAnLeiterDerEinheit (angehoerigerDesWissenschaftlichenPersonals : Bool) : Ausgang := if angehoerigerDesWissenschaftlichenPersonals then .besteht else .nichtGeregelt

/-- Woran die Zustellung an den Beschuldigten nach Abs 3 Satz 3 scheitert. -/
inductive ZustellungsMangel where
  | ausfertigungFehlt
  | informationFehlt
  deriving DecidableEq, Repr

/-- § 126 Abs 3 Satz 3: Dem Beschuldigten ist eine Ausfertigung der Bestellung samt einer Information über seine Rechte nach Abs 5 zuzustellen. Fehlt die Ausfertigung oder die Information, ist das ein Mangel (Ordnungsvorschrift ohne genannte Rechtsfolge).
    * @key p126/abs3/satz3 -/
def zustellungAnBeschuldigtenMaengel (ausfertigungZugestellt informationUeberRechteNachAbs5 : Bool) : List ZustellungsMangel :=
  (if ausfertigungZugestellt then [] else [.ausfertigungFehlt]) ++ (if informationUeberRechteNachAbs5 then [] else [.informationFehlt])

/-- Beispiele zur Bestellung: Voraussetzungen; Vorrang der Liste; Dolmetscherquellen; Zustellung. -/
theorem sachverstaendige_bestellung_beispiele :
    sachverstaendigerZuBestellen (istSachverstaendiger true true) .ja .nein = .besteht ∧ sachverstaendigerZuBestellen true .ja .ja = .nichtGeregelt ∧ sachverstaendigerZuBestellen true .nein .nein = .nichtGeregelt ∧
    sachverstaendigerZuBestellen true .ja .offen = .offen ∧ sachverstaendigerZuBestellen (istSachverstaendiger false true) .ja .nein = .nichtGeregelt ∧
    dolmetscherZuBestellen (istDolmetscher true true) .ja .nein .nein = .besteht ∧ dolmetscherZuBestellen true .nein .ja .nein = .besteht ∧ dolmetscherZuBestellen true .nein .nein .ja = .besteht ∧
    dolmetscherZuBestellen true .nein .nein .nein = .nichtGeregelt ∧ dolmetscherZuBestellen (istDolmetscher true false) .ja .nein .nein = .nichtGeregelt ∧
    vorrangDerListe true = .besteht ∧ vorrangDerListe false = .nichtGeregelt ∧ informationVorBestellung false = .besteht ∧ informationVorBestellung true = .nichtGeregelt ∧
    andereDolmetscherBestellbar .ja .nein .nein = .besteht ∧ andereDolmetscherBestellbar .nein .ja .nein = .besteht ∧ andereDolmetscherBestellbar .nein .nein .ja = .besteht ∧
    andereDolmetscherBestellbar .nein .nein .nein = .nichtGeregelt ∧
    dolmetscherBestellbar .staatsanwaltschaft .justiz .nichtGeregelt = .besteht ∧ dolmetscherBestellbar .gericht .justiz .nichtGeregelt = .besteht ∧
    dolmetscherBestellbar .staatsanwaltschaft .sonstige .nichtGeregelt = .nichtGeregelt ∧ dolmetscherBestellbar .staatsanwaltschaft .sonstige .besteht = .besteht ∧
    dolmetscherBestellbar .kriminalpolizei .inneres .nichtGeregelt = .besteht ∧ dolmetscherBestellbar .kriminalpolizei .justiz .nichtGeregelt = .nichtGeregelt ∧
    dolmetscherBestellbar .kriminalpolizei .sonstige .offen = .offen ∧ dolmetscherBestellbar .rechtsschutzbeauftragter .sonstige .besteht = .nichtGeregelt ∧
    paragraph127Abs1Satz1GiltFuerDolmetscher true = .ausgeschlossen ∧ paragraph127Abs1Satz1GiltFuerDolmetscher false = .nichtGeregelt ∧
    vorrangBeiAbs2b true = .besteht ∧ abgeltungNachParagraph53bAvg .kriminalpolizei = .besteht ∧ abgeltungNachParagraph53bAvg .staatsanwaltschaft = .nichtGeregelt ∧
    wahlEntspricht .ja .ja .ja = .ja ∧ wahlEntspricht .ja .nein .ja = .nein ∧ wahlEntspricht .ja .offen .ja = .offen ∧
    bestellendeStelle false false = .staatsanwaltschaft ∧ bestellendeStelle true false = .gericht ∧ bestellendeStelle false true = .gericht ∧
    zustellungAnLeiterDerEinheit true = .besteht ∧ zustellungAnLeiterDerEinheit false = .nichtGeregelt ∧
    zustellungAnBeschuldigtenMaengel true true = [] ∧ zustellungAnBeschuldigtenMaengel false true = [.ausfertigungFehlt] ∧ zustellungAnBeschuldigtenMaengel true false = [.informationFehlt] ∧
    zustellungAnBeschuldigtenMaengel false false = [.ausfertigungFehlt, .informationFehlt] := by
  decide

/-- Das Ende der Frist für die Mitteilung nach § 126 Abs 3b Satz 2: Ist dem Sachverständigen oder Dolmetscher die Einhaltung der Frist nicht möglich, hat er dies der Staatsanwaltschaft oder dem Gericht binnen 14 Tagen ab Zustellung des Auftrags mitzuteilen (der Tag der Zustellung zählt nicht, § 84 Abs 1 Z 3). Ob § 84 Abs 1 Z 5 das Ende auf den nächsten Werktag rückt, sagt der Text nicht: Das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`).
    * @key p126/abs3b/satz2 -/
def mitteilungFristEnde (k : Fristkalender) (zustellungDesAuftrags : Tag) : Ende := endeMitOderOhneVerschiebung k (zustellungDesAuftrags + 14)

/-- Ob die Mitteilung rechtzeitig ist: `ja` bis zum rechnerischen Ende, `nein` nach dem nach Z 5 verschobenen Ende, dazwischen `offen`.
    * @key p126/abs3b/satz2 -/
def mitteilungRechtzeitig (k : Fristkalender) (zustellungDesAuftrags tagDerMitteilung : Tag) : Wertung := (mitteilungFristEnde k zustellungDesAuftrags).rechtzeitig tagDerMitteilung

/-- § 126 Abs 3b Satz 1 und 3: Dem Sachverständigen oder Dolmetscher ist eine angemessene Frist zu setzen (Pflicht); die Staatsanwaltschaft oder das Gericht kann die Frist sodann angemessen verlängern (Befugnis, nach der Mitteilung nach Satz 2): `besteht` bei erfolgter Mitteilung; sonst `nichtGeregelt`.
    * @key p126/abs3b/satz1
    * @key p126/abs3b/satz3 -/
def fristVerlaengerbar (mitteilungErfolgt : Bool) : Ausgang := if mitteilungErfolgt then .besteht else .nichtGeregelt

/-- § 126 Abs 3a Satz 1: Sachverständige, die zum Zeitpunkt der Befassung oder Bestellung in mehr als zehn Verfahren die gesetzte oder bereits verlängerte Frist zur Erstattung eines schriftlichen Gutachtens überschritten haben, haben diesen Umstand der Staatsanwaltschaft oder dem Gericht unverzüglich mitzuteilen (`besteht`, wenn mehr als zehn Verfahren); bei zehn oder weniger sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs3a/satz1 -/
def mitteilungspflichtBeiFristueberschreitungen (verfahrenMitUeberschreitung : Nat) : Ausgang := if 10 < verfahrenMitUeberschreitung then .besteht else .nichtGeregelt

/-- § 126 Abs 3a Satz 2: Der Sachverständige kann dennoch bestellt werden, wenn er glaubhaft macht, dass für die Frist hinreichend vorgekehrt ist, wenn dem Erfordernis der Beiziehung sonst mit vertretbarem Aufwand nicht entsprochen werden könnte oder wenn eine unverzügliche Befundaufnahme notwendig scheint, um eine erhebliche Beeinträchtigung der Ermittlungen oder von Beweismitteln abzuwenden: einer von drei Fällen genügt;
    hinreichende Bedingung.
    * @key p126/abs3a/satz2 -/
def trotzUeberschreitungenBestellbar (vorkehrungGlaubhaft sonstNichtMitVertretbaremAufwand unverzuegliecheBefundaufnahmeNotwendig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder vorkehrungGlaubhaft (Wertung.oder sonstNichtMitVertretbaremAufwand unverzuegliecheBefundaufnahmeNotwendig))

/-- Der Befangenheitsgrund, den ein Sachverständiger oder Dolmetscher haben kann (§ 47 Abs 1 Z 1 bis 3 sinngemäß); Z 1 und Z 3 nach `AusschliessungBefangenheit`, Z 2 als Eingabe. -/
structure Befangenheit where
  z1 : Wertung
  z2 : Wertung
  z3 : Wertung
  deriving DecidableEq, Repr

/-- § 126 Abs 4 Satz 1 und 2, erster Teil: Für Sachverständige und Dolmetscher gelten die Befangenheitsgründe des § 47 Abs 1 sinngemäß; soweit sie befangen sind oder ihre Sachkunde in Zweifel steht, sind sie von Amts wegen oder auf Grund von Einwänden zu entheben. Ein Grund genügt (Kleene-„oder“); hinreichende Bedingung. **Lesart (Spannung):** Nach RS0126626 sind nach Erstattung von Befund und Gutachten (`gutachtenErstattet`)
    Einwendungen wegen mangelnder Sachkunde nicht mehr zulässig, und der Befangenheitsgrund der Z 3 liegt nur vor, wenn die Annahme indiziert ist, dass der Sachverständige sein Gutachten auch dann nicht ändern würde, wenn die Beweisergebnisse dessen Unrichtigkeit aufzeigen (`rechtssatzAnwenden` `ja`).
    * @key p126/abs4/satz1
    * @key p126/abs4/satz2 -/
def enthebungsgrund (b : Befangenheit) (sachkundeInZweifel : Wertung) (gutachtenErstattet : Bool) (rechtssatzAnwenden gutachtenWuerdeNichtGeaendertIndiziert : Wertung) : Ausgang :=
  let sachkunde := if gutachtenErstattet then Wertung.und sachkundeInZweifel (Wertung.nicht rechtssatzAnwenden) else sachkundeInZweifel
  let z3 := if gutachtenErstattet then Wertung.und b.z3 (Wertung.oder (Wertung.nicht rechtssatzAnwenden) gutachtenWuerdeNichtGeaendertIndiziert) else b.z3
  vonWertungHinreichend (Wertung.oder b.z1 (Wertung.oder b.z2 (Wertung.oder z3 sachkunde)))

/-- § 126 Abs 4 Satz 2, zweiter Teil: Bei Vorliegen eines Befangenheitsgrundes nach § 47 Abs 1 Z 1 und 2 ist die Enthebung „bei sonstiger Nichtigkeit“ geboten: Liegt Z 1 oder Z 2 vor, ist eine unterlassene Enthebung nichtig (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs4/satz2 -/
def nichtigkeitBeiUnterlassenerEnthebung (b : Befangenheit) : Ausgang := vonWertungHinreichend (Wertung.oder b.z1 b.z2)

/-- § 126 Abs 4 Satz 3: Im Hauptverfahren kann die Befangenheit eines Dolmetschers nicht bloß mit der Begründung geltend gemacht werden, dass er bereits im Ermittlungsverfahren tätig gewesen ist: `ausgeschlossen`, wenn das die einzige Begründung ist; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs4/satz3 -/
def befangenheitDesDolmetschersGeltendzumachen (imHauptverfahren nurMitVortaetigkeitImErmittlungsverfahrenBegruendet : Bool) : Ausgang :=
  if imHauptverfahren && nurMitVortaetigkeitImErmittlungsverfahrenBegruendet then .ausgeschlossen else .nichtGeregelt

/-- § 126 Abs 5 Satz 1, erster Teil: Im Ermittlungsverfahren hat der Beschuldigte das Recht, binnen 14 Tagen ab Zustellung (Abs 3), Kenntnis eines Befangenheitsgrundes oder Vorliegen begründeter Zweifel an der Sachkunde einen Antrag auf Enthebung zu stellen: Das Recht besteht im Ermittlungsverfahren (`besteht`) bis zum rechnerischen Ende der 14 Tage ab dem maßgeblichen Ereignis, danach nach dem nach § 84 Abs 1 Z 5 verschobenen Ende `ausgeschlossen`, dazwischen `offen` (beide Enden wie bei `mitteilungFristEnde`); im Hauptverfahren sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs5/satz1 -/
def antragRechtzeitig (k : Fristkalender) (imErmittlungsverfahren : Bool) (ereignis tagDesAntrags : Tag) : Ausgang :=
  if imErmittlungsverfahren then vonWertungAusloesend ((endeMitOderOhneVerschiebung k (ereignis + 14)).rechtzeitig tagDesAntrags) else .nichtGeregelt

/-- § 126 Abs 5 Satz 1, zweiter Teil: Der Beschuldigte kann auch die Bestellung im Rahmen gerichtlicher Beweisaufnahme verlangen und eine andere, nach den Kriterien der Sachkunde besser qualifizierte Person zur Bestellung vorschlagen (`besteht` im Ermittlungsverfahren).
    * @key p126/abs5/satz1 -/
def verlangenGerichtlicheBeweisaufnahme (imErmittlungsverfahren : Bool) : Ausgang := if imErmittlungsverfahren then .besteht else .nichtGeregelt

/-- § 126 Abs 5 Satz 2: Will die Staatsanwaltschaft dem Begehren auf Umbestellung keine Folge geben oder wurde gerichtliche Beweisaufnahme verlangt, hat sie den Antrag unverzüglich samt einer Stellungnahme dem Gericht vorzulegen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs5/satz2 -/
def vorlageAnDasGericht (keineFolgeGeben gerichtlicheBeweisaufnahmeVerlangt : Bool) : Ausgang := if keineFolgeGeben || gerichtlicheBeweisaufnahmeVerlangt then .besteht else .nichtGeregelt

/-- § 126 Abs 5 Satz 3: Wurde der Sachverständige durch das Gericht bestellt, entscheidet es über einen Antrag nach dem ersten Satz mit Beschluss (`besteht`), sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p126/abs5/satz3 -/
def entscheidungDurchBeschluss (vomGerichtBestellt : Bool) : Ausgang := if vomGerichtBestellt then .besteht else .nichtGeregelt

/-- Beispiele zu den Fristen: Mitteilung binnen 14 Tagen ab Zustellung am Montag, 7. Dezember 2026: Fristende Montag, 21. Dezember 2026 (kein Feiertag, beide Enden fallen zusammen); der 22. Dezember ist zu spät. Zustellung am Samstag, 12. Dezember 2026: 14 Tage enden rechnerisch am Samstag, 26. Dezember (Feiertag), nach Z 5 am Montag, 28. Dezember 2026: bis 26. Dezember `ja`, am 27. und 28. Dezember `offen`, am 29. Dezember `nein`. -/
theorem sachverstaendige_fristen_beispiele :
    mitteilungFristEnde (argKalender .offen) (tagNr 2026 12 7) = .am (tagNr 2026 12 21) ∧ mitteilungFristEnde (argKalender .offen) (tagNr 2026 12 12) = .offen (tagNr 2026 12 26) (tagNr 2026 12 28) ∧
    mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 21) = .ja ∧ mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 22) = .nein ∧
    mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 8) (tagNr 2026 12 22) = .ja ∧ mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 8) (tagNr 2026 12 23) = .nein ∧
    antragRechtzeitig (argKalender .offen) true (tagNr 2026 12 8) (tagNr 2026 12 22) = .besteht ∧ antragRechtzeitig (argKalender .offen) true (tagNr 2026 12 8) (tagNr 2026 12 23) = .ausgeschlossen ∧
    mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 12) (tagNr 2026 12 26) = .ja ∧ mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 12) (tagNr 2026 12 27) = .offen ∧
    mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 12) (tagNr 2026 12 28) = .offen ∧ mitteilungRechtzeitig (argKalender .offen) (tagNr 2026 12 12) (tagNr 2026 12 29) = .nein ∧
    antragRechtzeitig (argKalender .offen) true (tagNr 2026 12 12) (tagNr 2026 12 26) = .besteht ∧ antragRechtzeitig (argKalender .offen) true (tagNr 2026 12 12) (tagNr 2026 12 28) = .offen ∧
    antragRechtzeitig (argKalender .offen) true (tagNr 2026 12 12) (tagNr 2026 12 29) = .ausgeschlossen ∧
    antragRechtzeitig (argKalender .offen) true (tagNr 2026 12 7) (tagNr 2026 12 21) = .besteht ∧ antragRechtzeitig (argKalender .offen) true (tagNr 2026 12 7) (tagNr 2026 12 22) = .ausgeschlossen ∧
    antragRechtzeitig (argKalender .offen) false (tagNr 2026 12 7) (tagNr 2026 12 22) = .nichtGeregelt ∧
    fristVerlaengerbar true = .besteht ∧ fristVerlaengerbar false = .nichtGeregelt ∧
    mitteilungspflichtBeiFristueberschreitungen 11 = .besteht ∧ mitteilungspflichtBeiFristueberschreitungen 10 = .nichtGeregelt ∧ mitteilungspflichtBeiFristueberschreitungen 0 = .nichtGeregelt ∧
    trotzUeberschreitungenBestellbar .ja .nein .nein = .besteht ∧ trotzUeberschreitungenBestellbar .nein .ja .nein = .besteht ∧ trotzUeberschreitungenBestellbar .nein .nein .ja = .besteht ∧
    trotzUeberschreitungenBestellbar .nein .nein .nein = .nichtGeregelt ∧
    verlangenGerichtlicheBeweisaufnahme true = .besteht ∧ verlangenGerichtlicheBeweisaufnahme false = .nichtGeregelt ∧
    vorlageAnDasGericht true false = .besteht ∧ vorlageAnDasGericht false true = .besteht ∧ vorlageAnDasGericht false false = .nichtGeregelt ∧
    entscheidungDurchBeschluss true = .besteht ∧ entscheidungDurchBeschluss false = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zur Enthebung: Ein Grund genügt; nach Erstattung des Gutachtens entfällt der Zweifel an der Sachkunde und die Z 3 braucht das Indiz, wenn man dem Rechtssatz folgt, nach dem Wortlaut gilt beides weiter; Nichtigkeit bei Z 1 oder Z 2; die Vortätigkeit des Dolmetschers allein genügt im Hauptverfahren nicht. -/
theorem sachverstaendige_enthebung_beispiele :
    enthebungsgrund ⟨.ja, .nein, .nein⟩ .nein false .nein .nein = .besteht ∧ enthebungsgrund ⟨.nein, .ja, .nein⟩ .nein false .nein .nein = .besteht ∧
    enthebungsgrund ⟨.nein, .nein, .ja⟩ .nein false .nein .nein = .besteht ∧ enthebungsgrund ⟨.nein, .nein, .nein⟩ .ja false .nein .nein = .besteht ∧
    enthebungsgrund ⟨.nein, .nein, .nein⟩ .nein false .nein .nein = .nichtGeregelt ∧
    enthebungsgrund ⟨.nein, .nein, .nein⟩ .ja true .ja .nein = .nichtGeregelt ∧ enthebungsgrund ⟨.nein, .nein, .nein⟩ .ja true .nein .nein = .besteht ∧
    enthebungsgrund ⟨.nein, .nein, .nein⟩ .ja true .offen .nein = .offen ∧
    enthebungsgrund ⟨.nein, .nein, .ja⟩ .nein true .ja .nein = .nichtGeregelt ∧ enthebungsgrund ⟨.nein, .nein, .ja⟩ .nein true .ja .ja = .besteht ∧
    enthebungsgrund ⟨.nein, .nein, .ja⟩ .nein true .nein .nein = .besteht ∧ enthebungsgrund ⟨.nein, .nein, .ja⟩ .nein false .ja .nein = .besteht ∧
    enthebungsgrund ⟨.ja, .nein, .nein⟩ .nein true .ja .nein = .besteht ∧
    nichtigkeitBeiUnterlassenerEnthebung ⟨.ja, .nein, .nein⟩ = .besteht ∧ nichtigkeitBeiUnterlassenerEnthebung ⟨.nein, .ja, .nein⟩ = .besteht ∧
    nichtigkeitBeiUnterlassenerEnthebung ⟨.nein, .nein, .ja⟩ = .nichtGeregelt ∧ nichtigkeitBeiUnterlassenerEnthebung ⟨.nein, .nein, .offen⟩ = .nichtGeregelt ∧
    nichtigkeitBeiUnterlassenerEnthebung ⟨.offen, .nein, .nein⟩ = .offen ∧
    befangenheitDesDolmetschersGeltendzumachen true true = .ausgeschlossen ∧ befangenheitDesDolmetschersGeltendzumachen true false = .nichtGeregelt ∧
    befangenheitDesDolmetschersGeltendzumachen false true = .nichtGeregelt := by
  decide

/-! ## § 127: Rechte und Pflichten -/

/-- § 127 Abs 1 Satz 1, zweiter Halbsatz: Sofern nicht besondere Gründe entgegenstehen, ist Sachverständigen und Dolmetschern die Anwesenheit bei Vernehmungen zu gestatten und im erforderlichen Umfang Akteneinsicht zu gewähren (`besteht`); stehen besondere Gründe entgegen, sagt der Satz nichts (`nichtGeregelt`, ‚sofern nicht‘ ohne ‚nur‘); offen bleibt offen. Der Gebührenanspruch nach dem GebAG (erster Halbsatz) besteht für beide (nicht modelliert: Höhe).
    * @key p127/abs1/satz1 -/
def anwesenheitUndAkteneinsicht (besondereGruendeEntgegen : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht besondereGruendeEntgegen)

/-- § 127 Abs 1 Satz 2: Sachverständige und Dolmetscher sind verpflichtet, die ihnen ausschließlich aufgrund ihrer Tätigkeit im Verfahren bekanntgewordenen Tatsachen geheim zu halten, soweit und solange dies aus den in § 6 Abs 1 IFG genannten Gründen erforderlich und verhältnismäßig ist: Die Regel ist dieselbe wie in § 47a Abs 4 Satz 2 (`Rechtsschutzbeauftragter.geheimhaltungspflicht`).
    * @key p127/abs1/satz2 -/
def geheimhaltung (ausschliesslichAusTaetigkeitImVerfahren : Bool) (erforderlich verhaeltnismaessig : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Rechtsschutzbeauftragter.geheimhaltungspflicht ausschliesslichAusTaetigkeitImVerfahren erforderlich verhaeltnismaessig

/-- Brücke zu § 47a Abs 4 Satz 2: Die Geheimhaltungspflicht der Sachverständigen und Dolmetscher rechnet wie die des Rechtsschutzbeauftragten. -/
theorem geheimhaltung_wie_47a (b : Bool) (e v : Wertung) :
    geheimhaltung b e v = AustrianLawLean.StPO.Rechtsschutzbeauftragter.geheimhaltungspflicht b e v := rfl

/-- § 127 Abs 2 Satz 2 und Abs 4 Satz 2 Teil: Sachverständige haben Ladungen der Staatsanwaltschaft und des Gerichts zu befolgen und bei Verhandlungen, Vernehmungen und Tatrekonstruktionen Fragen zu beantworten; Dolmetscher haben (Abs 4, außer ‚nach bestem Wissen und Gewissen zu übersetzen‘) Ladungen zu befolgen und Fragen zu beantworten: Pflicht gegenüber Staatsanwaltschaft und Gericht (`besteht`); gegenüber anderen Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p127/abs2/satz2
    * @key p127/abs4 -/
def ladungBefolgen (s : Stelle) : Ausgang :=
  match s with
  | .staatsanwaltschaft | .gericht => .besteht
  | _ => .nichtGeregelt

/-- Beispiele zu Rechten und Pflichten. -/
theorem sachverstaendige_pflichten_beispiele :
    anwesenheitUndAkteneinsicht .nein = .besteht ∧ anwesenheitUndAkteneinsicht .ja = .nichtGeregelt ∧ anwesenheitUndAkteneinsicht .offen = .offen ∧
    geheimhaltung true .ja .ja = .besteht ∧ geheimhaltung true .nein .ja = .ausgeschlossen ∧ geheimhaltung false .ja .ja = .nichtGeregelt ∧
    ladungBefolgen .staatsanwaltschaft = .besteht ∧ ladungBefolgen .gericht = .besteht ∧ ladungBefolgen .kriminalpolizei = .nichtGeregelt := by
  decide

/-- Der Befund ist „unbestimmt“, wenn die Erörterungen nicht verständlich oder nachvollziehbar sind oder ihnen nicht zu entnehmen ist, welche Tatsachen als erwiesen angenommen wurden, wenn er in sich widersprüchlich ist oder nicht erkennen lässt, aus welchen Gründen der Sachverständige zu den Tatsachen kommt (RS0127941). Er kann nur aus sich selbst heraus, nicht durch Vergleich mit einem eigenständig erhobenen Befund (zum Beispiel eines Privatgutachters) in Frage gestellt werden (`nurDurchVergleichMitEigenstaendigemBefund`: dann `nein`).
    * @key p127/abs3/satz1 -/
def befundUnbestimmt (ausSichSelbstUnbestimmt : Wertung) (nurDurchVergleichMitEigenstaendigemBefund : Bool) : Wertung :=
  if nurDurchVergleichMitEigenstaendigemBefund then .nein else ausSichSelbstUnbestimmt

/-- Das Gutachten ist „sonst mangelhaft“ (außer bei Widersprüchlichkeit), wenn es unschlüssig, unklar oder unbegründet ist, den Gesetzen der Logik widerspricht oder nicht mit den gesicherten Erkenntnissen der Wissenschaft übereinstimmt (RS0127942): einer der fünf Fälle genügt (Kleene-„oder“).
    * @key p127/abs3/satz1 -/
def gutachtenSonstMangelhaft (unschluessig unklar unbegruendet widerspruchZurLogik widerspruchZurWissenschaft : Wertung) : Wertung :=
  Wertung.oder unschluessig (Wertung.oder unklar (Wertung.oder unbegruendet (Wertung.oder widerspruchZurLogik widerspruchZurWissenschaft)))

/-- § 127 Abs 3 Satz 1: Ist der Befund unbestimmt oder das Gutachten widersprüchlich oder sonst mangelhaft oder weichen die Angaben zweier Sachverständiger über wahrgenommene Tatsachen oder gezogene Schlüsse erheblich voneinander ab und lassen sich die Bedenken nicht durch Befragung beseitigen, so ist ein weiterer Sachverständiger beizuziehen: einer der Mängel und keine Beseitigung durch Befragung (Kleene-„und“); hinreichende Bedingung.
    Ein drittes Gutachten aus demselben Fachgebiet ist erst nach erfolglosem Verbesserungsversuch einzuholen (RS0120023, entspricht dem Text „nicht durch Befragung beseitigen“).
    * @key p127/abs3/satz1 -/
def weitererSachverstaendigerBeizuziehen (befundUnbestimmt gutachtenWiderspruechlichOderMangelhaft angabenWeichenErheblichAb bedenkenDurchBefragungBeseitigbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.oder befundUnbestimmt (Wertung.oder gutachtenWiderspruechlichOderMangelhaft angabenWeichenErheblichAb)) (Wertung.nicht bedenkenDurchBefragungBeseitigbar))

/-- § 127 Abs 3 Satz 2: Handelt es sich um eine Begutachtung psychischer Zustände und Entwicklungen, so ist in einem solchen Fall das Gutachten eines Sachverständigen mit Lehrbefugnis an einer in- oder ausländischen Universität einzuholen: Pflicht (`besteht`), wenn ein weiterer Sachverständiger beizuziehen ist und es um psychische Zustände und Entwicklungen geht; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p127/abs3/satz2 -/
def gutachterMitLehrbefugnis (weiterer : Ausgang) (psychischeZustaendeUndEntwicklungen : Bool) : Ausgang :=
  if psychischeZustaendeUndEntwicklungen && weiterer = .besteht then .besteht else if psychischeZustaendeUndEntwicklungen && weiterer = .offen then .offen else .nichtGeregelt

/-- Beispiele zum weiteren Sachverständigen. -/
theorem weiterer_sv_beispiele :
    befundUnbestimmt .ja false = .ja ∧ befundUnbestimmt .ja true = .nein ∧ befundUnbestimmt .nein false = .nein ∧
    gutachtenSonstMangelhaft .ja .nein .nein .nein .nein = .ja ∧ gutachtenSonstMangelhaft .nein .nein .nein .nein .ja = .ja ∧ gutachtenSonstMangelhaft .nein .nein .nein .nein .nein = .nein ∧
    weitererSachverstaendigerBeizuziehen .ja .nein .nein .nein = .besteht ∧ weitererSachverstaendigerBeizuziehen .nein .ja .nein .nein = .besteht ∧
    weitererSachverstaendigerBeizuziehen .nein .nein .ja .nein = .besteht ∧ weitererSachverstaendigerBeizuziehen .ja .nein .nein .ja = .nichtGeregelt ∧
    weitererSachverstaendigerBeizuziehen .nein .nein .nein .nein = .nichtGeregelt ∧ weitererSachverstaendigerBeizuziehen .ja .nein .nein .offen = .offen ∧
    gutachterMitLehrbefugnis .besteht true = .besteht ∧ gutachterMitLehrbefugnis .besteht false = .nichtGeregelt ∧ gutachterMitLehrbefugnis .nichtGeregelt true = .nichtGeregelt ∧
    gutachterMitLehrbefugnis .offen true = .offen := by
  decide

/-- § 127 Abs 5 Satz 1: Überschreitet ein Sachverständiger oder Dolmetscher die ihm gesetzte Frist trotz Mahnung wesentlich, kann er seines Amtes enthoben werden: Befugnis (`besteht`) bei Mahnung und wesentlicher Überschreitung; sonst `nichtGeregelt`; ‚wesentlich‘ ist eine Eingabe.
    * @key p127/abs5/satz1 -/
def enthebungWegenFristueberschreitung (trotzMahnung : Bool) (wesentlichUeberschritten : Wertung) : Ausgang :=
  if trotzMahnung then vonWertungHinreichend wesentlichUeberschritten else .nichtGeregelt

/-- Der Höchstbetrag der Geldstrafe des § 127 Abs 5 Satz 2 in Cent (10 000 Euro). -/
def hoechstbetragGeldstrafeCent : Nat := 1000000

/-- § 127 Abs 5 Satz 2: Überdies kann das Gericht, wenn der Sachverständige oder Dolmetscher die Verzögerung verschuldet hat, über ihn eine Geldstrafe bis zu 10 000 Euro verhängen: Befugnis des Gerichts (`besteht`) bei verschuldeter Verzögerung und einem Betrag bis zum Höchstbetrag; über dem Höchstbetrag `ausgeschlossen`; ohne Verschulden `nichtGeregelt`; offen bleibt offen.
    * @key p127/abs5/satz2 -/
def geldstrafeVerhaengbar (s : Stelle) (verzoegerungVerschuldet : Wertung) (betragCent : Nat) : Ausgang :=
  if s ≠ .gericht then .nichtGeregelt else if hoechstbetragGeldstrafeCent < betragCent then .ausgeschlossen else vonWertungHinreichend verzoegerungVerschuldet

/-- Beispiele zur Fristüberschreitung: Enthebung nach Mahnung bei wesentlicher Überschreitung; Geldstrafe bis zu 10 000 Euro (1 000 000 Cent) nur durch das Gericht bei Verschulden. -/
theorem ueberschreitung_beispiele :
    enthebungWegenFristueberschreitung true .ja = .besteht ∧ enthebungWegenFristueberschreitung true .nein = .nichtGeregelt ∧ enthebungWegenFristueberschreitung false .ja = .nichtGeregelt ∧
    enthebungWegenFristueberschreitung true .offen = .offen ∧
    geldstrafeVerhaengbar .gericht .ja 1000000 = .besteht ∧ geldstrafeVerhaengbar .gericht .ja 1000001 = .ausgeschlossen ∧ geldstrafeVerhaengbar .gericht .nein 100 = .nichtGeregelt ∧
    geldstrafeVerhaengbar .staatsanwaltschaft .ja 100 = .nichtGeregelt ∧ geldstrafeVerhaengbar .gericht .offen 100 = .offen := by
  decide

/-! ## § 128: Leichenbeschau, Obduktion, Exhumierung -/

/-- § 128 Abs 1: Sofern nicht ein natürlicher Tod feststeht, hat die Kriminalpolizei einen Arzt beizuziehen und grundsätzlich am Ort der Auffindung die äußere Beschaffenheit der Leiche zu besichtigen (die Besichtigung ohne Öffnung ist die Leichenbeschau, `istLeichenbeschau`), der Staatsanwaltschaft über das Ergebnis zu berichten und dafür zu sorgen, dass die Leiche für den Fall der Obduktion zur Verfügung steht: Pflicht (`besteht`), wenn nicht feststeht, dass der Tod ein natürlicher war (`nein`, `offen` bleibt offen); steht ein natürlicher Tod fest, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p128/abs1 -/
def leichenbeschauPflicht (begriffLeichenbeschauErfuellt : Bool) (natuerlicherTodFeststeht : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool begriffLeichenbeschauErfuellt) (Wertung.nicht natuerlicherTodFeststeht))

/-- § 128 Abs 1, „grundsätzlich am Ort der Auffindung“: Die Besichtigung am Ort der Auffindung ist die Regel; liegt ein Ausnahmegrund vor (Eingabe), sagt der Absatz nichts (`nichtGeregelt`).
    * @key p128/abs1 -/
def besichtigungAmOrtDerAuffindung (leichenbeschauPflichtig : Ausgang) (ausnahmegrund : Wertung) : Ausgang :=
  if leichenbeschauPflichtig = .besteht then vonWertungHinreichend (Wertung.nicht ausnahmegrund) else leichenbeschauPflichtig

/-- Beispiele zur Leichenbeschau. -/
theorem leichenbeschau_beispiele :
    leichenbeschauPflicht (istLeichenbeschau true false) .nein = .besteht ∧ leichenbeschauPflicht true .ja = .nichtGeregelt ∧ leichenbeschauPflicht true .offen = .offen ∧
    leichenbeschauPflicht (istLeichenbeschau true true) .nein = .nichtGeregelt ∧
    besichtigungAmOrtDerAuffindung .besteht .nein = .besteht ∧ besichtigungAmOrtDerAuffindung .besteht .ja = .nichtGeregelt ∧ besichtigungAmOrtDerAuffindung .besteht .offen = .offen ∧
    besichtigungAmOrtDerAuffindung .nichtGeregelt .nein = .nichtGeregelt := by
  decide

/-- Wer mit der Durchführung der Obduktion beauftragt wird (Abs 2 Satz 2). -/
inductive Beauftragter where
  | universitaetseinheitGerichtlicheMedizin
  | sachverstaendigerGerichtsmedizinOhneAngehoerigkeitZurEinheit
  | sachverstaendigerGerichtsmedizinAngehoerigerDerEinheit
  | anderer
  deriving DecidableEq, Repr

/-- § 128 Abs 2 Satz 1: Eine Obduktion (der Begriff des § 125 Z 4, `istObduktion`, ist Voraussetzung) ist zulässig, wenn nicht ausgeschlossen werden kann, dass der Tod einer Person durch eine Straftat verursacht worden ist: Ist ausgeschlossen, dass der Tod durch eine Straftat verursacht wurde, sagt der Satz nichts (`nichtGeregelt`); sonst (`nein`) ist die Obduktion zulässig (`besteht`); offen bleibt offen.
    * @key p128/abs2/satz1 -/
def obduktionZulaessig (begriffObduktionErfuellt : Bool) (todDurchStraftatAusgeschlossen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool begriffObduktionErfuellt) (Wertung.nicht todDurchStraftatAusgeschlossen))

/-- § 128 Abs 2 Satz 2: Die Obduktion ist von der Staatsanwaltschaft anzuordnen, die mit der Durchführung eine Universitätseinheit für Gerichtliche Medizin oder einen Sachverständigen aus dem Fachgebiet der Gerichtsmedizin, der kein Angehöriger des wissenschaftlichen Personals einer solchen Einrichtung ist, zu beauftragen hat: Die Anordnung durch eine andere Stelle und die Beauftragung eines anderen sind `ausgeschlossen`; sonst `nichtGeregelt`.
    * @key p128/abs2/satz2 -/
def obduktionAnordnenUndBeauftragen (anordnendeStelle : Stelle) (b : Beauftragter) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (decide (anordnendeStelle = .staatsanwaltschaft) &&
    (decide (b = .universitaetseinheitGerichtlicheMedizin) || decide (b = .sachverstaendigerGerichtsmedizinOhneAngehoerigkeitZurEinheit))))

/-- § 128 Abs 2a Satz 1: Im Fall einer Beauftragung einer Universitätseinheit hat deren Leitung die persönliche Verantwortung für die Obduktion einem Angehörigen des wissenschaftlichen Personals zu übertragen, der die persönlichen und fachlichen Voraussetzungen für die Eintragung in die Liste der Sachverständigen erfüllt: notwendig; sonst `ausgeschlossen`.
    * @key p128/abs2a/satz1 -/
def verantwortungUebertragbarAn (angehoerigerDesWissenschaftlichenPersonals erfuelltVoraussetzungenFuerListeneintragung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (angehoerigerDesWissenschaftlichenPersonals && erfuelltVoraussetzungenFuerListeneintragung))

/-- § 128 Abs 2a Satz 2: Ersucht eine Staatsanwaltschaft oder ein Gericht um die Übertragung an eine bestimmte Person, hat die Leitung diesem Ersuchen zu entsprechen, es sei denn, dass wichtige Gründe entgegenstehen: Pflicht (`besteht`) ohne wichtige Gründe; mit wichtigen Gründen `ausgeschlossen`; ohne Ersuchen `nichtGeregelt`.
    * @key p128/abs2a/satz2 -/
def ersuchenZuEntsprechen (ersuchtUmBestimmtePerson : Bool) (wichtigeGruendeEntgegen : Wertung) : Ausgang :=
  if ersuchtUmBestimmtePerson then vonWertungAusloesend (Wertung.nicht wichtigeGruendeEntgegen) else .nichtGeregelt

/-- § 128 Abs 2a Satz 3: Ist dies der Fall (wichtige Gründe stehen entgegen), so hat die Leitung die Zustimmung der Staatsanwaltschaft oder des Gerichts zu einer anderweitigen Übertragung einzuholen (`besteht`); sonst `nichtGeregelt`.
    * @key p128/abs2a/satz3 -/
def zustimmungEinzuholen (ersuchtUmBestimmtePerson : Bool) (wichtigeGruendeEntgegen : Wertung) : Ausgang :=
  if ersuchtUmBestimmtePerson then vonWertungHinreichend wichtigeGruendeEntgegen else .nichtGeregelt

/-- § 128 Abs 2a Satz 4: Die Universitätseinrichtung kann Gebühren in sinngemäßer Anwendung des GebAG geltend machen, wobei sie die Gebühr für Mühewaltung nach Abzug der Gebühren für die Nutzung der Untersuchungsräumlichkeiten, einschließlich der Infrastruktur, der Person zu überweisen hat, der die Verantwortung übertragen wurde. Der Betrag in Cent: nach dem Wortlaut (`rechtssatzAnwenden` `nein`) die Mühewaltungsgebühr abzüglich der Raumnutzung (nie unter null); **Lesart (Spannung):** Nach RL0000221 steht der vom Bund finanzierten Universität kein Kostenersatz für die Nutzung der Obduktionsräume zu; das Modell rechnet dann ohne Abzug (`ja`); offen: kein Betrag (`none`).
    * @key p128/abs2a/satz4 -/
def ueberweisungsbetrag (muehewaltungCent raumnutzungCent : Nat) (rechtssatzAnwenden : Wertung) : Option Nat :=
  match rechtssatzAnwenden with
  | .ja => some muehewaltungCent
  | .nein => some (muehewaltungCent - raumnutzungCent)
  | .offen => none

/-- Der Betrag nach dem Rechtssatz ist nie kleiner als der nach dem Wortlaut. -/
theorem ueberweisung_rechtssatz_nicht_weniger (m r : Nat) : ∃ a b, ueberweisungsbetrag m r .ja = some a ∧ ueberweisungsbetrag m r .nein = some b ∧ b ≤ a :=
  ⟨m, m - r, rfl, rfl, Nat.sub_le m r⟩

/-- Beispiele zur Obduktion. -/
theorem obduktion_beispiele :
    obduktionZulaessig (istObduktion true true true) .nein = .besteht ∧ obduktionZulaessig true .ja = .nichtGeregelt ∧ obduktionZulaessig true .offen = .offen ∧
    obduktionZulaessig (istObduktion false true true) .nein = .nichtGeregelt ∧
    obduktionAnordnenUndBeauftragen .staatsanwaltschaft .universitaetseinheitGerichtlicheMedizin = .nichtGeregelt ∧
    obduktionAnordnenUndBeauftragen .staatsanwaltschaft .sachverstaendigerGerichtsmedizinOhneAngehoerigkeitZurEinheit = .nichtGeregelt ∧
    obduktionAnordnenUndBeauftragen .staatsanwaltschaft .sachverstaendigerGerichtsmedizinAngehoerigerDerEinheit = .ausgeschlossen ∧
    obduktionAnordnenUndBeauftragen .staatsanwaltschaft .anderer = .ausgeschlossen ∧ obduktionAnordnenUndBeauftragen .kriminalpolizei .universitaetseinheitGerichtlicheMedizin = .ausgeschlossen ∧
    verantwortungUebertragbarAn true true = .nichtGeregelt ∧ verantwortungUebertragbarAn true false = .ausgeschlossen ∧ verantwortungUebertragbarAn false true = .ausgeschlossen ∧
    ersuchenZuEntsprechen true .nein = .besteht ∧ ersuchenZuEntsprechen true .ja = .ausgeschlossen ∧ ersuchenZuEntsprechen false .nein = .nichtGeregelt ∧
    ersuchenZuEntsprechen true .offen = .offen ∧
    zustimmungEinzuholen true .ja = .besteht ∧ zustimmungEinzuholen true .nein = .nichtGeregelt ∧ zustimmungEinzuholen false .ja = .nichtGeregelt ∧
    ueberweisungsbetrag 1000 300 .nein = some 700 ∧ ueberweisungsbetrag 1000 300 .ja = some 1000 ∧ ueberweisungsbetrag 1000 300 .offen = none ∧
    ueberweisungsbetrag 200 300 .nein = some 0 := by
  decide

/-- § 128 Abs 3 Satz 1: Wenn dies zur Aufklärung einer Straftat erforderlich ist, ist auch die Exhumierung einer Leiche zum Zweck einer Obduktion (Abs 2) zulässig: Die Erforderlichkeit und die Zulässigkeit der Obduktion (Abs 2 Satz 1) sind notwendig zusammen (Kleene-„und“); hinreichende Bedingung (`besteht`, sonst `nichtGeregelt`).
    * @key p128/abs3/satz1 -/
def exhumierungZulaessig (zurAufklaerungEinerStraftatErforderlich : Wertung) (obduktionNachAbs2 : Ausgang) : Ausgang :=
  vonWertungHinreichend (Wertung.und zurAufklaerungEinerStraftatErforderlich (if obduktionNachAbs2 = .besteht then .ja else if obduktionNachAbs2 = .offen then .offen else .nein))

/-- § 128 Abs 3 Satz 2: Die Exhumierung ist von der Staatsanwaltschaft anzuordnen: Die Anordnung durch eine andere Stelle ist `ausgeschlossen`; durch die Staatsanwaltschaft sagt der Satz nichts weiter (`nichtGeregelt`).
    * @key p128/abs3/satz2 -/
def exhumierungAnordnen (anordnendeStelle : Stelle) : Ausgang := vonWertungNotwendig (Wertung.ofBool (decide (anordnendeStelle = .staatsanwaltschaft)))

/-- Beispiele zur Exhumierung: Erforderlichkeit und Obduktion nach Abs 2; Anordnung durch die Staatsanwaltschaft. -/
theorem exhumierung_beispiele :
    exhumierungZulaessig .ja .besteht = .besteht ∧ exhumierungZulaessig .nein .besteht = .nichtGeregelt ∧ exhumierungZulaessig .ja .nichtGeregelt = .nichtGeregelt ∧
    exhumierungZulaessig .ja .offen = .offen ∧ exhumierungAnordnen .staatsanwaltschaft = .nichtGeregelt ∧ exhumierungAnordnen .gericht = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.SachverstaendigeDolmetscherLeichenbeschau
