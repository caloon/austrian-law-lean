import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Organe

/-!
# Geschäftsführer: Bestellung, Disqualifikation, Notgeschäftsführer, Widerruf, Rücktritt und Firmenbuch (§§ 15 bis 17 GmbHG)

Das Modul erfasst den ersten Teil des Titels über die Geschäftsführer: Zahl, Eignung und Disqualifikation (§ 15 Abs 1 bis 1b), die Wege der Bestellung (§ 15 Abs 1 Satz 3 und 4, Abs 2 und 3), den Notgeschäftsführer (§ 15a), Widerruf und gerichtliche Abberufung (§ 16), den Rücktritt (§ 16a) und die Anmeldung zum Firmenbuch mit dem Schutz Dritter (§ 17). Das ältere Modul `GmbHG.Organe` (§§ 15, 18, 20, 25) bleibt unverändert; dieses Modul ersetzt es für § 15 nicht, sondern modelliert jede Stelle. Bausteine: `Ausgang` (`ZPO.Prozessfaehigkeit`), `folgeWenn`, `ausschlussWenn`, `notwendigeBedingung` und `kombiniere` (`ZPO.Revisionszulaessigkeit502`), `Regel` und `Ende` (`Grundlagen.Fristende`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 15 (`NOR40258362`), § 15a (`NOR40061658`), § 16 (`NOR40070211`), § 16a (`NOR40258363`), § 17 (`NOR12039463`).

Zitate:
* **§ 15 GmbHG:**
  * § 15 Abs 1 Satz 1: „Die Gesellschaft muß einen oder mehrere Geschäftsführer haben.“
  * § 15 Abs 1 Satz 2: „Zu Geschäftsführern können nur physische, handlungsfähige Personen bestellt werden.“
  * § 15 Abs 1 Satz 3: „Die Bestellung erfolgt durch Beschluß der Gesellschafter.“
  * § 15 Abs 1 Satz 4: „Werden Gesellschafter zu Geschäftsführern bestellt, so kann dies auch im Gesellschaftsvertrage geschehen, jedoch nur für die Dauer ihres Gesellschaftsverhältnisses.“
  * § 15 Abs 1a Satz 1: „Geschäftsführer darf nicht sein, wer von einem inländischen Gericht rechtskräftig zu einer mehr als sechsmonatigen Freiheitsstrafe verurteilt worden ist, sofern die Verurteilung ausschließlich oder auch wegen zumindest einer der folgenden strafbaren Handlungen erfolgt ist (Disqualifikation): Betrug (§ 146 StGB), Untreue (§ 153 StGB), Geschenkannahme durch Machthaber (§ 153a StGB), Förderungsmissbrauch (§ 153b StGB), Vorenthalten von Dienstnehmerbeiträgen zur Sozialversicherung (§ 153c StGB), Betrügerisches Anmelden zur Sozialversicherung oder Bauarbeiter-Urlaubs- und Abfertigungskasse (§ 153d StGB), Organisierte Schwarzarbeit (§ 153e StGB), Betrügerische Krida (§ 156 StGB), Schädigung fremder Gläubiger (§ 157 StGB), Begünstigung eines Gläubigers (§ 158 StGB), Grob fahrlässige Beeinträchtigung von Gläubigerinteressen (§ 159 StGB), Unvertretbare Darstellung wesentlicher Informationen über bestimmte Verbände (§ 163a StGB), Geldwäscherei (§ 165 StGB), Wettbewerbsbeschränkende Absprachen bei Vergabeverfahren (§ 168b StGB), Ausgabenseitiger Betrug zum Nachteil der finanziellen Interessen der Europäischen Union (§ 168f StGB), Missbräuchliche Verwendung von Mitteln und Vermögenswerten zum Nachteil der finanziellen Interessen der Europäischen Union (§ 168g StGB), Abgabenbetrug (§ 39 FinStrG) oder Grenzüberschreitender Umsatzsteuerbetrug (§ 40 FinStrG).“
  * § 15 Abs 1a Satz 2: „Die Rechtsfolge der Disqualifikation endet drei Jahre nach Rechtskraft der Verurteilung.“
  * § 15 Abs 1b: „Abs. 1a gilt auch für eine derartige Verurteilung wegen einer vergleichbaren strafbaren Handlung durch ein ausländisches Gericht.“
  * § 15 Abs 2: „Wenn im Gesellschaftsvertrage sämtliche Gesellschafter zu Geschäftsführern bestellt sind, so gelten nur die der Gesellschaft bei Festsetzung dieser Bestimmung angehörenden Personen als die bestellten Geschäftsführer.“
  * § 15 Abs 3: „Im Gesellschaftsvertrag kann die Bestellung von Geschäftsführern durch den Bund, ein Land oder durch eine andere öffentlichrechtliche Körperschaft vorbehalten werden.“
* **§ 15a GmbHG:**
  * § 15a Abs 1: „Soweit die zur Vertretung der Gesellschaft erforderlichen Geschäftsführer fehlen, hat sie in dringenden Fällen das Gericht auf Antrag eines Beteiligten für die Zeit bis zur Behebung des Mangels zu bestellen.“
  * § 15a Abs 2: „Dies gilt auch, wenn kein Geschäftsführer seinen gewöhnlichen Aufenthalt im Inland hat.“
  * § 15a Abs 3: „Der Beschluss über die Bestellung des Geschäftsführers ist mit dessen Zustimmung sowie, sofern im Beschluss nichts anderes angeordnet ist, mit Zustellung an den Geschäftsführer wirksam.“
* **§ 16 GmbHG:**
  * § 16 Abs 1: „Die Bestellung zum Geschäftsführer kann unbeschadet der Entschädigungsansprüche aus bestehenden Verträgen durch Beschluß der Gesellschafter jederzeit widerrufen werden.“
  * § 16 Abs 2 Satz 1: „Ein Geschäftsführer kann aus einem wichtigen Grund durch gerichtliche Entscheidung abberufen werden.“
  * § 16 Abs 2 Satz 2: „Ist er zugleich Gesellschafter, so sind die § 117 Abs. 1 und § 127 UGB sinngemäß anzuwenden.“
  * § 16 Abs 2 Satz 3: „Sonst können jene Gesellschafter, die nicht für die Abberufung des Geschäftsführers gestimmt haben, auf Zustimmung geklagt werden.“
  * § 16 Abs 2 Satz 4: „Dem Geschäftsführer ist gerichtlich der Streit zu verkünden.“
  * § 16 Abs 2 Satz 5: „Das Gericht kann zur Sicherung des Anspruchs auf Abberufung aus wichtigem Grund dem Geschäftsführer die weitere Geschäftsführung und Vertretung der Gesellschaft durch einstweilige Verfügung untersagen, wenn ein der Gesellschaft drohender unwiederbringlicher Nachteil glaubhaft gemacht wird.“
  * § 16 Abs 3 Satz 1: „Wenn die Bestellung der Geschäftsführer im Gesellschaftsvertrag erfolgt ist, kann die Zulässigkeit des Widerrufes auf wichtige Gründe beschränkt werden.“
  * § 16 Abs 3 Satz 2: „In diesem Fall ist der Widerruf der Bestellung wirksam, solange nicht über seine Unwirksamkeit, insbesondere auch über das Vorliegen eines wichtigen Grundes rechtskräftig entschieden ist (§§ 41, 42 und 44).“
  * § 16 Abs 4: „Die Bestimmungen der vorhergehenden Absätze finden keine Anwendung auf Geschäftsführer, die gemäß einer Festsetzung des Gesellschaftsvertrages vom Bund, einem Land oder einer anderen öffentlichrechtlichen Körperschaft bestellt worden sind.“
* **§ 16a GmbHG:**
  * § 16a Abs 1: „Geschäftsführer können unbeschadet der Entschädigungsansprüche der Gesellschaft ihnen gegenüber aus bestehenden Verträgen ihren Rücktritt erklären; liegt ein wichtiger Grund hiefür vor, kann der Rücktritt mit sofortiger Wirkung erklärt werden, sonst wird der Rücktritt erst nach Ablauf von 14 Tagen wirksam.“
  * § 16a Abs 2 Satz 1: „Der Rücktritt ist gegenüber der Generalversammlung, wenn dies in der Tagesordnung angekündigt wurde, oder gegenüber allen Gesellschaftern zu erklären.“
  * § 16a Abs 2 Satz 2: „Hievon sind allfällige Mitgeschäftsführer und, wenn ein Aufsichtsrat besteht, dessen Vorsitzender zu verständigen.“
  * § 16a Abs 3: „Ist oder wird ein Geschäftsführer nach § 15 Abs. 1a oder 1b disqualifiziert, so hat er unverzüglich seinen Rücktritt zu erklären; dieser wird nach Ablauf von 14 Tagen wirksam.“
* **§ 17 GmbHG:**
  * § 17 Abs 1 Satz 1: „Die jeweiligen Geschäftsführer und das Erlöschen oder eine Änderung ihrer Vertretungsbefugnis sind ohne Verzug zum Firmenbuch anzumelden.“
  * § 17 Abs 1 Satz 2: „Der Anmeldung ist der Nachweis der Bestellung oder der Änderung in beglaubigter Form beizufügen.“
  * § 17 Abs 1 Satz 3: „Zugleich haben neue Geschäftsführer ihre Unterschrift vor dem Gerichte zu zeichnen oder die Zeichnung in beglaubigter Form vorzulegen.“
  * § 17 Abs 2: „Das Erlöschen der Vertretungsbefugnis kann auch vom abberufenen oder zurückgetretenen Geschäftsführer unter Bescheinigung der Abberufung oder des Zugangs der Rücktrittserklärung zur Eintragung in das Firmenbuch angemeldet werden.“
  * § 17 Abs 3: „Ist eine Person als Geschäftsführer eingetragen oder bekanntgemacht, so kann ein Mangel ihrer Bestellung einem Dritten nur entgegengehalten werden, wenn der Mangel diesem bekannt war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 15 (55 Treffer), § 15a (38 Treffer), § 16 (67 Treffer), § 16a (5 Treffer), § 17 (25 Treffer). Bei §§ 15, 15a, 16 und 17 sind nur die ersten zehn Treffer gelesen, bei § 16a alle fünf. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 15, OGH **RS0059717** (`ECLI:AT:OGH0002:1993:RS0059717`, 1Ob8/93; 6Ob111/24b; 6Ob112/25a; 2026-06-30): »Der Geschäftsführer muß der Übernahme des Amtes zustimmen, das Amt somit zumindest schlüssig annehmen.« Einordnung: Der Geschäftsführer muss der Übernahme des Amtes zumindest schlüssig zustimmen (Entscheidungen von 1993 bis 2026); geht über den Wortlaut des § 15 Abs 1 Satz 3 hinaus (siehe Spannungen); modelliert in `bestellungWirksamNachRechtsprechung15`, Unterschied zum Wortlaut in `zustimmung15_wortlaut_und_rechtsprechung`.
* § 15, OGH **RS0122598** (`ECLI:AT:OGH0002:2007:RS0122598`, 6Ob170/07d; 3Ob95/10g; 3Ob94/10k; 8ObA40/25b; 2026-06-24): »Eine Gesellschaft mbH „muss“ einen oder mehrere Geschäftsführer haben (§ 15 Abs 1 Satz 1 GmbHG). Die Bestellung erfolgt durch Beschluss der Gesellschafter (§ 15 Abs 1 Satz 3 GmbHG). Aus diesen Bestimmungen kann eine Verpflichtung der Gesellschafter abgeleitet werden, für die Vertretung der Gesellschaft zu sorgen (so schon 6 Ob 56/02g).« Einordnung: Aus § 15 Abs 1 Satz 1 und 3 leitet der OGH eine Pflicht der Gesellschafter ab, für die Vertretung der Gesellschaft zu sorgen (Entscheidungen von 2007 bis 2026); `zahlGenuegt15` rechnet nur die Anforderung, eine Pflicht der Gesellschafter und ihre Folgen sind nicht modelliert.
* § 15, OGH **RS0153189** (`ECLI:AT:OGH0002:2026:RS0153189`, 8ObA40/25b; 2026-06-24): »Solange nach dem Ableben des Alleingesellschafter-Geschäftsführers für die Verlassenschaft kein Vertreter bestellt war und diese Alleingesellschafterin der Beklagten daher an der Bestellung eines neuen Geschäftsführers gehindert war, kann aus einem Verstoß gegen § 15 Abs 1 GmbHG kein Verschuldensvorwurf zu Lasten der Beklagten abgeleitet werden.« Einordnung: Kein Verschuldensvorwurf aus einem Verstoß gegen § 15 Abs 1, solange die Alleingesellschafterin (eine Verlassenschaft ohne Vertreter) an der Bestellung gehindert war (eine Entscheidung von 2026); Haftungsfrage, nicht modelliert.
* § 15, OGH **RS0059891** (`ECLI:AT:OGH0002:1994:RS0059891`, 1Ob567/94; 8Ob139/98v; 2Ob46/97x; 4Ob11/10m; 6Ob44/14k; 6Ob62/23w; 6Ob197/24z; 2025-01-17): »Die Bestellung, aber auch die Abberufung des Geschäftsführers einer Gesellschaft mit beschränkter Haftung ist eine rein gesellschaftsinterne organisatorische Maßnahme, die für sich genommen auf die Vermögensverhältnisse der Gesellschaft keinen Einfluss nimmt.« Einordnung: Bestellung und Abberufung sind rein gesellschaftsinterne organisatorische Maßnahmen ohne Einfluss auf das Vermögen (Entscheidungen von 1994 bis 2025); Einordnung, keine Rechenregel; nicht modelliert.
* § 15, OGH **RS0059903** (`ECLI:AT:OGH0002:1994:RS0059903`, 6Ob28/94; 8Ob139/98v; 4Ob11/10m; 6Ob197/24z; 2025-01-17): »Die Bestellung oder Abberufung eines Geschäftsführers als rein organisatorischer Vorgang unterliegt im Gesellschaftskonkurs keine Mitwirkung von Konkursorganen.« Einordnung: Bestellung und Abberufung als organisatorischer Vorgang unterliegen im Gesellschaftskonkurs keiner Mitwirkung von Konkursorganen (Entscheidungen von 1994 bis 2025); Insolvenzrecht, nicht modelliert.
* § 15, OGH **RS0126308** (`ECLI:AT:OGH0002:2010:RS0126308`, 2Ob238/09b; 6Ob11/18p; 12Os42/19x; 17Ob13/24x; 2024-12-18): »Der „faktische Geschäftsführer“ wird zumeist als Person definiert, die das Unternehmen leitet, ohne wirksam zum Geschäftsführer bestellt worden zu sein. Dies ist häufig dann der Fall, wenn die eigentlich bestellten Geschäftsführer als Strohmänner ihre Organfunktionen nicht ausüben und stattdessen ein anderer (meist ein Mehrheitsgesellschafter) die Gesellschaft tatsächlich leitet, wobei zumeist auch ein nach außen erkennbares Gerieren wie ein Geschäftsführer erfolgt.« Einordnung: Beschreibung des ‚faktischen Geschäftsführers‘ (Entscheidungen von 2010 bis 2024); keine Aussage zu den Voraussetzungen der Bestellung; nicht modelliert.
* § 15, OGH **RS0059774** (`ECLI:AT:OGH0002:1980:RS0059774`, 1Ob545/80; 8Ob505/80; 3Ob521/84; 11Os158/88; 11Os23/89; 8Ob563/89; 9ObA101/99i; 6Ob99/17b; 6Ob11/18p; 6Ob202/19b; 6Ob98/24s; 2024-11-06): »Zu den Pflichten des Geschäftsführers einer Gesellschaft mit beschränkter Haftung gehört es, das Unternehmen unter Beachtung aller maßgebenden Rechtsvorschriften zu leiten, sich stets ein genaues Bild von der Lage des Unternehmens, insbesonders von seiner Liquidität, zu verschaffen und alle Maßnahmen zu treffen, die geeignet sind, eine Schädigung dritter Personen, insbesondere durch Eingehung neuer Verbindlichkeiten nach Eintritt der Zahlungsfähigkeit, hintanzuhalten. Zu diesem Zweck hat der Geschäftsführer unter Umständen Weisungen an Handlungsbevollmächtigte zu erteilen, sich den Abschluss von Rechtsgeschäften vorzubehalten oder erteilte Handlungsvollmacht zu widerrufen bzw einzuschränken.« Einordnung: Pflichten des Geschäftsführers zur Leitung unter Beachtung der Rechtsvorschriften und zur Vermeidung der Schädigung Dritter (Entscheidungen von 1980 bis 2024); betrifft die Sorgfaltspflichten (§ 25, Paket 2), nicht die Bestellung; nicht modelliert.
* § 15, OGH **RS0113250** (`ECLI:AT:OGH0002:2000:RS0113250`, 6Ob188/99m; 6Ob20/17k; 6Ob62/23w; 2024-01-17): »Ein Geschäftsführer einer Gesellschaft mbH, über dessen Vermögen der Konkurs eröffnet wurde, bleibt für die Gesellschaft weiter vertretungsbefugt. Nichts Anderes kann für die Organtätigkeit eines Gesellschafters gelten. Die Bestellung eines Geschäftsführers gehört nicht zu den die Konkursmasse im Konkurs des Gesellschafters betreffenden Rechtshandlungen. Anders verhält es sich höchstens bei Verfügungen über den Geschäftsanteil.« Einordnung: Der Konkurs über das Vermögen des Geschäftsführers berührt seine Vertretungsbefugnis nicht; die Bestellung gehört nicht zu den Rechtshandlungen, die die Konkursmasse des Gesellschafters betreffen (Entscheidungen von 2000 bis 2024); bestätigt, dass § 15 Abs 1 Satz 2 und Abs 1a keine Vermögenslage verlangen; nicht eigens modelliert.
* § 15, OGH **RS0016760** (`ECLI:AT:OGH0002:1981:RS0016760`, 3Ob619/81; 4Ob37/82; 9ObA87/90; 9ObA139/99b; 7Ob135/03h; 1Ob55/06d; 2Ob273/05v; 8ObS8/12b; 6Ob182/22s; 2022-11-18): »Die GmbH, die sich eines Geschäftsführers bedient, der zwar die sonst für die Ausübung des Gewerbes vorgeschriebenen persönlichen Voraussetzungen mitbringt, sich aber nicht entsprechend im Betrieb betätigt, weil ihn die Gesellschaft vertraglich von dieser Tätigkeit befreit hat oder die von ihm übernommenen Leistungen nur auf schriftliches Verlagen in Anspruch nehmen wollte, verstößt gegen § 39 Abs 3 GewO. Die begeht eine Verwaltungsübertretung nach § 367 Z 6 GewO und ist mit Strafen zu belegen. Der Zweck dieser gewerberechtlichen Bestimmungen ist erkennbar darauf gerichtet, durch die Pflicht der ein Gewerbe ausübenden juristischen Person zur Bestellung eines Geschäftsführers (oder Pächters), der für die für Gewerbeausübung vorgeschriebenen persönlichen Voraussetzungen erfüllt und sich im Betrieb entsprechend betätigt, sicherzustellen, dass eine zur redlichen fachkundigen Ausübung des Gewerbes geeignete und dafür verantwortliche Person vorhanden ist. Der Schutzzweck der Gewerbeordnung ist nicht die Bewahrung der juristischen Person vor den Auswirkungen derartiger Vereinbarungen, sondern Besteller vor den nachteiligen Folgen des Fehlers eines sich entsprechend im Betrieb betätigenden gewerblichen Geschäftsführer.« Einordnung: Gewerberechtliche Folgen, wenn sich die GmbH eines gewerberechtlichen Geschäftsführers bedient, der sich nicht betätigt (Entscheidungen von 1981 bis 2022); betrifft § 39 GewO, nicht den Geschäftsführer nach dem GmbHG; nicht modelliert.
* § 15, OGH **RS0027940** (`ECLI:AT:OGH0002:1976:RS0027940`, 4Ob69/76; 4Ob387/77; 1Ob747/77; 5Ob303/82; 10ObS189/97k; 9ObA285/01d; 2Ob238/09b; 6Ob202/11s; 11Os56/22b; 2022-11-15): »Wie bei Vorstandsmitgliedern der AG ist auch bei den Geschäftsführern der GmbH zwischen ihrer auf einem Gesellschafterbeschluss (§ 15 Abs 1 Satz 3 GmbHG) oder dem Gesellschaftsvertrag (§ 15 Abs 1 Satz 4 GmbHG) beruhenden Bestellung - welche ihnen die körperschaftsrechtliche Funktion als vertretungsbefugte Organe der Gesellschaft verleiht - und dem die rein schuldrechtlichen Beziehungen im Innenverhältnis zur Gesellschaft regelnden Anstellungsverhältnis zu unterscheiden (vgl SZ 22/196 = EvBl 1950/423 = SozM IA/11 = HS 2098; SZ 31/33, HS 2099; VwSlgNF 1155 F = HS 2100).« Einordnung: Zwischen der Bestellung (Beschluss nach § 15 Abs 1 Satz 3 oder Gesellschaftsvertrag nach Satz 4) und dem Anstellungsverhältnis ist zu unterscheiden (Entscheidungen von 1976 bis 2022); bestätigt die beiden Wege der Bestellung in `bestellungswegZulaessig15`; das Anstellungsverhältnis ist nicht modelliert.
* § 15a, OGH **RS0060010** (`ECLI:AT:OGH0002:1985:RS0060010`, 6Ob1/85; 6Ob10/06y; 6Ob53/06x; 6Ob26/08d; 6Ob26/19w; 4Ob85/22m; 6Ob6/25p; 2025-08-13): »Dem Fehlen der Geschäftsführer ist der Fall gleichzuhalten, dass das zur Vertretung der Gesellschaft berufene Organ zwar ausreichend besetzt ist, die Vertretung jedoch infolge Weigerung einzelner oder aller Geschäftsführer, ihr Amt zu erfüllen, lahmgelegt ist.« Einordnung: Dem Fehlen der Geschäftsführer ist die Lahmlegung der Vertretung durch Weigerung gleichzuhalten (Entscheidungen von 1985 bis 2025); geht über den Wortlaut hinaus (siehe Spannungen); modelliert in `notgeschaeftsfuehrer15a` (Wertung zur Lahmlegung), Unterschied in `notgeschaeftsfuehrer15a_rechtsprechung`.
* § 15a, OGH **RS0059994** (`ECLI:AT:OGH0002:1985:RS0059994`, 6Ob1/85; 6Ob36/85; 6Ob10/06y; 6Ob53/06x; 6Ob39/14z (6Ob40/14x); 6Ob67/18y; 6Ob26/19w; 6Ob71/19p; 6Ob148/20p; 6Ob6/25p; 2025-08-13): »Die gerichtliche Bestellung eines oder mehrerer "Notgeschäftsführer" setzt voraus, dass entweder überhaupt keine Geschäftsführer vorhanden sind oder vorhandene ganz allgemein oder im Einzelfall nicht handeln können. Lehnt ein Geschäftsführer bloß einzelne Geschäftsführungsakte ab, weil er der Auffassung ist, es würde damit der Gesellschaft Schaden zugefügt, liegt es an der Gesellschafterversammlung, die ihr notwendig erscheinenden Maßnahmen zu ergreifen.« Einordnung: Die Notbestellung setzt voraus, dass keine Geschäftsführer vorhanden sind oder vorhandene nicht handeln können; lehnt ein Geschäftsführer nur einzelne Akte ab, ist es Sache der Gesellschafter (Entscheidungen von 1985 bis 2025); im Modell steckt das in der Wertung zur Lahmlegung von `notgeschaeftsfuehrer15a`; die Abgrenzung im Einzelfall ist nicht gerechnet.
* § 15a, OGH **RS0108683** (`ECLI:AT:OGH0002:1997:RS0108683`, 4Ob342/97s; 10Ob269/98a; 10Ob214/99i; 3Ob71/00p; 6Ob253/01a; 6Ob184/01d; 6Ob160/16x; 6Ob197/24z; 2025-01-17): »Der Notgeschäftsführer gemäß § 15a GmbHG hat gegen die Gesellschaft Anspruch auf Ersatz von Barauslagen und auf Entlohnung; dieser ist im Verfahren außer Streitsachen durchzusetzen.« Einordnung: Anspruch des Notgeschäftsführers auf Ersatz der Barauslagen und Entlohnung, durchzusetzen im Außerstreitverfahren (Entscheidungen von 1997 bis 2025); nicht modelliert.
* § 15a, OGH **RS0030355** (`ECLI:AT:OGH0002:1995:RS0030355`, 8Ob13/93; 10Ob269/98a; 6Ob184/01d; 6Ob197/24z; 2025-01-17): »Nach Eröffnung des Konkurses über das Vermögen einer GmbH wird der gemäß § 15 a GmbHG vor der Konkurseröffnung vom Gericht amtlich bestellte und von der Gesellschaft selbst gemäß den §§ 1002 ff ABGB beauftragte Notgeschäftsführer hinsichtlich der Verwaltung und der Verfügung über das Konkursvermögen durch den Masseverwalter "verdrängt". Sein mit der Gesellschaft geschlossenes, als Geschäftsbesorgung zu qualifizierendes Vertragsverhältnis ist gemäß § 26 Abs 1 KO mit Wirkung für das Konkursverfahren erloschen. Er hat somit auch keinen vertraglichen eine Masseforderung bildenden Entlohnungsanspruch, sofern er nicht Leistungen erbringt, die über die nach der Konkursordnung dem Gemeinschuldner oder dessen Geschäftsführer vom Gesetz auferlegten Mitwirkungspflichten hinausgehen.« Einordnung: Nach Konkurseröffnung wird der Notgeschäftsführer bei Verwaltung und Verfügung über das Konkursvermögen vom Masseverwalter verdrängt (Entscheidungen von 1995 bis 2025); Insolvenzrecht, nicht modelliert.
* § 15a, OLG Innsbruck (zweite Instanz, Rechtssatz RI0100226; nicht OGH) **RI0100226** (`ECLI:AT:OLG0819:2024:RI0100226`, 3R42/24m; 2024-05-28): »Ein Dritter, der nicht Organ oder Gesellschafter, sondern Außenstehender (zB Gläubiger oder auch Arbeitnehmer) ist, muss als Antragsvoraussetzung insbesondere konkret behaupten und bescheinigen, welchen Anspruch er gegen die Gesellschaft nicht zeitgerecht durchsetzen oder nicht ausüben kann.« Einordnung: Ein außenstehender Dritter muss als Antragsvoraussetzung konkret behaupten und bescheinigen, welchen Anspruch er nicht zeitgerecht durchsetzen kann (eine Entscheidung von 2024); Entscheidung des OLG Innsbruck (zweite Instanz, Rechtssatz RI0100226; nicht OGH); Verfahrensvoraussetzung des Antrags, nicht modelliert (`notgeschaeftsfuehrer15a` nimmt den Antrag eines Beteiligten als Tatsache).
* § 15a, OGH **RS0059971** (`ECLI:AT:OGH0002:1994:RS0059971`, 6Ob3/94; 6Ob23/94; 6Ob10/95; 3Ob318/99g; 6Ob292/06v; 6Ob190/19p; 6Ob183/23i; 2023-10-23): »Der gerichtlich bestellte Notgeschäftsführer verliert seine Funktion vor Beendigung der Vertretungsnotlage nicht durch seine (Verzichtserklärung) Erklärung gegenüber dem Gericht, sondern erst durch gerichtlichen Enthebungsbeschluss. Dazu bedarf es eines triftigen Enthebungsgrundes.« Einordnung: Der Notgeschäftsführer verliert seine Funktion vor Beendigung der Vertretungsnotlage nicht durch Verzicht, sondern erst durch gerichtlichen Enthebungsbeschluss mit triftigem Grund (Entscheidungen von 1994 bis 2023); `notbestellungDauert15a` rechnet nur das Ende mit der Behebung des Mangels nach Abs 1; die Enthebung ist nicht modelliert.
* § 15a, OGH **RS0134029** (`ECLI:AT:OGH0002:2022:RS0134029`, 4Ob85/22m; 2022-06-30): »Kann ein Vermieter seinen Bestandvertrag mit einer GmbH nicht beenden, weil ihre vertretungsbefugten Organe abwesend sind, ist kein Abwesenheitskurator gemäß § 277 Abs 3 ABGB, sondern ein Notgeschäftsführer nach § 15a GmbH zu bestellen.« Einordnung: Kann ein Vermieter den Bestandvertrag mit einer GmbH wegen Abwesenheit ihrer Organe nicht beenden, ist ein Notgeschäftsführer nach § 15a, kein Abwesenheitskurator zu bestellen (eine Entscheidung von 2022); Abgrenzung zu § 277 ABGB, nicht modelliert.
* § 15a, OGH **RS0113946** (`ECLI:AT:OGH0002:2000:RS0113946`, 6Ob129/00i; 3Ob3/01i; 6Ob292/06v; 6Ob79/11b; 6Ob190/19p; 4Ob85/22m; 2022-06-30): »Es ist zulässig, den Tätigkeitsbereich des Notgeschäftsführers auf die einzelne dringend notwendig gewordene Rechtshandlung zu beschränken. Wird daher die Bestellung eines Notgeschäftsführers zur Vertretung der Gesellschaft, die keinen Geschäftsführer hat und für die auch noch kein Prozesskurator bestellt wurde, in einem gegen sie zu führenden Verfahren beantragt, könnte dessen Wirkungskreis auf diesen Aufgabenkreis eingeschränkt werden.« Einordnung: Der Tätigkeitsbereich des Notgeschäftsführers kann auf die einzelne dringend notwendige Rechtshandlung beschränkt werden (Entscheidungen von 2000 bis 2022); Umfang der Bestellung, nicht modelliert.
* § 15a, OGH **RS0059953** (`ECLI:AT:OGH0002:1993:RS0059953`, 6Ob8/93; 6Ob10/06y; 6Ob53/06x; 6Ob26/08d; 6Ob79/11b; 6Ob39/14z (6Ob40/14x); 6Ob26/19w; 6Ob148/20p; 2021-02-18): »Die Voraussetzungen für die Bestellung eines Notgeschäftsführers durch das Firmenbuchgericht sind streng auszulegen und nur dann gegeben, wenn glaubhaft gemacht wird, dass ohne unverzügliche Abhilfe erhebliche Nachteile für die Gesellschaft, ihre Gesellschafter oder für Dritte drohen. Ein dringender Fall ist nicht anzunehmen, wenn die Gesellschaftsorgane in der Lage sind, den Mangel in angemessener Frist zu beseitigen.« Einordnung: Die Voraussetzungen sind streng auszulegen; ein dringender Fall ist nicht anzunehmen, wenn die Gesellschaftsorgane den Mangel in angemessener Frist beseitigen können (Entscheidungen von 1993 bis 2021); schränkt den Wortlaut ein (siehe Spannungen); modelliert in `notgeschaeftsfuehrer15a` (Wertung, ob die Organe selbst abhelfen können).
* § 15a, OGH **RS0132583** (`ECLI:AT:OGH0002:2019:RS0132583`, 6Ob26/19w; 2019-02-27): »Im Liquidationsstadium sind wichtige Gründe im Sinn des § 89 GmbHG nicht der Prüfungsmaßstab nach § 15a GmbHG, andernfalls die Beschränkung der Antragslegitimation nach § 89 GmbHG unterlaufen würde.« Einordnung: Im Liquidationsstadium sind die wichtigen Gründe des § 89 nicht der Prüfungsmaßstab nach § 15a (eine Entscheidung von 2019); Liquidation (Paket 5), nicht modelliert.
* § 16, OGH **RS0118174** (`ECLI:AT:OGH0002:2003:RS0118174`, 1Ob109/03s; 6Ob190/06v; 6Ob213/07b; 6Ob191/25v; 6Ob112/25a; 6Ob141/26t; 2026-10-20): »Bei der Prüfung, ob ein ausreichender Grund gegeben ist, ist auch auf das Verhalten der Mitgesellschafter Bedacht zu nehmen, es ist also eine Gesamtschau vorzunehmen.« Einordnung: Bei der Prüfung des wichtigen Grundes ist auch das Verhalten der Mitgesellschafter zu berücksichtigen (Gesamtschau; Entscheidungen von 2003 bis 2026); Maßstab der Wertung zum wichtigen Grund, die Eingabe bleibt; nicht gerechnet.
* § 16, OGH **RS0118175** (`ECLI:AT:OGH0002:2003:RS0118175`, 1Ob109/03s; 9Ob33/04z; 6Ob190/06v; 6Ob213/07b; 6Ob211/11i; 6Ob219/18a; 6Ob55/20m; 6Ob201/20g; 6Ob130/23w; 6Ob191/25v; 6Ob141/26t; 2026-10-20): »Die Frage, ob ein "wichtiger Grund" für die Abberufung von Gesellschafter-Geschäftsführern gegeben wäre, hängt so sehr von den Umständen des Einzelfalls ab, dass sie regelmäßig keine erhebliche Rechtsfrage im Sinne des § 502 Abs 1 ZPO bildet, der über den Einzelfall hinaus Bedeutung zukäme.« Einordnung: Ob ein wichtiger Grund vorliegt, hängt von den Umständen des Einzelfalls ab und ist regelmäßig keine erhebliche Rechtsfrage (Entscheidungen von 2003 bis 2026); bestätigt, dass der wichtige Grund eine Wertung ohne Voreinstellung ist.
* § 16, OGH **RS0059647** (`ECLI:AT:OGH0002:1990:RS0059647`, 4Ob507/90; 6Ob190/06v; 6Ob191/25v; 6Ob112/25a; 6Ob141/26t; 2026-10-20): »Bei der Prüfung, ob ein ausreichender Grund für die Abberufung krankheitshalber gegeben ist, ist auch auf das Verhalten der Mitgesellschafter Bedacht zu nehmen; ebensowenig dürfen die bisherige Tätigkeit und die Verdienste des Geschäftsführers unbeachtet bleiben.« Einordnung: Bei der Abberufung krankheitshalber sind auch das Verhalten der Mitgesellschafter und die Verdienste des Geschäftsführers zu berücksichtigen (Entscheidungen von 1990 bis 2026); Maßstab der Wertung, nicht gerechnet.
* § 16, OGH **RS0059623** (`ECLI:AT:OGH0002:1990:RS0059623`, 4Ob507/90; 6Ob63/03p; 1Ob109/03s; 6Ob190/06v; 6Ob213/07b; 6Ob211/11i; 6Ob97/25w; 6Ob191/25v; 6Ob112/25a; 6Ob141/26t; 2026-10-20): »Der wichtige Grund muss nicht in einem schuldhaften Verhalten des Gesellschafter - Geschäftsführers liegen; vielmehr kann auch unverschuldete dauernde Krankheit oder altersbedingt erheblich verminderte Leistungsfähigkeit genügen. Auch in diesem Fall ist aber ein wichtiger Grund im allgemeinen nur dann anzunehmen, wenn das weitere Verbleiben des Gesellschafters in seiner Stellung als Geschäftsführer nach den Umständen des Einzelfalles und unter Abwägung der Interessen sämtlicher Gesellschafter den übrigen Gesellschaftern nicht mehr zumutbar ist, weil die Fortdauer der Tätigkeit des betreffenden Gesellschafter - Geschäftsführers die Belange der Gesellschaft erheblich gefährden würde.« Einordnung: Der wichtige Grund muss nicht verschuldet sein; auch dauernde Krankheit oder altersbedingt verminderte Leistungsfähigkeit kann genügen, wenn das Verbleiben unzumutbar ist (Entscheidungen von 1990 bis 2026); Maßstab der Wertung, nicht gerechnet.
* § 16, OGH **RS0059403** (`ECLI:AT:OGH0002:1988:RS0059403`, 7Ob700/88; 8Ob563/89; 9Ob33/04z; 6Ob213/07b; 6Ob145/09f; 6Ob233/09x; 6Ob195/10k; 6Ob82/11v; 6Ob211/11i; 6Ob58/11i; 6Ob101/11p; 6Ob187/12m; 6Ob157/12z; 6Ob121/14h; 6Ob244/15y; 6Ob145/16s; 6Ob1/19v; 6Ob87/19s; 6Ob55/20m; 6Ob14/24p; 6Ob97/25w; 6Ob191/25v; 6Ob112/25a; 6Ob141/26t; 2026-10-20): »Ein wichtiger Grund liegt jedenfalls bei grober Pflichtverletzung oder Unfähigkeit zur ordnungsgemäßen Geschäftsführung oder Vertretung vor. Wichtige Gründe sind darüber hinaus alle bedeutsamen Umstände, die die Belange der Gesellschaft gefährden oder ihr die Beibehaltung des Geschäftsführers unzumutbar machen, auch wenn der Gesellschafter - Geschäftsführer eine für die Erreichung des Gesellschaftszwecks erforderliche Tätigkeit unterlässt und dadurch die Gesellschaft schädigt.« Einordnung: Ein wichtiger Grund liegt jedenfalls bei grober Pflichtverletzung oder Unfähigkeit zur ordnungsgemäßen Geschäftsführung vor, darüber hinaus bei allen bedeutsamen Umständen, die die Belange der Gesellschaft gefährden (Entscheidungen von 1988 bis 2026); deckt sich mit den Beispielen in § 117 Abs 1 und § 127 UGB; Maßstab der Wertung, nicht gerechnet.
* § 16, OGH **RS0059626** (`ECLI:AT:OGH0002:1990:RS0059626`, 4Ob507/90; 6Ob112/25a; 2026-06-30): »Wohl ist es richtig, daß ein wichtiger Grund zur Abberufung nicht nur bei gänzlicher Unfähigkeit zur ordnungsgemäßen Geschäftsführung und Vertretung, sondern auch bei nur teilweiser Unfähigkeit zur Erfüllung der Geschäftsführerpflichten vorliegen kann; gerade bei diesem Abberufungsgrund wird aber zu prüfen sein, ob nicht im Einzelfall doch eine mildere Beurteilung angebracht ist. So wird etwa mit Recht eine gerichtliche Abberufung grundsätzlich abgelehnt, wenn der nunmehr wegen seines hohen Alters oder einer Krankheit zur Geschäftsführung unfähige Gesellschafter Zeit seines Lebens seine gesamten Kräfte dem gemeinsamen Unternehmen gewidmet hat.« Einordnung: Auch teilweise Unfähigkeit kann ein wichtiger Grund sein, im Einzelfall ist eine mildere Beurteilung zu prüfen (Entscheidungen von 1990 bis 2026); Maßstab der Wertung, nicht gerechnet.
* § 16, OGH **RS0059544** (`ECLI:AT:OGH0002:1988:RS0059544`, 7Ob700/88; 6Ob209/20h; 6Ob112/25a; 2026-06-30): »Überwacht der Geschäftsführer einer Dachgesellschaft Tochtergesellschaften schlecht, verletzt er seine Pflicht zur ordnungsgemäßen Geschäftsführung der Dachgesellschaft. Nichts anderes kann gelten, wenn der Geschäftsführer der Dachgesellschaft auch Geschäftsführer der übrigen Konzerngesellschaft ist.« Einordnung: Schlechte Überwachung von Tochtergesellschaften verletzt die Pflicht zur ordnungsgemäßen Geschäftsführung der Dachgesellschaft (Entscheidungen von 1988 bis 2026); Sorgfaltspflicht, nicht modelliert.
* § 16, OGH **RS0059891** (`ECLI:AT:OGH0002:1994:RS0059891`, 1Ob567/94; 8Ob139/98v; 2Ob46/97x; 4Ob11/10m; 6Ob44/14k; 6Ob62/23w; 6Ob197/24z; 2025-01-17): »Die Bestellung, aber auch die Abberufung des Geschäftsführers einer Gesellschaft mit beschränkter Haftung ist eine rein gesellschaftsinterne organisatorische Maßnahme, die für sich genommen auf die Vermögensverhältnisse der Gesellschaft keinen Einfluss nimmt.« Einordnung: Abberufung als rein gesellschaftsinterne organisatorische Maßnahme (siehe § 15); nicht modelliert.
* § 16, OGH **RS0006938** (`ECLI:AT:OGH0002:1966:RS0006938`, 7Ob183/66; 7Ob228/72; 6Ob18/89; 6Ob19/89; 6Ob8/90; 6Ob14/07p; 6Ob35/07a; 6Ob168/07k; 6Ob167/07p; 6Ob32/15x; 6Ob154/18t; 6Ob102/19x; 6Ob33/20a; 6Ob39/21k; 6Ob38/21p; 6Ob112/21w; 6Ob114/21i; 6Ob73/22m; 6Ob99/23m; 2024-02-21): »Wird einem im Gesellschaftsvertrag zum Geschäftsführer bestellten Gesellschafter, der nach dem Vertrag nur aus wichtigen Gründen abberufen werden darf, die Geschäftsführung entzogen, so kann er die Verfügung des Registergerichtes oder der höheren Instanz, durch die die auf Grund des Beschlusses der Generalversammlung sich ergebende Eintragung angeordnet wird, nicht mit Rekurs anfechten.« Einordnung: Ein im Gesellschaftsvertrag bestellter Gesellschafter-Geschäftsführer, der nur aus wichtigen Gründen abberufen werden darf, kann die Eintragung der Abberufung nicht mit Rekurs anfechten (Entscheidungen von 1966 bis 2024); passt zu § 16 Abs 3 Satz 2 (der Widerruf ist bis zur rechtskräftigen Entscheidung wirksam, `widerrufWirksam16`); das Firmenbuchverfahren ist nicht modelliert.
* § 16, OGH **RS0059495** (`ECLI:AT:OGH0002:1936:RS0059495`, 1Ob255/36; 4Ob64/66; 8Ob139/98v; 8Ob281/98a; 8Ob280/98d; 6Ob62/23w; 2024-01-17): »Durch die Eröffnung des Konkurses über das Vermögen eines zum Geschäftsführer bestellten Gesellschafters einer GmbH wird dessen Geschäftsführerbefugnis nicht berührt; die Ausübung seines Stimmrechtes geht jedoch auf den Konkursmasseverwalter über.« Einordnung: Der Konkurs über das Vermögen des Gesellschafter-Geschäftsführers berührt die Geschäftsführerbefugnis nicht, das Stimmrecht geht auf den Masseverwalter über (Entscheidungen von 1936 bis 2024); nicht modelliert.
* § 16a, OGH **RS0059804** (`ECLI:AT:OGH0002:1983:RS0059804`, 5Ob304/83; 12Os97/83; 6Ob31/85; 1Ob8/93; 6Ob2372/96h; 6Ob128/19w; 2019-10-24): »Ein Geschäftsführer kann seine Funktion jederzeit zurücklegen; durch diese einseitig empfangsbedürftige Willenserklärung wird seine Organfunktion beendet. Die Erklärung erlangt erst mit Zugang an die (übrigen) Gesellschafter Wirksamkeit.« Einordnung: Der Geschäftsführer kann jederzeit zurücktreten; die Erklärung wird erst mit Zugang an die übrigen Gesellschafter wirksam (Entscheidungen von 1983 bis 2019; die ersten Entscheidungen sind älter als § 16a); im Modell Beginn der vierzehn Tage mit dem Zugang (`ruecktrittsfristEndeNach16a`, Annahme) und keine Wirkung vor dem Zugang (`ruecktrittWirksam16a`).
* § 16a, OGH **RS0107905** (`ECLI:AT:OGH0002:1997:RS0107905`, 6Ob2371/96m; 6Ob128/19w; 2019-10-24): »Eine notariell beglaubigte Erklärung des Geschäftsführers, ein (weiterer) Geschäftsführer habe seinen Rücktritt erklärt, dieser sei den Gesellschaftern zugekommen, ersetzt den urkundlichen Nachweis der Rücktrittserklärung nicht. Nur wenn der mündlich erklärte Rücktritt nicht urkundlich nachgewiesen werden kann, ist dies vom anmeldenden Geschäftsführer zu behaupten und zu bescheinigen. Die Eintragung des Datums des Rücktrittes ist nicht erforderlich.« Einordnung: Eine beglaubigte Erklärung eines anderen Geschäftsführers über den Rücktritt ersetzt den urkundlichen Nachweis nicht; das Datum des Rücktritts muss nicht eingetragen werden (Entscheidungen von 1997 bis 2019); Firmenbuchverfahren zu § 17, nicht modelliert.
* § 16a, OGH **RS0107656** (`ECLI:AT:OGH0002:1997:RS0107656`, 6Ob2372/96h; 6Ob2371/96m; 6Ob128/19w; 2019-10-24): »Bei der Anmeldung des Erlöschens der Vertretungsbefugnis des zurückgetretenen Geschäftsführers einer Gesellschaft mit beschränkter Haftung zum Firmenbuch gemäß § 17 Abs 1 GmbHG ist die schriftliche Rücktrittserklärung oder im Fall eines gegenüber allen Gesellschaftern mündlich erklärten Rücktritts eine über den Rücktritt verfaßte, vom zurückgetretenen Geschäftsführer gefertigte Beweisurkunde vorzulegen.« Einordnung: Bei der Anmeldung des Erlöschens nach Rücktritt ist die schriftliche Rücktrittserklärung oder eine Beweisurkunde vorzulegen (Entscheidungen von 1997 bis 2019); siehe § 17 und Spannungen; modelliert in `nachweisPflicht17`.
* § 16a, OGH **RS0059527** (`ECLI:AT:OGH0002:1989:RS0059527`, 9ObS23/89; 6Ob2372/96h; 6Ob2371/96m; 6Ob128/19w; 2019-10-24): »Die Rücklegung der Geschäftsführung ist eine einseitige empfangsbedürftige Willenserklärung, die gegenüber allen Gesellschaftern oder in einer ordnungsgemäß einberufenen Generalversammlung gegenüber den in ihr anwesenden Gesellschaftern abzugeben ist.« Einordnung: Die Rücklegung ist gegenüber allen Gesellschaftern oder in einer ordnungsgemäß einberufenen Generalversammlung gegenüber den anwesenden Gesellschaftern zu erklären (Entscheidungen von 1989 bis 2019); entspricht § 16a Abs 2 Satz 1 (`ruecktrittRichtigErklaert16a`), wo der Text die Ankündigung in der Tagesordnung verlangt; keine eigene Wirkung im Modell.
* § 16a, OGH **RS0059963** (`ECLI:AT:OGH0002:1982:RS0059963`, 6Ob656/82; 6Ob170/07d; 2007-09-13): »Das Gericht kann nach einem auf Abberufung lautenden Urteil der Gesellschaft keinen neuen Geschäftsführer - abgesehen von den Fällen des § 15 a GmbHG - aufzwingen. Es ist nach einem derartigen Urteil Sache der Gesellschafter der GmbH, einen neuen Geschäftsführer zu bestellen. Unterlassen sie eine Bestellung, so kann ein Beteiligter und unter Umständen auch ein Gesellschafter beim Registergericht den Antrag auf vorläufige Bestellung eines Geschäftsführers gemäß § 15 a GmbHG stellen.« Einordnung: Nach einem Abberufungsurteil kann das Gericht keinen neuen Geschäftsführer aufzwingen, außer nach § 15a; ein Beteiligter kann die Notbestellung beantragen (Entscheidungen von 1982 bis 2007); bestätigt den Antrag eines Beteiligten in `notgeschaeftsfuehrer15a`; nicht eigens modelliert.
* § 17, OGH **RS0059804** (`ECLI:AT:OGH0002:1983:RS0059804`, 5Ob304/83; 12Os97/83; 6Ob31/85; 1Ob8/93; 6Ob2372/96h; 6Ob128/19w; 2019-10-24): »Ein Geschäftsführer kann seine Funktion jederzeit zurücklegen; durch diese einseitig empfangsbedürftige Willenserklärung wird seine Organfunktion beendet. Die Erklärung erlangt erst mit Zugang an die (übrigen) Gesellschafter Wirksamkeit.« Einordnung: Siehe § 16a (Rücktritt wirksam mit Zugang); die Bescheinigung des Zugangs nach § 17 Abs 2 knüpft daran an (`anmeldungDurchAusgeschiedenen17`).
* § 17, OGH **RS0107905** (`ECLI:AT:OGH0002:1997:RS0107905`, 6Ob2371/96m; 6Ob128/19w; 2019-10-24): »Eine notariell beglaubigte Erklärung des Geschäftsführers, ein (weiterer) Geschäftsführer habe seinen Rücktritt erklärt, dieser sei den Gesellschaftern zugekommen, ersetzt den urkundlichen Nachweis der Rücktrittserklärung nicht. Nur wenn der mündlich erklärte Rücktritt nicht urkundlich nachgewiesen werden kann, ist dies vom anmeldenden Geschäftsführer zu behaupten und zu bescheinigen. Die Eintragung des Datums des Rücktrittes ist nicht erforderlich.« Einordnung: Siehe § 16a; Nachweis des Rücktritts im Firmenbuchverfahren, nicht modelliert.
* § 17, OGH **RS0107656** (`ECLI:AT:OGH0002:1997:RS0107656`, 6Ob2372/96h; 6Ob2371/96m; 6Ob128/19w; 2019-10-24): »Bei der Anmeldung des Erlöschens der Vertretungsbefugnis des zurückgetretenen Geschäftsführers einer Gesellschaft mit beschränkter Haftung zum Firmenbuch gemäß § 17 Abs 1 GmbHG ist die schriftliche Rücktrittserklärung oder im Fall eines gegenüber allen Gesellschaftern mündlich erklärten Rücktritts eine über den Rücktritt verfaßte, vom zurückgetretenen Geschäftsführer gefertigte Beweisurkunde vorzulegen.« Einordnung: Bei der Anmeldung des Erlöschens der Vertretungsbefugnis eines zurückgetretenen Geschäftsführers ist die Rücktrittserklärung oder eine Beweisurkunde vorzulegen (Entscheidungen von 1997 bis 2019); § 17 Abs 1 Satz 2 nennt den Nachweis nur für Bestellung und Änderung (siehe Spannungen); modelliert in `nachweisPflicht17` (Sicht nach der Rechtsprechung).
* § 17, OGH **RS0059923** (`ECLI:AT:OGH0002:1984:RS0059923`, 5Ob521/84; 6Ob36/85; 6Ob515/88; 6Ob26/14p; 2014-03-13): »Die Anmeldung des neu bestellten Geschäftsführer obliegt der Gesellschaft (vgl Mertens in Hachenburg, GmbHG 7.Auflage RN 8 zu § 39). Verweigert ein anderer Geschäftsführer seine hiefür notwendige Mitwirkung, so kann er dazu nur von der Gesellschaft im Klageweg verhalten werden. Für eine ordnungsmäßige Vertretung der Gesellschaft hiebei kann erforderlichenfalls durch die Bestellung eines Kollisionskurators, wenn es lediglich um die Durchsetzung der Anmeldung geht, oder durch die Bestellung eines Notgeschäftsführers nach § 15a GmbHG gesorgt werden; eine solche Bestellung kann auf Antrag eines Beteiligten, etwa eines Gesellschafters oder des neu bestellten Geschäftsführers, erfolgen.« Einordnung: Die Anmeldung des neu bestellten Geschäftsführers obliegt der Gesellschaft; ein anderer Geschäftsführer, der nicht mitwirkt, kann nur von der Gesellschaft geklagt werden; Kollisionskurator oder Notgeschäftsführer auf Antrag eines Beteiligten (Entscheidungen von 1984 bis 2014); wer anmeldet, ist nicht modelliert (`pflichtenBeiAnmeldung17` nennt nur die Pflichten).
* § 17, OGH **RS0109374** (`ECLI:AT:OGH0002:1998:RS0109374`, 6Ob34/98p; 8Ob233/99v; 6Ob26/14p; 2014-03-13): »Mit der Änderung des § 17 Abs 2 GmbHG durch das IRÄG 1997 BGBl I 1997/114 wurde zwar eine Einschreitungsbefugnis des abberufenen oder zurückgetretenen Geschäftsführers, also des nicht mehr aktiven Geschäftsführers, eingeführt. Diese Ausnahmebestimmung darf aber nicht extensiv ausgelegt werden und eignet sich auch nicht zu einer Lückenfüllung im Wege der Analogie dahin, daß nunmehr die Einschreitungsbefugnis eines noch nicht wirksam bestellten Geschäftsführers bejaht werden könnte.« Einordnung: Die Befugnis des abberufenen oder zurückgetretenen Geschäftsführers nach § 17 Abs 2 (IRÄG 1997) ist nicht extensiv auszulegen und nicht auf einen noch nicht wirksam bestellten Geschäftsführer zu erstrecken (Entscheidungen von 1998 bis 2014); modelliert in `anmeldungDurchAusgeschiedenen17` (‚nicht geregelt‘ für den noch nicht wirksam bestellten).
* § 17, OGH **RS0059816** (`ECLI:AT:OGH0002:1978:RS0059816`, 1Ob747/77; 2Ob549/90; 2Ob238/09b; 6Ob202/11s; 2011-09-14): »Zur Abgabe verbindlicher rechtsgeschäftlicher Erklärungen für die Gesellschaft mit beschränkter Haftung wird der Geschäftsführer mit seiner Bestellung durch Beschluss der Gesellschafter berechtigt, auch wenn die Vertretungsfunktion noch nicht im Handelsregister eingetragen ist. Wird in Gegenwart der Gesellschafter und des Geschäftsführers bei der Generalversammlung protokolliert, dass der Geschäftsführer sich unwiderruflich verpflichtet habe, für die Gesellschaft mit beschränkter Haftung einen Vertrag mit einem Gesellschafter zu unterfertigen, muss der Geschäftsführer widersprechen, wenn er meint, der Vertrag sei nicht zustandegekommen.« Einordnung: Der Geschäftsführer wird mit der Bestellung durch Beschluss zur Vertretung berechtigt, auch wenn die Vertretungsfunktion noch nicht eingetragen ist (Entscheidungen von 1978 bis 2011); die Eintragung nach § 17 Abs 1 ist nicht Voraussetzung der Bestellung; im Modell hängt `bestellungNachWortlaut15` nicht von der Eintragung ab.
* § 17, OGH **RS0114556** (`ECLI:AT:OGH0002:2000:RS0114556`, 1Ob137/00d; 6Ob224/07w; 6Ob43/09f; 2009-04-16): »Der Gesetzgeber erstrebt den Schutz des Rechtsverkehrs in dessen Vertrauen darauf, dass Rechtsgeschäfte, die mit der GmbH eingegangen werden, auch wirksam sind.« Einordnung: Zweck: Schutz des Rechtsverkehrs im Vertrauen darauf, dass Rechtsgeschäfte mit der GmbH wirksam sind (Entscheidungen von 2000 bis 2009); Zweckaussage zu § 17 Abs 3, keine Rechenregel.
* § 17, OGH **RS0119062** (`ECLI:AT:OGH0002:2004:RS0119062`, 6Ob64/04m; 6Ob170/07d; 2007-09-13): »Ist es nach dem Tod eines Geschäftsführers dem verbliebenen zweiten, auf Grund des Gesellschaftsvertrags nur kollektiv vertretungsbefugten Geschäftsführer rechtlich unmöglich, die Löschung des Verstorbenen zum Firmenbuch anzumelden, so ist deshalb über ihn keine Zwangsstrafe zu verhängen, auch wenn er die vorgelagerte, jedoch von Amts wegen durch Beugestrafen nicht erzwingbare Verpflichtung verletzt, für die Installierung handlungsfähiger Gesellschaftsorgane zu sorgen.« Einordnung: Keine Zwangsstrafe gegen den verbliebenen, nur kollektiv vertretungsbefugten Geschäftsführer, dem die Anmeldung der Löschung rechtlich unmöglich ist (Entscheidungen von 2004 bis 2007); Zwangsstrafen, nicht modelliert.
* § 17, OGH **RS0059914** (`ECLI:AT:OGH0002:1972:RS0059914`, 4Ob534/72; 4Ob48/76; 2Ob515/86; 7Ob1665/94; 1Ob538/95; 1Ob188/98y; 3Ob75/06k; 2Ob170/06y; 2007-03-23): »Zwei oder mehrere kollektiv zeichnungsberechtigte Geschäftsführer einer GmbH müssen keineswegs immer gleichzeitig handeln; es genügt vielmehr Übereinstimmung ihres Handelns in zeitlicher Stufenfolge, aber auch nachträgliche - es sei ausdrücklich, sei es stillschweigende - Genehmigung.« Einordnung: Kollektiv zeichnungsberechtigte Geschäftsführer müssen nicht gleichzeitig handeln; Übereinstimmung in zeitlicher Stufenfolge oder nachträgliche Genehmigung genügt (Entscheidungen von 1972 bis 2007); betrifft die Gesamtvertretung (§ 18, Paket 2), nicht modelliert.
* § 17, OGH **RS0059467** (`ECLI:AT:OGH0002:1975:RS0059467`, 3Ob182/75; 6Ob575/77; 5Ob309/79; 2Ob596/79; 3Ob553/81; 6Ob36/85; 1Ob695/89; 3Ob519/89; 7Ob655/90; 9ObA238/91; 8Ob13/92; 6Ob2378/96s; 6Ob342/97f; 6Ob290/98k; 7Ob355/98a; 8Ob233/99v; 8Ob84/03s; 6Ob14/07p; 2007-02-15): »Die Abberufung von Organmitgliedern ist sofort wirksam.« Einordnung: Die Abberufung von Organmitgliedern ist sofort wirksam (Entscheidungen von 1975 bis 2007); bestätigt § 16 Abs 1 (‚jederzeit‘); im Modell steht die Wirkung nur bei der Beschränkung nach § 16 Abs 3 (`widerrufWirksam16`).

## Spannungen

### Bestellung braucht die Zustimmung des Bestellten
**Art:** Ergänzung

**Wortlaut:** § 15 Abs 1 Satz 3 GmbHG: „Die Bestellung erfolgt durch Beschluß der Gesellschafter.“ (`NOR40258362`)

**Rechtsprechung:** OGH RS0059717, Entscheidungen von 1993 bis 2026: »Der Geschäftsführer muß der Übernahme des Amtes zustimmen, das Amt somit zumindest schlüssig annehmen.«

**Modell:** `bestellungNachWortlaut15` folgt dem Wortlaut (Beschluss genügt), `bestellungWirksamNachRechtsprechung15` verlangt zusätzlich die Zustimmung; `zustimmung15_wortlaut_und_rechtsprechung` zeigt, dass beide bei Beschluss ohne Zustimmung verschieden ausgehen.

### Lahmgelegte Vertretung steht dem Fehlen der Geschäftsführer gleich
**Art:** Ergänzung

**Wortlaut:** § 15a Abs 1 GmbHG: „Soweit die zur Vertretung der Gesellschaft erforderlichen Geschäftsführer fehlen, hat sie in dringenden Fällen das Gericht auf Antrag eines Beteiligten für die Zeit bis zur Behebung des Mangels zu bestellen.“ (`NOR40061658`)

**Rechtsprechung:** OGH RS0060010, Entscheidungen von 1985 bis 2025: »Dem Fehlen der Geschäftsführer ist der Fall gleichzuhalten, dass das zur Vertretung der Gesellschaft berufene Organ zwar ausreichend besetzt ist, die Vertretung jedoch infolge Weigerung einzelner oder aller Geschäftsführer, ihr Amt zu erfüllen, lahmgelegt ist.«

**Modell:** `notgeschaeftsfuehrerWortlaut15a` folgt dem Wortlaut, `notgeschaeftsfuehrer15a` der Rechtsprechung; bei ausreichender Besetzung und lahmgelegter Vertretung bestellt nur die zweite (`notgeschaeftsfuehrer15a_rechtsprechung`).

### Kein dringender Fall, wenn die Organe selbst abhelfen können
**Art:** Einschränkung

**Wortlaut:** § 15a Abs 1 GmbHG: „Soweit die zur Vertretung der Gesellschaft erforderlichen Geschäftsführer fehlen, hat sie in dringenden Fällen das Gericht auf Antrag eines Beteiligten für die Zeit bis zur Behebung des Mangels zu bestellen.“ (`NOR40061658`)

**Rechtsprechung:** OGH RS0059953, Entscheidungen von 1993 bis 2021: »Ein dringender Fall ist nicht anzunehmen, wenn die Gesellschaftsorgane in der Lage sind, den Mangel in angemessener Frist zu beseitigen.«

**Modell:** `notgeschaeftsfuehrer15a` gibt `ausgeschlossen`, wenn feststeht, dass die Organe selbst abhelfen können; der Wortlaut (`notgeschaeftsfuehrerWortlaut15a`) entscheidet nur nach der Dringlichkeit. Steht fest, dass sie nicht abhelfen können, und liegt keine Lahmlegung vor, rechnen beide gleich (`notgeschaeftsfuehrer15a_wie_wortlaut`).

### Nachweis auch beim Erlöschen der Vertretungsbefugnis durch Rücktritt
**Art:** Ergänzung

**Wortlaut:** § 17 Abs 1 Satz 2 GmbHG: „Der Anmeldung ist der Nachweis der Bestellung oder der Änderung in beglaubigter Form beizufügen.“ (`NOR12039463`)

**Rechtsprechung:** OGH RS0107656, Entscheidungen von 1997 bis 2019: »Bei der Anmeldung des Erlöschens der Vertretungsbefugnis des zurückgetretenen Geschäftsführers einer Gesellschaft mit beschränkter Haftung zum Firmenbuch gemäß § 17 Abs 1 GmbHG ist die schriftliche Rücktrittserklärung oder im Fall eines gegenüber allen Gesellschaftern mündlich erklärten Rücktritts eine über den Rücktritt verfaßte, vom zurückgetretenen Geschäftsführer gefertigte Beweisurkunde vorzulegen.«

**Modell:** `nachweisPflicht17` mit der Sicht nach dem Wortlaut (beim Erlöschen ‚nicht geregelt‘) und nach der Rechtsprechung (Vorlage beim Rücktritt); `nachweis17_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Ende der Disqualifikation (§ 15 Abs 1a Satz 2):** ‚endet drei Jahre nach Rechtskraft‘ sagt nicht, ob die Rechtsfolge mit dem Beginn oder dem Ablauf des Tages endet, der drei Jahre nach der Rechtskraft liegt; `disqualifikationDauert15` gibt an diesem Tag `offen` (`drei_jahre_grenze15`). Die Zählung über `Datum.plusJahre` (29. Februar wird zum 28. Februar) ist eine Annahme (`disqualifikation15_schaltjahr`).
* **‚Freiheitsstrafe‘ (§ 15 Abs 1a Satz 1):** Der Text unterscheidet nicht zwischen unbedingter, bedingt nachgesehener und teilbedingter Freiheitsstrafe; das Modell rechnet mit der verhängten Dauer.
* **Rahmen der vierzehn Tage (§ 16a Abs 1 und 3):** Ob das Ende auf einem Samstag, Sonntag oder Feiertag verschoben wird, sagt der Text nicht; `ruecktrittsfristEnde16a` rechnet beide Rahmen und gibt dazwischen `offen` (`ruecktrittsfrist16a_feiertag`).
* **Wichtiger Grund ohne sofortige Erklärung (§ 16a Abs 1):** Der Text sagt, dass der Rücktritt mit wichtigem Grund sofort erklärt werden ‚kann‘; wann ein Rücktritt mit wichtigem Grund, aber ohne Erklärung der sofortigen Wirkung wirkt, sagt er nicht (`ruecktrittWirksam16a`: vor Ablauf der vierzehn Tage `offen`).
* **Folge eines Fehlers beim Adressaten (§ 16a Abs 2 Satz 1):** Der Text nennt keine Folge, wenn der Rücktritt der Generalversammlung ohne Ankündigung oder nicht allen Gesellschaftern erklärt wird (‚nicht geregelt‘ in `ruecktrittRichtigErklaert16a`); RS0059527 nennt dieselben Adressaten, ohne eine Folge zu sagen.
* **Bestellung im Gesellschaftsvertrag für Nicht-Gesellschafter (§ 15 Abs 1 Satz 4):** Der Satz erlaubt die Bestellung im Vertrag für Gesellschafter (‚auch‘); für andere Personen schweigt er (‚nicht geregelt‘ in `bestellungswegZulaessig15`).

## Befunde

Das Modul `Geschaeftsfuehrer15` bildet §§ 15 bis 17 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Disqualifikation (`sechs_monate_grenze15`, `drei_jahre_grenze15`, `jedes_katalogdelikt_disqualifiziert15`, `disqualifikation_schliesst_aus15`):** Sechs Monate Freiheitsstrafe disqualifizieren nicht, sechs Monate und ein Tag schon; jedes der 18 Katalogdelikte disqualifiziert für drei Jahre ab Rechtskraft; eine feststehende Disqualifikation schließt die Bestellung für alle übrigen Eingaben aus. Der Tag, an dem die drei Jahre enden, ist offen (Lesart).
* **Eignung (`eignung15_beispiele`, `bestellung15_beispiele`):** Satz 2 und Abs 1a nennen nur Hindernisse; eine handlungsfähige, nicht disqualifizierte physische Person ist danach allein nicht schon ‚bestellbar‘ (‚nicht geregelt‘).
* **Wege der Bestellung (`bestellungsweg15_beispiele`, `zustimmung15_wortlaut_und_rechtsprechung`):** Beschluss, Gesellschaftsvertrag (nur für Gesellschafter und nur für die Dauer des Gesellschaftsverhältnisses), Vorbehalt für Bund, Land oder andere öffentlichrechtliche Körperschaft; Zustimmung nach der Rechtsprechung.
* **Notgeschäftsführer (`notgeschaeftsfuehrer15a_rechtsprechung`, `notgeschaeftsfuehrer15a_wie_wortlaut`, `notbestellung15a_beispiele`):** Wortlaut und Rechtsprechung gehen bei lahmgelegter Vertretung und bei möglicher Selbsthilfe der Organe auseinander, sonst nicht.
* **Widerruf und Abberufung (`widerruf16_beispiele`, `widerruf16_grund_unerheblich`, `abberufung16_beispiele`, `abs4_koerperschaft16`):** Ohne Beschränkung im Gesellschaftsvertrag ist der wichtige Grund für den Widerruf unerheblich; bei einem Gesellschafter-Geschäftsführer braucht die gerichtliche Abberufung die Klage aller übrigen Gesellschafter (§ 117 Abs 1 und § 127 UGB sinngemäß); für von Körperschaften bestellte Geschäftsführer gilt § 16 nicht.
* **Rücktritt (`ruecktrittsfrist16a_werktag`, `ruecktrittsfrist16a_feiertag`, `ruecktritt16a_nach_frist_wirksam`, `disqualifikation16a_beispiele`):** Ohne wichtigen Grund wirkt der Rücktritt nach vierzehn Tagen ab Zugang; fällt das Ende auf den Christtag, ist die Wirkung bis zum nächsten Werktag offen. Nach dem spätesten Ende ist er immer wirksam. Der Rücktritt eines Disqualifizierten wirkt nie sofort.
* **Firmenbuch (`anmeldung17_beispiele`, `nachweis17_wortlaut_und_rechtsprechung`):** Pflichten der Anmeldung, Anmeldung durch den Ausgeschiedenen, Schutz Dritter bei Eintragung (Kenntnis des Mangels als notwendige Bedingung des Entgegenhaltens).
* **Abgleich mit `GmbHG.Organe` (`organe_abgleich15`):** Das ältere Modul `Organe` bildet § 15 Abs 1 und 1a vereinfacht ab (`Organe.disqualifiziert`, `Organe.kannGeschaeftsfuehrerSein`). Vor dem Jahrestag der Rechtskraft und nach ihm stimmen beide überein. Sie weichen an drei Stellen ab: Am Jahrestag selbst endet die Disqualifikation in `Organe` (nach 36 ganzen Monaten), hier ist das Ende `offen` (Zählung des Endtags). Abs 1b (Verurteilung durch ein ausländisches Gericht wegen einer vergleichbaren Handlung) kennt `Organe` nur über den Parameter `katalogtat`, hier ist die Vergleichbarkeit eine eigene Wertung. Und `Organe.kannGeschaeftsfuehrerSein` gibt `true`, wo Satz 2 und Abs 1a nur Hindernisse nennen; hier ist das Ergebnis dann ‚nicht geregelt‘. `Organe` ist nicht geändert; sein Kopf verweist auf dieses Modul.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung (`notwendigeBedingung`).
* Die Freiheitsstrafe steht in Monaten und Tagen; ‚mehr als sechsmonatig‘ heißt mehr als sechs Monate. Tage werden nicht in Monate umgerechnet: Mehr als 30 Tage neben sechs Monaten sind ebenso mehr als sechs Monate wie ein Tag, das Ergebnis ist dasselbe (`sechs_monate_grenze15`); eine Umrechnung wäre nur unterhalb von sechs Monaten erheblich und ist nicht modelliert (die Eingabe ist dann in ganzen Monaten und Resttagen unter einem Monat zu geben).
* Die Disqualifikation endet am Tag drei Jahre nach der Rechtskraft (`Datum.plusJahre`); an diesem Tag ist offen, ob sie noch andauert. Keine Verschiebung auf einen Werktag (bloßer Zeitablauf).
* Die vierzehn Tage des § 16a beginnen mit dem Zugang der Rücktrittserklärung (Annahme nach RS0059804); das Ende rechnet beide Rahmen (`Regel.keine`, `Regel.art5`) und gibt dazwischen `offen`.
* Ob ein Merkmal vorliegt (Handlungsfähigkeit, vergleichbare Handlung, Dringlichkeit, Lahmlegung, Selbsthilfe der Organe, wichtiger Grund, Glaubhaftmachung, Kenntnis des Dritten), ist je Merkmal eine Wertung ohne Voreinstellung.
* Der Sinn von ‚sinngemäß‘ in § 16 Abs 2 Satz 2 ist im Modell die Klage aller übrigen Gesellschafter (§ 117 Abs 1 UGB, `NOR40165281`; § 127 UGB, `NOR40165285`); die Gründe (‚insbesondere grobe Pflichtverletzung oder Unfähigkeit‘) stecken in der Wertung zum wichtigen Grund.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterVerurteilung15` und `tag15`, Verzeichnis `~/scratch/mut/gmbhg/gf15`): 161 Mutanten, 151 gültig, 147 getötet, 4 überlebt, 10 ungültig (Fehler in einer Definition).

* **Überlebende (4), alle gleichwertig:** In `disqualifiziert15`, `irgendeineDisqualifiziert15` und `notgeschaeftsfuehrer15a` sind die Argumente von `Wertung.und` bzw. `Wertung.oder` vertauscht; beide sind kommutativ (`Grundlagen.Wertung`). In `ruecktrittWirksamBeiDisqualifikation16a` steht `tag ≤ zugang` statt `tag < zugang`: Am Tag des Zugangs gibt auch der Zweig nach der Frist `nein`, weil das früheste Ende mindestens vierzehn Tage später liegt (`disqualifikation16a_beispiele` prüft den Tag des Zugangs).
* **Satz ohne brechenden Mutanten (1 von 26):** `disqualifikation_schliesst_aus15` hat eine Annahme über das Ergebnis der Disqualifikation; kein Mutant von `disqualifiziert15` verletzt sie, und `kombiniere` wird nicht mutiert. Er ist ein Allsatz über `bestellungMoeglich15`, dessen Mutanten `bestellung15_beispiele` bricht.
* **Definition ohne gültigen Werkzeug-Mutanten:** `ruecktrittspflicht16a`; zwei Handmutanten (`folgeWenn` durch `ausschlussWenn` und durch `notwendigeBedingung` ersetzt), beide von `disqualifikation16a_beispiele` getötet.
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind die Pflichten und die Haftung des Geschäftsführers (RS0059774, RS0059544; Paket 2), das Anstellungsverhältnis (RS0027940), der faktische Geschäftsführer (RS0126308), Insolvenz und Konkurs (RS0059903, RS0113250, RS0030355, RS0059495), Entlohnung, Umfang und Enthebung des Notgeschäftsführers (RS0108683, RS0113946, RS0059971), das Firmenbuchverfahren mit Rekurs, Beweisurkunden und Zwangsstrafen (RS0006938, RS0107905, RS0119062), die Gesamtvertretung (RS0059914), das Gewerberecht (RS0016760) und die Liquidation (RS0132583). Entschädigungsansprüche aus bestehenden Verträgen (§ 16 Abs 1, § 16a Abs 1: ‚unbeschadet‘) berührt weder Widerruf noch Rücktritt; ihr Inhalt steht in den Verträgen und ist nicht Gegenstand des Modells.

Alle Stellen der §§ 15 bis 17 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 15a, 16, 16a, 17 GmbHG, OGH RS0059717, RS0060010, RS0059953, RS0107656, RS0109374, RS0059804, RS0059467 | `sechs_monate_grenze15`, `drei_jahre_grenze15`, `disqualifikation_schliesst_aus15`, `zustimmung15_wortlaut_und_rechtsprechung`, `notgeschaeftsfuehrer15a_rechtsprechung`, `widerruf16_grund_unerheblich`, `abs4_koerperschaft16`, `organe_abgleich15`, `ruecktrittsfrist16a_feiertag`, `ruecktritt16a_nach_frist_wirksam`, `nachweis17_wortlaut_und_rechtsprechung`

namespace AustrianLawLean.GmbHG.Geschaeftsfuehrer15

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)

/-! ## Zahl und Eignung der Geschäftsführer (§ 15 Abs 1 Satz 1 und 2) -/

/-- **§ 15 Abs 1 Satz 1:** Die Gesellschaft muß einen oder mehrere Geschäftsführer haben: Ob die Zahl der Geschäftsführer der Anforderung genügt (mindestens einer). Der Text nennt an dieser Stelle keine Folge des Mangels (die Notbestellung steht in § 15a, `notgeschaeftsfuehrer15a`).
    * @key p15/abs1/satz1 -/
def zahlGenuegt15 (anzahlGeschaeftsfuehrer : Nat) : Bool :=
  decide (1 ≤ anzahlGeschaeftsfuehrer)

/-- **§ 15 Abs 1 Satz 2:** Zu Geschäftsführern können nur physische, handlungsfähige Personen bestellt werden: zwei notwendige Bedingungen. Eine juristische Person (keine physische Person) ist `ausgeschlossen`; bei einer physischen Person entscheidet die Handlungsfähigkeit als notwendige Bedingung (fehlt sie: `ausgeschlossen`; liegt sie vor: ‚nicht geregelt‘, denn erfüllt heißt noch nicht bestellbar; offen: `offen`).
    * @key p15/abs1/satz2 -/
def eignung15 (physischePerson : Bool) (handlungsfaehig : Wertung) : Ausgang :=
  if physischePerson then notwendigeBedingung handlungsfaehig else .ausgeschlossen

/-! ## Disqualifikation (§ 15 Abs 1a und 1b) -/

/-- Die strafbaren Handlungen des Katalogs in § 15 Abs 1a Satz 1, in der Reihenfolge des Textes. -/
inductive Katalogdelikt15 where
  | betrug146 | untreue153 | geschenkannahme153a | foerderungsmissbrauch153b | vorenthalten153c
  | betruegerischesAnmelden153d | organisierteSchwarzarbeit153e | betruegerischeKrida156
  | schaedigungFremderGlaeubiger157 | beguenstigungEinesGlaeubigers158 | grobFahrlaessigeBeeintraechtigung159
  | unvertretbareDarstellung163a | geldwaescherei165 | wettbewerbsbeschraenkendeAbsprachen168b
  | ausgabenseitigerBetrug168f | missbraeuchlicheVerwendung168g | abgabenbetrug39FinStrG
  | grenzueberschreitenderUmsatzsteuerbetrug40FinStrG
  deriving DecidableEq, Repr

/-- Alle Katalogdelikte des § 15 Abs 1a Satz 1 (18 strafbare Handlungen). -/
def katalog15 : List Katalogdelikt15 :=
  [.betrug146, .untreue153, .geschenkannahme153a, .foerderungsmissbrauch153b, .vorenthalten153c,
   .betruegerischesAnmelden153d, .organisierteSchwarzarbeit153e, .betruegerischeKrida156,
   .schaedigungFremderGlaeubiger157, .beguenstigungEinesGlaeubigers158, .grobFahrlaessigeBeeintraechtigung159,
   .unvertretbareDarstellung163a, .geldwaescherei165, .wettbewerbsbeschraenkendeAbsprachen168b,
   .ausgabenseitigerBetrug168f, .missbraeuchlicheVerwendung168g, .abgabenbetrug39FinStrG,
   .grenzueberschreitenderUmsatzsteuerbetrug40FinStrG]

/-- Eine strafbare Handlung, derentwegen die Verurteilung erfolgt ist: eine des Katalogs oder eine andere. -/
inductive Delikt15 where
  | katalog (d : Katalogdelikt15)
  | anderes
  deriving DecidableEq, Repr

/-- Ob die Handlung eine des Katalogs ist. -/
def Delikt15.imKatalog : Delikt15 → Bool
  | .katalog _ => true
  | .anderes => false

/-- Welches Gericht verurteilt hat (§ 15 Abs 1a: inländisches, Abs 1b: ausländisches). -/
inductive Gericht15 where
  | inlaendisch
  | auslaendisch
  deriving DecidableEq, Repr

/-- Eine Verurteilung zu einer Freiheitsstrafe. Die Dauer steht in Monaten und Tagen (die kleinste Einheit, die ‚mehr als sechsmonatig‘ unterscheidet); keine Voreinstellungen.
    * `delikte`: die Handlungen, derentwegen verurteilt wurde (Abs 1a: ‚ausschließlich oder auch wegen zumindest einer‘ des Katalogs);
    * `vergleichbar`: bei einem ausländischen Gericht, ob die Verurteilung wegen einer mit dem Katalog vergleichbaren strafbaren Handlung erfolgte (Abs 1b; Wertung, ohne Wirkung bei einem inländischen Gericht). -/
structure Verurteilung15 where
  gericht : Gericht15
  rechtskraft : Datum
  strafeMonate : Nat
  strafeTage : Nat
  delikte : List Delikt15
  vergleichbar : Wertung
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1a Satz 1:** ‚mehr als sechsmonatige Freiheitsstrafe‘: mehr als sechs Monate, also sieben Monate oder sechs Monate und mindestens ein Tag.
    * @key p15/abs1a/satz1 -/
def mehrAlsSechsMonate15 (monate tage : Nat) : Bool :=
  decide (6 < monate) || (decide (monate = 6) && decide (0 < tage))

/-- **§ 15 Abs 1a Satz 2:** Die Rechtsfolge der Disqualifikation endet drei Jahre nach Rechtskraft der Verurteilung. Der Tag, an dem sie endet: drei Jahre nach dem Tag der Rechtskraft (`Datum.plusJahre`, Klemmregel: 29. Februar wird im Nichtschaltjahr zum 28. Februar; Annahme). Die Frist endet durch bloßen Zeitablauf (keine Handlung), deshalb keine Verschiebung auf einen Werktag (Annahme, `Fristfunktion.zeitablauf`).
    * @key p15/abs1a/satz2 -/
def endeDerDisqualifikation15 (rechtskraft : Datum) : Datum :=
  Datum.plusJahre rechtskraft 3

/-- **§ 15 Abs 1a Satz 2 (am Stichtag):** Dauert die Rechtsfolge am Stichtag noch an? Vor dem Tag, der drei Jahre nach der Rechtskraft liegt: `ja`; danach: `nein`; an diesem Tag selbst `offen`, weil der Text nicht sagt, ob die Rechtsfolge mit dem Beginn oder dem Ablauf dieses Tages endet (Lesart offen, siehe Spannungen, Wortlautfragen).
    * @key p15/abs1a/satz2 -/
def disqualifikationDauert15 (rechtskraft stichtag : Datum) : Wertung :=
  let ende := (endeDerDisqualifikation15 rechtskraft).toTag
  if stichtag.toTag < ende then .ja
  else if stichtag.toTag = ende then .offen
  else .nein

/-- **§ 15 Abs 1a und 1b:** Ist die Person am Stichtag durch diese Verurteilung disqualifiziert? Tatbestand: rechtskräftig (der Stichtag liegt nicht vor der Rechtskraft), Freiheitsstrafe von mehr als sechs Monaten, beim inländischen Gericht mindestens ein Katalogdelikt unter den Handlungen (Abs 1a), beim ausländischen Gericht eine vergleichbare strafbare Handlung (Abs 1b, Wertung); dazu dauert die Rechtsfolge noch an (Abs 1a Satz 2). Fehlt ein feststehendes Merkmal, ist das Ergebnis `nein` (der Tatbestand ist nicht erfüllt); das ist kein Umkehrschluss auf die Eignung (dazu `bestellungMoeglich15`).
    * @key p15/abs1a/satz1
    * @key p15/abs1b -/
def disqualifiziert15 (v : Verurteilung15) (stichtag : Datum) : Wertung :=
  if stichtag.toTag < v.rechtskraft.toTag then .nein
  else if !mehrAlsSechsMonate15 v.strafeMonate v.strafeTage then .nein
  else
    let delikt : Wertung :=
      match v.gericht with
      | .inlaendisch => Wertung.ofBool (v.delikte.any Delikt15.imKatalog)
      | .auslaendisch => v.vergleichbar
    Wertung.und delikt (disqualifikationDauert15 v.rechtskraft stichtag)

/-- Ob eine der Verurteilungen disqualifiziert (Kleene-‚oder‘ über die Liste). -/
def irgendeineDisqualifiziert15 (vs : List Verurteilung15) (stichtag : Datum) : Wertung :=
  vs.foldr (fun v w => Wertung.oder (disqualifiziert15 v stichtag) w) .nein

/-- **§ 15 Abs 1 Satz 2, Abs 1a und 1b zusammen:** Kann die Person am Stichtag zum Geschäftsführer bestellt werden? `ausgeschlossen`, wenn sie keine physische Person ist, feststehend nicht handlungsfähig ist oder feststehend disqualifiziert ist (‚darf nicht sein‘); `offen`, wo ein Merkmal offen ist und keines feststehend ausschließt; sonst ‚nicht geregelt‘ (beide Stellen nennen nur Hindernisse, keine hinreichende Bedingung).
    * @key p15/abs1/satz2
    * @key p15/abs1a/satz1
    * @key p15/abs1b -/
def bestellungMoeglich15 (physischePerson : Bool) (handlungsfaehig : Wertung) (vs : List Verurteilung15) (stichtag : Datum) : Ausgang :=
  kombiniere (eignung15 physischePerson handlungsfaehig) (ausschlussWenn (irgendeineDisqualifiziert15 vs stichtag))

/-! ## Wege der Bestellung (§ 15 Abs 1 Satz 3 und 4, Abs 2 und 3) -/

/-- Wodurch ein Geschäftsführer bestellt wird. -/
inductive Bestellungsweg15 where
  /-- Beschluss der Gesellschafter (Abs 1 Satz 3). -/
  | beschlussDerGesellschafter
  /-- Bestellung im Gesellschaftsvertrag (Abs 1 Satz 4). -/
  | imGesellschaftsvertrag
  /-- Bestellung durch eine öffentlichrechtliche Körperschaft nach Vorbehalt im Gesellschaftsvertrag (Abs 3). -/
  | durchKoerperschaft
  deriving DecidableEq, Repr

/-- Wer sich eine Bestellung im Gesellschaftsvertrag vorbehalten lassen kann (Abs 3) oder wer sonst bestellen will. -/
inductive Bestellender15 where
  | bund
  | land
  | andereOeffentlichrechtlicheKoerperschaft
  | anderer
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1 Satz 3 und 4, Abs 3:** Ist der Weg der Bestellung zulässig? Beschluss der Gesellschafter: `besteht` (Satz 3). Bestellung im Gesellschaftsvertrag: `besteht`, wenn die Bestellten Gesellschafter sind (Satz 4: ‚Werden Gesellschafter … bestellt, so kann dies auch im Gesellschaftsvertrage geschehen‘); für Nicht-Gesellschafter schweigt der Satz (‚nicht geregelt‘). Bestellung durch eine Körperschaft: `besteht`, wenn sie Bund, Land oder eine andere öffentlichrechtliche Körperschaft ist und sich die Bestellung im Gesellschaftsvertrag vorbehalten hat (Abs 3: ‚kann … vorbehalten werden‘); sonst ‚nicht geregelt‘.
    * @key p15/abs1/satz3
    * @key p15/abs1/satz4
    * @key p15/abs3 -/
def bestellungswegZulaessig15 (weg : Bestellungsweg15) (bestellterIstGesellschafter : Bool) (wer : Bestellender15) (vorbehaltImVertrag : Bool) : Ausgang :=
  match weg with
  | .beschlussDerGesellschafter => .besteht
  | .imGesellschaftsvertrag => if bestellterIstGesellschafter then .besteht else .nichtGeregelt
  | .durchKoerperschaft =>
    match wer with
    | .anderer => .nichtGeregelt
    | _ => if vorbehaltImVertrag then .besteht else .nichtGeregelt

/-- **§ 15 Abs 1 Satz 4:** Die Bestellung eines Gesellschafters im Gesellschaftsvertrag gilt ‚nur für die Dauer ihres Gesellschaftsverhältnisses‘: Endet das Gesellschaftsverhältnis, ist die Fortdauer der Bestellung aus dem Vertrag `ausgeschlossen`; solange es besteht, regelt der Satz nichts weiter (‚nicht geregelt‘: Widerruf und Rücktritt nach §§ 16 und 16a bleiben möglich). Bei einer Bestellung durch Beschluss regelt Satz 4 nichts.
    * @key p15/abs1/satz4 -/
def bestellungImVertragDauert15 (weg : Bestellungsweg15) (gesellschaftsverhaeltnisBesteht : Bool) : Ausgang :=
  match weg with
  | .imGesellschaftsvertrag => if gesellschaftsverhaeltnisBesteht then .nichtGeregelt else .ausgeschlossen
  | _ => .nichtGeregelt

/-- **§ 15 Abs 2:** Sind im Gesellschaftsvertrag sämtliche Gesellschafter zu Geschäftsführern bestellt, gelten nur die der Gesellschaft bei Festsetzung dieser Bestimmung angehörenden Personen als bestellt: Für eine Person, die damals angehörte, `besteht` die Bestellung; für eine später eingetretene ist sie `ausgeschlossen`. Ist nicht ‚sämtliche Gesellschafter‘ bestellt, regelt Abs 2 nichts (‚nicht geregelt‘).
    * @key p15/abs2 -/
def giltAlsBestellt15 (saemtlicheGesellschafterImVertragBestellt gehoerteBeiFestsetzungAn : Bool) : Ausgang :=
  if !saemtlicheGesellschafterImVertragBestellt then .nichtGeregelt
  else if gehoerteBeiFestsetzungAn then .besteht else .ausgeschlossen

/-- **Bestellung nach dem Wortlaut (§ 15 Abs 1 Satz 3):** ‚Die Bestellung erfolgt durch Beschluß der Gesellschafter‘. Mit dem Beschluss `besteht` die Bestellung; ohne Beschluss regelt der Satz nichts (‚nicht geregelt‘: andere Wege nach Satz 4 und Abs 3). Eine Zustimmung des Bestellten verlangt der Satz nicht (siehe `bestellungWirksamNachRechtsprechung15`).
    * @key p15/abs1/satz3 -/
def bestellungNachWortlaut15 (beschlussGefasst : Bool) : Ausgang :=
  if beschlussGefasst then .besteht else .nichtGeregelt

/-- **Bestellung nach OGH RS0059717:** »Der Geschäftsführer muß der Übernahme des Amtes zustimmen, das Amt somit zumindest schlüssig annehmen.« Die Zustimmung (auch schlüssig) ist notwendig: Mit Beschluss und Zustimmung `besteht` die Bestellung, mit Beschluss und feststehend ohne Zustimmung `ausgeschlossen`, bei offener Zustimmung `offen`; ohne Beschluss ‚nicht geregelt‘.
    * @key p15/abs1/satz3 -/
def bestellungWirksamNachRechtsprechung15 (beschlussGefasst : Bool) (zustimmung : Wertung) : Ausgang :=
  if !beschlussGefasst then .nichtGeregelt
  else match zustimmung with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-! ## Notgeschäftsführer (§ 15a) -/

/-- **§ 15a Abs 1 und 2 nach dem Wortlaut:** Fehlen die zur Vertretung erforderlichen Geschäftsführer (Abs 1) oder hat kein Geschäftsführer seinen gewöhnlichen Aufenthalt im Inland (Abs 2: ‚Dies gilt auch‘), so hat das Gericht in dringenden Fällen auf Antrag eines Beteiligten einen Geschäftsführer zu bestellen: `besteht` die Pflicht des Gerichts, wenn ein Mangel, der Antrag eines Beteiligten und ein dringender Fall vorliegen; ohne Mangel oder ohne Antrag ‚nicht geregelt‘; die Dringlichkeit ist Wertung (`offen` bei offener, ‚nicht geregelt‘ bei feststehend nicht dringendem Fall).
    * @key p15a/abs1
    * @key p15a/abs2 -/
def notgeschaeftsfuehrerWortlaut15a (erforderlicheFehlen keinerMitAufenthaltImInland antragEinesBeteiligten : Bool) (dringend : Wertung) : Ausgang :=
  if (erforderlicheFehlen || keinerMitAufenthaltImInland) && antragEinesBeteiligten then folgeWenn dringend
  else .nichtGeregelt

/-- **§ 15a Abs 1 und 2 mit der Rechtsprechung:** wie `notgeschaeftsfuehrerWortlaut15a`, aber
    * dem Fehlen ist die Lahmlegung der Vertretung durch Weigerung von Geschäftsführern gleichzuhalten (OGH RS0060010: »Dem Fehlen der Geschäftsführer ist der Fall gleichzuhalten, dass das zur Vertretung der Gesellschaft berufene Organ zwar ausreichend besetzt ist, die Vertretung jedoch infolge Weigerung einzelner oder aller Geschäftsführer, ihr Amt zu erfüllen, lahmgelegt ist.«; Wertung, weil ‚lahmgelegt‘ zu würdigen ist),
    * ein dringender Fall ist nicht anzunehmen, wenn die Gesellschaftsorgane den Mangel in angemessener Frist beseitigen können (OGH RS0059953: »Ein dringender Fall ist nicht anzunehmen, wenn die Gesellschaftsorgane in der Lage sind, den Mangel in angemessener Frist zu beseitigen.«; Wertung). Steht das fest, ist die Bestellung `ausgeschlossen`.
    * @key p15a/abs1
    * @key p15a/abs2 -/
def notgeschaeftsfuehrer15a (erforderlicheFehlen keinerMitAufenthaltImInland antragEinesBeteiligten : Bool)
    (vertretungLahmgelegt dringend organeKoennenSelbstAbhelfen : Wertung) : Ausgang :=
  if !antragEinesBeteiligten then .nichtGeregelt
  else
    let mangel := Wertung.oder (Wertung.ofBool (erforderlicheFehlen || keinerMitAufenthaltImInland)) vertretungLahmgelegt
    if mangel = .nein then .nichtGeregelt
    else if organeKoennenSelbstAbhelfen = .ja then .ausgeschlossen
    else folgeWenn (Wertung.und mangel (Wertung.und dringend (Wertung.nicht organeKoennenSelbstAbhelfen)))

/-- **§ 15a Abs 1 (Dauer):** Die Bestellung gilt ‚für die Zeit bis zur Behebung des Mangels‘: Ist der Mangel behoben, ist die Fortdauer der gerichtlichen Bestellung nach Abs 1 `ausgeschlossen`; sonst ‚nicht geregelt‘ (OGH RS0059971: Die Funktion endet vor Beendigung der Vertretungsnotlage erst durch gerichtlichen Enthebungsbeschluss; das regelt dieses Modell nicht).
    * @key p15a/abs1 -/
def notbestellungDauert15a (mangelBehoben : Bool) : Ausgang :=
  if mangelBehoben then .ausgeschlossen else .nichtGeregelt

/-- **§ 15a Abs 3:** Der Beschluss über die Bestellung ist mit der Zustimmung des Geschäftsführers sowie, sofern im Beschluss nichts anderes angeordnet ist, mit Zustellung an ihn wirksam: Ohne Zustimmung (feststehend) ist die Wirksamkeit `ausgeschlossen` (notwendige Bedingung); mit Zustimmung `besteht` sie mit der Zustellung, wenn nichts anderes angeordnet ist; ordnet der Beschluss anderes an oder fehlt die Zustellung, regelt Abs 3 die Wirksamkeit nicht weiter (‚nicht geregelt‘: maßgeblich ist dann die Anordnung des Beschlusses).
    * @key p15a/abs3 -/
def bestellungsbeschlussWirksam15a (zustimmung : Wertung) (zugestellt anderesAngeordnet : Bool) : Ausgang :=
  match zustimmung with
  | .nein => .ausgeschlossen
  | .offen => if zugestellt && !anderesAngeordnet then .offen else .nichtGeregelt
  | .ja => if zugestellt && !anderesAngeordnet then .besteht else .nichtGeregelt

/-! ## Widerruf und Abberufung (§ 16) -/

/-- **§ 16 Abs 1, Abs 3 und 4:** Ist der Widerruf der Bestellung durch Beschluss der Gesellschafter zulässig? Abs 4: Für Geschäftsführer, die nach einer Festsetzung des Gesellschaftsvertrags von Bund, Land oder einer anderen öffentlichrechtlichen Körperschaft bestellt wurden, gelten Abs 1 bis 3 nicht (‚nicht geregelt‘). Abs 3 Satz 1: Ist die Bestellung im Gesellschaftsvertrag erfolgt und die Zulässigkeit des Widerrufs dort auf wichtige Gründe beschränkt, ist der wichtige Grund notwendige Bedingung (`ausgeschlossen` ohne, `besteht` mit ihm: der Widerruf ist nach Abs 1 ohnehin zulässig, Abs 3 schränkt nur ein), offen bei offener Wertung. Eine Beschränkung ohne Bestellung im Gesellschaftsvertrag sieht Abs 3 nicht vor (‚nicht geregelt‘). Sonst Abs 1: `besteht` jederzeit (‚unbeschadet der Entschädigungsansprüche aus bestehenden Verträgen‘: diese berührt der Widerruf nicht; sie sind nicht Gegenstand des Modells).
    * @key p16/abs1
    * @key p16/abs3/satz1
    * @key p16/abs4 -/
def widerrufZulaessig16 (vonKoerperschaftBestellt bestellungImVertrag aufWichtigeGruendeBeschraenkt : Bool) (wichtigerGrund : Wertung) : Ausgang :=
  if vonKoerperschaftBestellt then .nichtGeregelt
  else if aufWichtigeGruendeBeschraenkt then
    if bestellungImVertrag then
      match wichtigerGrund with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
    else .nichtGeregelt
  else .besteht

/-- **§ 16 Abs 3 Satz 2:** Ist die Zulässigkeit des Widerrufs nach Satz 1 beschränkt, ist der Widerruf wirksam, solange nicht über seine Unwirksamkeit rechtskräftig entschieden ist: `besteht` die Wirksamkeit bis zu einer rechtskräftigen Entscheidung über die Unwirksamkeit; ist die Unwirksamkeit rechtskräftig festgestellt, `ausgeschlossen`. Ohne Beschränkung nach Satz 1 regelt Satz 2 nichts (‚nicht geregelt‘; dann gilt Abs 1 und der Widerruf wirkt nach OGH RS0059467 sofort). Abs 4 wie oben.
    * @key p16/abs3/satz2
    * @key p16/abs4 -/
def widerrufWirksam16 (vonKoerperschaftBestellt beschraenktNachAbs3 unwirksamkeitRechtskraeftigFestgestellt : Bool) : Ausgang :=
  if vonKoerperschaftBestellt || !beschraenktNachAbs3 then .nichtGeregelt
  else if unwirksamkeitRechtskraeftigFestgestellt then .ausgeschlossen else .besteht

/-- Wer auf Abberufung durch das Gericht klagt. -/
inductive Klaeger16 where
  /-- Alle übrigen Gesellschafter (§ 117 Abs 1 und § 127 UGB, sinngemäß). -/
  | alleUebrigenGesellschafter
  /-- Nicht alle übrigen Gesellschafter. -/
  | nichtAlleUebrigen
  deriving DecidableEq, Repr

/-- **§ 16 Abs 2 Satz 1 und 2, Abs 4:** Kann der Geschäftsführer durch gerichtliche Entscheidung abberufen werden? Satz 1: aus einem wichtigen Grund (Wertung, `folgeWenn`). Satz 2: Ist er zugleich Gesellschafter, gelten § 117 Abs 1 und § 127 UGB sinngemäß, also eine Klage ‚aller übrigen Gesellschafter‘ (§ 117 Abs 1 UGB: „aufgrund einer Klage aller übrigen Gesellschafter“): Klagen nicht alle übrigen, regelt § 16 Abs 2 die Abberufung nicht (‚nicht geregelt‘). Abs 4: nicht für von Körperschaften bestellte Geschäftsführer.
    * @key p16/abs2/satz1
    * @key p16/abs2/satz2
    * @key p16/abs4 -/
def gerichtlicheAbberufung16 (vonKoerperschaftBestellt zugleichGesellschafter : Bool) (klaeger : Klaeger16) (wichtigerGrund : Wertung) : Ausgang :=
  if vonKoerperschaftBestellt then .nichtGeregelt
  else if zugleichGesellschafter && klaeger = .nichtAlleUebrigen then .nichtGeregelt
  else folgeWenn wichtigerGrund

/-- **§ 16 Abs 2 Satz 3:** Ist der Geschäftsführer nicht zugleich Gesellschafter (‚Sonst‘), können jene Gesellschafter, die nicht für die Abberufung gestimmt haben, auf Zustimmung geklagt werden: `besteht` für einen solchen Gesellschafter; für einen, der für die Abberufung gestimmt hat, oder wenn der Geschäftsführer Gesellschafter ist, ‚nicht geregelt‘. Abs 4 wie oben.
    * @key p16/abs2/satz3
    * @key p16/abs4 -/
def klageAufZustimmung16 (vonKoerperschaftBestellt zugleichGesellschafter hatFuerAbberufungGestimmt : Bool) : Ausgang :=
  if vonKoerperschaftBestellt || zugleichGesellschafter || hatFuerAbberufungGestimmt then .nichtGeregelt else .besteht

/-- **§ 16 Abs 2 Satz 4:** Dem Geschäftsführer ist gerichtlich der Streit zu verkünden: `besteht` (Pflicht), wenn ein Verfahren auf Abberufung aus wichtigem Grund anhängig ist; sonst ‚nicht geregelt‘. Abs 4 wie oben.
    * @key p16/abs2/satz4
    * @key p16/abs4 -/
def streitverkuendung16 (vonKoerperschaftBestellt abberufungsklageAnhaengig : Bool) : Ausgang :=
  if !vonKoerperschaftBestellt && abberufungsklageAnhaengig then .besteht else .nichtGeregelt

/-- **§ 16 Abs 2 Satz 5:** Das Gericht ‚kann‘ zur Sicherung des Anspruchs auf Abberufung aus wichtigem Grund dem Geschäftsführer Geschäftsführung und Vertretung durch einstweilige Verfügung untersagen, ‚wenn‘ ein drohender unwiederbringlicher Nachteil glaubhaft gemacht wird: Befugnis des Gerichts (`besteht`), wenn ein Anspruch auf Abberufung geltend gemacht ist und der Nachteil glaubhaft gemacht ist (Wertung); feststehend nicht glaubhaft gemacht: ‚nicht geregelt‘ (der Satz nennt eine hinreichende Bedingung der Befugnis, keine notwendige). Abs 4 wie oben.
    * @key p16/abs2/satz5
    * @key p16/abs4 -/
def einstweiligeVerfuegung16 (vonKoerperschaftBestellt anspruchAufAbberufungGeltendGemacht : Bool) (nachteilGlaubhaftGemacht : Wertung) : Ausgang :=
  if !vonKoerperschaftBestellt && anspruchAufAbberufungGeltendGemacht then folgeWenn nachteilGlaubhaftGemacht else .nichtGeregelt

/-! ## Rücktritt (§ 16a) -/

/-- **§ 16a Abs 1 und 3 (Frist, ein Rahmen):** Das Ende der vierzehn Tage, nach deren Ablauf der Rücktritt wirksam wird, nach dem Rahmen `r` der Verschiebung. Beginn: der Tag des Zugangs der Rücktrittserklärung (Annahme nach OGH RS0059804: die Erklärung »erlangt erst mit Zugang an die (übrigen) Gesellschafter Wirksamkeit«); rechnerisches Ende: Zugang plus 14 Tage.
    * @key p16a/abs1
    * @key p16a/abs3 -/
def ruecktrittsfristEndeNach16a (r : Regel) (k : Fristkalender) (zugang : Tag) : Ende :=
  r.ende k (zugang + 14)

/-- **§ 16a Abs 1 und 3 (Frist, offene Lesart des Rahmens):** Ob ein Fristende auf einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt der Text nicht, und kein gelesener Rechtssatz entscheidet es (der Rücktritt wird durch Zeitablauf wirksam; ob § 903 Satz 3 ABGB oder Art 5 EuFrÜb gilt, ist offen). Das Modell rechnet die Rahmen `Regel.keine` (kein Verschieben) und `Regel.art5` (Samstag, Sonntag, Feiertag, Karfreitag nach Notifikation) und gibt `Ende.aus` des frühesten und des spätesten Endes (`Regel.abgb903` liegt dazwischen, weil seine freien Tage auch freie Tage nach Art 5 sind).
    * @key p16a/abs1
    * @key p16a/abs3 -/
def ruecktrittsfristEnde16a (k : Fristkalender) (zugang : Tag) : Ende :=
  let a := ruecktrittsfristEndeNach16a .keine k zugang
  let b := ruecktrittsfristEndeNach16a .art5 k zugang
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- Ist der Rücktritt am Tag `tag` nach Ablauf der vierzehn Tage wirksam? `ja` nach dem spätesten möglichen Ende, `nein` bis zum frühesten, dazwischen `offen`. -/
def wirksamNachAblauf16a (e : Ende) (tag : Tag) : Wertung :=
  if e.spaet < tag then .ja else if tag ≤ e.frueh then .nein else .offen

/-- **§ 16a Abs 1:** Ist der Rücktritt am Tag `tag` wirksam? Vor dem Zugang: `nein`. Mit wichtigem Grund und mit sofortiger Wirkung erklärt: `ja` ab dem Zugang. Ohne wichtigen Grund (‚sonst‘): erst nach Ablauf von 14 Tagen (`wirksamNachAblauf16a`). Bei offenem wichtigen Grund und sofortiger Erklärung: `ja` nach den 14 Tagen, davor `offen`. Mit wichtigem Grund, aber nicht mit sofortiger Wirkung erklärt: Der Text sagt nur, dass sofort erklärt werden ‚kann‘; vor Ablauf der 14 Tage ist die Wirkung `offen`, danach `ja`. `unbeschadet der Entschädigungsansprüche der Gesellschaft`: Diese berührt der Rücktritt nicht; sie sind nicht Gegenstand des Modells.
    * @key p16a/abs1 -/
def ruecktrittWirksam16a (k : Fristkalender) (zugang tag : Tag) (wichtigerGrund : Wertung) (mitSofortigerWirkungErklaert : Bool) : Wertung :=
  if tag < zugang then .nein
  else
    let nachFrist := wirksamNachAblauf16a (ruecktrittsfristEnde16a k zugang) tag
    match wichtigerGrund with
    | .nein => nachFrist
    | .ja => if mitSofortigerWirkungErklaert then .ja else (if nachFrist = .ja then .ja else .offen)
    | .offen => if nachFrist = .ja then .ja else .offen

/-- **§ 16a Abs 3:** Ist ein Geschäftsführer nach § 15 Abs 1a oder 1b disqualifiziert, so hat er unverzüglich seinen Rücktritt zu erklären (Pflicht: `besteht`, wenn disqualifiziert; ‚nicht geregelt‘, wenn nicht; `offen` bei offener Disqualifikation); dieser wird nach Ablauf von 14 Tagen wirksam (`ruecktrittWirksamBeiDisqualifikation16a`).
    * @key p16a/abs3 -/
def ruecktrittspflicht16a (disqualifiziert : Wertung) : Ausgang :=
  folgeWenn disqualifiziert

/-- **§ 16a Abs 3 (Wirkung):** Der Rücktritt eines disqualifizierten Geschäftsführers wird nach Ablauf von 14 Tagen wirksam, auch wenn ein wichtiger Grund vorliegt (der Satz nennt keine sofortige Wirkung): vor dem Zugang `nein`, sonst `wirksamNachAblauf16a`.
    * @key p16a/abs3 -/
def ruecktrittWirksamBeiDisqualifikation16a (k : Fristkalender) (zugang tag : Tag) : Wertung :=
  if tag < zugang then .nein else wirksamNachAblauf16a (ruecktrittsfristEnde16a k zugang) tag

/-- Wem gegenüber der Rücktritt erklärt wird. -/
inductive Adressat16a where
  | generalversammlung
  | alleGesellschafter
  | nichtAlleGesellschafter
  deriving DecidableEq, Repr

/-- **§ 16a Abs 2 Satz 1:** Der Rücktritt ist gegenüber der Generalversammlung, wenn dies in der Tagesordnung angekündigt wurde, oder gegenüber allen Gesellschaftern zu erklären: `besteht` (richtig erklärt) gegenüber allen Gesellschaftern oder gegenüber der Generalversammlung mit Ankündigung; gegenüber der Generalversammlung ohne Ankündigung oder gegenüber nicht allen Gesellschaftern ‚nicht geregelt‘ (der Text nennt keine Folge des Mangels).
    * @key p16a/abs2/satz1 -/
def ruecktrittRichtigErklaert16a (adressat : Adressat16a) (inTagesordnungAngekuendigt : Bool) : Ausgang :=
  match adressat with
  | .alleGesellschafter => .besteht
  | .generalversammlung => if inTagesordnungAngekuendigt then .besteht else .nichtGeregelt
  | .nichtAlleGesellschafter => .nichtGeregelt

/-- Wer vom Rücktritt zu verständigen ist (§ 16a Abs 2 Satz 2). -/
inductive Verstaendigter16a where
  | mitgeschaeftsfuehrer
  | vorsitzenderDesAufsichtsrats
  deriving DecidableEq, Repr

/-- **§ 16a Abs 2 Satz 2:** Hievon sind allfällige Mitgeschäftsführer und, wenn ein Aufsichtsrat besteht, dessen Vorsitzender zu verständigen: die Liste der zu Verständigenden.
    * @key p16a/abs2/satz2 -/
def zuVerstaendigen16a (mitgeschaeftsfuehrerVorhanden aufsichtsratBesteht : Bool) : List Verstaendigter16a :=
  (if mitgeschaeftsfuehrerVorhanden then [.mitgeschaeftsfuehrer] else []) ++
  (if aufsichtsratBesteht then [.vorsitzenderDesAufsichtsrats] else [])

/-! ## Anmeldung zum Firmenbuch und Schutz Dritter (§ 17) -/

/-- Was zum Firmenbuch anzumelden ist (§ 17 Abs 1 Satz 1). -/
inductive Ereignis17 where
  /-- Ein (neuer) Geschäftsführer. -/
  | neuerGeschaeftsfuehrer
  /-- Das Erlöschen der Vertretungsbefugnis. -/
  | erloeschen
  /-- Eine Änderung der Vertretungsbefugnis. -/
  | aenderung
  deriving DecidableEq, Repr

/-- Was mit der Anmeldung zu geschehen hat. -/
inductive Pflicht17 where
  /-- Anmeldung ohne Verzug (Abs 1 Satz 1). -/
  | anmeldungOhneVerzug
  /-- Nachweis der Bestellung oder der Änderung in beglaubigter Form (Abs 1 Satz 2). -/
  | nachweisBeglaubigt
  /-- Zeichnung der Unterschrift des neuen Geschäftsführers vor Gericht oder in beglaubigter Form (Abs 1 Satz 3). -/
  | zeichnungDerUnterschrift
  deriving DecidableEq, Repr

/-- **§ 17 Abs 1 nach dem Wortlaut:** Die Pflichten bei der Anmeldung: Jedes der drei Ereignisse ist ohne Verzug anzumelden (Satz 1); der Nachweis in beglaubigter Form ist für ‚die Bestellung oder die Änderung‘ beizufügen (Satz 2), beim Erlöschen nennt der Satz ihn nicht; neue Geschäftsführer haben ihre Unterschrift zu zeichnen (Satz 3).
    * @key p17/abs1/satz1
    * @key p17/abs1/satz2
    * @key p17/abs1/satz3 -/
def pflichtenBeiAnmeldung17 (e : Ereignis17) : List Pflicht17 :=
  match e with
  | .neuerGeschaeftsfuehrer => [.anmeldungOhneVerzug, .nachweisBeglaubigt, .zeichnungDerUnterschrift]
  | .aenderung => [.anmeldungOhneVerzug, .nachweisBeglaubigt]
  | .erloeschen => [.anmeldungOhneVerzug]

/-- **§ 17 Abs 1 Satz 2, Nachweis beim Erlöschen:** Nach dem Wortlaut regelt Satz 2 den Nachweis beim Erlöschen nicht (‚nicht geregelt‘). Nach OGH RS0107656 ist bei der Anmeldung des Erlöschens der Vertretungsbefugnis eines zurückgetretenen Geschäftsführers »die schriftliche Rücktrittserklärung oder im Fall eines gegenüber allen Gesellschaftern mündlich erklärten Rücktritts eine über den Rücktritt verfaßte, vom zurückgetretenen Geschäftsführer gefertigte Beweisurkunde vorzulegen«: `besteht` (Pflicht zur Vorlage) beim Erlöschen durch Rücktritt; bei Bestellung und Änderung `besteht` die Pflicht schon nach dem Wortlaut. `nachRechtsprechung` wählt die Sicht.
    * @key p17/abs1/satz2 -/
def nachweisPflicht17 (nachRechtsprechung : Bool) (e : Ereignis17) (erloeschenDurchRuecktritt : Bool) : Ausgang :=
  match e with
  | .neuerGeschaeftsfuehrer | .aenderung => .besteht
  | .erloeschen => if nachRechtsprechung && erloeschenDurchRuecktritt then .besteht else .nichtGeregelt

/-- Wie ein früherer Geschäftsführer aus dem Amt geschieden ist (oder dass er nie wirksam bestellt war). -/
inductive Ausscheiden17 where
  | abberufen
  | zurueckgetreten
  | andererGrund
  | nochNichtWirksamBestellt
  deriving DecidableEq, Repr

/-- **§ 17 Abs 2:** Das Erlöschen der Vertretungsbefugnis kann auch vom abberufenen oder zurückgetretenen Geschäftsführer unter Bescheinigung der Abberufung oder des Zugangs der Rücktrittserklärung angemeldet werden: `besteht` (Befugnis) bei Abberufung oder Rücktritt mit der Bescheinigung; sonst ‚nicht geregelt‘. OGH RS0109374: Die Ausnahme ist nicht auf einen noch nicht wirksam bestellten Geschäftsführer zu erstrecken (‚nicht geregelt‘ auch dort; der Rechtssatz verneint nur die Analogie, er schafft kein Verbot).
    * @key p17/abs2 -/
def anmeldungDurchAusgeschiedenen17 (wie : Ausscheiden17) (bescheinigungVorgelegt : Bool) : Ausgang :=
  match wie with
  | .abberufen | .zurueckgetreten => if bescheinigungVorgelegt then .besteht else .nichtGeregelt
  | .andererGrund | .nochNichtWirksamBestellt => .nichtGeregelt

/-- **§ 17 Abs 3:** Ist eine Person als Geschäftsführer eingetragen oder bekanntgemacht, so kann ein Mangel ihrer Bestellung einem Dritten nur entgegengehalten werden, wenn der Mangel diesem bekannt war: notwendige Bedingung. War der Mangel dem Dritten nicht bekannt, ist das Entgegenhalten `ausgeschlossen`; war er bekannt, regelt Abs 3 nichts weiter (‚nicht geregelt‘); offen bei offener Kenntnis. Ohne Eintragung oder Bekanntmachung regelt Abs 3 nichts.
    * @key p17/abs3 -/
def mangelEntgegenhaltbar17 (eingetragenOderBekanntgemacht : Bool) (mangelDemDrittenBekannt : Wertung) : Ausgang :=
  if eingetragenOderBekanntgemacht then notwendigeBedingung mangelDemDrittenBekannt else .nichtGeregelt

/-! ## Sätze -/

/-- Beispieldatum. -/
def tag15 (j m t : Nat) : Datum := ⟨j, m, t⟩

/-- Musterverurteilung: inländisches Gericht, Rechtskraft am 15. März 2026, Betrug. -/
def musterVerurteilung15 (monate tage : Nat) : Verurteilung15 :=
  { gericht := .inlaendisch, rechtskraft := tag15 2026 3 15, strafeMonate := monate, strafeTage := tage,
    delikte := [.anderes, .katalog .betrug146], vergleichbar := .offen }

/-- § 15 Abs 1 Satz 1 und 2: Ohne Geschäftsführer genügt die Zahl nicht, mit einem schon; eine juristische Person ist nie bestellbar, eine nicht handlungsfähige Person auch nicht; eine handlungsfähige physische Person ist nach Satz 2 allein nicht schon bestellbar (‚nicht geregelt‘). -/
theorem eignung15_beispiele :
    zahlGenuegt15 0 = false ∧ zahlGenuegt15 1 = true ∧ zahlGenuegt15 3 = true ∧
    eignung15 false .ja = .ausgeschlossen ∧ eignung15 true .nein = .ausgeschlossen ∧
    eignung15 true .ja = .nichtGeregelt ∧ eignung15 true .offen = .offen ∧ eignung15 false .offen = .ausgeschlossen := by decide

/-- **Grenze „mehr als sechsmonatig“ (§ 15 Abs 1a):** Sechs Monate genau disqualifizieren nicht, sechs Monate und ein Tag schon; sieben Monate auch. -/
theorem sechs_monate_grenze15 :
    mehrAlsSechsMonate15 6 0 = false ∧ mehrAlsSechsMonate15 6 1 = true ∧
    mehrAlsSechsMonate15 5 30 = false ∧ mehrAlsSechsMonate15 7 0 = true ∧
    disqualifiziert15 (musterVerurteilung15 6 0) (tag15 2026 12 19) = .nein ∧
    disqualifiziert15 (musterVerurteilung15 6 1) (tag15 2026 12 19) = .ja := by decide

/-- **Grenze drei Jahre (§ 15 Abs 1a Satz 2):** Rechtskraft am 15. März 2026: am 14. März 2029 dauert die Disqualifikation an, am 15. März 2029 ist es offen (Lesart), am 16. März 2029 ist sie beendet. Vor der Rechtskraft (14. März 2026) ist der Tatbestand nicht erfüllt. -/
theorem drei_jahre_grenze15 :
    disqualifiziert15 (musterVerurteilung15 12 0) (tag15 2029 3 14) = .ja ∧
    disqualifiziert15 (musterVerurteilung15 12 0) (tag15 2029 3 15) = .offen ∧
    disqualifiziert15 (musterVerurteilung15 12 0) (tag15 2029 3 16) = .nein ∧
    disqualifiziert15 (musterVerurteilung15 12 0) (tag15 2026 3 14) = .nein ∧
    disqualifiziert15 (musterVerurteilung15 12 0) (tag15 2026 3 15) = .ja := by decide

/-- § 15 Abs 1a Satz 2 mit dem 29. Februar: Rechtskraft am 29. Februar 2028, Ende am 28. Februar 2031 (Klemmregel, Annahme). -/
theorem disqualifikation15_schaltjahr :
    endeDerDisqualifikation15 (tag15 2028 2 29) = tag15 2031 2 28 ∧
    disqualifikationDauert15 (tag15 2028 2 29) (tag15 2031 2 27) = .ja ∧
    disqualifikationDauert15 (tag15 2028 2 29) (tag15 2031 2 28) = .offen ∧
    disqualifikationDauert15 (tag15 2028 2 29) (tag15 2031 3 1) = .nein := by decide

/-- § 15 Abs 1a und 1b: nur andere Delikte disqualifizieren nicht; ein ausländisches Gericht disqualifiziert nur bei vergleichbarer Handlung (Wertung, offen bleibt offen). -/
theorem delikt15_beispiele :
    disqualifiziert15 { musterVerurteilung15 12 0 with delikte := [.anderes] } (tag15 2026 12 19) = .nein ∧
    disqualifiziert15 { musterVerurteilung15 12 0 with delikte := [] } (tag15 2026 12 19) = .nein ∧
    disqualifiziert15 { musterVerurteilung15 12 0 with delikte := [.katalog .grenzueberschreitenderUmsatzsteuerbetrug40FinStrG] } (tag15 2026 12 19) = .ja ∧
    disqualifiziert15 { musterVerurteilung15 12 0 with gericht := .auslaendisch, vergleichbar := .ja } (tag15 2026 12 19) = .ja ∧
    disqualifiziert15 { musterVerurteilung15 12 0 with gericht := .auslaendisch, vergleichbar := .nein } (tag15 2026 12 19) = .nein ∧
    disqualifiziert15 { musterVerurteilung15 12 0 with gericht := .auslaendisch, vergleichbar := .offen } (tag15 2026 12 19) = .offen := by decide

/-- **Satz (Katalog vollständig unterschieden):** Für jedes Katalogdelikt disqualifiziert eine inländische Verurteilung zu sieben Monaten, die (auch) wegen dieses Delikts erging, während der drei Jahre; der Katalog hat 18 verschiedene Einträge. -/
theorem jedes_katalogdelikt_disqualifiziert15 (d : Katalogdelikt15) :
    disqualifiziert15 { musterVerurteilung15 7 0 with delikte := [.anderes, .katalog d] } (tag15 2026 12 19) = .ja := by
  cases d <;> decide

/-- Der Katalog nennt jedes der 18 Delikte genau einmal (Konsistenz der Liste mit dem Typ). -/
theorem katalog15_vollstaendig (d : Katalogdelikt15) : d ∈ katalog15 := by
  cases d <;> decide

/-- **Satz (Disqualifikation schließt die Bestellung aus, für alle Eingaben):** Ist eine der Verurteilungen am Stichtag feststehend disqualifizierend, ist die Bestellung ausgeschlossen, gleich was zur Handlungsfähigkeit gilt. -/
theorem disqualifikation_schliesst_aus15 (physisch : Bool) (h : Wertung) (vs : List Verurteilung15) (s : Datum)
    (hd : irgendeineDisqualifiziert15 vs s = .ja) : bestellungMoeglich15 physisch h vs s = .ausgeschlossen := by
  unfold bestellungMoeglich15
  rw [hd]
  cases physisch <;> cases h <;> decide

/-- § 15 Abs 1 Satz 2, Abs 1a: Zusammenspiel der Hindernisse; ohne Verurteilung und mit Handlungsfähigkeit bleibt es ‚nicht geregelt‘ (kein „bestellbar“). -/
theorem bestellung15_beispiele :
    bestellungMoeglich15 true .ja [] (tag15 2026 12 19) = .nichtGeregelt ∧
    bestellungMoeglich15 true .ja [musterVerurteilung15 12 0] (tag15 2026 12 19) = .ausgeschlossen ∧
    bestellungMoeglich15 true .ja [musterVerurteilung15 12 0] (tag15 2029 3 16) = .nichtGeregelt ∧
    bestellungMoeglich15 true .ja [musterVerurteilung15 12 0] (tag15 2029 3 15) = .offen ∧
    bestellungMoeglich15 true .offen [] (tag15 2026 12 19) = .offen ∧
    bestellungMoeglich15 false .ja [] (tag15 2026 12 19) = .ausgeschlossen ∧
    bestellungMoeglich15 true .ja [{ musterVerurteilung15 12 0 with gericht := .auslaendisch, vergleichbar := .offen }, musterVerurteilung15 12 0] (tag15 2026 12 19) = .ausgeschlossen := by decide

/-- § 15 Abs 1 Satz 3 und 4, Abs 2 und 3: Wege der Bestellung, Dauer der Bestellung im Vertrag, Gesellschafter bei Festsetzung. -/
theorem bestellungsweg15_beispiele :
    bestellungswegZulaessig15 .beschlussDerGesellschafter false .anderer false = .besteht ∧
    bestellungswegZulaessig15 .imGesellschaftsvertrag true .anderer false = .besteht ∧
    bestellungswegZulaessig15 .imGesellschaftsvertrag false .anderer false = .nichtGeregelt ∧
    bestellungswegZulaessig15 .durchKoerperschaft false .land true = .besteht ∧
    bestellungswegZulaessig15 .durchKoerperschaft false .bund true = .besteht ∧
    bestellungswegZulaessig15 .durchKoerperschaft false .andereOeffentlichrechtlicheKoerperschaft true = .besteht ∧
    bestellungswegZulaessig15 .durchKoerperschaft false .land false = .nichtGeregelt ∧
    bestellungswegZulaessig15 .durchKoerperschaft false .anderer true = .nichtGeregelt ∧
    bestellungImVertragDauert15 .imGesellschaftsvertrag true = .nichtGeregelt ∧
    bestellungImVertragDauert15 .imGesellschaftsvertrag false = .ausgeschlossen ∧
    bestellungImVertragDauert15 .beschlussDerGesellschafter false = .nichtGeregelt ∧
    giltAlsBestellt15 true true = .besteht ∧ giltAlsBestellt15 true false = .ausgeschlossen ∧
    giltAlsBestellt15 false false = .nichtGeregelt ∧ giltAlsBestellt15 false true = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung gehen auseinander (§ 15 Abs 1 Satz 3, RS0059717):** Mit Beschluss, aber ohne Zustimmung des Bestellten ist die Bestellung nach dem Wortlaut gegeben, nach der Rechtsprechung ausgeschlossen. Mit Zustimmung stimmen beide überein. -/
theorem zustimmung15_wortlaut_und_rechtsprechung :
    bestellungNachWortlaut15 true = .besteht ∧ bestellungWirksamNachRechtsprechung15 true .nein = .ausgeschlossen ∧
    bestellungWirksamNachRechtsprechung15 true .ja = bestellungNachWortlaut15 true ∧
    bestellungWirksamNachRechtsprechung15 true .offen = .offen ∧
    bestellungNachWortlaut15 false = .nichtGeregelt ∧ bestellungWirksamNachRechtsprechung15 false .ja = .nichtGeregelt := by decide

/-- § 15a Abs 1 und 2: Notbestellung nach dem Wortlaut. -/
theorem notgeschaeftsfuehrer15a_wortlaut_beispiele :
    notgeschaeftsfuehrerWortlaut15a true false true .ja = .besteht ∧
    notgeschaeftsfuehrerWortlaut15a false true true .ja = .besteht ∧
    notgeschaeftsfuehrerWortlaut15a true false false .ja = .nichtGeregelt ∧
    notgeschaeftsfuehrerWortlaut15a false false true .ja = .nichtGeregelt ∧
    notgeschaeftsfuehrerWortlaut15a true false true .nein = .nichtGeregelt ∧
    notgeschaeftsfuehrerWortlaut15a true false true .offen = .offen := by decide

/-- **Wortlaut und Rechtsprechung (§ 15a, RS0060010 und RS0059953):** Bei lahmgelegter Vertretung trotz ausreichender Besetzung bestellt das Gericht nach der Rechtsprechung, nach dem Wortlaut regelt § 15a den Fall nicht. Können die Organe selbst in angemessener Frist abhelfen, ist die Bestellung nach der Rechtsprechung ausgeschlossen, nach dem Wortlaut entscheidet nur die Dringlichkeit. -/
theorem notgeschaeftsfuehrer15a_rechtsprechung :
    notgeschaeftsfuehrerWortlaut15a false false true .ja = .nichtGeregelt ∧
    notgeschaeftsfuehrer15a false false true .ja .ja .nein = .besteht ∧
    notgeschaeftsfuehrerWortlaut15a true false true .ja = .besteht ∧
    notgeschaeftsfuehrer15a true false true .nein .ja .ja = .ausgeschlossen ∧
    notgeschaeftsfuehrer15a true false true .nein .ja .offen = .offen ∧
    notgeschaeftsfuehrer15a false false true .offen .ja .nein = .offen ∧
    notgeschaeftsfuehrer15a false false true .nein .ja .nein = .nichtGeregelt ∧
    notgeschaeftsfuehrer15a true false false .ja .ja .nein = .nichtGeregelt ∧
    notgeschaeftsfuehrer15a false true true .nein .nein .nein = .nichtGeregelt ∧
    notgeschaeftsfuehrer15a false true true .nein .offen .nein = .offen := by decide

/-- **Satz (Rechtsprechung erweitert nur, wo die Organe nicht selbst abhelfen können):** Steht fest, dass die Organe nicht selbst abhelfen können und keine Lahmlegung vorliegt, ist das Ergebnis mit der Rechtsprechung dasselbe wie nach dem Wortlaut, für alle übrigen Eingaben. -/
theorem notgeschaeftsfuehrer15a_wie_wortlaut (f a antrag : Bool) (d : Wertung) :
    notgeschaeftsfuehrer15a f a antrag .nein d .nein = notgeschaeftsfuehrerWortlaut15a f a antrag d := by
  cases f <;> cases a <;> cases antrag <;> cases d <;> decide

/-- § 15a Abs 1 und 3: Dauer und Wirksamkeit der Notbestellung. -/
theorem notbestellung15a_beispiele :
    notbestellungDauert15a true = .ausgeschlossen ∧ notbestellungDauert15a false = .nichtGeregelt ∧
    bestellungsbeschlussWirksam15a .ja true false = .besteht ∧ bestellungsbeschlussWirksam15a .ja false false = .nichtGeregelt ∧
    bestellungsbeschlussWirksam15a .ja true true = .nichtGeregelt ∧ bestellungsbeschlussWirksam15a .nein true false = .ausgeschlossen ∧
    bestellungsbeschlussWirksam15a .offen true false = .offen ∧ bestellungsbeschlussWirksam15a .offen false false = .nichtGeregelt ∧
    bestellungsbeschlussWirksam15a .nein false true = .ausgeschlossen := by decide

/-- **Abgleich mit `GmbHG.Organe`:** Eine physische, handlungsfähige Person, wegen Betrugs (Katalogdelikt) rechtskräftig am 15. 3. 2026 zu sieben
    Monaten verurteilt. Am 14. 3. 2029 (35 ganze Monate) sind beide Module einig: disqualifiziert. Am 15. 3. 2029 (Jahrestag, 36 Monate) ist sie
    nach `Organe` nicht mehr disqualifiziert, hier ist das `offen`. Am 16. 3. 2029 sind beide wieder einig: nicht mehr disqualifiziert. Abs 1b:
    Bei einer ausländischen Verurteilung mit offener Vergleichbarkeit ist das Ergebnis hier `offen`; `Organe` kennt nur `katalogtat`. Eignung ohne
    Verurteilung: `Organe` `true`, hier ‚nicht geregelt‘. -/
theorem organe_abgleich15 :
    Organe.disqualifiziert { physisch := true, handlungsfaehig := true, verurteiltUeber6Monate := true, katalogtat := true, monateSeitRechtskraft := 35 } = true ∧
    disqualifiziert15 (musterVerurteilung15 7 0) (tag15 2029 3 14) = .ja ∧
    Organe.disqualifiziert { physisch := true, handlungsfaehig := true, verurteiltUeber6Monate := true, katalogtat := true, monateSeitRechtskraft := 36 } = false ∧
    disqualifiziert15 (musterVerurteilung15 7 0) (tag15 2029 3 15) = .offen ∧
    disqualifiziert15 (musterVerurteilung15 7 0) (tag15 2029 3 16) = .nein ∧
    disqualifiziert15 { musterVerurteilung15 7 0 with gericht := .auslaendisch, vergleichbar := .offen } (tag15 2027 1 4) = .offen ∧
    Organe.kannGeschaeftsfuehrerSein { physisch := true, handlungsfaehig := true } = true ∧
    bestellungMoeglich15 true .ja [] (tag15 2027 1 4) = .nichtGeregelt := by decide

/-- § 16 Abs 3 Satz 1, Beschränkung ohne Bestellung im Gesellschaftsvertrag: Abs 3 lässt die Beschränkung auf wichtige Gründe nur zu, wenn die
    Bestellung im Gesellschaftsvertrag erfolgt ist. Eine Beschränkung ohne sie ist keine unmögliche Eingabe (der Vertrag kann sie enthalten), Abs 3
    gibt ihr aber keine Wirkung und sagt auch nicht, dass sie unwirksam ist: für jeden wichtigen Grund ‚nicht geregelt‘. -/
theorem widerruf16_beschraenkung_ohne_vertrag (w : Wertung) :
    widerrufZulaessig16 false false true w = .nichtGeregelt := by
  cases w <;> decide

/-- § 16 Abs 1, 3 und 4: Widerruf jederzeit, Beschränkung auf wichtige Gründe nur bei Bestellung im Vertrag, nicht für von Körperschaften bestellte Geschäftsführer; Wirksamkeit bis zur rechtskräftigen Entscheidung. -/
theorem widerruf16_beispiele :
    widerrufZulaessig16 false false false .nein = .besteht ∧ widerrufZulaessig16 false true false .nein = .besteht ∧
    widerrufZulaessig16 false true true .ja = .besteht ∧ widerrufZulaessig16 false true true .nein = .ausgeschlossen ∧
    widerrufZulaessig16 false true true .offen = .offen ∧ widerrufZulaessig16 false false true .nein = .nichtGeregelt ∧
    widerrufZulaessig16 true false false .ja = .nichtGeregelt ∧ widerrufZulaessig16 true true true .nein = .nichtGeregelt ∧
    widerrufWirksam16 false true false = .besteht ∧ widerrufWirksam16 false true true = .ausgeschlossen ∧
    widerrufWirksam16 false false false = .nichtGeregelt ∧ widerrufWirksam16 true true false = .nichtGeregelt := by decide

/-- **Satz (Ohne Beschränkung ist der wichtige Grund unerheblich):** Ist die Zulässigkeit nicht auf wichtige Gründe beschränkt, hängt die Zulässigkeit des Widerrufs nicht vom wichtigen Grund ab (für alle Eingaben). -/
theorem widerruf16_grund_unerheblich (k v : Bool) (w : Wertung) :
    widerrufZulaessig16 k v false w = widerrufZulaessig16 k v false .nein := by
  cases k <;> cases v <;> cases w <;> decide

/-- § 16 Abs 2: gerichtliche Abberufung, Klage auf Zustimmung, Streitverkündung, einstweilige Verfügung. -/
theorem abberufung16_beispiele :
    gerichtlicheAbberufung16 false false .nichtAlleUebrigen .ja = .besteht ∧
    gerichtlicheAbberufung16 false true .nichtAlleUebrigen .ja = .nichtGeregelt ∧
    gerichtlicheAbberufung16 false true .alleUebrigenGesellschafter .ja = .besteht ∧
    gerichtlicheAbberufung16 false true .alleUebrigenGesellschafter .nein = .nichtGeregelt ∧
    gerichtlicheAbberufung16 false false .alleUebrigenGesellschafter .offen = .offen ∧
    gerichtlicheAbberufung16 true false .alleUebrigenGesellschafter .ja = .nichtGeregelt ∧
    klageAufZustimmung16 false false false = .besteht ∧ klageAufZustimmung16 false false true = .nichtGeregelt ∧
    klageAufZustimmung16 false true false = .nichtGeregelt ∧ klageAufZustimmung16 true false false = .nichtGeregelt ∧
    streitverkuendung16 false true = .besteht ∧ streitverkuendung16 false false = .nichtGeregelt ∧
    streitverkuendung16 true true = .nichtGeregelt ∧
    einstweiligeVerfuegung16 false true .ja = .besteht ∧ einstweiligeVerfuegung16 false true .nein = .nichtGeregelt ∧
    einstweiligeVerfuegung16 false true .offen = .offen ∧ einstweiligeVerfuegung16 false false .ja = .nichtGeregelt ∧
    einstweiligeVerfuegung16 true true .ja = .nichtGeregelt := by decide

/-- **Satz (Abs 4 schließt alles aus):** Für einen von einer Körperschaft nach dem Gesellschaftsvertrag bestellten Geschäftsführer regelt § 16 nichts, für alle Eingaben. -/
theorem abs4_koerperschaft16 (v b u g s h : Bool) (kl : Klaeger16) (w n : Wertung) :
    widerrufZulaessig16 true v b w = .nichtGeregelt ∧ widerrufWirksam16 true b u = .nichtGeregelt ∧
    gerichtlicheAbberufung16 true g kl w = .nichtGeregelt ∧ klageAufZustimmung16 true g s = .nichtGeregelt ∧
    streitverkuendung16 true h = .nichtGeregelt ∧ einstweiligeVerfuegung16 true h n = .nichtGeregelt := by
  simp [widerrufZulaessig16, widerrufWirksam16, gerichtlicheAbberufung16, klageAufZustimmung16, streitverkuendung16, einstweiligeVerfuegung16]

/-- Zugang am Donnerstag, 3. Dezember 2026: rechnerisches Ende Donnerstag, 17. Dezember 2026 (ein Werktag), beide Rahmen gleich. -/
theorem ruecktrittsfrist16a_werktag :
    ruecktrittsfristEnde16a kalender2026 (tagNr 2026 12 3) = .am (tagNr 2026 12 17) ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 17) .nein false = .nein ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 18) .nein false = .ja ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 3) .ja true = .ja ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 2) .ja true = .nein ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 10) .offen true = .offen ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 18) .offen true = .ja ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 10) .ja false = .offen ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 18) .ja false = .ja := by decide

/-- **Fristende auf dem Christtag (§ 16a, Rahmen offen):** Zugang am Freitag, 11. Dezember 2026: rechnerisches Ende Freitag, 25. Dezember 2026 (Feiertag); nach Art 5 EuFrÜb rückt es über Stefanitag und Sonntag auf Montag, 28. Dezember. Bis 25. Dezember ist der Rücktritt nicht wirksam, am 26. bis 28. Dezember offen, am 29. Dezember wirksam. -/
theorem ruecktrittsfrist16a_feiertag :
    ruecktrittsfristEnde16a kalender2026 (tagNr 2026 12 11) = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 25) .nein false = .nein ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 26) .nein false = .offen ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) .nein false = .offen ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) .nein false = .ja := by decide

/-- § 16a Abs 3: Der disqualifizierte Geschäftsführer muss zurücktreten; sein Rücktritt wirkt erst nach 14 Tagen, auch wenn sonst ein wichtiger Grund die sofortige Wirkung trüge. -/
theorem disqualifikation16a_beispiele :
    ruecktrittspflicht16a .ja = .besteht ∧ ruecktrittspflicht16a .nein = .nichtGeregelt ∧ ruecktrittspflicht16a .offen = .offen ∧
    ruecktrittWirksamBeiDisqualifikation16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 3) = .nein ∧
    ruecktrittWirksamBeiDisqualifikation16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 17) = .nein ∧
    ruecktrittWirksamBeiDisqualifikation16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 18) = .ja ∧
    ruecktrittWirksamBeiDisqualifikation16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 2) = .nein ∧
    ruecktrittWirksam16a kalender2026 (tagNr 2026 12 3) (tagNr 2026 12 3) .ja true = .ja := by decide

/-- **Satz (nach den vierzehn Tagen immer wirksam):** Liegt der Tag nach dem spätesten Ende der Frist, ist der Rücktritt wirksam, gleich ob ein wichtiger Grund vorliegt und wie er erklärt wurde (für alle Eingaben). -/
theorem ruecktritt16a_nach_frist_wirksam (k : Fristkalender) (z t : Tag) (w : Wertung) (s : Bool)
    (h : (ruecktrittsfristEnde16a k z).spaet < t) (hz : z ≤ t) : ruecktrittWirksam16a k z t w s = .ja := by
  have hn : wirksamNachAblauf16a (ruecktrittsfristEnde16a k z) t = .ja := by
    simp [wirksamNachAblauf16a, h]
  unfold ruecktrittWirksam16a
  simp only [show ¬ t < z from Nat.not_lt.mpr hz, ite_false, hn]
  cases w <;> cases s <;> rfl

/-- § 16a Abs 2: Adressat und zu Verständigende. -/
theorem adressat16a_beispiele :
    ruecktrittRichtigErklaert16a .alleGesellschafter false = .besteht ∧
    ruecktrittRichtigErklaert16a .generalversammlung true = .besteht ∧
    ruecktrittRichtigErklaert16a .generalversammlung false = .nichtGeregelt ∧
    ruecktrittRichtigErklaert16a .nichtAlleGesellschafter true = .nichtGeregelt ∧
    zuVerstaendigen16a true true = [.mitgeschaeftsfuehrer, .vorsitzenderDesAufsichtsrats] ∧
    zuVerstaendigen16a false true = [.vorsitzenderDesAufsichtsrats] ∧
    zuVerstaendigen16a true false = [.mitgeschaeftsfuehrer] ∧ zuVerstaendigen16a false false = [] := by decide

/-- § 17 Abs 1 bis 3. -/
theorem anmeldung17_beispiele :
    pflichtenBeiAnmeldung17 .neuerGeschaeftsfuehrer = [.anmeldungOhneVerzug, .nachweisBeglaubigt, .zeichnungDerUnterschrift] ∧
    pflichtenBeiAnmeldung17 .aenderung = [.anmeldungOhneVerzug, .nachweisBeglaubigt] ∧
    pflichtenBeiAnmeldung17 .erloeschen = [.anmeldungOhneVerzug] ∧
    anmeldungDurchAusgeschiedenen17 .abberufen true = .besteht ∧ anmeldungDurchAusgeschiedenen17 .zurueckgetreten true = .besteht ∧
    anmeldungDurchAusgeschiedenen17 .zurueckgetreten false = .nichtGeregelt ∧
    anmeldungDurchAusgeschiedenen17 .nochNichtWirksamBestellt true = .nichtGeregelt ∧
    anmeldungDurchAusgeschiedenen17 .andererGrund true = .nichtGeregelt ∧
    mangelEntgegenhaltbar17 true .nein = .ausgeschlossen ∧ mangelEntgegenhaltbar17 true .ja = .nichtGeregelt ∧
    mangelEntgegenhaltbar17 true .offen = .offen ∧ mangelEntgegenhaltbar17 false .nein = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung (§ 17 Abs 1 Satz 2, RS0107656):** Beim Erlöschen durch Rücktritt verlangt die Rechtsprechung die Vorlage der Rücktrittserklärung, der Wortlaut des Satzes 2 regelt den Nachweis beim Erlöschen nicht. Bei Bestellung und Änderung stimmen beide überein. -/
theorem nachweis17_wortlaut_und_rechtsprechung :
    nachweisPflicht17 false .erloeschen true = .nichtGeregelt ∧ nachweisPflicht17 true .erloeschen true = .besteht ∧
    nachweisPflicht17 true .erloeschen false = .nichtGeregelt ∧
    nachweisPflicht17 false .neuerGeschaeftsfuehrer false = .besteht ∧ nachweisPflicht17 true .aenderung false = .besteht := by decide

end AustrianLawLean.GmbHG.Geschaeftsfuehrer15
