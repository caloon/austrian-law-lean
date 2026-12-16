import AustrianLawLean.ZPO.Beweisregeln266
import AustrianLawLean.ZPO.VerhandlungsSchluss193

/-!
# Beweisaufnahme vor dem erkennenden Gericht (§§ 276 bis 281a ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 276 (`NOR12020411`), § 277 (`NOR40124582`), § 278 (`NOR40030243`), § 279 (`NOR40030245`), § 280 (`NOR12020415`), § 281 (`NOR12020416`), § 281a (`NOR12039804`).

Zitate:
* **§ 276 ZPO:**
  * § 276 Abs 1: „Die Beweise, die das Gericht für erheblich hält, sind im Lauf der Verhandlung vor dem erkennenden Gericht aufzunehmen, sofern nicht das Gericht gemäß den Bestimmungen dieses Gesetzes eine Beweisaufnahme außerhalb der Verhandlungstagsatzung anordnet.“
  * § 276 Abs 2: „Wird die Aufnahme eines Beweises außerhalb der Verhandlungstagsatzung durch einen beauftragten oder ersuchten Richter nothwendig, so ist vom Processgerichte das Erforderliche zu verfügen.“
* **§ 277 ZPO:**
  * § 277: „Das Gericht hat nach Maßgabe der technischen Möglichkeiten statt der Einvernahme durch einen ersuchten Richter eine unmittelbare Beweisaufnahme unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchzuführen, es sei denn, die Einvernahme durch einen beauftragten oder ersuchten Richter ist unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder aus besonderen Gründen erforderlich.“
* **§ 278 ZPO:**
  * § 278 Abs 1: „Alle nicht sogleich bei der Verhandlung selbst ausführbaren und insbesondere die außerhalb der Verhandlungstagsatzung durch einen beauftragten oder ersuchten Richter vorzunehmenden Beweisaufnahmen sind, sofern nicht die Umstände einen anderen Vorgang nothwendig machen oder dem Gerichte zweckmäßig erscheinen lassen, erst nach vollständiger Erörterung des Sachverhaltes anzuordnen.“
  * § 278 Abs 2 Satz 1: „Behufs Erörterung der Ergebnisse solcher Beweisaufnahmen ist nach deren Vollendung, wenn nicht die Voraussetzungen des §.“
  * § 278 Abs 2 Satz 2: „193 Absatz 3, vorliegen, die Verhandlung vor dem erkennenden Gerichte von amtswegen wieder aufzunehmen.“
* **§ 279 ZPO:**
  * § 279 Abs 1: „Steht der Aufnahme des Beweises ein Hindernis von ungewisser Dauer entgegen, ist die Ausführbarkeit einer Beweisaufnahme zweifelhaft, oder soll die Beweisaufnahme außerhalb des Geltungsgebietes dieses Gesetzes erfolgen, so hat das Gericht auf Antrag eine Frist zu bestimmen, nach deren fruchtlosem Ablauf die Verhandlung auf Begehren einer der Parteien ohne Rücksicht auf die ausstehende Beweisaufnahme fortgesetzt wird.“
  * § 279 Abs 2: „Bei der fortgesetzten mündlichen Verhandlung kann dann dieser Beweis nur benützt werden, wenn dadurch das Verfahren nicht verzögert wird.“
* **§ 280 ZPO:**
  * § 280 Abs 1 Satz 1: „Das Processgericht kann auf Antrag gestatten, dass die Beweisaufnahme von einem oder mehreren beeideten Stenographen aufgezeichnet werde.“
  * § 280 Abs 1 Satz 2: „Ein Stenograph, welcher nicht im allgemeinen für diese Aufgabe beeidet ist, hat einen Eid dahin zu leisten, dass er das mündlich Vorgebrachte treu aufzeichnen und das Aufgezeichnete richtig übertragen werde.“
  * § 280 Abs 1 Satz 3: „Die Beeidigung entfällt, wenn ein gerichtlicher Beamter als Stenograph bestellt wird.“
  * § 280 Abs 2: „Die Bestellung der Stenographen erfolgt auf Vorschlag des Antragstellers durch den Vorsitzenden.“
  * § 280 Abs 3: „Die Übertragung der stenographischen Aufzeichnung in gewöhnliche Schrift ist binnen achtundvierzig Stunden nach der Aufzeichnung dem Vorsitzenden oder dem mit der Beweisaufnahme betrauten Richter zu übergeben und den Acten beizulegen.“
  * § 280 Abs 4: „Sofern die stenographische Aufzeichnung nicht von beiden Parteien übereinstimmend beantragt wird, hat die antragstellende Partei sämmtliche dadurch verursachten Kosten zu bestreiten, ohne selbst für den Fall ihres Sieges Anspruch auf Erstattung dieser Kosten erheben zu können.“
* **§ 281 ZPO:**
  * § 281 Abs 1: „Wenn zum Zwecke einer vor dem erkennenden Gerichte erfolgenden Beweisaufnahme eine Tagsatzung erstreckt werden muss, ist die Tagsatzung, in welcher die Beweisaufnahme stattfinden soll, zugleich zur Fortsetzung der mündlichen Verhandlung zu bestimmen.“
  * § 281 Abs 2: „Muss jedoch die Beweisaufnahme durch einen beauftragten oder ersuchten Richter geschehen und lässt sich der Zeitpunkt der Beendigung derselben nicht mit Sicherheit bestimmen, so ist die Tagsatzung zur Fortsetzung der mündlichen Verhandlung vor dem erkennenden Gerichte nach dem Einlangen der Beweisaufnahme-Acten und Protokolle durch den Vorsitzenden von amtswegen anzuberaumen und den Parteien bekannt zu geben.“
* **§ 281a ZPO:**
  * § 281a Satz 1: „Ist über streitige Tatsachen bereits in einem gerichtlichen Verfahren ein Beweis aufgenommen worden, so kann das Protokoll hierüber oder ein schriftliches Sachverständigengutachten als Beweismittel verwendet und von einer neuerlichen Beweisaufnahme Abstand genommen werden, wenn“
  * § 281a Z 1 Satz 1: „die Parteien an diesem gerichtlichen Verfahren beteiligt waren und“
  * § 281a Z 1 lit a: „nicht eine der Parteien ausdrücklich das Gegenteil beantragt oder“
  * § 281a Z 1 lit b: „das Beweismittel nicht mehr zur Verfügung steht;“
  * § 281a Z 2: „die an diesem gerichtlichen Verfahren nicht beteiligt gewesenen Parteien dem ausdrücklich zustimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Regeln, ob eine Tatsache des Beweises bedarf (§§ 266 bis 275), stehen in `Beweisregeln266`; der Schluss der Verhandlung bei ausstehender Beweisaufnahme außerhalb der Tagsatzung (§ 193 Abs 3) in `VerhandlungsSchluss193`; die Beweisaufnahme durch beauftragte oder ersuchte Richter folgt in `BeweisaufnahmeRichter282`.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 276 (7 Treffer), § 277 (28), § 278 (0), § 279 (43), § 280 (0), § 281 (0), § 281a (18). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 276, OGH **RS0040310** (`ECLI:AT:OGH0002:1979:RS0040310`, 5Ob757/78; 1979-02-06): »Indirekte Beweisführung durch Verlesung von Vorakten, insbesondere der dort protokollierten Zeugenaussagen zu Beweiszwecken, ist unzulässig (SZ 24/13, GlUNF 3309).« Einordnung: Indirekte Beweisführung durch Verlesung von Vorakten, insbesondere der dort protokollierten Zeugenaussagen, ist unzulässig; modelliert in `vorakteVerwendbar` (Fall `beweisFuerStreitigeTatsache`, siehe Spannungen).
* § 276, OGH **RS0040317** (`ECLI:AT:OGH0002:1974:RS0040317`, 7Ob170/74 (7Ob171/74, 7Ob172/74); 1974-09-12): »Vorakten dürfen nicht zur indirekten Beweisführung herangezogen werden, weil darin eine Verletzung des Unmittelbarkeitsgrundsatzes gelegen wäre; sie können nur zur Feststellung der Vorgänge in der damaligen Verhandlung verwendet werden, etwa um festzustellen, daß ein Zeuge dort anders ausgesagt hat als im laufenden Zivilprozeß.« Einordnung: Vorakten dürfen nicht zur indirekten Beweisführung herangezogen werden, sie können nur zur Feststellung der Vorgänge in der damaligen Verhandlung verwendet werden; modelliert in `vorakteVerwendbar`.
* § 276, OGH **RS0040258** (`ECLI:AT:OGH0002:1966:RS0040258`, 5Ob179/65; 5Ob31/75; 8Ob83/79; 7Ob767/81; 1982-01-21): »Es widerspricht dem Prinzip der Unmittelbarkeit des Zivilprozesses, ein Gutachten, das in einem anderen Verfahren erstattet wurde, zur Entscheidungsgrundlage zu machen.« Einordnung: Es widerspricht dem Prinzip der Unmittelbarkeit, ein in einem anderen Verfahren erstattetes Gutachten zur Entscheidungsgrundlage zu machen; stützt `vorakteVerwendbar` (siehe Spannungen).
* § 277, OGH **RS0135516** (`ECLI:AT:OGH0002:2025:RS0135516`, 2Ob60/25z; 2025-09-18): »§ 277 ZPO gilt in Bezug auf Einvernahmen unabhängig davon, ob sich die zu vernehmende Person im In- oder Ausland aufhält. Die Vernehmung von Personen unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung nach § 277 ZPO hat von Gericht zu Gericht zu erfolgen und erfordert daher die Anwesenheit des Zeugen beim auswärtigen Gericht.« Einordnung: § 277 gilt unabhängig vom Aufenthalt der zu vernehmenden Person; die Vernehmung unter Verwendung technischer Einrichtungen hat von Gericht zu Gericht zu erfolgen und verlangt die Anwesenheit des Zeugen beim auswärtigen Gericht; modelliert in `vernehmungVonGerichtZuGericht`.
* § 277, OGH **RS0129151** (`ECLI:AT:OGH0002:2013:RS0129151`, 6Nc26/13w; 10Nc20/15w; 4Nc22/18z; 2018-11-27): »Die Prüfung der Zweckmäßigkeit oder der prozessualen Richtigkeit des Rechtshilfeersuchens ist dem ersuchten Gericht verwehrt. Dies gilt auch für die Frage, ob das ersuchende Gericht unter Berücksichtigung der Verfahrensökonomie die Einvernahme durch den ersuchten Richter oder jene im Wege einer Videokonferenz gemäß § 277 ZPO für zweckmäßiger oder aus besonderen Gründen für erforderlich erachtet.« Einordnung: Die Prüfung der Zweckmäßigkeit oder der prozessualen Richtigkeit des Rechtshilfeersuchens ist dem ersuchten Gericht verwehrt, auch ob das ersuchende Gericht die Einvernahme durch den ersuchten Richter oder im Wege einer Videokonferenz für zweckmäßiger oder erforderlich erachtet; modelliert in `zweckmaessigkeitPruefbar`.
* § 279, OGH **RS0040362** (`ECLI:AT:OGH0002:1973:RS0040362`, 2Ob158/72; 20Ds3/23f; 2023-12-15): »Eine Fristsetzung im Sinne des § 279 ZPO setzt - vom Fall des § 283 Abs 3 ZPO abgesehen - immer einen Antrag des Gegners der beweisführenden Partei voraus.« Einordnung: Eine Fristsetzung im Sinn des § 279 setzt, vom Fall des § 283 Abs 3 abgesehen, immer einen Antrag des Gegners der beweisführenden Partei voraus; modelliert in `fristZuBestimmen`.
* § 279, OGH **RS0122258** (`ECLI:AT:OGH0002:2007:RS0122258`, 4Ob107/07z; 2007-07-10): »Das Gericht kann gemäß § 279 Abs 1 ZPO Beweisaufnahmen befristen. Solche Beschlüsse können gemäß § 291 Abs 2 ZPO überhaupt nicht angefochten werden.« Einordnung: Das Gericht kann Beweisaufnahmen nach § 279 Abs 1 befristen; solche Beschlüsse sind nicht anfechtbar; modelliert in `rechtsmittelGegenFristbestimmung`.
* § 279, OGH **RS0040425** (`ECLI:AT:OGH0002:1968:RS0040425`, 8Ob7/68; 7Ob165/75; 6Ob321/01a; 5Ob181/09t; 9Ob44/11b; 2Ob97/14z; 1Ob210/16p; 4Ob24/18k; 2018-09-25): »Gegen den vom Prozeßrichter einer Partei erteilten Auftrag, dem Sachverständigen die erforderlichen Unterlagen binnen einer bestimmten Frist zur Verfügung zu stellen, widrigenfalls das Verfahren ohne Rücksicht auf die Beweisaufnahme auf Antrag des Gegners fortgesetzt werden würde, ist ein Rechtsmittel nicht zulässig.« Einordnung: Gegen den Auftrag an eine Partei, dem Sachverständigen die erforderlichen Unterlagen binnen einer Frist zur Verfügung zu stellen, widrigenfalls das Verfahren ohne Rücksicht auf die Beweisaufnahme auf Antrag des Gegners fortgesetzt werde, ist ein Rechtsmittel nicht zulässig; stützt `rechtsmittelGegenFristbestimmung`.
* § 279, OGH **RS0108902** (`ECLI:AT:OGH0002:1997:RS0108902`, 9ObA304/97i; 6Ob106/23s; 2023-11-20): »Durch die Möglichkeit der Beweisbefristung sollen Prozessökonomie und Rechtsschutzpflicht durchgesetzt werden. Auch eine wiederholte Entschuldigung mit Krankheit ist geeignet, eine Prozessverzögerung beziehungsweise eine Beweisvereitelung zu bewirken, so dass die Befristung einer Parteienvernehmung im Rahmen des § 279 ZPO ebenso möglich ist.« Einordnung: Die Befristung ist auch für eine Parteienvernehmung möglich; durch sie sollen Prozessökonomie und Rechtsschutzpflicht durchgesetzt werden; stützt `fristZuBestimmen` (Hindernis von ungewisser Dauer: wiederholte Entschuldigung mit Krankheit).
* § 281a, OGH **RS0126438** (`ECLI:AT:OGH0002:2010:RS0126438`, 2Ob150/10p; 2010-11-11): »Ein Kläger als Privatbeteiligter im Strafverfahren ist als „Partei“ eines früheren gerichtlichen Verfahrens iSd § 281a ZPO anzusehen.« Einordnung: Ein Kläger als Privatbeteiligter im Strafverfahren ist Partei eines früheren gerichtlichen Verfahrens im Sinn des § 281a; modelliert in `alsParteiBeteiligt`.
* § 281a, OGH **RS0040334** (`ECLI:AT:OGH0002:1990:RS0040334`, 7Ob656/90; 9ObA6/93; 2Ob526/93; 2Ob73/94; 2Ob24/95; 10Ob2028/96z; 2Ob119/98h; 1Ob17/99b; 9ObA220/99i; 10Ob67/00a; 6Ob258/00k; 8ObA170/92m; 1Ob189/03f; 4Ob22/05x; 10ObS70/05z; 2Ob59/09d; 1Ob186/18m; 2018-10-17): »Unterlässt das Gericht eine vorherige Bekanntgabe und führt es, ohne den Parteien Gelegenheit zu geben, sich dagegen auszusprechen, trotzdem die Beweisaufnahme nur gemäß § 281a ZPO mittelbar durch, dann verursacht es einen Verfahrensmangel, der eine erhebliche Verletzung des Prozessrechtes im Sinne des § 502 Abs 1 ZPO darstellt. Nur schon vom Erstgericht mittelbar aufgenommene Beweise können jedenfalls durch Verlesung der Beweisaufnahmeprotokolle wiederholt werden und ebenso auch Beweismittel, die nicht mehr zur Verfügung stehen.« Einordnung: Unterlässt das Gericht die vorherige Bekanntgabe und gibt es den Parteien keine Gelegenheit, sich dagegen auszusprechen, ist die Beweisaufnahme nur gemäß § 281a mittelbar ein Verfahrensmangel; schon vom Erstgericht mittelbar aufgenommene Beweise und nicht mehr verfügbare Beweismittel können durch Verlesung der Protokolle wiederholt werden; modelliert in `bekanntgabeVorMittelbarerBeweisaufnahme`.
* § 281a, OGH **RS0040356** (`ECLI:AT:OGH0002:1986:RS0040356`, 1Ob701/85; 8Ob563/88; 10ObS358/89; 9Ob86/90; 7Ob656/90; 9Ob703/91; 10ObS346/91; 10ObS2/92; 10ObS3/92; 10ObS245/92; 9Ob1533/95; 10Ob296/00b; 10ObS336/01m; 10ObS352/01i; 1Ob189/03f; 2003-12-16): »Selbst bei Verzicht auf Anberaumung einer mündlichen Berufungsverhandlung ist eine solche von Amts wegen anzuberaumen, wenn das Berufungsgericht gemäß § 281 a ZPO auf Grund mittelbarer Beweisaufnahme ergänzende Feststellungen treffen will; den Parteien muß Gelegenheit gegeben werden, sich gegen eine mittelbare Beweisaufnahme auszusprechen.« Einordnung: Auch bei Verzicht auf die mündliche Berufungsverhandlung ist sie von Amts wegen anzuberaumen, wenn das Berufungsgericht nach § 281a auf Grund mittelbarer Beweisaufnahme ergänzende Feststellungen treffen will; den Parteien muss Gelegenheit gegeben werden, sich gegen die mittelbare Beweisaufnahme auszusprechen; stützt `bekanntgabeVorMittelbarerBeweisaufnahme`.
* § 276, gelesen, nicht verwertet: RS0040213 (Bindung an Verwaltungsstraferkenntnisse), RS0039957 (Verweisung auf einen Vorakt ersetzt kein Parteienvorbringen), RS0043413 (Beweiswiederholung des Berufungsgerichts) und RS0040313 (Prozessvorbringen in einem anderen Prozess) betreffen die Bindungswirkung und das Parteienvorbringen oder das Rechtsmittelrecht; nicht modelliert.
* § 277, gelesen, nicht verwertet: RS0040338 (Rechtsmittelbeschränkung „des § 277 Abs 4“, siehe Spannungen), RG0000204 (Rekurs des Sachverständigen), RS0040311 und RS0040347 (Enthebung des Sachverständigen, Beweissicherung), RS0040328 (Berufungsgericht ohne Beweisbeschluss), RS0037041 (Beweisthema über den Verfahrensgegenstand hinaus), RS0040305 (Einvernahme informierter Vertreter ohne Namen) betreffen Rechtsmittelrecht, Sachverständige oder Beweisanträge; RW0001032 (Einvernahme einer Partei per Videokonferenz nur ausnahmsweise, Gericht zweiter Instanz) betrifft die Parteienvernehmung, nicht den Wortlaut des § 277; nicht modelliert.
* § 279, gelesen, nicht verwertet: RI0100225 (steht in `Beweisregeln266`), RS0134676 (keine Frist mit zwei Verhandlungsterminen nötig), RS0040415 (Beweisaufnahme durch das Berufungsgericht trotz Ausschluss), RW0000936 (Präklusionsbeschluss außerhalb der Verhandlung, Gericht zweiter Instanz; siehe Spannungen) und RS0034650 und RS0034625 (gehörige Fortsetzung bei Nichterlag des Kostenvorschusses) betreffen Rechtsmittelrecht, Einzelfälle der Fristsetzung oder das Ruhen des Verfahrens; nicht modelliert.
* § 281a, gelesen, nicht verwertet: RS0112459, RS0040339, RS0118509, RS0042533, RS0040610 und RS0040329 (Verlesung von Protokollen im Berufungsverfahren, § 488 Abs 4) und RS0126439 (Mangelhaftigkeit nach Einsicht in einen Strafakt) betreffen das Berufungsverfahren oder einen Einzelfall; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **Vorakten und Unmittelbarkeit (§ 276 Abs 1, § 281a):** RS0040310, RS0040317 und RS0040258 sind Entscheidungen aus den Jahren 1966 bis 1982 (die jüngste Entscheidung ist von 1982; ob sie § 281a schon berücksichtigen konnten, ist hier nicht belegt) und lehnen die Verwertung von Vorakten und fremden Gutachten als Verstoß gegen die Unmittelbarkeit ab. Seit § 281a darf das Protokoll oder ein schriftliches Gutachten unter dessen Voraussetzungen als Beweismittel verwendet werden. Das Modell wendet die Rechtssätze nur mit dem Vorbehalt des § 281a an (`vorakteVerwendbar`: die Verwendung als Beweis für streitige Tatsachen ist nach den Rechtssätzen ausgeschlossen, soweit die Voraussetzungen des § 281a nicht erfüllt sind; bleibt § 281a offen, bleibt es auch die Verwendung).
* **Verhältnis der Ziffern in § 281a:** Der Text verbindet Z 1 und Z 2 nicht ausdrücklich. Zwei Lesarten sind möglich: Z 1 für die beteiligten und Z 2 für die nicht beteiligten Parteien, beides zugleich (kumulativ), oder Z 1 und Z 2 als Alternativen. Das Modell entscheidet das nicht: Gibt es keine nicht beteiligten Parteien, entscheidet Z 1 allein (Z 2 ist leer erfüllt); gibt es sie, ist das Ergebnis `besteht`, wenn Z 1 und Z 2 erfüllt sind, `ausgeschlossen`, wenn keine erfüllt ist, und `offen`, wenn nur eine erfüllt ist (`beweisaufnahmeVerwendbar`). Ob eine Person ‚Partei‘ des früheren Verfahrens war, folgt aus ihrer Rolle (`alsParteiBeteiligt`, OGH RS0126438).
* **„Abs 4“ des § 277 in RS0040338:** Der Rechtssatz spricht von der Rechtsmittelbeschränkung des § 277 Abs 4; der geltende § 277 hat nur einen Absatz (Rechtsmittelbeschränkung nicht im geltenden Text). Das Modell übernimmt daraus nichts.
* **Präklusionsbeschluss außerhalb der Verhandlung (RW0000936):** Das Gericht zweiter Instanz hält ihn für zulässig, wenn der Gegner zuvor Gelegenheit zur Stellungnahme hatte, und nennt als Gegenteil den Rechtssatz RS0036930, der im Zwischenspeicher nicht liegt (nicht gelesen). Das Modell sagt dazu nichts (`fristZuBestimmen` regelt nur die Fristsetzung).
* **„nach vollständiger Erörterung des Sachverhaltes“ (§ 278 Abs 1):** Der Text nennt das Merkmal, ohne Grenzen für „vollständig“; es ist hier eine Eingabe (Tatsache), keine Wertung des Modells (`anordnungZulaessig`).

## Befunde

* **Unmittelbarkeit (`aufnahme_verhandlung_beispiele`, `aufnahme_verhandlung_monoton`, `verfuegung_beispiele`, `vorakte_beispiele`):** Die für erheblich gehaltenen Beweise sind im Lauf der Verhandlung vor dem erkennenden Gericht aufzunehmen, es sei denn, das Gericht ordnet die Aufnahme außerhalb der Tagsatzung an; Vorakten dürfen nicht als Beweis für streitige Tatsachen dienen, außer unter den Voraussetzungen des § 281a.
* **Technische Einrichtungen (`video_beispiele`, `video_monoton`, `gericht_zu_gericht_beispiele`, `pruefung_beispiele`):** Statt der Einvernahme durch einen ersuchten Richter ist nach den technischen Möglichkeiten eine unmittelbare Beweisaufnahme unter Verwendung von Wort- und Bildübertragung durchzuführen, es sei denn, die Einvernahme durch einen Richter ist zweckmäßiger oder erforderlich; das ersuchte Gericht prüft die Zweckmäßigkeit nicht.
* **Reihenfolge und Fortsetzung (`anordnung_beispiele`, `anordnung_monoton`, `wiederaufnahme_beispiele`, `wiederaufnahme_193`, `fortsetzung_beispiele`, `tagsatzung_beispiele`, `bekanntgabe_beispiele`):** Nicht sogleich ausführbare Beweisaufnahmen sind erst nach vollständiger Erörterung anzuordnen; nach ihrer Vollendung ist die Verhandlung von Amts wegen wieder aufzunehmen, wenn nicht der Schluss nach § 193 Abs 3 erfolgte; bei erstreckter Tagsatzung ist sie zugleich zur Fortsetzung zu bestimmen, bei Beweisaufnahme durch einen Richter nach Einlangen der Akten von Amts wegen anzuberaumen.
* **Befristung (`frist_beispiele`, `fortgesetzt_beispiele`, `benuetzt_beispiele`, `benuetzt_monoton`, `rechtsmittel_frist_beispiele`):** Auf Antrag des Gegners der beweisführenden Partei bestimmt das Gericht bei Hindernissen von ungewisser Dauer, zweifelhafter Ausführbarkeit oder Beweisaufnahme im Ausland eine Frist, nach deren fruchtlosem Ablauf die Verhandlung fortgesetzt wird; der spät aufgenommene Beweis ist nur benützbar, wenn er das Verfahren nicht verzögert; die Fristbestimmung ist nicht anfechtbar.
* **Stenographen (`aufzeichnung_beispiele`, `eid_beispiele`, `bestellung_beispiele`, `uebertragung_beispiele`, `uebertragung_grenzen`, `kosten_beispiele`):** Die Aufzeichnung der Beweisaufnahme durch beeidete Stenographen kann auf Antrag gestattet werden; sie werden vom Vorsitzenden auf Vorschlag des Antragstellers bestellt, die Übertragung ist binnen 48 Stunden zu übergeben, die Kosten trägt der Antragsteller ohne Ersatzanspruch, sofern nicht beide Parteien sie übereinstimmend beantragen.
* **Frühere Beweisaufnahmen (`beteiligung_beispiele`, `einverstanden_beispiele`, `nichtbeteiligte_beispiele`, `beteiligte_parteien_beispiele`, `verwendbar_beispiele`, `vorakte_offen_durchgereicht`, `bekanntgabe_beispiele`):** Das Protokoll oder ein schriftliches Gutachten aus einem früheren gerichtlichen Verfahren kann als Beweismittel verwendet werden, wenn die beteiligten Parteien nicht ausdrücklich das Gegenteil beantragen oder das Beweismittel nicht mehr verfügbar ist und die nicht beteiligten Parteien ausdrücklich zustimmen; sind nur Z 1 oder nur Z 2 erfüllt, bleibt der Ausgang offen (Lesart der Ziffern); die Bekanntgabe mit Gelegenheit zum Widerspruch ist vorher nötig, außer bei schon mittelbar aufgenommenen oder nicht mehr verfügbaren Beweismitteln.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `Beweisregeln266`: `Ausgang.nichtGeregelt`; Pflichten und Befugnisse: `besteht` erfüllt oder angeordnet, `ausgeschlossen` untersagt oder verfehlt; „das Gericht für erheblich hält“, „technische Möglichkeiten“, „zweckmäßiger“ und ähnliche Maßstäbe sind Wertungen (Voreinstellung offen), soweit sie nicht Tatsachen sind.
* Fristen in Stunden zählen vom Zeitpunkt der Aufzeichnung (Eingabe: verstrichene Stunden); „binnen 48 Stunden“ heißt höchstens 48 Stunden.

## Nicht modelliert

Keine Stelle des Pakets bleibt unmodelliert: Alle Absätze, Sätze und Ziffern der §§ 276 bis 281a tragen einen `@key`.

## Mutationstest

`tools/mutiere.py`: 99 Mutanten, 80 gültig, 79 getötet, 1 überlebt, 19 ungültig. Der Überlebende vertauscht die Argumente der Disjunktion in `nichtBeteiligteZugestimmt alleParteienBeteiligt ausdruecklicheZustimmung`; `||` ist kommutativ, der Mutant ist gleichwertig. Sätze ohne brechenden Mutanten (6 von 29): `aufnahme_verhandlung_monoton`, `video_monoton`, `anordnung_monoton`, `benuetzt_monoton`, `bestellung_beispiele`, `beteiligung_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (eine Ausgabe oder Wertungszuordnung geändert) und von Sätzen des Moduls gebrochen: `bestellung` (`bestellung_beispiele`); `alsParteiBeteiligt` (`beteiligung_beispiele`). Die Monotonie- und Unabhängigkeitssätze brechen Handmutanten (der Fall `offen` wird `besteht`, oder ein bisher ungenutzter Parameter wird benutzt): `aufnahmeInVerhandlung` (`aufnahme_verhandlung_beispiele`, `aufnahme_verhandlung_monoton`); `unmittelbareAufnahmePerVideo` (`video_beispiele`, `video_monoton`); `anordnungZulaessig` (`anordnung_beispiele`, `anordnung_monoton`); `beweisBenuetzbar` (`benuetzt_beispiele`, `benuetzt_monoton`).

Nach dem Review (Befunde 1, 5, 6) neu mutiert: `beweisaufnahmeVerwendbar`, `vorakteVerwendbar`, `bekanntgabeVorMittelbarerBeweisaufnahme` (21 Mutanten des Werkzeugs, 17 gültig, 16 getötet; der Überlebende vertauscht die Argumente von `nichtBeteiligteZugestimmt` und ist gleichwertig, `||` ist kommutativ). Handmutanten, von Sätzen gebrochen: `vorakteVerwendbar` (`offen` wird `besteht`, `nichtGeregelt` wird `besteht`: `vorakte_beispiele`), `alleParteienBeteiligt` (`all` zu `any`: `beteiligte_parteien_beispiele`), `alsParteiBeteiligt` (`beteiligung_beispiele`), `beweisaufnahmeVerwendbar` (`offen` zu `ausgeschlossen`, `&&` zu `||`: `verwendbar_beispiele`), `bekanntgabeVorMittelbarerBeweisaufnahme` (Parameter weggelassen: `bekanntgabe_beispiele`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 276, 277, 278, 279, 280, 281, 281a ZPO, OGH RS0135516, RS0129151, RS0040362, RS0122258 | `aufnahme_verhandlung_beispiele`, `video_beispiele`, `anordnung_beispiele`, `frist_beispiele`, `verwendbar_beispiele`

namespace AustrianLawLean.ZPO.Beweisaufnahme276

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Unmittelbarkeit (§ 276) -/

/-- Sind die Beweise im Lauf der Verhandlung vor dem erkennenden Gericht aufzunehmen? Ja (`besteht`), wenn das Gericht sie für erheblich hält (Wertung `erheblich`: ja `besteht`, nein `nichtGeregelt`, offen `offen`), sofern es nicht die Beweisaufnahme außerhalb der Verhandlungstagsatzung angeordnet hat (dann `nichtGeregelt`).
    * @key p276/abs1 -/
def aufnahmeInVerhandlung (ausserhalbAngeordnet : Bool) (erheblich : Wertung) : Ausgang :=
  if ausserhalbAngeordnet then .nichtGeregelt else Ausgang.ausWertung erheblich

/-- Wie ein Vorakt verwendet werden soll. -/
inductive Vorakteverwendung where
  /-- Als Beweis für streitige Tatsachen (indirekte Beweisführung). -/
  | beweisFuerStreitigeTatsache
  /-- Zur Feststellung der Vorgänge in der damaligen Verhandlung (etwa dass ein Zeuge dort anders ausgesagt hat). -/
  | feststellungVorgaengeDamaligerVerhandlung
  deriving DecidableEq, Repr

/-- Ist die Verwendung des Vorakts zulässig? Als Beweis für streitige Tatsachen nur unter den Voraussetzungen des § 281a: Ausgang von `beweisaufnahmeVerwendbar` `besteht` gibt `besteht`, `offen` gibt `offen` (die Lesart von Z 1 und Z 2 bleibt dann offen), jeder andere Ausgang `ausgeschlossen` (OGH RS0040310, RS0040317, RS0040258); zur Feststellung der Vorgänge in der damaligen Verhandlung ja (`besteht`).
    * @key p276/abs1 -/
def vorakteVerwendbar (v : Vorakteverwendung) (nach281a : Ausgang) : Ausgang :=
  match v with
  | .beweisFuerStreitigeTatsache =>
    match nach281a with
    | .besteht => .besteht
    | .offen => .offen
    | .ausgeschlossen | .nichtGeregelt => .ausgeschlossen
  | .feststellungVorgaengeDamaligerVerhandlung => .besteht

/-- Hat das Prozessgericht das Erforderliche zu verfügen? Ja (`besteht`), wenn die Aufnahme eines Beweises außerhalb der Verhandlungstagsatzung durch einen beauftragten oder ersuchten Richter notwendig wird; sonst `nichtGeregelt`.
    * @key p276/abs2 -/
def prozessgerichtVerfuegt (aufnahmeDurchBeauftragtenOderErsuchtenNotwendig : Bool) : Ausgang :=
  if aufnahmeDurchBeauftragtenOderErsuchtenNotwendig then .besteht else .nichtGeregelt

/-! ## Technische Einrichtungen (§ 277) -/

/-- Hat das Gericht statt der Einvernahme durch einen ersuchten Richter eine unmittelbare Beweisaufnahme unter Verwendung technischer Einrichtungen durchzuführen? Ja (`besteht`) nach Maßgabe der technischen Möglichkeiten, wenn nicht die Einvernahme durch einen beauftragten oder ersuchten Richter unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder aus besonderen Gründen erforderlich ist (Wertung `richterEinvernahmeZweckmaessigerOderErforderlich`: ja `nichtGeregelt`, nein `besteht`, offen `offen`); ohne technische Möglichkeit oder ohne vorgesehene Einvernahme durch den ersuchten Richter regelt § 277 nichts (`nichtGeregelt`).
    * @key p277/t1 -/
def unmittelbareAufnahmePerVideo (einvernahmeDurchErsuchtenRichterVorgesehen technischMoeglich : Bool) (richterEinvernahmeZweckmaessigerOderErforderlich : Wertung) : Ausgang :=
  if einvernahmeDurchErsuchtenRichterVorgesehen && technischMoeglich then
    Ausgang.ausWertung (Wertung.nicht richterEinvernahmeZweckmaessigerOderErforderlich)
  else .nichtGeregelt

/-- Ist die Vernehmung über Wort- und Bildübertragung ordnungsgemäß? Von Gericht zu Gericht, mit dem Zeugen beim auswärtigen Gericht (`besteht`), gleich ob er sich im In- oder Ausland aufhält (OGH RS0135516); sonst `ausgeschlossen`.
    * @key p277/t1 -/
def vernehmungVonGerichtZuGericht (zeugeBeimAuswaertigenGericht : Bool) : Ausgang :=
  if zeugeBeimAuswaertigenGericht then .besteht else .ausgeschlossen

/-- Darf das ersuchte Gericht die Zweckmäßigkeit des Ersuchens prüfen? Nein (`ausgeschlossen`; OGH RS0129151); für das ersuchende Gericht regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p277/t1 -/
def zweckmaessigkeitPruefbar (ersuchtesGericht : Bool) : Ausgang :=
  if ersuchtesGericht then .ausgeschlossen else .nichtGeregelt

/-! ## Reihenfolge der Beweisaufnahmen (§ 278) -/

/-- Darf die Beweisaufnahme angeordnet werden? Eine nicht sogleich ausführbare Beweisaufnahme erst nach vollständiger Erörterung des Sachverhaltes (`besteht`); vorher nur, wenn die Umstände einen anderen Vorgang notwendig machen oder dem Gericht zweckmäßig erscheinen lassen (Wertung `andererVorgangNoetigOderZweckmaessig`: ja `besteht`, nein `ausgeschlossen`, offen `offen`); eine sogleich ausführbare regelt Abs 1 nicht (`nichtGeregelt`).
    * @key p278/abs1 -/
def anordnungZulaessig (sofortAusfuehrbar vollstaendigErortert : Bool) (andererVorgangNoetigOderZweckmaessig : Wertung) : Ausgang :=
  if sofortAusfuehrbar then .nichtGeregelt
  else if vollstaendigErortert then .besteht
  else befugnis andererVorgangNoetigOderZweckmaessig

/-- Ist die Verhandlung von Amts wegen wieder aufzunehmen? Ja (`besteht`), wenn die Beweisaufnahme vollendet ist und nicht die Voraussetzungen des § 193 Abs 3 vorliegen; sonst `nichtGeregelt`.
    * @key p278/abs2/satz1
    * @key p278/abs2/satz2 -/
def verhandlungWiederaufzunehmen (beweisaufnahmeVollendet voraussetzungenNach193Abs3 : Bool) : Ausgang :=
  if beweisaufnahmeVollendet && !voraussetzungenNach193Abs3 then .besteht else .nichtGeregelt

/-! ## Befristung der Beweisaufnahme (§ 279) -/

/-- Hat das Gericht eine Frist zu bestimmen? Ja (`besteht`) auf Antrag des Gegners der beweisführenden Partei (OGH RS0040362), wenn der Aufnahme ein Hindernis von ungewisser Dauer entgegensteht, die Ausführbarkeit zweifelhaft ist oder die Beweisaufnahme außerhalb des Geltungsgebietes erfolgen soll (auch für die Parteienvernehmung; OGH RS0108902); sonst `nichtGeregelt`.
    * @key p279/abs1 -/
def fristZuBestimmen (hindernisUngewisserDauer ausfuehrbarkeitZweifelhaft ausserhalbGeltungsgebiet antragDesGegners : Bool) : Ausgang :=
  if (hindernisUngewisserDauer || ausfuehrbarkeitZweifelhaft || ausserhalbGeltungsgebiet) && antragDesGegners then .besteht else .nichtGeregelt

/-- Wird die Verhandlung ohne Rücksicht auf die ausstehende Beweisaufnahme fortgesetzt? Ja (`besteht`), wenn die Frist fruchtlos abgelaufen ist und eine der Parteien es begehrt; sonst `nichtGeregelt`.
    * @key p279/abs1 -/
def verhandlungFortgesetzt (fristFruchtlosAbgelaufen begehrenEinerPartei : Bool) : Ausgang :=
  if fristFruchtlosAbgelaufen && begehrenEinerPartei then .besteht else .nichtGeregelt

/-- Kann der Beweis bei der fortgesetzten Verhandlung benützt werden? Nur wenn dadurch das Verfahren nicht verzögert wird (Wertung `verzoegertDasVerfahren`: nein `besteht`, ja `ausgeschlossen`, offen `offen`); vor der Fortsetzung nach fruchtlosem Fristablauf regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p279/abs2 -/
def beweisBenuetzbar (fortgesetztNachFruchtlosemFristablauf : Bool) (verzoegertDasVerfahren : Wertung) : Ausgang :=
  if fortgesetztNachFruchtlosemFristablauf then befugnis (Wertung.nicht verzoegertDasVerfahren) else .nichtGeregelt

/-- Ist ein Rechtsmittel gegen die Fristbestimmung zulässig? Nein (`ausgeschlossen`; OGH RS0122258, RS0040425); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p279/abs1 -/
def rechtsmittelGegenFristbestimmung (istFristbestimmungNach279 : Bool) : Ausgang :=
  if istFristbestimmungNach279 then .ausgeschlossen else .nichtGeregelt

/-! ## Aufzeichnung durch Stenographen (§ 280) -/

/-- Kann das Prozessgericht die Aufzeichnung durch beeidete Stenographen gestatten? Auf Antrag ja (`besteht`); ohne Antrag regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p280/abs1/satz1 -/
def aufzeichnungGestattbar (antragGestellt : Bool) : Ausgang :=
  if antragGestellt then .besteht else .nichtGeregelt

/-- Hat der Stenograph einen Eid zu leisten? Ja (`besteht`), wenn er nicht im Allgemeinen beeidet ist; die Beeidigung entfällt, wenn ein gerichtlicher Beamter bestellt wird (`ausgeschlossen`); ist er allgemein beeidet, regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p280/abs1/satz2
    * @key p280/abs1/satz3 -/
def eidZuLeisten (allgemeinBeeidet gerichtlicherBeamter : Bool) : Ausgang :=
  if gerichtlicherBeamter then .ausgeschlossen else if allgemeinBeeidet then .nichtGeregelt else .besteht

/-- Wer den Stenographen bestellt. -/
inductive Bestellender where
  /-- Der Vorsitzende. -/
  | vorsitzender
  /-- Der Antragsteller. -/
  | antragsteller
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer bestellt den Stenographen? Der Vorsitzende (`besteht`) auf Vorschlag des Antragstellers; der Antragsteller selbst bestellt nicht (`ausgeschlossen`); für andere regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p280/abs2 -/
def bestellung : Bestellender → Ausgang
  | .vorsitzender => .besteht
  | .antragsteller => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- Die Frist für die Übertragung: 48 Stunden nach der Aufzeichnung.
    * @key p280/abs3 -/
def uebertragungsfristStunden : Nat := 48

/-- Ist die Übertragung ordnungsgemäß erfolgt? Binnen 48 Stunden nach der Aufzeichnung dem Vorsitzenden oder dem betrauten Richter übergeben und den Akten beigelegt (`besteht`), sonst `ausgeschlossen`.
    * @key p280/abs3 -/
def uebertragungErfuellt (stundenSeitAufzeichnung : Nat) (uebergeben aktenBeigelegt : Bool) : Ausgang :=
  if uebergeben && aktenBeigelegt && stundenSeitAufzeichnung ≤ uebertragungsfristStunden then .besteht else .ausgeschlossen

/-- Wer die Kosten der stenographischen Aufzeichnung trägt. -/
inductive Kostentragung where
  /-- Die antragstellende Partei trägt alle Kosten ohne Anspruch auf Erstattung, auch bei Sieg. -/
  | antragstellerOhneErsatz
  /-- Der Text sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wer trägt die Kosten? Wird die Aufzeichnung nicht von beiden Parteien übereinstimmend beantragt, trägt die antragstellende Partei alle Kosten ohne Anspruch auf Erstattung, selbst für den Fall ihres Sieges; sonst regelt Abs 4 nichts.
    * @key p280/abs4 -/
def kostentragung (vonBeidenParteienUebereinstimmendBeantragt : Bool) : Kostentragung :=
  if vonBeidenParteienUebereinstimmendBeantragt then .nichtGeregelt else .antragstellerOhneErsatz

/-! ## Erstreckung der Tagsatzung (§ 281) -/

/-- Ist die Tagsatzung zugleich zur Fortsetzung der mündlichen Verhandlung zu bestimmen? Ja (`besteht`), wenn zum Zweck einer Beweisaufnahme vor dem erkennenden Gericht eine Tagsatzung erstreckt werden muss; sonst `nichtGeregelt`.
    * @key p281/abs1 -/
def tagsatzungZugleichFortsetzung (erstreckungFuerBeweisaufnahmeNoetig : Bool) : Ausgang :=
  if erstreckungFuerBeweisaufnahmeNoetig then .besteht else .nichtGeregelt

/-- Ist die Tagsatzung von Amts wegen anzuberaumen? Ja (`besteht`), wenn die Beweisaufnahme durch einen beauftragten oder ersuchten Richter geschehen muss, sich der Zeitpunkt der Beendigung nicht mit Sicherheit bestimmen lässt und die Beweisaufnahme-Akten und Protokolle eingelangt sind; sonst `nichtGeregelt`.
    * @key p281/abs2 -/
def tagsatzungVonAmtsWegen (durchBeauftragtenOderErsuchten zeitpunktUngewiss aktenEingelangt : Bool) : Ausgang :=
  if durchBeauftragtenOderErsuchten && zeitpunktUngewiss && aktenEingelangt then .besteht else .nichtGeregelt

/-- Ist die Tagsatzung den Parteien bekannt zu geben? Ja (`besteht`), wenn sie nach Abs 2 anberaumt ist; sonst `nichtGeregelt`.
    * @key p281/abs2 -/
def tagsatzungBekanntgeben (nachAbs2Anberaumt : Bool) : Ausgang :=
  if nachAbs2Anberaumt then .besteht else .nichtGeregelt

/-! ## Verwertung früherer Beweisaufnahmen (§ 281a) -/

/-- Die Rolle im früheren gerichtlichen Verfahren. -/
inductive Rolle where
  /-- Partei des früheren Verfahrens. -/
  | partei
  /-- Der Kläger als Privatbeteiligter im Strafverfahren (OGH RS0126438). -/
  | privatbeteiligterKlaeger
  /-- Eine andere Rolle (etwa Zeuge). -/
  | andere
  deriving DecidableEq, Repr

/-- War die Person an dem früheren gerichtlichen Verfahren als Partei beteiligt? Partei und Privatbeteiligter ja (`besteht`; OGH RS0126438), andere regelt Z 1 nicht (`nichtGeregelt`).
    * @key p281a/z1/satz1 -/
def alsParteiBeteiligt : Rolle → Ausgang
  | .partei => .besteht
  | .privatbeteiligterKlaeger => .besteht
  | .andere => .nichtGeregelt

/-- Sind die am früheren Verfahren beteiligten Parteien einverstanden? Wenn nicht eine von ihnen ausdrücklich das Gegenteil beantragt (lit a) oder das Beweismittel nicht mehr zur Verfügung steht (lit b).
    * @key p281a/z1/lita
    * @key p281a/z1/litb -/
def beteiligteParteienEinverstanden (gegenteilAusdruecklichBeantragt beweismittelNichtMehrVerfuegbar : Bool) : Bool :=
  !gegenteilAusdruecklichBeantragt || beweismittelNichtMehrVerfuegbar

/-- Waren alle Parteien des jetzigen Verfahrens am früheren gerichtlichen Verfahren beteiligt? Ja, wenn jede Rolle nach `alsParteiBeteiligt` `besteht` ergibt; eine Rolle `andere` (etwa Zeuge) gilt als nicht beteiligt (Z 1 Satz 1 regelt sie nicht, Z 2 handelt von den „nicht beteiligt gewesenen“ Parteien). Eingabe ist die Liste der Rollen der Parteien im früheren Verfahren.
    * @key p281a/z1/satz1 -/
def alleParteienBeteiligt (rollen : List Rolle) : Bool :=
  rollen.all fun r => decide (alsParteiBeteiligt r = .besteht)

/-- Haben die am früheren Verfahren nicht beteiligten Parteien zugestimmt? Wenn es keine solchen Parteien gibt (alle waren beteiligt) oder sie ausdrücklich zustimmen.
    * @key p281a/z2 -/
def nichtBeteiligteZugestimmt (alleParteienBeteiligt ausdruecklicheZustimmung : Bool) : Bool :=
  alleParteienBeteiligt || ausdruecklicheZustimmung

/-- Kann das Protokoll oder das schriftliche Sachverständigengutachten als Beweismittel verwendet und von einer neuerlichen Beweisaufnahme Abstand genommen werden? Ohne frühere Beweisaufnahme über streitige Tatsachen regelt § 281a nichts (`nichtGeregelt`). Sonst gilt: Waren alle Parteien beteiligt (`alleParteienBeteiligt`), entscheidet Z 1 (`beteiligteParteienEinverstanden`) allein: `besteht` oder `ausgeschlossen`. Gibt es nicht beteiligte Parteien, hängt es von beiden Ziffern ab: sind Z 1 und Z 2 (`nichtBeteiligteZugestimmt`) erfüllt, `besteht`; ist keine erfüllt, `ausgeschlossen`; ist nur eine erfüllt, `offen`, weil der Text Z 1 und Z 2 nicht verbindet (kumulative oder alternative Lesart, siehe Spannungen). Die Annahme ‚beides zugleich‘ ist damit nicht entschieden.
    * @key p281a/t1/satz1
    * @key p281a/z1/satz1 -/
def beweisaufnahmeVerwendbar (fruehereBeweisaufnahme : Bool) (rollen : List Rolle) (gegenteilAusdruecklichBeantragt beweismittelNichtMehrVerfuegbar ausdruecklicheZustimmung : Bool) : Ausgang :=
  let z1 := beteiligteParteienEinverstanden gegenteilAusdruecklichBeantragt beweismittelNichtMehrVerfuegbar
  let z2 := nichtBeteiligteZugestimmt (alleParteienBeteiligt rollen) ausdruecklicheZustimmung
  if !fruehereBeweisaufnahme then .nichtGeregelt
  else if alleParteienBeteiligt rollen then (if z1 then .besteht else .ausgeschlossen)
  else if z1 && z2 then .besteht
  else if !z1 && !z2 then .ausgeschlossen
  else .offen

/-- Ist vor der mittelbaren Beweisaufnahme nach § 281a den Parteien Gelegenheit zu geben, sich dagegen auszusprechen? Ja (`besteht`, erfüllt, wenn bekannt gegeben), sonst Verfahrensmangel (`ausgeschlossen`; OGH RS0040334, RS0040356); für schon vom Erstgericht mittelbar aufgenommene Beweise und für Beweismittel, die nicht mehr zur Verfügung stehen, können die Protokolle jedenfalls verlesen werden (`nichtGeregelt`; OGH RS0040334, zweiter Satz).
    * @key p281a/t1/satz1 -/
def bekanntgabeVorMittelbarerBeweisaufnahme (bereitsMittelbarVomErstgericht beweismittelNichtMehrVerfuegbar bekanntgegebenMitGelegenheitZumWiderspruch : Bool) : Ausgang :=
  if bereitsMittelbarVomErstgericht || beweismittelNichtMehrVerfuegbar then .nichtGeregelt
  else if bekanntgegebenMitGelegenheitZumWiderspruch then .besteht else .ausgeschlossen

/-! ## Sätze -/

theorem aufnahme_verhandlung_beispiele :
    aufnahmeInVerhandlung false .ja = .besteht ∧ aufnahmeInVerhandlung false .nein = .nichtGeregelt ∧
    aufnahmeInVerhandlung false .offen = .offen ∧ aufnahmeInVerhandlung true .ja = .nichtGeregelt := by
  decide

theorem aufnahme_verhandlung_monoton (b : Bool) : Monoton (fun w => aufnahmeInVerhandlung b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> (try cases y) <;> simp [aufnahmeInVerhandlung, Ausgang.ausWertung]

theorem verfuegung_beispiele :
    prozessgerichtVerfuegt true = .besteht ∧ prozessgerichtVerfuegt false = .nichtGeregelt := by
  decide

theorem vorakte_beispiele :
    vorakteVerwendbar .beweisFuerStreitigeTatsache .ausgeschlossen = .ausgeschlossen ∧ vorakteVerwendbar .beweisFuerStreitigeTatsache .besteht = .besteht ∧
    vorakteVerwendbar .beweisFuerStreitigeTatsache .offen = .offen ∧ vorakteVerwendbar .beweisFuerStreitigeTatsache .nichtGeregelt = .ausgeschlossen ∧
    vorakteVerwendbar .feststellungVorgaengeDamaligerVerhandlung .ausgeschlossen = .besteht ∧
    vorakteVerwendbar .feststellungVorgaengeDamaligerVerhandlung .offen = .besteht := by
  decide

theorem video_beispiele :
    unmittelbareAufnahmePerVideo true true .nein = .besteht ∧ unmittelbareAufnahmePerVideo true true .ja = .nichtGeregelt ∧
    unmittelbareAufnahmePerVideo true true .offen = .offen ∧ unmittelbareAufnahmePerVideo true false .nein = .nichtGeregelt ∧
    unmittelbareAufnahmePerVideo false true .nein = .nichtGeregelt := by
  decide

theorem video_monoton (a b : Bool) : Monoton (fun w => unmittelbareAufnahmePerVideo a b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> (try cases y) <;>
    simp [unmittelbareAufnahmePerVideo, Ausgang.ausWertung, Wertung.nicht]

theorem gericht_zu_gericht_beispiele :
    vernehmungVonGerichtZuGericht true = .besteht ∧ vernehmungVonGerichtZuGericht false = .ausgeschlossen := by
  decide

theorem pruefung_beispiele :
    zweckmaessigkeitPruefbar true = .ausgeschlossen ∧ zweckmaessigkeitPruefbar false = .nichtGeregelt := by
  decide

theorem anordnung_beispiele :
    anordnungZulaessig false true .nein = .besteht ∧ anordnungZulaessig false false .ja = .besteht ∧
    anordnungZulaessig false false .nein = .ausgeschlossen ∧ anordnungZulaessig false false .offen = .offen ∧
    anordnungZulaessig true false .nein = .nichtGeregelt ∧ anordnungZulaessig true true .ja = .nichtGeregelt := by
  decide

theorem anordnung_monoton (a b : Bool) : Monoton (fun w => anordnungZulaessig a b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> (try cases y) <;> simp [anordnungZulaessig, befugnis]

theorem wiederaufnahme_beispiele :
    verhandlungWiederaufzunehmen true false = .besteht ∧ verhandlungWiederaufzunehmen true true = .nichtGeregelt ∧
    verhandlungWiederaufzunehmen false false = .nichtGeregelt ∧ verhandlungWiederaufzunehmen false true = .nichtGeregelt := by
  decide

/-- Nach einem vorzeitigen Schluss gemäß § 193 Abs 3 (beide Parteien verzichten) ist die Verhandlung nicht wieder aufzunehmen. -/
theorem wiederaufnahme_193 :
    verhandlungWiederaufzunehmen true (decide (AustrianLawLean.ZPO.VerhandlungsSchluss193.vorzeitigerSchluss true true .nein = .besteht)) = .nichtGeregelt := by
  decide

theorem frist_beispiele :
    fristZuBestimmen true false false true = .besteht ∧ fristZuBestimmen false true false true = .besteht ∧
    fristZuBestimmen false false true true = .besteht ∧ fristZuBestimmen true true true false = .nichtGeregelt ∧
    fristZuBestimmen false false false true = .nichtGeregelt := by
  decide

theorem fortgesetzt_beispiele :
    verhandlungFortgesetzt true true = .besteht ∧ verhandlungFortgesetzt true false = .nichtGeregelt ∧
    verhandlungFortgesetzt false true = .nichtGeregelt ∧ verhandlungFortgesetzt false false = .nichtGeregelt := by
  decide

theorem benuetzt_beispiele :
    beweisBenuetzbar true .nein = .besteht ∧ beweisBenuetzbar true .ja = .ausgeschlossen ∧
    beweisBenuetzbar true .offen = .offen ∧ beweisBenuetzbar false .nein = .nichtGeregelt := by
  decide

theorem benuetzt_monoton (b : Bool) : Monoton (fun w => beweisBenuetzbar b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> (try cases y) <;> simp [beweisBenuetzbar, befugnis, Wertung.nicht]

theorem rechtsmittel_frist_beispiele :
    rechtsmittelGegenFristbestimmung true = .ausgeschlossen ∧ rechtsmittelGegenFristbestimmung false = .nichtGeregelt := by
  decide

theorem aufzeichnung_beispiele :
    aufzeichnungGestattbar true = .besteht ∧ aufzeichnungGestattbar false = .nichtGeregelt := by
  decide

theorem eid_beispiele :
    eidZuLeisten false false = .besteht ∧ eidZuLeisten true false = .nichtGeregelt ∧
    eidZuLeisten false true = .ausgeschlossen ∧ eidZuLeisten true true = .ausgeschlossen := by
  decide

theorem bestellung_beispiele :
    bestellung .vorsitzender = .besteht ∧ bestellung .antragsteller = .ausgeschlossen ∧ bestellung .andere = .nichtGeregelt := by
  decide

theorem uebertragung_beispiele :
    uebertragungErfuellt 10 true true = .besteht ∧ uebertragungErfuellt 10 false true = .ausgeschlossen ∧
    uebertragungErfuellt 10 true false = .ausgeschlossen := by
  decide

theorem uebertragung_grenzen :
    uebertragungErfuellt 48 true true = .besteht ∧ uebertragungErfuellt 49 true true = .ausgeschlossen ∧
    uebertragungErfuellt 0 true true = .besteht := by
  decide

theorem kosten_beispiele :
    kostentragung false = .antragstellerOhneErsatz ∧ kostentragung true = .nichtGeregelt := by
  decide

theorem tagsatzung_beispiele :
    tagsatzungZugleichFortsetzung true = .besteht ∧ tagsatzungZugleichFortsetzung false = .nichtGeregelt ∧
    tagsatzungVonAmtsWegen true true true = .besteht ∧ tagsatzungVonAmtsWegen true true false = .nichtGeregelt ∧
    tagsatzungVonAmtsWegen true false true = .nichtGeregelt ∧ tagsatzungVonAmtsWegen false true true = .nichtGeregelt ∧
    tagsatzungBekanntgeben true = .besteht ∧ tagsatzungBekanntgeben false = .nichtGeregelt := by
  decide

theorem beteiligung_beispiele :
    alsParteiBeteiligt .partei = .besteht ∧ alsParteiBeteiligt .privatbeteiligterKlaeger = .besteht ∧
    alsParteiBeteiligt .andere = .nichtGeregelt := by
  decide

theorem einverstanden_beispiele :
    beteiligteParteienEinverstanden false false = true ∧ beteiligteParteienEinverstanden true false = false ∧
    beteiligteParteienEinverstanden true true = true ∧ beteiligteParteienEinverstanden false true = true := by
  decide

theorem nichtbeteiligte_beispiele :
    nichtBeteiligteZugestimmt true false = true ∧ nichtBeteiligteZugestimmt false true = true ∧
    nichtBeteiligteZugestimmt false false = false := by
  decide

theorem verwendbar_beispiele :
    -- alle Parteien beteiligt: Z 1 entscheidet allein
    beweisaufnahmeVerwendbar true [.partei, .privatbeteiligterKlaeger] false false false = .besteht ∧
    beweisaufnahmeVerwendbar true [.partei] true false false = .ausgeschlossen ∧
    beweisaufnahmeVerwendbar true [.partei] true true false = .besteht ∧
    -- nicht beteiligte Partei: beide Ziffern erfüllt, keine erfüllt, nur eine erfüllt (beidseitig, Grenzfälle `offen`)
    beweisaufnahmeVerwendbar true [.partei, .andere] false false true = .besteht ∧
    beweisaufnahmeVerwendbar true [.partei, .andere] true false false = .ausgeschlossen ∧
    beweisaufnahmeVerwendbar true [.partei, .andere] false false false = .offen ∧
    beweisaufnahmeVerwendbar true [.partei, .andere] true false true = .offen ∧
    beweisaufnahmeVerwendbar true [.partei, .andere] true true true = .besteht ∧
    -- ohne frühere Beweisaufnahme regelt § 281a nichts
    beweisaufnahmeVerwendbar false [.partei] false false false = .nichtGeregelt := by
  decide

theorem beteiligte_parteien_beispiele :
    alleParteienBeteiligt [] = true ∧ alleParteienBeteiligt [.partei, .privatbeteiligterKlaeger] = true ∧
    alleParteienBeteiligt [.partei, .andere] = false := by
  decide

/-- Der Ausgang von `beweisaufnahmeVerwendbar` schlägt auf `vorakteVerwendbar` durch: Die Lesart von Z 1 und Z 2 bleibt offen, solange sie es ist. -/
theorem vorakte_offen_durchgereicht :
    vorakteVerwendbar .beweisFuerStreitigeTatsache (beweisaufnahmeVerwendbar true [.partei, .andere] false false false) = .offen ∧
    vorakteVerwendbar .beweisFuerStreitigeTatsache (beweisaufnahmeVerwendbar true [.partei, .andere] true false false) = .ausgeschlossen ∧
    vorakteVerwendbar .beweisFuerStreitigeTatsache (beweisaufnahmeVerwendbar true [.partei] false false false) = .besteht := by
  decide

theorem bekanntgabe_beispiele :
    bekanntgabeVorMittelbarerBeweisaufnahme false false true = .besteht ∧ bekanntgabeVorMittelbarerBeweisaufnahme false false false = .ausgeschlossen ∧
    bekanntgabeVorMittelbarerBeweisaufnahme true false false = .nichtGeregelt ∧ bekanntgabeVorMittelbarerBeweisaufnahme true false true = .nichtGeregelt ∧
    bekanntgabeVorMittelbarerBeweisaufnahme false true false = .nichtGeregelt ∧ bekanntgabeVorMittelbarerBeweisaufnahme false true true = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.Beweisaufnahme276
