import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungFristen

/-!
# Abschlussprüfung: Pflicht, Gegenstand, Bestellung und Höchstlaufzeit (§§ 268, 269, 269a, 270, 270a UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 268 (`NOR40275571`), § 269 (`NOR40275572`), § 269a (`NOR40275573`), § 270 (`NOR40275574`), § 270a (`NOR40181541`).

Vierter Abschnitt, Erster Titel (Abschlussprüfung und Prüfung der Nachhaltigkeitsberichterstattung), erster Teil. Modelliert sind die Prüfungspflicht (§ 268 Abs 1 und 2), wer prüfen darf und welche Vorschriften für Prüfer der
Nachhaltigkeitsberichterstattung und unabhängige Erbringer gelten (§ 268 Abs 3 und 4), der Gegenstand der Prüfung (§ 269), die Bestellung mit dem gerichtlichen Verfahren des § 270 Abs 3 (Schwellen, Monatsfrist, Widerspruch,
Aktionärsvoraussetzung, Vermerk), die gerichtliche Bestellung nach Abs 4, die Kündigung nach Abs 6 und die Höchstlaufzeit nach § 270a. Wiederverwendet sind `Rechnungslegung.Klasse`, `RechnungslegungFristen.rechtzeitigBis` und
`spaetesterTag` sowie der Baustein `RechnungslegungBausteine.befugnis`; keine eigene Rückrechnung.

Zitate:
* **§ 268 UGB:**
  * § 268 Abs 1 Satz 1: „Der Jahresabschluss von Kapitalgesellschaften mit Ausnahme von kleinen Gesellschaften mit beschränkter Haftung (§ 221 Abs. 1), die nicht auf Grund gesetzlicher Vorschriften einen Aufsichtsrat haben müssen, und der Konzernabschluss von Kapitalgesellschaften sind durch einen Abschlussprüfer zu prüfen, bevor sie dem Aufsichtsrat vorgelegt werden.“
  * § 268 Abs 1 Satz 2: „Der Abschlussprüfer hat ferner“
  * § 268 Abs 1 Z 1: „zu prüfen und ein Urteil darüber abzugeben, ob der Lagebericht (Konzernlagebericht) mit dem Abschluss des betreffenden Geschäftsjahres in Einklang steht und ob der Lagebericht (Konzernlagebericht) nach den geltenden rechtlichen Anforderungen, ausgenommen die Anforderungen an die Nachhaltigkeitsberichterstattung, aufgestellt wurde und“
  * § 268 Abs 1 Z 2 Satz 1: „gegebenenfalls zu prüfen und ein Urteil auf der Grundlage eines Auftrags zur Erlangung begrenzter Prüfungssicherheit darüber abzugeben, ob die Nachhaltigkeitsberichterstattung mit den gesetzlichen Anforderungen übereinstimmt, einschließlich“
  * § 268 Abs 1 Z 2 lit a: „der Übereinstimmung mit den Standards für die Nachhaltigkeitsberichterstattung,“
  * § 268 Abs 1 Z 2 lit b: „der Durchführung des Verfahrens zur Ermittlung von Informationen, über die nach diesen Standards zu berichten ist,“
  * § 268 Abs 1 Z 2 lit c: „der Einhaltung der Anforderung zur Auszeichnung der Nachhaltigkeitsberichterstattung und“
  * § 268 Abs 1 Z 2 lit d: „der Einhaltung der Anforderungen an die Berichterstattung nach Art. 8 der Taxonomie-Verordnung;“
  * § 268 Abs 1 Z 3: „zu erklären, ob im Licht der bei der Prüfung gewonnenen Erkenntnisse und des gewonnenen Verständnisses über das Unternehmen (die Gruppe) und sein (ihr) Umfeld wesentliche fehlerhafte Angaben im Lagebericht (Konzernlagebericht) festgestellt wurden, wobei auf die Art dieser fehlerhaften Angaben einzugehen ist.“
  * § 268 Abs 2 Satz 1: „Hat die erforderliche Prüfung nicht stattgefunden, so kann der Jahresabschluss nicht festgestellt werden.“
  * § 268 Abs 2 Satz 2: „Umstände, die in einem Verfahren nach § 270 Abs. 3 geltend gemacht werden können, hindern die Gültigkeit der Prüfung nur, wenn ein solches Verfahren zur Bestellung eines anderen Abschlussprüfers geführt hat.“
  * § 268 Abs 3 Satz 1: „Abschlussprüfer (Konzernabschlussprüfer) können Wirtschaftsprüfer oder Wirtschaftsprüfungsgesellschaften sein.“
  * § 268 Abs 3 Satz 2: „Es ist zulässig, dass andere Wirtschaftsprüfer oder andere Wirtschaftsprüfungsgesellschaften als diejenigen, die die Abschlussprüfung durchführen, das Urteil nach Abs. 1 Z 2 in einem Zusicherungsvermerk (§ 274a) abgeben (Prüfer der Nachhaltigkeitsberichterstattung).“
  * § 268 Abs 3 Satz 3: „Für die Prüfer der Nachhaltigkeitsberichterstattung gelten in diesen Fällen die Bestimmungen dieses Titels für Abschlussprüfer mit Ausnahme von § 270a, § 271a, von § 273, soweit er sich nur auf die Abschlussprüfung bezieht, und von § 274.“
  * § 268 Abs 4 Satz 1: „Sobald die gesetzlichen Voraussetzungen dafür vorliegen, dass in Österreich niedergelassene unabhängige Erbringer von Prüfungsleistungen Anforderungen unterliegen, die den in der Richtlinie 2006/43/EG über Abschlussprüfungen von Jahresabschlüssen und konsolidierten Abschlüssen, zur Änderung der Richtlinien 78/660/EWG und 83/349/EWG des Rates und zur Aufhebung der Richtlinie 84/253/EWG des Rates, ABl. Nr. L 157 vom 09.06.2006 S. 87, zuletzt geändert durch die Richtlinie (EU) 2022/2464, ABl. Nr. L 322 vom 16.12.2022 S. 15 (im Folgenden: Abschlussprüfungs-Richtlinie) festgelegten Anforderungen hinsichtlich der Prüfung der Nachhaltigkeitsberichterstattung gleichwertig sind, können solche unabhängigen Erbringer von Prüfungsleistungen das Urteil nach Abs. 1 Z 2 abgeben.“
  * § 268 Abs 4 Satz 2: „Insbesondere die Anforderungen an Folgendes müssen gleichwertig sein:“
  * § 268 Abs 4 Z 1: „Ausbildung und Eignungsprüfung, um sicherzustellen, dass unabhängige Erbringer von Prüfungsleistungen das erforderliche Fachwissen auf dem Gebiet der Nachhaltigkeitsberichterstattung und deren Prüfung erwerben;“
  * § 268 Abs 4 Z 2: „kontinuierliche Fortbildung;“
  * § 268 Abs 4 Z 3: „Qualitätssicherungssysteme;“
  * § 268 Abs 4 Z 4: „Berufsgrundsätze, Unabhängigkeit, Unparteilichkeit, Verschwiegenheit und Berufsgeheimnis;“
  * § 268 Abs 4 Z 5: „Bestellung und Abberufung;“
  * § 268 Abs 4 Z 6: „Untersuchungen und Sanktionen;“
  * § 268 Abs 4 Z 7: „die Organisation der Arbeit des unabhängigen Erbringers von Prüfungsleistungen, insbesondere im Hinblick auf notwendige Mittel und Personal sowie die Führung von Mandantendateien und Akten, und“
  * § 268 Abs 4 Z 8: „die Meldung von Unregelmäßigkeiten.“
  * § 268 Abs 4 Schlussteil: „Die Bestimmungen dieses Titels gelten mit Ausnahme von § 270a und § 271a, von § 273, soweit er sich nur auf die Abschlussprüfung bezieht, und von § 274 auch für unabhängige Erbringer von Prüfungsleistungen.“
* **§ 269 UGB:**
  * § 269 Abs 1 Satz 1: „Die Prüfung des Jahresabschlusses und des Konzernabschlusses hat sich darauf zu erstrecken, ob die gesetzlichen Vorschriften und ergänzende Bestimmungen des Gesellschaftsvertrags oder der Satzung beachtet worden sind.“
  * § 269 Abs 1 Satz 2: „In die Prüfung des Jahresabschlusses ist die Buchführung einzubeziehen.“
  * § 269 Abs 1a: „Für die Abschlussprüfung von Gesellschaften von öffentlichem Interesse im Sinn des § 189a Z 1 lit. a und lit. d gelten die Bestimmungen des Ersten Titels des Vierten Abschnitts, soweit nicht die Verordnung (EU) Nr. 537/2014 über spezifische Anforderungen an die Abschlussprüfung bei Unternehmen von öffentlichem Interesse und zur Aufhebung des Beschlusses 2005/909/EG, ABl. Nr. L 158 vom 27.05.2014 S. 77, in der Fassung der Berichtigung ABl. Nr. L 170 vom 11.06.2014 S. 66, anzuwenden ist.“
  * § 269 Abs 2 Satz 1: „Der Konzernabschlussprüfer trägt in Bezug auf den Konzernabschluss die volle Verantwortung für den Bestätigungsvermerk zum Konzernabschluss sowie gegebenenfalls für den zusätzlichen Bericht an den Prüfungsausschuss gemäß Art. 11 der Verordnung (EU) Nr. 537/2014, in Bezug auf die konsolidierte Nachhaltigkeitsberichterstattung für den Zusicherungsvermerk darüber.“
  * § 269 Abs 2 Satz 2: „Er hat auch die im Konzernabschluss zusammengefassten Jahresabschlüsse daraufhin zu prüfen, ob sie den Grundsätzen ordnungsmäßiger Buchführung entsprechen und ob die für die Übernahme in den Konzernabschluss maßgeblichen Vorschriften beachtet worden sind.“
  * § 269 Abs 2 Satz 3: „Dasselbe gilt für die in die konsolidierte Nachhaltigkeitsberichterstattung zusammengefassten Einzelberichte.“
  * § 269 Abs 2 Satz 4: „Wenn in den Konzernabschluss einbezogene Unternehmen von anderen Abschlussprüfern geprüft werden, hat der Konzernabschlussprüfer deren Tätigkeit in geeigneter Weise zu überwachen, soweit dies für die Prüfung des Konzernabschlusses oder der konsolidierten Nachhaltigkeitsberichterstattung maßgeblich ist.“
  * § 269 Abs 3: „Gegenstand der Abschlussprüfung ist auch, ob ein nach § 243c oder § 267b erforderlicher Corporate Governance-Bericht aufgestellt worden ist.“
  * § 269 Abs 4 Satz 1: „Werden der Jahresabschluss, der Konzernabschluss, der Lagebericht oder der Konzernlagebericht nach Vorlage des Prüfungsberichts geändert, so ist die Änderung dem Abschlussprüfer bekanntzugeben, der sie mit ihren Auswirkungen zu prüfen hat.“
  * § 269 Abs 4 Satz 2: „Über das Ergebnis der Prüfung ist zu berichten; der Bestätigungsvermerk und gegebenenfalls der Zusicherungsvermerk sind entsprechend zu ergänzen und erforderlichenfalls zu ändern.“
  * § 269 Abs 5: „Die Abschlussprüfung umfasst keine Zusicherung des künftigen Fortbestands der geprüften Gesellschaft oder der Wirtschaftlichkeit oder Wirksamkeit der bisherigen oder zukünftigen Geschäftsführung.“
* **§ 269a UGB:**
  * § 269a: „Wenn und soweit die Europäische Kommission internationale Prüfungsstandards übernommen hat, sind Abschlussprüfungen und Prüfungen der Nachhaltigkeitsberichterstattung unter Beachtung dieser Grundsätze durchzuführen.“
* **§ 270 UGB:**
  * § 270 Abs 1 Satz 1: „Die Gesellschafter wählen den oder die Abschlussprüfer des Jahresabschlusses und gegebenenfalls der Nachhaltigkeitsberichterstattung; die Gesellschafter des Mutterunternehmens wählen den oder die Abschlussprüfer des Konzernabschlusses und gegebenenfalls der konsolidierten Nachhaltigkeitsberichterstattung.“
  * § 270 Abs 1 Satz 2: „Wenn ein Aufsichtsrat besteht, hat dieser einen Wahlvorschlag zu erstatten.“
  * § 270 Abs 1 Satz 3: „Eine Vereinbarung, die die Wahlmöglichkeiten auf bestimmte Kategorien oder Listen von Abschlussprüfern beschränkt, ist nichtig.“
  * § 270 Abs 1 Satz 4: „Die Aufsichtsratsmitglieder sind zur Teilnahme an der Hauptversammlung (Generalversammlung), die über die Bestellung des Abschlussprüfers oder der Abschlussprüfer zu entscheiden hat, einzuladen.“
  * § 270 Abs 1 Satz 5: „Der oder die Abschlussprüfer soll bzw. sollen jeweils vor Ablauf des Geschäftsjahrs gewählt werden, auf das sich seine bzw. ihre Prüfungstätigkeit erstreckt.“
  * § 270 Abs 1 Satz 6: „Der Aufsichtsrat hat unverzüglich nach der Wahl mit dem oder den gewählten Prüfer bzw. Prüfern den Vertrag über die Durchführung der Abschlussprüfung und gegebenenfalls der Prüfung der Nachhaltigkeitsberichterstattung abzuschließen und das Entgelt zu vereinbaren.“
  * § 270 Abs 1 Satz 7: „Falls kein Aufsichtsrat besteht, wird die Gesellschaft durch ihre gesetzlichen Vertreter vertreten.“
  * § 270 Abs 1 Satz 8: „Das Entgelt hat in einem angemessenen Verhältnis zu den Aufgaben der Prüfer und dem voraussichtlichen Umfang der Prüfung zu stehen.“
  * § 270 Abs 1 Satz 9: „Der Prüfungsvertrag und die Höhe des vereinbarten Entgelts dürfen an keinerlei Voraussetzungen oder Bedingungen geknüpft werden und nicht davon abhängen, ob der Prüfer neben der Prüfungstätigkeit zusätzliche Leistungen für die geprüfte Gesellschaft erbringt.“
  * § 270 Abs 1a Satz 1: „Ein Wirtschaftsprüfer oder eine Wirtschaftsprüfungsgesellschaft, der oder die in einen Wahlvorschlag aufgenommen werden soll, hat vor Erstattung dieses Wahlvorschlags durch den Aufsichtsrat beziehungsweise vor der Wahl durch die Gesellschafter eine nach Leistungskategorien gegliederte Aufstellung über das für das vorangegangene Geschäftsjahr von der Gesellschaft erhaltene Entgelt vorzulegen und über seine (ihre) Einbeziehung in das durch das Abschlussprüfer-Aufsichtsgesetz (APAG), BGBl. I Nr. 83/2016, eingerichtete System der externen Qualitätssicherung und die aufrechte Registrierung zu berichten.“
  * § 270 Abs 1a Satz 2: „Darüber hinaus hat er (sie) alle Umstände darzulegen und zu dokumentieren, die seine (ihre) Befangenheit oder Ausgeschlossenheit begründen könnten sowie jene Schutzmaßnahmen, die getroffen worden sind, um eine unabhängige und unbefangene Prüfung sicherzustellen.“
  * § 270 Abs 1a Satz 3: „Sofern aufgrund gesetzlicher Verpflichtung ein Prüfungsausschuss besteht, ist diesem schriftlich zu berichten.“
  * § 270 Abs 2 Satz 1: „Als Abschlußprüfer des Konzernabschlusses gilt, wenn kein anderer Prüfer bestellt wird, der Prüfer als bestellt, der für die Prüfung des in den Konzernabschluß einbezogenen Jahresabschlusses des Mutterunternehmens bestellt worden ist, wenn er die Voraussetzungen gemäß § 268 Abs. 3 erfüllt.“
  * § 270 Abs 2 Satz 2: „Erfolgt die Einbeziehung auf Grund eines Zwischenabschlusses, so gilt, wenn kein anderer Prüfer bestellt wird, der Prüfer als bestellt, der für die Prüfung des letzten vor dem Konzernabschlußstichtag aufgestellten Jahresabschlusses des Mutterunternehmens bestellt worden ist.“
  * § 270 Abs 3 Satz 1: „Auf Antrag der gesetzlichen Vertreter, des Aufsichtsrats, von Gesellschaftern, deren Anteile zusammen fünf Prozent der Stimmrechte oder des Nennkapitals oder den anteiligen Betrag von 350 000 Euro erreichen, oder der Abschlussprüferaufsichtsbehörde, hat der zur Ausübung der Gerichtsbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen nach Anhörung der Beteiligten und des gewählten Prüfers einen anderen Abschlussprüfer zu bestellen, wenn dies aus einem in der Person des gewählten Prüfers liegenden wichtigen Grund geboten erscheint, insbesondere wenn ein Ausschlussgrund vorliegt oder sonst die Besorgnis einer Befangenheit besteht.“
  * § 270 Abs 3 Satz 2: „Der Antrag ist binnen einem Monat nach dem Tag der Wahl des Abschlussprüfers zu stellen; Gesellschafter können den Antrag nur stellen, wenn sie gegen die Wahl des Abschlussprüfers bei der Beschlussfassung Widerspruch erklärt haben.“
  * § 270 Abs 3 Satz 3: „Wird ein Ausschluss- oder Befangenheitsgrund erst nach der Wahl bekannt oder tritt er erst nach der Wahl ein, ist der Antrag binnen einem Monat nach dem Tag zu stellen, an dem der Antragsberechtigte Kenntnis davon erlangt hat oder ohne grobe Fahrlässigkeit hätte erlangen können.“
  * § 270 Abs 3 Satz 4: „Stellen Aktionäre den Antrag, so haben sie glaubhaft zu machen, dass sie seit mindestens drei Monaten vor dem Tag der Hauptversammlung Inhaber der Aktien sind.“
  * § 270 Abs 3 Satz 5: „Zur Glaubhaftmachung genügt eine eidesstättige Erklärung vor einem Notar.“
  * § 270 Abs 3 Satz 6: „Unterliegt die Gesellschaft einer staatlichen Aufsicht, so kann auch die Aufsichtsbehörde den Antrag stellen.“
  * § 270 Abs 3 Satz 7: „Der Antrag kann nach Erteilung des Bestätigungsvermerks oder Zusicherungsvermerks, im Fall einer Nachtragsprüfung nach § 269 Abs. 4 nach Ergänzung dieser Vermerke, nicht mehr gestellt werden.“
  * § 270 Abs 3 Satz 8: „Wegen eines Verstoßes gegen §§ 271 Abs. 1 bis 5, 271a oder 271b kann weder eine Nichtigkeits- noch eine Anfechtungsklage erhoben werden.“
  * § 270 Abs 3a Satz 1: „Gesellschafter einer großen Gesellschaft, die zur Nachhaltigkeitsberichterstattung verpflichtet ist, und deren Anteile zusammen fünf Prozent der Stimmrechte oder des Nennkapitals erreichen, können schriftlich verlangen, dass in der nächsten Gesellschafterversammlung ein Beschluss darüber gefasst wird, ob eine akkreditierte dritte Partei, die nicht derselben Prüfungsgesellschaft oder demselben Netzwerk wie der Abschlussprüfer angehört, der die Abschlussprüfung vornimmt, einen Bericht über bestimmte Bestandteile der Nachhaltigkeitsberichterstattung ausarbeitet und dass dieser Bericht der Gesellschafterversammlung zur Verfügung gestellt wird.“
  * § 270 Abs 3a Satz 2: „Stellen Aktionäre den Antrag, müssen sie seit mindestens drei Monaten vor der Antragstellung Inhaber der Aktien sein; § 109 Abs. 2 AktG ist anzuwenden.“
  * § 270 Abs 4 Satz 1: „Ist der Abschlußprüfer bis zum Ablauf des Geschäftsjahrs nicht gewählt worden, so hat der für den Sitz des Mutterunternehmens zuständige, zur Ausübung der Gerichtsbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen auf Antrag der gesetzlichen Vertreter, mindestens zweier Mitglieder des Aufsichtsrats oder eines Gesellschafters den Abschlußprüfer zu bestellen.“
  * § 270 Abs 4 Satz 2: „Gleiches gilt, wenn ein gewählter Abschlußprüfer den Abschluss des Prüfungsvertrags abgelehnt hat, weggefallen ist oder am rechtzeitigen Abschluß der Prüfung verhindert ist und ein anderer Abschlußprüfer nicht gewählt worden ist.“
  * § 270 Abs 4 Satz 3: „Die gesetzlichen Vertreter sind verpflichtet, den Antrag zu stellen.“
  * § 270 Abs 4 Satz 4: „Die Bestellung des Abschlußprüfers ist unanfechtbar.“
  * § 270 Abs 5: „Der vom Gericht bestellte Abschlußprüfer hat Anspruch auf Ersatz der notwendigen baren Auslagen und auf angemessene Entlohnung für seine Tätigkeit.“
  * § 270 Abs 6 Satz 1: „Der Abschlußprüfer kann den Prüfungsvertrag nur aus wichtigem Grund kündigen.“
  * § 270 Abs 6 Satz 2: „Als wichtiger Grund ist es nicht anzusehen, wenn Meinungsverschiedenheiten zwischen Gesellschaft und Abschlußprüfer bestehen.“
  * § 270 Abs 6 Satz 3: „Die Kündigung bedarf der Schriftform und ist zu begründen.“
  * § 270 Abs 6 Satz 4: „Der Abschlußprüfer hat über das Ergebnis seiner bisherigen Prüfung zu berichten.“
  * § 270 Abs 6 Satz 5: „§ 273 ist entsprechend anzuwenden.“
  * § 270 Abs 6 Satz 6: „Die zu prüfende Gesellschaft kann den Prüfungsvertrag nicht kündigen.“
  * § 270 Abs 6 Satz 7: „Liegt auf Seiten des Prüfers ein wichtiger Grund vor, der seine Abberufung rechtfertigt, so ist Abs. 3 entsprechend anzuwenden.“
  * § 270 Abs 7 Satz 1: „Kündigt der Abschlussprüfer den Prüfungsvertrag gemäß Abs. 6 oder wird dieser aus anderen Gründen beendet, so ist ein Abschlussprüfer von den Gesellschaftern unverzüglich zu wählen.“
  * § 270 Abs 7 Satz 2: „Der bisherige Abschlußprüfer hat seinen Bericht unverzüglich dem Vorstand und den Mitgliedern des Aufsichtsrats vorzulegen.“
* **§ 270a UGB:**
  * § 270a Satz 1: „Sofern bei Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d die fortlaufende Bestellung des Abschlussprüfers erstmalig für ein Geschäftsjahr erfolgt ist, das zwischen dem 17. Juni 2003 und dem 15. Juni 2014 begonnen hat, so verlängert sich die Höchstlaufzeit seiner fortlaufenden Bestellung gemäß Art. 17 Abs. 1 Unterabs.“
  * § 270a Satz 2: „2 der Verordnung (EU) Nr. 537/2014,“
  * § 270a Z 1 Satz 1: „auf 20 Jahre, wenn der Wahl für das erste nach dem 16. Juni 2016 beginnende zu prüfende Geschäftsjahr, mit dem die Höchstlaufzeit des Art. 17 Abs. 1 Unterabs.“
  * § 270a Z 1 Satz 2: „2 der Verordnung (EU) Nr. 537/2014 überschritten ist, ein im Einklang mit Art. 16 Abs. 2 bis 5 dieser Verordnung durchgeführtes öffentliches Ausschreibungsverfahren vorausgeht;“
  * § 270a Z 2 Satz 1: „auf 24 Jahre, wenn ab dem ersten nach dem 16. Juni 2016 beginnenden zu prüfenden Geschäftsjahr, mit welchem die Höchstlaufzeit des Art. 17 Abs. 1 Unterabs.“
  * § 270a Z 2 Satz 2: „2 der Verordnung (EU) Nr. 537/2014 überschritten ist, mehrere Abschlussprüfer gemeinsam bestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 268 (0 Treffer), § 269 (3 Treffer), § 269a (0 Treffer), § 270 (0 Treffer), § 270a (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 269, OGH **RS0130434** (`ECLI:AT:OGH0002:2015:RS0130434`, 8Ob93/14f; 6Ob207/20i; 8Ob111/24t; 2025-03-28): »Die Beurteilung, ob eine Abschlussprüfung lege artis durchgeführt wurde, ist eine quaestio mixta, die sowohl Tatsachen- als auch Rechtselemente enthält. Was konkret von einem gewissenhaften Abschlussprüfer zu fordern ist, hängt von den Umständen des Einzelfalls ab und ist aus Sinn und Zweck der gesetzlichen Abschlussprüfung abzuleiten. Die einzufordernde Sorgfalt bemisst sich nach der aus objektiver Sicht zu beurteilenden Verkehrsauffassung. Maßgeblich ist, welcher Prüfungsstandard normativ geboten ist, um dem gesetzlichen Zweck der Abschlussprüfung gerecht zu werden.« Einordnung: Die Sorgfalt des Abschlussprüfers (lege artis) ist eine quaestio mixta, die von den Umständen des Einzelfalls und der Verkehrsauffassung abhängt; eine Rechnung daraus ergibt sich nicht. Nicht modelliert; die Sorgfaltsfrage bleibt im Modell eine `Wertung` an den Stellen, an denen sie eine Rolle spielt (hier nicht).
* § 269, OGH **RS0130435** (`ECLI:AT:OGH0002:2015:RS0130435`, 8Ob93/14f; 8Ob144/24w; 2025-02-27): »Ohne einen konkreten Anfangsverdacht ist ein Abschlussprüfer nicht verpflichtet, der bloßen Möglichkeit von kriminellen Vorgängen nachzuspüren. Eine sorgfältige Abschlussprüfung führt aber sehr wohl zur Aufdeckung von Fehlern oder Unregelmäßigkeiten des Rechnungswesens und Schwächen einer Unternehmensstruktur, also Umständen, die Malversationen erst ermöglichen oder zumindest erleichtern. Zwar kann nicht schlechthin jeder bei der Bilanzprüfung unterlaufene Fehler eine Haftung des Prüfers für Drittschäden begründen, wohl aber Fehler, die schon ex ante beurteilt geeignet waren, das verwirklichte Anleger- oder Kreditgeberrisiko zu erhöhen. Ist die mit dem Bestätigungsvermerk des Prüfers versehene Unternehmensinformation objektiv unrichtig, weil das Rechnungswesen in Wahrheit nur mangelhaft geprüft wurde und der Jahresabschluss ein verzerrtes Bild der Lage der Gesellschaft vermittelt, liegt eine Steigerung des Risikos für potentielle Anleger oder Kreditgeber auf der Hand. Es besteht dann nicht nur die allgemeine Gefahr, dass negative wirtschaftliche Entwicklungen nicht rechtzeitig erkannt werden, sondern es steigt - gerade wenn es um Finanzanlagen geht - wesentlich auch das Risiko unentdeckter krimineller Machenschaften.« Einordnung: Ohne konkreten Anfangsverdacht keine Pflicht, der bloßen Möglichkeit krimineller Vorgänge nachzuspüren. Modelliert als `Gegenstand.nachforschungOhneAnfangsverdacht`: `some false` in `umfasst`. Der weitere Teil (Haftung für Drittschäden bei Fehlern, die das Anlegerrisiko erhöhen) betrifft § 275 und ist nicht modelliert.
* § 269, OGH **RS0128600** (`ECLI:AT:OGH0002:2012:RS0128600`, 2Ob125/12i; 2012-11-29): »Es ist nicht Aufgabe des Abschlussprüfers, Grundstücksbewertungen von Immobiliensachverständigen zu überprüfen.« Einordnung: Keine Aufgabe des Abschlussprüfers, Grundstücksbewertungen von Immobiliensachverständigen zu überprüfen. Modelliert als `Gegenstand.grundstuecksbewertung`: `some false` in `umfasst`.

## Spannungen

**Wortlautfragen** (zu den Normen selbst gibt es nur die oben genannten Rechtssätze):
* § 268 Abs 1 Satz 1: Die Ausnahme für „kleinen Gesellschaften mit beschränkter Haftung (§ 221 Abs. 1)“ betrifft nach dem Wortlaut nur die GmbH; die Größenklassen `Klasse.klein` und `Klasse.kleinst` gelten beide als klein im Sinn des § 221 Abs 1 (Kleinstgesellschaften sind kleine Gesellschaften).
* § 268 Abs 2 Satz 2: „hindern die Gültigkeit der Prüfung nur, wenn …“: „nur wenn“ ist eine notwendige Bedingung; hat ein Verfahren zu einem anderen Prüfer geführt, sagt der Satz nicht, ob die Prüfung ungültig ist (`hindertGueltigkeit` ergibt `offen`, nicht `ja`).
* § 268 Abs 3 Satz 1 und 2 („können … sein“, „ist zulässig“): Sie nennen die Zulässigkeit, schließen andere Personen nicht aus; das Modell gibt `none` für andere.
* § 269 Abs 1a: „soweit nicht die Verordnung (EU) Nr. 537/2014 … anzuwenden ist“ ist als Vorrang der Verordnung (Bool) gelesen; wo im Einzelnen die Verordnung vorgeht, ist nicht Gegenstand dieses Moduls.
* § 270 Abs 3 Satz 1: „erreichen“ heißt mindestens fünf Prozent (50 Promille) oder 350 000 Euro; ob der Betrag „anteilig“ am Nennkapital oder am Kurswert gemeint ist, sagt der Satz nicht (Eingabe in Cent).
* § 270 Abs 3 Satz 2 und 3: „binnen einem Monat nach dem Tag“ ist vorwärts mit der Klemmregel des § 902 ABGB (`Datum.plusMonate`) gerechnet; endet die Frist an einem freien Tag, rückt das Ende auf den nächsten Werktag (Art 5 EuFrÜb, OGH RS0017550; `offen` nur am Karfreitag). Satz 3 gilt nach seinem Wortlaut für Gründe, die „erst nach der Wahl“ bekannt wurden oder eintraten.
* § 270 Abs 3 Satz 4: „seit mindestens drei Monaten vor dem Tag der Hauptversammlung“ ist als zurückgerechnete Frist (`spaetesterTag`) gelesen; der Tag der Aktienübernahme darf nicht nach dem spätesten Tag liegen.
* § 270 Abs 3a Satz 2: „seit mindestens drei Monaten vor der Antragstellung“ ebenso mit dem Tag der Antragstellung.
* § 270a: Sind sowohl die Voraussetzung der Z 1 (öffentliche Ausschreibung) als auch die der Z 2 (gemeinsame Bestellung mehrerer Prüfer) erfüllt, sagt der Text nicht, ob 20 oder 24 Jahre gelten (`Laufzeit.offen`). Die Sätze 1 und 2 des Vorspanns und der Ziffern sind durch die Verweise auf Art. 17 Abs. 1 Unterabs. 2 der Verordnung (EU) Nr. 537/2014 getrennt; das Modell liest sie als einen Zusammenhang.

## Befunde

* **Prüfungspflicht (`abschlussPruefungspflicht`, `pruefung_pflicht_beispiele`, `aufgabe`, `pruefung_aufgaben`, `feststellbar`, `hindertGueltigkeit`, `pruefung_feststellung`):** Die Ausnahme verlangt GmbH, klein und keinen gesetzlichen Aufsichtsrat; fehlt eines, ist zu prüfen. Ohne die erforderliche Prüfung ist die Feststellung ausgeschlossen. Z 2 gilt nur bei einer Nachhaltigkeitsberichterstattung.
* **Prüfer und Titelgeltung (`kannAbschlusspruefer`, `zusicherungDurchAnderenZulaessig`, `pruefung_eignung`, `titelAnwendbar`, `pruefung_titel_beispiele`, `alleGleichwertig`, `erbringerDarfUrteilAbgeben`, `pruefung_erbringer_beispiele`, `pruefung_erbringer_monoton`):** Für Prüfer der Nachhaltigkeitsberichterstattung und unabhängige Erbringer gelten die Vorschriften mit Ausnahme von §§ 270a, 271a, 274 und des nur auf die Abschlussprüfung bezogenen § 273. Die Gleichwertigkeit verlangt alle acht Anforderungen.
* **Gegenstand (`umfasst`, `pruefung_gegenstand_beispiele`, `ueberwachungspflicht`, `pruefung_ueberwachung_beispiele`, `pruefung_ueberwachung_monoton`, `nachtragspruefungPflicht`, `titelGiltFuerOeffentlichesInteresse`, `standardsAnzuwenden`):** Fortbestand, Wirtschaftlichkeit, Nachforschung ohne Anfangsverdacht und Grundstücksbewertungen gehören nicht zur Prüfung (`some false`); Buchführung nur beim Jahresabschluss.
* **Wahl und Vertrag (`waehler`, `wahlvorschlagPflicht`, `beschraenkungsvereinbarungWirksam`, `aufsichtsratEinzuladen`, `vertragsabschluss`, `entgeltvereinbarungZulaessig`, `pruefung_wahl_beispiele`, `pruefung_entgelt_monoton`, `vorlagePflicht`, `pruefung_vorlage`, `konzernpruefergiltAlsBestellt`, `pruefung_konzernpruefer`):** Pflichten, die an das Bestehen eines Aufsichtsrats oder Prüfungsausschusses anknüpfen, entfallen ohne diesen.
* **Antrag nach Abs 3 (`schwelleErreicht`, `antragsberechtigt`, `antragRechtzeitig`, `aktionaersvoraussetzung`, `antragZulaessig`, `gerichtBestelltAnderen`, `pruefung_schwelle_grenzen`, `pruefung_antrag_beispiele`, `pruefung_bestellung_beispiele`, `pruefung_bestellung_monoton`, `klageWegenVerstoss`, `pruefung_klage`, `drittberichtVerlangen`, `pruefung_drittbericht`):** Beidseitig an den Grenzen: 49 und 50 Promille, 34 999 999 und 35 000 000 Cent, Monatsfrist (Wahl am 10. 6. 2027: Fristende Samstag, 10. 7.; am Samstag `ja`, bis Montag, 12. 7. `offen`, ab Dienstag, 13. 7. `nein`), 10. 3. und 11. 3. beim Aktionär. Ein Antrag nach Erteilung des Vermerks ist unzulässig, auch bei offenem wichtigem Grund.
* **Gerichtliche Bestellung und Kündigung (`gerichtlicheBestellung`, `antragspflichtDerVertreter`, `bestellungAnfechtbar`, `anspruchAufErsatzUndEntlohnung`, `pruefung_gericht_beispiele`, `wichtigerGrundKuendigung`, `pruefungsvertragKuendigen`, `pruefung_kuendigung_monoton`, `pruefung_kuendigung_beispiele`, `berichtBeiKuendigungPflicht`, `gesellschaftKannKuendigen`, `neuwahlUndBerichtPflicht`, `pruefung_beendigung`):** Ein einzelnes Aufsichtsratsmitglied genügt für den Antrag nicht (mindestens zwei); bloße Meinungsverschiedenheiten sind kein wichtiger Grund.
* **Höchstlaufzeit (`hoechstlaufzeit`, `Laufzeit`, `pruefung_laufzeit_beispiele`, `pruefung_laufzeit_fenster`, `pruefung_laufzeit_offen_nur_bei_beiden`):** 20 oder 24 Jahre nur im Fenster 17. 6. 2003 bis 15. 6. 2014 (beide Tage eingeschlossen); bei beiden Voraussetzungen `offen`.

**Annahmen:**
* Tatsachen (Rechtsform, Größenklasse, Aufsichtsrat, Daten) sind Eingaben; „wichtiger Grund“, „angemessenes Verhältnis“ und „maßgeblich“ sind `Wertung`. Beträge in Cent, Anteile in Promille.
* Die Prüfungspflicht einer Kapitalgesellschaft hängt hier nur von den Merkmalen des § 268 Abs 1 Satz 1 ab; Sonderregeln anderer Gesetze (Aufsichtsrat nach AktG, GmbHG) sind Eingabe (`gesetzlicherAufsichtsrat`).
* Eine Befugnis („kann“) ist nach dem Baustein `befugnis` gelesen: Die Voraussetzungen sind notwendig; das Ermessen ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (257 Mutanten, 252 gültig, 5 ungültig, alle 252 gültigen getötet, kein Überlebender). Alle 31 Sätze haben einen brechenden Mutanten. Die Beispiele `pruefung_mutationstest` (Antragsberechtigung je Antragsteller, Schwellen über jedes der drei Merkmale, Verlangen nach Abs 3a über Stimmrechte und Nennkapital je allein) wurden nach dem ersten Lauf (5 Überlebende) ergänzt.

## Nicht modelliert

* @nicht-modelliert p269/abs2/satz1: Zuweisung der Verantwortung („trägt in Bezug auf den Konzernabschluss die volle Verantwortung für den Bestätigungsvermerk zum Konzernabschluss“) ohne Tatbestand, Frist oder Zahl; eine Ja/Nein-Aussage ließe sich daraus nicht prüfen.
* @nicht-modelliert p270/abs1/satz5: Sollvorschrift („vor Ablauf des Geschäftsjahrs gewählt werden“) ohne Rechtsfolge; die Folge der nicht rechtzeitigen Wahl regelt Abs 4 (modelliert in `gerichtlicheBestellung`).
* @nicht-modelliert p270/abs6/satz5: Verweis: „§ 273 ist entsprechend anzuwenden.“ Der Inhalt liegt in § 273 (Modul `PruefungsberichtBestaetigungsvermerkHaftung`); hier gäbe es nur den Verweis.
* @nicht-modelliert p270/abs6/satz7: Verweis: Liegt auf Seiten des Prüfers ein wichtiger Grund für die Abberufung vor, ist Abs 3 entsprechend anzuwenden. Das Verfahren ist in Abs 3 modelliert (`antragZulaessig`, `gerichtBestelltAnderen`); der Satz ordnet nur seine entsprechende Anwendung an.
* Der Inhalt der Prüfung im Einzelnen (Prüfungsmaßstab, Sorgfalt) und die Haftung (§ 275); die Sorgfaltsfrage ist nach RS0130434 eine quaestio mixta und nicht berechenbar.
* Das gerichtliche Verfahren im Übrigen (Anhörung der Beteiligten, Verfahren außer Streitsachen, Zuständigkeit des Gerichtshofs erster Instanz) und die Vertretung der Gesellschaft im Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 268, 269, 269a, 270, 270a UGB (Abschlussprüfung: Pflicht, Gegenstand, Bestellung, Antrag, Kündigung, Höchstlaufzeit; RS0130435, RS0128600) | `pruefung_pflicht_beispiele`, `pruefung_titel_beispiele`, `pruefung_gegenstand_beispiele`, `pruefung_schwelle_grenzen`, `pruefung_antrag_beispiele`, `pruefung_laufzeit_fenster`

namespace AustrianLawLean.UGB.AbschlusspruefungPflichtBestellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.RechnungslegungFristen (rechtzeitigBis spaetesterTag)

/-! ## § 268 Abs 1 und 2: Pflicht zur Abschlussprüfung -/

/-- § 268 Abs 1 Satz 1: Der Jahresabschluss von Kapitalgesellschaften ist zu prüfen, ausgenommen bei kleinen Gesellschaften mit beschränkter Haftung (§ 221 Abs. 1), die nicht aufgrund gesetzlicher Vorschriften einen
    Aufsichtsrat haben müssen. Klein im Sinn des § 221 Abs 1 sind auch die Kleinstgesellschaften (`Klasse.kleinst`, `Klasse.klein`). Die Ausnahme verlangt alle drei Merkmale (GmbH, klein, kein gesetzlicher Aufsichtsrat);
    fehlt eines, besteht die Prüfungspflicht. Der Konzernabschluss einer Kapitalgesellschaft ist immer zu prüfen.
    @key 10001702/p268/abs1/satz1 -/
def abschlussPruefungspflicht (kapitalgesellschaft istGmbH konzernabschluss gesetzlicherAufsichtsrat : Bool) (klasse : Klasse) : Bool :=
  kapitalgesellschaft &&
    (konzernabschluss || !(istGmbH && (klasse == Klasse.klein || klasse == Klasse.kleinst) && !gesetzlicherAufsichtsrat))

theorem pruefung_pflicht_beispiele :
    abschlussPruefungspflicht true true false false .klein = false ∧ abschlussPruefungspflicht true true false false .kleinst = false ∧
    abschlussPruefungspflicht true true false false .mittel = true ∧ abschlussPruefungspflicht true true false true .klein = true ∧
    abschlussPruefungspflicht true false false false .klein = true ∧ abschlussPruefungspflicht true true true false .klein = true ∧
    abschlussPruefungspflicht false true false false .gross = false := by decide

/-- Die Aufgaben des Abschlussprüfers neben der Prüfung des Abschlusses (Abs 1 Satz 2). -/
inductive Aufgabe where
  /-- Z 1: Urteil über Einklang und Aufstellung des Lageberichts (ohne Nachhaltigkeitsberichterstattung). -/
  | lageberichtUrteil
  /-- Z 2 lit a: Übereinstimmung der Nachhaltigkeitsberichterstattung mit den Standards. -/
  | nachhaltigkeitStandards
  /-- Z 2 lit b: Durchführung des Verfahrens zur Ermittlung der Informationen. -/
  | nachhaltigkeitVerfahren
  /-- Z 2 lit c: Einhaltung der Auszeichnungsanforderung. -/
  | nachhaltigkeitAuszeichnung
  /-- Z 2 lit d: Einhaltung der Berichterstattung nach Art. 8 der Taxonomie-Verordnung. -/
  | nachhaltigkeitTaxonomie
  /-- Z 3: Erklärung zu wesentlichen fehlerhaften Angaben im Lagebericht. -/
  | fehlerhafteAngabenErklaerung
  deriving DecidableEq, Repr

/-- § 268 Abs 1 Satz 2 Z 1 bis 3: Z 1 und Z 3 sind immer Aufgabe; Z 2 („gegebenenfalls“) nur, wenn es eine Nachhaltigkeitsberichterstattung zu prüfen gibt.
    @key 10001702/p268/abs1/satz2, 10001702/p268/abs1/z1, 10001702/p268/abs1/z2/satz1, 10001702/p268/abs1/z2/lita, 10001702/p268/abs1/z2/litb, 10001702/p268/abs1/z2/litc,
    @key 10001702/p268/abs1/z2/litd, 10001702/p268/abs1/z3 -/
def aufgabe (nachhaltigkeitsberichterstattungVorhanden : Bool) : Aufgabe → Bool
  | .lageberichtUrteil => true
  | .fehlerhafteAngabenErklaerung => true
  | _ => nachhaltigkeitsberichterstattungVorhanden

theorem pruefung_aufgaben :
    aufgabe false .lageberichtUrteil = true ∧ aufgabe false .fehlerhafteAngabenErklaerung = true ∧ aufgabe false .nachhaltigkeitStandards = false ∧
    aufgabe false .nachhaltigkeitTaxonomie = false ∧ aufgabe true .nachhaltigkeitStandards = true ∧ aufgabe true .nachhaltigkeitVerfahren = true ∧
    aufgabe true .nachhaltigkeitAuszeichnung = true ∧ aufgabe true .nachhaltigkeitTaxonomie = true := by decide

/-- § 268 Abs 2 Satz 1: Hat die erforderliche Prüfung nicht stattgefunden, kann der Jahresabschluss nicht festgestellt werden. Die Prüfung ist notwendig; fehlt sie bei Prüfungspflicht, ist die Feststellung
    ausgeschlossen (`nein`); sonst sagt der Satz nichts über die Feststellung (`offen`). Ist keine Prüfung erforderlich, regelt der Satz nichts.
    @key 10001702/p268/abs2/satz1 -/
def feststellbar (pruefungspflichtig geprueft : Bool) : Wertung :=
  if pruefungspflichtig && !geprueft then .nein else .offen

/-- § 268 Abs 2 Satz 2: Umstände, die im Verfahren nach § 270 Abs 3 geltend gemacht werden können, hindern die Gültigkeit der Prüfung nur, wenn ein solches Verfahren zur Bestellung eines anderen Abschlussprüfers
    geführt hat. Hat es nicht dazu geführt, hindert der Umstand die Gültigkeit nicht (`nein`); hat es dazu geführt, sagt der Satz nicht, ob die Prüfung ungültig ist (`offen`).
    @key 10001702/p268/abs2/satz2 -/
def hindertGueltigkeit (verfahrenFuehrteZuAnderemPruefer : Bool) : Wertung :=
  if verfahrenFuehrteZuAnderemPruefer then .offen else .nein

theorem pruefung_feststellung :
    feststellbar true false = .nein ∧ feststellbar true true = .offen ∧ feststellbar false false = .offen ∧
    hindertGueltigkeit false = .nein ∧ hindertGueltigkeit true = .offen := by decide

/-! ## § 268 Abs 3 und 4: Wer prüfen darf, welche Vorschriften gelten -/

/-- § 268 Abs 3 Satz 1: Abschlussprüfer können Wirtschaftsprüfer oder Wirtschaftsprüfungsgesellschaften sein. Der Satz benennt nur diese; er sagt nicht, dass andere ausgeschlossen sind (`none`).
    @key 10001702/p268/abs3/satz1 -/
def kannAbschlusspruefer (wirtschaftspruefer wirtschaftspruefungsgesellschaft : Bool) : Option Bool :=
  if wirtschaftspruefer || wirtschaftspruefungsgesellschaft then some true else none

/-- § 268 Abs 3 Satz 2: Andere Wirtschaftsprüfer oder Wirtschaftsprüfungsgesellschaften als die der Abschlussprüfung dürfen das Urteil nach Abs 1 Z 2 in einem Zusicherungsvermerk abgeben; für andere Personen
    sagt der Satz nichts (`none`).
    @key 10001702/p268/abs3/satz2 -/
def zusicherungDurchAnderenZulaessig (wirtschaftspruefer wirtschaftspruefungsgesellschaft andererAlsAbschlusspruefer : Bool) : Option Bool :=
  if (wirtschaftspruefer || wirtschaftspruefungsgesellschaft) && andererAlsAbschlusspruefer then some true else none

theorem pruefung_eignung :
    kannAbschlusspruefer true false = some true ∧ kannAbschlusspruefer false true = some true ∧ kannAbschlusspruefer false false = none ∧
    zusicherungDurchAnderenZulaessig true false true = some true ∧ zusicherungDurchAnderenZulaessig true false false = none ∧
    zusicherungDurchAnderenZulaessig false false true = none := by decide

/-- Wer eine Prüfung oder ein Urteil abgibt. -/
inductive Prueferart where
  /-- der Abschlussprüfer selbst. -/
  | abschlusspruefer
  /-- ein anderer Prüfer der Nachhaltigkeitsberichterstattung (Abs 3 Satz 2 und 3). -/
  | nachhaltigkeitspruefer
  /-- ein unabhängiger Erbringer von Prüfungsleistungen (Abs 4). -/
  | unabhaengigerErbringer
  deriving DecidableEq, Repr

/-- Die Vorschriften dieses Titels, für die Abs 3 Satz 3 und Abs 4 Ausnahmen kennen. -/
inductive Vorschrift where
  | p270a
  | p271a
  /-- § 273: ausgenommen nur, soweit er sich nur auf die Abschlussprüfung bezieht. -/
  | p273
  | p274
  /-- jede andere Vorschrift des Titels. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 268 Abs 3 Satz 3 und Abs 4 Schlussteil: Die Bestimmungen des Titels gelten für den Abschlussprüfer immer; für Prüfer der Nachhaltigkeitsberichterstattung und unabhängige Erbringer mit Ausnahme von § 270a, § 271a, § 274
    und von § 273, soweit er sich nur auf die Abschlussprüfung bezieht (`nurAbschlusspruefung`).
    @key 10001702/p268/abs3/satz3, 10001702/p268/abs4/s1 -/
def titelAnwendbar (art : Prueferart) (v : Vorschrift) (nurAbschlusspruefung : Bool) : Bool :=
  match art, v with
  | .abschlusspruefer, _ => true
  | _, .p270a => false
  | _, .p271a => false
  | _, .p274 => false
  | _, .p273 => !nurAbschlusspruefung
  | _, .uebrige => true

theorem pruefung_titel_beispiele :
    titelAnwendbar .abschlusspruefer .p270a true = true ∧ titelAnwendbar .nachhaltigkeitspruefer .p270a false = false ∧
    titelAnwendbar .nachhaltigkeitspruefer .p271a false = false ∧ titelAnwendbar .unabhaengigerErbringer .p274 false = false ∧
    titelAnwendbar .nachhaltigkeitspruefer .p273 true = false ∧ titelAnwendbar .nachhaltigkeitspruefer .p273 false = true ∧
    titelAnwendbar .unabhaengigerErbringer .uebrige true = true ∧ titelAnwendbar .nachhaltigkeitspruefer .uebrige false = true := by decide

/-- § 268 Abs 4 Satz 2 und Z 1 bis 8: Gleichwertig müssen alle acht Anforderungen sein. Das Ergebnis ist `ja`, wenn alle `ja` sind, `nein`, sobald eine `nein` ist, sonst `offen`.
    @key 10001702/p268/abs4/satz2, 10001702/p268/abs4/z1, 10001702/p268/abs4/z2, 10001702/p268/abs4/z3, 10001702/p268/abs4/z4, 10001702/p268/abs4/z5, 10001702/p268/abs4/z6,
    @key 10001702/p268/abs4/z7, 10001702/p268/abs4/z8 -/
def alleGleichwertig (anforderungen : List Wertung) : Wertung :=
  anforderungen.foldr Wertung.und .ja

/-- § 268 Abs 4 Satz 1: Sobald die gesetzlichen Voraussetzungen vorliegen und alle Anforderungen gleichwertig sind, können unabhängige Erbringer von Prüfungsleistungen das Urteil nach Abs 1 Z 2 abgeben (Befugnis).
    @key 10001702/p268/abs4/satz1 -/
def erbringerDarfUrteilAbgeben (voraussetzungenVorliegen : Wertung) (anforderungen : List Wertung) : Befugnis :=
  befugnis (Wertung.und voraussetzungenVorliegen (alleGleichwertig anforderungen))

theorem pruefung_erbringer_beispiele :
    erbringerDarfUrteilAbgeben .ja [.ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja] = .besteht ∧
    erbringerDarfUrteilAbgeben .ja [.ja, .ja, .nein, .ja, .ja, .ja, .ja, .ja] = .ausgeschlossen ∧
    erbringerDarfUrteilAbgeben .nein [.ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja] = .ausgeschlossen ∧
    erbringerDarfUrteilAbgeben .ja [.ja, .ja, .offen, .ja, .ja, .ja, .ja, .ja] = .offen ∧
    erbringerDarfUrteilAbgeben .ja [.ja, .offen, .nein, .ja, .ja, .ja, .ja, .ja] = .ausgeschlossen := by decide

theorem pruefung_erbringer_monoton (a : List Wertung) : Monoton (fun v => erbringerDarfUrteilAbgeben v a) := by
  intro w w' h
  exact befugnis_monoton _ _ (Wertung.und_mono h (Wertung.verfeinert_refl _))

/-! ## § 269: Gegenstand und Umfang der Prüfung -/

/-- Ein möglicher Gegenstand der Prüfung. -/
inductive Gegenstand where
  /-- Abs 1 Satz 1: Beachtung der gesetzlichen Vorschriften. -/
  | gesetzlicheVorschriften
  /-- Abs 1 Satz 1: Beachtung ergänzender Bestimmungen des Gesellschaftsvertrags oder der Satzung. -/
  | gesellschaftsvertrag
  /-- Abs 1 Satz 2: die Buchführung (nur beim Jahresabschluss). -/
  | buchfuehrung
  /-- Abs 2 Satz 2: die im Konzernabschluss zusammengefassten Jahresabschlüsse. -/
  | zusammengefassteJahresabschluesse
  /-- Abs 2 Satz 3: die in die konsolidierte Nachhaltigkeitsberichterstattung zusammengefassten Einzelberichte. -/
  | zusammengefassteEinzelberichte
  /-- Abs 3: ob ein erforderlicher Corporate Governance-Bericht aufgestellt worden ist. -/
  | corporateGovernanceBericht
  /-- Abs 5: eine Zusicherung des künftigen Fortbestands. -/
  | zusicherungFortbestand
  /-- Abs 5: eine Zusicherung der Wirtschaftlichkeit oder Wirksamkeit der Geschäftsführung. -/
  | zusicherungWirtschaftlichkeit
  /-- RS0130435: Nachforschungen ohne konkreten Anfangsverdacht. -/
  | nachforschungOhneAnfangsverdacht
  /-- RS0128600: die Bewertung von Grundstücken. -/
  | grundstuecksbewertung
  deriving DecidableEq, Repr

/-- § 269 Abs 1, 2 Satz 2 und 3, Abs 3 und Abs 5 sowie RS0130435 und RS0128600: Ob der Gegenstand zur Prüfung gehört. `jahresabschluss`: Es wird ein Jahresabschluss geprüft; `konzern`: ein Konzernabschluss;
    `nachhaltigkeitKonzern`: die konsolidierte Nachhaltigkeitsberichterstattung; `cgBerichtErforderlich`: Ein Bericht nach § 243c oder § 267b ist erforderlich. Für Zusicherungen nennt Abs 5 den Ausschluss (`some false`);
    für die Rechtssatz-Fälle gilt das ebenfalls. Was sonst nicht genannt ist, sagt die Norm nicht (`none`).
    @key 10001702/p269/abs1/satz1, 10001702/p269/abs1/satz2, 10001702/p269/abs2/satz2, 10001702/p269/abs2/satz3, 10001702/p269/abs3, 10001702/p269/abs5 -/
def umfasst (jahresabschluss konzern nachhaltigkeitKonzern cgBerichtErforderlich : Bool) : Gegenstand → Option Bool
  | .gesetzlicheVorschriften => some true
  | .gesellschaftsvertrag => some true
  | .buchfuehrung => if jahresabschluss then some true else none
  | .zusammengefassteJahresabschluesse => if konzern then some true else none
  | .zusammengefassteEinzelberichte => if nachhaltigkeitKonzern then some true else none
  | .corporateGovernanceBericht => if cgBerichtErforderlich then some true else none
  | .zusicherungFortbestand => some false
  | .zusicherungWirtschaftlichkeit => some false
  | .nachforschungOhneAnfangsverdacht => some false
  | .grundstuecksbewertung => some false

theorem pruefung_gegenstand_beispiele :
    umfasst true false false false .buchfuehrung = some true ∧ umfasst false true false false .buchfuehrung = none ∧
    umfasst false true false false .zusammengefassteJahresabschluesse = some true ∧ umfasst true false false false .zusammengefassteJahresabschluesse = none ∧
    umfasst false true true false .zusammengefassteEinzelberichte = some true ∧ umfasst false true false false .zusammengefassteEinzelberichte = none ∧
    umfasst true false false true .corporateGovernanceBericht = some true ∧ umfasst true false false false .corporateGovernanceBericht = none ∧
    umfasst true false false false .zusicherungFortbestand = some false ∧ umfasst true false false false .zusicherungWirtschaftlichkeit = some false ∧
    umfasst true false false false .nachforschungOhneAnfangsverdacht = some false ∧ umfasst true false false false .grundstuecksbewertung = some false ∧
    umfasst true false false false .gesetzlicheVorschriften = some true ∧ umfasst true false false false .gesellschaftsvertrag = some true := by decide

/-- § 269 Abs 2 Satz 4: Werden in den Konzernabschluss einbezogene Unternehmen von anderen Abschlussprüfern geprüft, hat der Konzernabschlussprüfer deren Tätigkeit in geeigneter Weise zu überwachen, soweit dies für die
    Prüfung des Konzernabschlusses oder der konsolidierten Nachhaltigkeitsberichterstattung maßgeblich ist. Ohne andere Prüfer entfällt die Pflicht (`nein`); maßgeblich ist eine Wertung.
    @key 10001702/p269/abs2/satz4 -/
def ueberwachungspflicht (anderePrueferVorhanden : Bool) (massgeblich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool anderePrueferVorhanden) massgeblich

theorem pruefung_ueberwachung_monoton (b : Bool) : Monoton (ueberwachungspflicht b) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) h

theorem pruefung_ueberwachung_beispiele :
    ueberwachungspflicht true .ja = .ja ∧ ueberwachungspflicht true .nein = .nein ∧ ueberwachungspflicht false .ja = .nein ∧
    ueberwachungspflicht true .offen = .offen ∧ ueberwachungspflicht false .offen = .nein := by decide

/-- § 269 Abs 4 Satz 1 und 2: Werden Abschluss oder Lagebericht nach Vorlage des Prüfungsberichts geändert, ist die Änderung dem Abschlussprüfer bekanntzugeben und von ihm mit ihren Auswirkungen zu prüfen (Satz 1);
    über das Ergebnis ist zu berichten und die Vermerke sind zu ergänzen und erforderlichenfalls zu ändern (Satz 2). Ohne Änderung nach Vorlage ist keine Nachtragsprüfung verlangt.
    @key 10001702/p269/abs4/satz1, 10001702/p269/abs4/satz2 -/
def nachtragspruefungPflicht (nachVorlageGeaendert : Bool) : Bool := nachVorlageGeaendert

theorem pruefung_nachtrag : nachtragspruefungPflicht true = true ∧ nachtragspruefungPflicht false = false := by decide

/-- § 269 Abs 1a: Für Gesellschaften von öffentlichem Interesse nach § 189a Z 1 lit a und lit d gelten die Bestimmungen des Titels, soweit nicht die Verordnung (EU) Nr. 537/2014 anzuwenden ist.
    @key 10001702/p269/abs1a -/
def titelGiltFuerOeffentlichesInteresse (z1LitA z1LitD verordnungVorrang : Bool) : Bool :=
  (z1LitA || z1LitD) && !verordnungVorrang

theorem pruefung_abs1a :
    titelGiltFuerOeffentlichesInteresse true false false = true ∧ titelGiltFuerOeffentlichesInteresse false true false = true ∧
    titelGiltFuerOeffentlichesInteresse false false false = false ∧ titelGiltFuerOeffentlichesInteresse true false true = false := by decide

/-! ## § 269a: Internationale Prüfungsstandards -/

/-- § 269a: Wenn und soweit die Europäische Kommission internationale Prüfungsstandards übernommen hat, sind Abschlussprüfungen und Prüfungen der Nachhaltigkeitsberichterstattung unter Beachtung dieser
    Grundsätze durchzuführen: Nur übernommene Standards sind anzuwenden („wenn und soweit“, beide Richtungen).
    @key 10001702/p269a/t1 -/
def standardsAnzuwenden (kommissionHatUebernommen : Bool) : Bool := kommissionHatUebernommen

theorem pruefung_standards : standardsAnzuwenden true = true ∧ standardsAnzuwenden false = false := by decide

/-! ## § 270: Bestellung und Abberufung -/

/-- Wer wählt (§ 270 Abs 1 Satz 1). -/
inductive Waehler where
  /-- die Gesellschafter der Gesellschaft. -/
  | gesellschafter
  /-- die Gesellschafter des Mutterunternehmens. -/
  | gesellschafterDesMutterunternehmens
  deriving DecidableEq, Repr

/-- § 270 Abs 1 Satz 1: Die Gesellschafter wählen den Abschlussprüfer des Jahresabschlusses; die Gesellschafter des Mutterunternehmens wählen den des Konzernabschlusses.
    @key 10001702/p270/abs1/satz1 -/
def waehler (konzernabschluss : Bool) : Waehler :=
  if konzernabschluss then .gesellschafterDesMutterunternehmens else .gesellschafter

/-- § 270 Abs 1 Satz 2: Besteht ein Aufsichtsrat, hat dieser einen Wahlvorschlag zu erstatten. Ohne Aufsichtsrat trifft die Pflicht niemanden (`false`).
    @key 10001702/p270/abs1/satz2 -/
def wahlvorschlagPflicht (aufsichtsratBesteht : Bool) : Bool := aufsichtsratBesteht

/-- § 270 Abs 1 Satz 3: Eine Vereinbarung, die die Wahlmöglichkeiten auf bestimmte Kategorien oder Listen von Abschlussprüfern beschränkt, ist nichtig (`some false`: unwirksam); für andere Vereinbarungen sagt der
    Satz nichts (`none`).
    @key 10001702/p270/abs1/satz3 -/
def beschraenkungsvereinbarungWirksam (beschraenktAufKategorienOderListen : Bool) : Option Bool :=
  if beschraenktAufKategorienOderListen then some false else none

/-- § 270 Abs 1 Satz 4: Die Aufsichtsratsmitglieder sind zur Hauptversammlung einzuladen, die über die Bestellung entscheidet (nur wenn ein Aufsichtsrat besteht).
    @key 10001702/p270/abs1/satz4 -/
def aufsichtsratEinzuladen (aufsichtsratBesteht : Bool) : Bool := aufsichtsratBesteht

/-- Wer den Prüfungsvertrag abschließt (§ 270 Abs 1 Satz 6 und 7). -/
inductive Vertreter where
  | aufsichtsrat
  | gesetzlicheVertreter
  deriving DecidableEq, Repr

/-- § 270 Abs 1 Satz 6 und 7: Der Aufsichtsrat schließt den Prüfungsvertrag ab und vereinbart das Entgelt; besteht kein Aufsichtsrat, wird die Gesellschaft durch ihre gesetzlichen Vertreter vertreten.
    @key 10001702/p270/abs1/satz6, 10001702/p270/abs1/satz7 -/
def vertragsabschluss (aufsichtsratBesteht : Bool) : Vertreter :=
  if aufsichtsratBesteht then .aufsichtsrat else .gesetzlicheVertreter

/-- § 270 Abs 1 Satz 8 und 9: Das Entgelt muss in angemessenem Verhältnis zu Aufgaben und Umfang stehen (Wertung); Vertrag und Entgelt dürfen an keine Bedingungen geknüpft werden und nicht davon abhängen, ob der
    Prüfer Zusatzleistungen erbringt.
    @key 10001702/p270/abs1/satz8, 10001702/p270/abs1/satz9 -/
def entgeltvereinbarungZulaessig (verhaeltnisAngemessen : Wertung) (anBedingungGeknuepft abhaengigVonZusatzleistungen : Bool) : Wertung :=
  Wertung.und verhaeltnisAngemessen (Wertung.ofBool (!anBedingungGeknuepft && !abhaengigVonZusatzleistungen))

theorem pruefung_entgelt_monoton (a b : Bool) : Monoton (fun w => entgeltvereinbarungZulaessig w a b) := by
  intro w w' h
  exact Wertung.und_mono h (Wertung.verfeinert_refl _)

theorem pruefung_wahl_beispiele :
    waehler true = .gesellschafterDesMutterunternehmens ∧ waehler false = .gesellschafter ∧
    wahlvorschlagPflicht true = true ∧ wahlvorschlagPflicht false = false ∧
    beschraenkungsvereinbarungWirksam true = some false ∧ beschraenkungsvereinbarungWirksam false = none ∧
    aufsichtsratEinzuladen true = true ∧ aufsichtsratEinzuladen false = false ∧
    vertragsabschluss true = .aufsichtsrat ∧ vertragsabschluss false = .gesetzlicheVertreter ∧
    entgeltvereinbarungZulaessig .ja false false = .ja ∧ entgeltvereinbarungZulaessig .ja true false = .nein ∧
    entgeltvereinbarungZulaessig .ja false true = .nein ∧ entgeltvereinbarungZulaessig .nein false false = .nein ∧
    entgeltvereinbarungZulaessig .offen false false = .offen := by decide

/-- § 270 Abs 1a: Ein Prüfer, der in einen Wahlvorschlag aufgenommen werden soll, hat vor dem Wahlvorschlag beziehungsweise vor der Wahl vorzulegen oder zu berichten (Satz 1: Entgeltaufstellung nach Leistungskategorien,
    Einbeziehung in die externe Qualitätssicherung und Registrierung; Satz 2: Umstände einer Befangenheit oder Ausgeschlossenheit und Schutzmaßnahmen; Satz 3: schriftlich an den Prüfungsausschuss, sofern einer besteht).
    @key 10001702/p270/abs1a/satz1, 10001702/p270/abs1a/satz2, 10001702/p270/abs1a/satz3 -/
inductive Vorlage where
  | entgeltaufstellung
  | qualitaetssicherungUndRegistrierung
  | befangenheitsumstaende
  | schutzmassnahmen
  | schriftlicherBerichtAnPruefungsausschuss
  deriving DecidableEq, Repr

/-- Ob der Prüfer die Vorlage zu leisten hat. -/
def vorlagePflicht (inWahlvorschlagAufgenommenWerden pruefungsausschussBesteht : Bool) : Vorlage → Bool
  | .schriftlicherBerichtAnPruefungsausschuss => inWahlvorschlagAufgenommenWerden && pruefungsausschussBesteht
  | _ => inWahlvorschlagAufgenommenWerden

theorem pruefung_vorlage :
    vorlagePflicht true false .entgeltaufstellung = true ∧ vorlagePflicht true false .schutzmassnahmen = true ∧
    vorlagePflicht false false .entgeltaufstellung = false ∧ vorlagePflicht true true .schriftlicherBerichtAnPruefungsausschuss = true ∧
    vorlagePflicht true false .schriftlicherBerichtAnPruefungsausschuss = false ∧ vorlagePflicht false true .schriftlicherBerichtAnPruefungsausschuss = false := by decide

/-- § 270 Abs 2 Satz 1 und 2: Als Prüfer des Konzernabschlusses gilt, wenn kein anderer Prüfer bestellt wird, der Prüfer als bestellt, der für den in den Konzernabschluss einbezogenen Jahresabschluss des Mutterunternehmens
    bestellt worden ist, wenn er die Voraussetzungen des § 268 Abs 3 erfüllt (Satz 1). Bei Einbeziehung aufgrund eines Zwischenabschlusses gilt der Prüfer des letzten vor dem Konzernabschlussstichtag aufgestellten
    Jahresabschlusses (Satz 2). Fehlt eine Voraussetzung, greift die Fiktion nicht (`false`).
    @key 10001702/p270/abs2/satz1, 10001702/p270/abs2/satz2 -/
def konzernpruefergiltAlsBestellt (andererPrueferBestellt erfuelltParagraph268Abs3 pruefersBestelltFuerMassgeblichenJahresabschluss : Bool) : Bool :=
  !andererPrueferBestellt && erfuelltParagraph268Abs3 && pruefersBestelltFuerMassgeblichenJahresabschluss

theorem pruefung_konzernpruefer :
    konzernpruefergiltAlsBestellt false true true = true ∧ konzernpruefergiltAlsBestellt true true true = false ∧
    konzernpruefergiltAlsBestellt false false true = false ∧ konzernpruefergiltAlsBestellt false true false = false := by decide

/-! ### Abs 3: Antrag auf Bestellung eines anderen Abschlussprüfers -/

/-- Wer den Antrag nach Abs 3 stellt. -/
inductive Antragsteller where
  | gesetzlicheVertreter
  | aufsichtsrat
  /-- Gesellschafter, die zusammen die Schwelle erreichen. -/
  | gesellschafter
  | abschlusspruefungsaufsichtsbehoerde
  /-- Satz 6: die Aufsichtsbehörde, wenn die Gesellschaft einer staatlichen Aufsicht unterliegt. -/
  | aufsichtsbehoerde
  deriving DecidableEq, Repr

/-- Die Tatsachen des Antrags. Beträge in Cent, Anteile in Promille. -/
structure Antrag where
  antragsteller : Antragsteller
  stimmrechtePromille : Nat
  nennkapitalPromille : Nat
  anteiligerBetragCent : Nat
  /-- Der Gesellschafter hat bei der Beschlussfassung Widerspruch erklärt (Satz 2 Halbsatz 2). -/
  widerspruchErklaert : Bool
  wahltag : Datum
  /-- Satz 3: Der Grund wurde erst nach der Wahl bekannt oder trat erst nach der Wahl ein. -/
  grundErstNachWahl : Bool
  /-- Satz 3: Der Tag, an dem der Antragsberechtigte Kenntnis erlangt hat oder ohne grobe Fahrlässigkeit hätte erlangen können. -/
  kenntnistag : Datum
  antragstag : Datum
  /-- Satz 6: Die Gesellschaft unterliegt einer staatlichen Aufsicht. -/
  staatlicheAufsicht : Bool
  /-- Satz 4: Der Antrag wird von Aktionären gestellt. -/
  aktionaere : Bool
  /-- Satz 4: Der Tag, seit dem Inhaber der Aktien. -/
  aktienSeit : Datum
  hauptversammlungstag : Datum
  /-- Satz 4 und 5: Der Besitz ist glaubhaft gemacht (eidesstattliche Erklärung vor einem Notar genügt). -/
  besitzGlaubhaft : Bool
  /-- Satz 7: Der Bestätigungsvermerk oder Zusicherungsvermerk ist erteilt (bei Nachtragsprüfung: nach Ergänzung). -/
  vermerkErteilt : Bool

/-- § 270 Abs 3 Satz 1: Gesellschafter erreichen die Schwelle mit zusammen fünf Prozent der Stimmrechte oder des Nennkapitals (50 Promille) oder dem anteiligen Betrag von 350 000 Euro (35 000 000 Cent): „erreichen“
    heißt mindestens.
    @key 10001702/p270/abs3/satz1 -/
def schwelleErreicht (stimmrechtePromille nennkapitalPromille anteiligerBetragCent : Nat) : Bool :=
  50 ≤ stimmrechtePromille || 50 ≤ nennkapitalPromille || 35000000 ≤ anteiligerBetragCent

/-- Ob der Antragsteller antragsberechtigt ist: gesetzliche Vertreter, Aufsichtsrat, Abschlussprüferaufsichtsbehörde (Satz 1); Gesellschafter mit Schwelle und Widerspruch (Satz 1 und 2); die Aufsichtsbehörde nur bei
    staatlicher Aufsicht (Satz 6).
    @key 10001702/p270/abs3/satz6 -/
def antragsberechtigt (a : Antrag) : Bool :=
  match a.antragsteller with
  | .gesetzlicheVertreter => true
  | .aufsichtsrat => true
  | .abschlusspruefungsaufsichtsbehoerde => true
  | .aufsichtsbehoerde => a.staatlicheAufsicht
  | .gesellschafter => schwelleErreicht a.stimmrechtePromille a.nennkapitalPromille a.anteiligerBetragCent && a.widerspruchErklaert

/-- Der Beginn der Monatsfrist: der Tag der Wahl (Satz 2) oder, wenn der Grund erst nach der Wahl bekannt wurde oder eintrat, der Tag der Kenntnis (Satz 3). -/
def fristbeginn (a : Antrag) : Datum := if a.grundErstNachWahl then a.kenntnistag else a.wahltag

/-- § 270 Abs 3 Satz 2 und 3: Der Antrag ist binnen einem Monat nach dem Tag der Wahl beziehungsweise der Kenntnis zu stellen (Monatsfrist, bei freiem Fristende `offen`).
    @key 10001702/p270/abs3/satz2, 10001702/p270/abs3/satz3 -/
def antragRechtzeitig (a : Antrag) : Wertung := rechtzeitigBis ((fristbeginn a).plusMonate 1) a.antragstag

/-- § 270 Abs 3 Satz 4 und 5: Aktionäre haben glaubhaft zu machen, dass sie seit mindestens drei Monaten vor dem Tag der Hauptversammlung Inhaber der Aktien sind; eine eidesstattliche Erklärung vor einem Notar genügt.
    Keine Aktionäre: die Voraussetzung entfällt.
    @key 10001702/p270/abs3/satz4, 10001702/p270/abs3/satz5 -/
def aktionaersvoraussetzung (a : Antrag) : Bool :=
  !a.aktionaere || (a.besitzGlaubhaft && a.aktienSeit.toTag ≤ spaetesterTag a.hauptversammlungstag 3)

/-- § 270 Abs 3 Satz 7: Der Antrag kann nach Erteilung des Bestätigungsvermerks oder Zusicherungsvermerks nicht mehr gestellt werden.
    @key 10001702/p270/abs3/satz7 -/
def vorVermerk (a : Antrag) : Bool := !a.vermerkErteilt

/-- Ob der Antrag zulässig ist (Satz 1 bis 7). -/
def antragZulaessig (a : Antrag) : Wertung :=
  Wertung.und (Wertung.ofBool (antragsberechtigt a && aktionaersvoraussetzung a && vorVermerk a)) (antragRechtzeitig a)

/-- § 270 Abs 3 Satz 1: Das Gericht hat einen anderen Abschlussprüfer zu bestellen, wenn der Antrag zulässig ist und dies aus einem in der Person des gewählten Prüfers liegenden wichtigen Grund geboten erscheint,
    insbesondere bei Ausschlussgrund oder Besorgnis der Befangenheit (wichtiger Grund als Wertung).
    -/
def gerichtBestelltAnderen (a : Antrag) (wichtigerGrund : Wertung) : Wertung :=
  Wertung.und (antragZulaessig a) wichtigerGrund

theorem pruefung_schwelle_grenzen :
    schwelleErreicht 49 0 0 = false ∧ schwelleErreicht 50 0 0 = true ∧ schwelleErreicht 0 49 0 = false ∧ schwelleErreicht 0 50 0 = true ∧
    schwelleErreicht 0 0 34999999 = false ∧ schwelleErreicht 0 0 35000000 = true := by decide

/-- Ein zulässiger Musterantrag der gesetzlichen Vertreter, am Wahltag 2027-06-10 gestellt. -/
def musterantrag : Antrag :=
  { antragsteller := .gesetzlicheVertreter, stimmrechtePromille := 0, nennkapitalPromille := 0, anteiligerBetragCent := 0, widerspruchErklaert := false,
    wahltag := ⟨2027, 6, 10⟩, grundErstNachWahl := false, kenntnistag := ⟨2027, 6, 10⟩, antragstag := ⟨2027, 6, 10⟩, staatlicheAufsicht := false,
    aktionaere := false, aktienSeit := ⟨2027, 1, 1⟩, hauptversammlungstag := ⟨2027, 6, 10⟩, besitzGlaubhaft := false, vermerkErteilt := false }

theorem pruefung_antrag_beispiele :
    antragZulaessig musterantrag = .ja ∧
    antragZulaessig { musterantrag with antragstag := ⟨2027, 7, 10⟩ } = .ja ∧
    antragZulaessig { musterantrag with antragstag := ⟨2027, 7, 12⟩ } = .ja ∧
    antragZulaessig { musterantrag with antragstag := ⟨2027, 7, 13⟩ } = .nein ∧
    antragZulaessig { musterantrag with antragstag := ⟨2027, 7, 11⟩ } = .ja ∧
    antragZulaessig { musterantrag with vermerkErteilt := true } = .nein ∧
    antragZulaessig { musterantrag with antragsteller := .gesellschafter } = .nein ∧
    antragZulaessig { musterantrag with antragsteller := .gesellschafter, stimmrechtePromille := 50, widerspruchErklaert := true } = .ja ∧
    antragZulaessig { musterantrag with antragsteller := .gesellschafter, stimmrechtePromille := 50, widerspruchErklaert := false } = .nein ∧
    antragZulaessig { musterantrag with antragsteller := .aufsichtsbehoerde } = .nein ∧
    antragZulaessig { musterantrag with antragsteller := .aufsichtsbehoerde, staatlicheAufsicht := true } = .ja ∧
    antragZulaessig { musterantrag with grundErstNachWahl := true, kenntnistag := ⟨2027, 9, 1⟩, antragstag := ⟨2027, 9, 30⟩ } = .ja ∧
    antragZulaessig { musterantrag with aktionaere := true } = .nein ∧
    antragZulaessig { musterantrag with aktionaere := true, besitzGlaubhaft := true } = .ja ∧
    antragZulaessig { musterantrag with aktionaere := true, besitzGlaubhaft := true, aktienSeit := ⟨2027, 3, 11⟩ } = .nein ∧
    antragZulaessig { musterantrag with aktionaere := true, besitzGlaubhaft := true, aktienSeit := ⟨2027, 3, 10⟩ } = .ja := by decide +kernel

theorem pruefung_bestellung_beispiele :
    gerichtBestelltAnderen musterantrag .ja = .ja ∧ gerichtBestelltAnderen musterantrag .nein = .nein ∧ gerichtBestelltAnderen musterantrag .offen = .offen ∧
    gerichtBestelltAnderen { musterantrag with vermerkErteilt := true } .offen = .nein := by decide +kernel

theorem pruefung_bestellung_monoton (a : Antrag) : Monoton (gerichtBestelltAnderen a) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) h

/-- Ein Verstoß, der keine Nichtigkeits- oder Anfechtungsklage trägt (§ 270 Abs 3 Satz 8). -/
inductive Verstoss where
  /-- § 271 mit Absatz. -/
  | p271 (absatz : Nat)
  | p271a
  | p271b
  /-- jeder andere Verstoß. -/
  | andere
  deriving DecidableEq, Repr

/-- § 270 Abs 3 Satz 8: Wegen eines Verstoßes gegen § 271 Abs 1 bis 5, § 271a oder § 271b kann weder eine Nichtigkeits- noch eine Anfechtungsklage erhoben werden. Für andere Verstöße sagt der Satz nichts (`none`).
    @key 10001702/p270/abs3/satz8 -/
def klageWegenVerstoss : Verstoss → Option Bool
  | .p271 absatz => if 1 ≤ absatz && absatz ≤ 5 then some false else none
  | .p271a => some false
  | .p271b => some false
  | .andere => none

theorem pruefung_klage :
    klageWegenVerstoss (.p271 1) = some false ∧ klageWegenVerstoss (.p271 5) = some false ∧ klageWegenVerstoss (.p271 6) = none ∧
    klageWegenVerstoss (.p271 0) = none ∧ klageWegenVerstoss .p271a = some false ∧ klageWegenVerstoss .p271b = some false ∧
    klageWegenVerstoss .andere = none := by decide

/-- § 270 Abs 3a: Gesellschafter einer großen, zur Nachhaltigkeitsberichterstattung verpflichteten Gesellschaft mit zusammen fünf Prozent der Stimmrechte oder des Nennkapitals (50 Promille) können schriftlich verlangen,
    dass ein Beschluss über einen Bericht einer akkreditierten dritten Partei gefasst wird (Befugnis); Aktionäre müssen seit mindestens drei Monaten vor der Antragstellung Inhaber sein
    (§ 109 Abs 2 AktG nicht modelliert).
    @key 10001702/p270/abs3a/satz1, 10001702/p270/abs3a/satz2 -/
def drittberichtVerlangen (grosseGesellschaft nachhaltigkeitspflichtig : Bool) (stimmrechtePromille nennkapitalPromille : Nat) (aktionaer : Bool)
    (aktienSeit antragstag : Datum) : Befugnis :=
  befugnis (Wertung.ofBool (grosseGesellschaft && nachhaltigkeitspflichtig && (50 ≤ stimmrechtePromille || 50 ≤ nennkapitalPromille) &&
    (!aktionaer || aktienSeit.toTag ≤ spaetesterTag antragstag 3)))

theorem pruefung_drittbericht :
    drittberichtVerlangen true true 50 0 false ⟨2027, 1, 1⟩ ⟨2027, 6, 10⟩ = .besteht ∧
    drittberichtVerlangen true true 49 49 false ⟨2027, 1, 1⟩ ⟨2027, 6, 10⟩ = .ausgeschlossen ∧
    drittberichtVerlangen false true 50 0 false ⟨2027, 1, 1⟩ ⟨2027, 6, 10⟩ = .ausgeschlossen ∧
    drittberichtVerlangen true false 50 0 false ⟨2027, 1, 1⟩ ⟨2027, 6, 10⟩ = .ausgeschlossen ∧
    drittberichtVerlangen true true 50 0 true ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ = .besteht ∧
    drittberichtVerlangen true true 50 0 true ⟨2027, 3, 11⟩ ⟨2027, 6, 10⟩ = .ausgeschlossen := by decide +kernel

/-! ### Abs 4 und 5: Bestellung durch das Gericht -/

/-- Wer den Antrag nach Abs 4 stellen kann. -/
inductive Antragsteller4 where
  | gesetzlicheVertreter
  /-- mindestens zwei Mitglieder des Aufsichtsrats; die Zahl wird mitgegeben. -/
  | aufsichtsratsmitglieder (anzahl : Nat)
  | gesellschafter
  deriving DecidableEq, Repr

/-- § 270 Abs 4 Satz 1 und 2: Ist der Abschlussprüfer bis zum Ablauf des Geschäftsjahrs nicht gewählt worden (Satz 1), oder hat ein gewählter den Vertragsabschluss abgelehnt, ist weggefallen oder verhindert und ist kein
    anderer gewählt worden (Satz 2), bestellt das Gericht auf Antrag der gesetzlichen Vertreter, mindestens zweier Aufsichtsratsmitglieder oder eines Gesellschafters. Ein einzelnes Aufsichtsratsmitglied genügt nicht.
    @key 10001702/p270/abs4/satz1, 10001702/p270/abs4/satz2 -/
def gerichtlicheBestellung (nichtGewaehltBisEndeGeschaeftsjahr gewaehlterAbgelehntWeggefallenVerhindertOhneNeuwahl : Bool) (a : Antragsteller4) : Bool :=
  (nichtGewaehltBisEndeGeschaeftsjahr || gewaehlterAbgelehntWeggefallenVerhindertOhneNeuwahl) &&
    match a with
    | .gesetzlicheVertreter => true
    | .aufsichtsratsmitglieder n => 2 ≤ n
    | .gesellschafter => true

/-- § 270 Abs 4 Satz 3: Die gesetzlichen Vertreter sind verpflichtet, den Antrag zu stellen, wenn die Voraussetzungen der Sätze 1 und 2 vorliegen.
    @key 10001702/p270/abs4/satz3 -/
def antragspflichtDerVertreter (nichtGewaehltBisEndeGeschaeftsjahr gewaehlterAbgelehntWeggefallenVerhindertOhneNeuwahl : Bool) : Bool :=
  nichtGewaehltBisEndeGeschaeftsjahr || gewaehlterAbgelehntWeggefallenVerhindertOhneNeuwahl

/-- § 270 Abs 4 Satz 4: Die Bestellung des Abschlussprüfers durch das Gericht ist unanfechtbar.
    @key 10001702/p270/abs4/satz4 -/
def bestellungAnfechtbar : Bool := false

/-- § 270 Abs 5: Der vom Gericht bestellte Abschlussprüfer hat Anspruch auf Ersatz der notwendigen baren Auslagen und angemessene Entlohnung (nur der gerichtlich bestellte; für andere sagt Abs 5 nichts).
    @key 10001702/p270/abs5 -/
def anspruchAufErsatzUndEntlohnung (gerichtlichBestellt : Bool) : Option Bool := if gerichtlichBestellt then some true else none

theorem pruefung_gericht_beispiele :
    gerichtlicheBestellung true false .gesetzlicheVertreter = true ∧ gerichtlicheBestellung false true .gesellschafter = true ∧
    gerichtlicheBestellung false false .gesellschafter = false ∧ gerichtlicheBestellung true false (.aufsichtsratsmitglieder 1) = false ∧
    gerichtlicheBestellung true false (.aufsichtsratsmitglieder 2) = true ∧ antragspflichtDerVertreter true false = true ∧
    antragspflichtDerVertreter false false = false ∧ bestellungAnfechtbar = false ∧
    anspruchAufErsatzUndEntlohnung true = some true ∧ anspruchAufErsatzUndEntlohnung false = none := by decide

/-! ### Abs 6 und 7: Kündigung -/

/-- § 270 Abs 6 Satz 1 bis 3: Der Abschlussprüfer kann den Prüfungsvertrag nur aus wichtigem Grund kündigen (Satz 1); als wichtiger Grund ist es nicht anzusehen, wenn Meinungsverschiedenheiten zwischen Gesellschaft und
    Abschlussprüfer bestehen (Satz 2); die Kündigung bedarf der Schriftform und ist zu begründen (Satz 3). Alle Voraussetzungen sind notwendig (Befugnis).
    @key 10001702/p270/abs6/satz1, 10001702/p270/abs6/satz2, 10001702/p270/abs6/satz3 -/
def wichtigerGrundKuendigung (nurMeinungsverschiedenheiten : Bool) (sonstigerGrund : Wertung) : Wertung :=
  if nurMeinungsverschiedenheiten then .nein else sonstigerGrund

def pruefungsvertragKuendigen (nurMeinungsverschiedenheiten : Bool) (sonstigerGrund : Wertung) (schriftform begruendet : Bool) : Befugnis :=
  befugnis (Wertung.und (wichtigerGrundKuendigung nurMeinungsverschiedenheiten sonstigerGrund) (Wertung.ofBool (schriftform && begruendet)))

theorem pruefung_kuendigung_monoton (m : Bool) (s b : Bool) : Monoton (fun w => pruefungsvertragKuendigen m w s b) := by
  intro w w' h
  refine befugnis_monoton _ _ (Wertung.und_mono ?_ (Wertung.verfeinert_refl _))
  cases m
  · exact h
  · exact Wertung.verfeinert_refl _

theorem pruefung_kuendigung_beispiele :
    pruefungsvertragKuendigen false .ja true true = .besteht ∧ pruefungsvertragKuendigen true .ja true true = .ausgeschlossen ∧
    pruefungsvertragKuendigen false .nein true true = .ausgeschlossen ∧ pruefungsvertragKuendigen false .ja false true = .ausgeschlossen ∧
    pruefungsvertragKuendigen false .ja true false = .ausgeschlossen ∧ pruefungsvertragKuendigen false .offen true true = .offen := by decide

/-- § 270 Abs 6 Satz 4 und 5: Der kündigende Abschlussprüfer hat über das Ergebnis seiner bisherigen Prüfung zu berichten; § 273 ist entsprechend anzuwenden (Verweis, nicht modelliert).
    @key 10001702/p270/abs6/satz4 -/
def berichtBeiKuendigungPflicht (gekuendigt : Bool) : Bool := gekuendigt

/-- § 270 Abs 6 Satz 6: Die zu prüfende Gesellschaft kann den Prüfungsvertrag nicht kündigen.
    @key 10001702/p270/abs6/satz6 -/
def gesellschaftKannKuendigen : Bool := false

/-- § 270 Abs 7: Wird der Prüfungsvertrag gekündigt oder aus anderen Gründen beendet, ist unverzüglich ein Abschlussprüfer zu wählen (Satz 1), und der bisherige legt seinen Bericht unverzüglich Vorstand und
    Aufsichtsrat vor (Satz 2).
    @key 10001702/p270/abs7/satz1, 10001702/p270/abs7/satz2 -/
def neuwahlUndBerichtPflicht (vertragBeendet : Bool) : Bool := vertragBeendet

theorem pruefung_beendigung :
    berichtBeiKuendigungPflicht true = true ∧ berichtBeiKuendigungPflicht false = false ∧ gesellschaftKannKuendigen = false ∧
    neuwahlUndBerichtPflicht true = true ∧ neuwahlUndBerichtPflicht false = false := by decide

/-! ## § 270a: Höchstlaufzeit der fortlaufenden Bestellung -/

/-- Die Höchstlaufzeit nach § 270a. -/
inductive Laufzeit where
  /-- Keine Verlängerung nach § 270a. -/
  | keineVerlaengerung
  /-- Verlängerung auf 20 Jahre (Z 1). -/
  | zwanzigJahre
  /-- Verlängerung auf 24 Jahre (Z 2). -/
  | vierundzwanzigJahre
  /-- Beide Verlängerungsvoraussetzungen liegen vor; der Wortlaut sagt nicht, welche gilt. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Laufzeit := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Laufzeit.offen

/-- § 270a: Bei Gesellschaften nach § 189a Z 1 lit a und lit d, deren fortlaufende Bestellung erstmals für ein Geschäftsjahr erfolgte, das zwischen dem 17. Juni 2003 und dem 15. Juni 2014 begann (beide Tage
    eingeschlossen), verlängert sich die Höchstlaufzeit auf 20 Jahre, wenn der Wahl für das erste nach dem 16. Juni 2016 beginnende Geschäftsjahr ein öffentliches Ausschreibungsverfahren vorausging (Z 1), und auf
    24 Jahre, wenn ab diesem Geschäftsjahr mehrere Abschlussprüfer gemeinsam bestellt werden (Z 2). Liegen beide Voraussetzungen vor, ist die Verlängerung `offen`; liegt keine vor oder fehlt das Fenster, gibt es
    keine Verlängerung.
    @key 10001702/p270a/t1/satz1, 10001702/p270a/t1/satz2, 10001702/p270a/z1/satz1, 10001702/p270a/z1/satz2, 10001702/p270a/z2/satz1, 10001702/p270a/z2/satz2 -/
def hoechstlaufzeit (z1LitAOderLitD : Bool) (beginnErstesGeschaeftsjahr : Datum) (oeffentlicheAusschreibung mehrereGemeinsam : Bool) : Laufzeit :=
  if z1LitAOderLitD && Datum.le ⟨2003, 6, 17⟩ beginnErstesGeschaeftsjahr && Datum.le beginnErstesGeschaeftsjahr ⟨2014, 6, 15⟩ then
    if oeffentlicheAusschreibung && mehrereGemeinsam then .offen
    else if oeffentlicheAusschreibung then .zwanzigJahre
    else if mehrereGemeinsam then .vierundzwanzigJahre
    else .keineVerlaengerung
  else .keineVerlaengerung

theorem pruefung_laufzeit_beispiele :
    hoechstlaufzeit true ⟨2010, 1, 1⟩ true false = .zwanzigJahre ∧ hoechstlaufzeit true ⟨2010, 1, 1⟩ false true = .vierundzwanzigJahre ∧
    hoechstlaufzeit true ⟨2010, 1, 1⟩ true true = .offen ∧ hoechstlaufzeit true ⟨2010, 1, 1⟩ false false = .keineVerlaengerung ∧
    hoechstlaufzeit false ⟨2010, 1, 1⟩ true false = .keineVerlaengerung := by decide +kernel

/-- Beidseitig an den Fenstergrenzen (17. 6. 2003 und 15. 6. 2014). -/
theorem pruefung_laufzeit_fenster :
    hoechstlaufzeit true ⟨2003, 6, 16⟩ true false = .keineVerlaengerung ∧ hoechstlaufzeit true ⟨2003, 6, 17⟩ true false = .zwanzigJahre ∧
    hoechstlaufzeit true ⟨2014, 6, 15⟩ true false = .zwanzigJahre ∧ hoechstlaufzeit true ⟨2014, 6, 16⟩ true false = .keineVerlaengerung := by decide +kernel

/-- `offen` verfeinert jedes Ergebnis; ein Ergebnis ist nur dann `offen`, wenn beide Voraussetzungen vorliegen. -/
theorem pruefung_laufzeit_offen_nur_bei_beiden (z : Bool) (d : Datum) (a b : Bool) (h : hoechstlaufzeit z d a b = .offen) : a = true ∧ b = true := by
  unfold hoechstlaufzeit at h
  split at h <;> cases a <;> cases b <;> simp_all


/-- Ergänzung aus dem Mutationstest: Antragsberechtigung je Antragsteller und Schwelle über jedes der drei Merkmale; das Verlangen nach Abs 3a über Stimmrechte und Nennkapital je allein. -/
theorem pruefung_mutationstest :
    antragsberechtigt { musterantrag with antragsteller := .aufsichtsrat } = true ∧
    antragsberechtigt { musterantrag with antragsteller := .abschlusspruefungsaufsichtsbehoerde } = true ∧
    antragsberechtigt { musterantrag with antragsteller := .gesellschafter, anteiligerBetragCent := 35000000, widerspruchErklaert := true } = true ∧
    antragsberechtigt { musterantrag with antragsteller := .gesellschafter, nennkapitalPromille := 50, widerspruchErklaert := true } = true ∧
    antragsberechtigt { musterantrag with antragsteller := .gesellschafter, stimmrechtePromille := 50, widerspruchErklaert := true } = true ∧
    antragsberechtigt { musterantrag with antragsteller := .gesellschafter, stimmrechtePromille := 50, widerspruchErklaert := false } = false ∧
    antragsberechtigt { musterantrag with antragsteller := .gesellschafter, nennkapitalPromille := 49, widerspruchErklaert := true } = false ∧
    drittberichtVerlangen true true 0 50 false ⟨2027, 1, 1⟩ ⟨2027, 6, 10⟩ = .besteht ∧
    drittberichtVerlangen true true 0 49 false ⟨2027, 1, 1⟩ ⟨2027, 6, 10⟩ = .ausgeschlossen ∧
    drittberichtVerlangen true true 50 0 false ⟨2027, 1, 1⟩ ⟨2027, 6, 10⟩ = .besteht := by decide +kernel

end AustrianLawLean.UGB.AbschlusspruefungPflichtBestellung
