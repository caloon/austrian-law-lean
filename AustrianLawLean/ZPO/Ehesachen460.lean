import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Besonderheiten in Ehesachen (§ 460 ZPO)

Das Modul erfasst die besonderen Bestimmungen für Ehesachen und für andere nicht rein vermögensrechtliche Streitigkeiten zwischen Ehegatten (§ 460): das persönliche Erscheinen und die Teilnahme per Bild- und Tonübertragung (Z 1, 1a), das Stelligmachen zur vorbereitenden Tagsatzung (Z 2), die Nichtöffentlichkeit (Z 3), die amtswegige Aufklärung und die Präklusion verspäteten Vorbringens (Z 4), die Säumnis des Klägers (Z 5), die Protokollangaben, den Beratungshinweis und die Erstreckung samt sechs Wochen (Z 6, 6a), die Versöhnung (Z 7), den Tod eines Ehegatten (Z 8, 8a), die unzulässigen Erledigungsarten (Z 9), die einvernehmliche Scheidung (Z 10, 10a) und die Verständigung des Krankenversicherungsträgers (Z 11). Die Frist von sechs Wochen rechnet mit `Bevollmaechtigte34.tagesfristEndeOffen`; das Versäumungsurteil nach § 442 kennt `Bezirksgericht438`.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 460 (`NOR40254132`).

Zitate:
* **§ 460 ZPO:**
  * § 460 Satz 1: „In Ehesachen (§ 49 Abs. 2 Z 2a JN) und Verfahren in anderen nicht rein vermögensrechtlichen aus dem gegenseitigen Verhältnis zwischen Ehegatten entspringenden Streitigkeiten (§ 49 Abs. 2 Z 2b JN) gelten folgende besondere Bestimmungen:“
  * § 460 Z 1 Satz 1: „Das Gericht soll die Parteien zum persönlichen Erscheinen auffordern, wenn nicht wichtige Gründe dagegen sprechen.“
  * § 460 Z 1 Satz 2: „Das Erscheinen der Parteien ist erforderlichenfalls nach § 87 GOG durchzusetzen.“
  * § 460 Z 1a: „Parteien dürfen nur dann unter Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung an einer nach § 132a anberaumten Tagsatzung teilnehmen, wenn sie durch einen Rechtsanwalt vertreten sind.“
  * § 460 Z 2: „Zur vorbereitenden Tagsatzung ist die Partei, nicht aber eine informierte Person nach § 258 Abs. 2 stellig zu machen.“
  * § 460 Z 3: „Die Verhandlung ist nicht öffentlich.“
  * § 460 Z 4 Satz 1: „Im Verfahren über die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe hat das Gericht von Amts wegen dafür zu sorgen, daß alle für die Entscheidung maßgeblichen tatsächlichen Umstände aufgeklärt werden; der § 183 Abs. 2 gilt nicht.“
  * § 460 Z 4 Satz 2: „Das Gericht kann nicht erwiesene Tatsachenvorbringen unberücksichtigt lassen und von der Aufnahme von Beweisen Abstand nehmen, wenn solche Tatsachen der Beweise von einer Partei verspätet vorgebracht beziehungsweise angeboten werden und bei sorgfältiger Berücksichtigung aller Umstände kein vernünftiger Zweifel besteht, dass damit das Verfahren verschleppt werden soll und die Zulassung des Vorbringens oder der Beweise die Erledigung des Verfahrens erheblich verzögern würde.“
  * § 460 Z 4 Satz 3: „§ 179 gilt nicht.“
  * § 460 Z 5: „Erscheint der Kläger zur mündlichen Verhandlung nicht, so ist die Klage auf Antrag des Beklagten vom Gericht als ohne Verzicht auf den Anspruch zurückgenommen zu erklären.“
  * § 460 Z 6: „Im Protokoll sind auch die Geburtsdaten und die Religion der Parteien, Anzahl und Alter ihrer Kinder und der Zeitpunkt des Abschlusses ihrer Ehe festzuhalten sowie, ob Ehepakte errichtet worden sind.“
  * § 460 Z 6a Satz 1: „Ist eine Partei nicht durch einen Rechtsanwalt vertreten und hat sie keine Beratung über die gesamten Scheidungsfolgen, einschließlich der sozialversicherungsrechtlichen Folgen und der Voraussetzungen eines Ausspruchs über die Haftung für Kredite, in Anspruch genommen, so hat das Gericht auf entsprechende Beratungsangebote und allgemein auf die Nachteile hinzuweisen, die durch ungenügende Kenntnisse über diese Folgen entstehen können.“
  * § 460 Z 6a Satz 2: „Die Tagsatzung ist zu erstrecken, um der Partei Gelegenheit zur Einholung einer Beratung zu geben, es sei denn, dass dadurch der Prozess unverhältnismäßig verzögert oder offensichtlich verschleppt werden soll.“
  * § 460 Z 6a Satz 3: „Eine neuerliche Erstreckung aus diesem Grund ist unzulässig.“
  * § 460 Z 6a Satz 4: „Das Gericht hat die nächste Verhandlung für einen Termin tunlichst innerhalb von sechs Wochen anzuberaumen.“
  * § 460 Z 7: „Im Verfahren wegen Scheidung der Ehe hat das Gericht am Beginn der mündlichen Streitverhandlung zunächst eine Versöhnung der Ehegatten anzustreben (Versöhnungsversuch) und überdies in jeder Lage des Verfahrens, soweit tunlich, auf eine Versöhnung hinzuwirken.“
  * § 460 Z 8 Satz 1: „Stirbt einer der Ehegatten vor der Rechtskraft des Urteils (§ 416 Abs. 1), so ist der Rechtsstreit in Ansehung der Hauptsache als erledigt anzusehen.“
  * § 460 Z 8 Satz 2: „Er kann nur mehr wegen der Verfahrenskosten fortgesetzt werden.“
  * § 460 Z 8 Satz 3: „Ein bereits ergangenes Urteil ist wirkungslos.“
  * § 460 Z 8a: „Auf ihr Verlangen ist den Ehegatten jederzeit auch eine Ausfertigung der Entscheidung über die Auflösung der Ehe auszustellen, die keine Entscheidungsgründe enthält.“
  * § 460 Z 9: „Urteile auf Grund eines Verzichtes oder eines Anerkenntnisses sowie Vergleiche sind unzulässig, der § 442 ist nicht anzuwenden.“
  * § 460 Z 10 Satz 1: „Wird ein Antrag auf Scheidung nach § 55a EheG gestellt, so ist ein wegen Ehescheidung anhängiger Rechtsstreit zu unterbrechen.“
  * § 460 Z 10 Satz 2: „Wird dem Scheidungsantrag stattgegeben, so gilt die Scheidungsklage mit Eintritt der Rechtskraft des Scheidungsbeschlusses als zurückgenommen; die Prozeßkosten sind gegeneinander aufzuheben.“
  * § 460 Z 10 Satz 3: „Wird der Scheidungsantrag zurückgezogen oder rechtskräftig abgewiesen, so ist das unterbrochene Scheidungsverfahren auf Antrag wiederaufzunehmen.“
  * § 460 Z 10a: „Die für das Verfahren über die Klage auf Scheidung einer Ehe bewilligte Verfahrenshilfe erstreckt sich auch auf ein Verfahren über den Antrag auf Scheidung nach § 55a EheG, der während des wegen Ehescheidung anhängigen Rechtsstreits gestellt wird.“
  * § 460 Z 11 Satz 1: „Verliert ein Ehegatte durch eine Entscheidung über die Auflösung der Ehe offenbar den Schutz der gesetzlichen Krankenversicherung, so hat das Gericht mit Zustimmung dieses Ehegatten den zuständigen Sozialversicherungsträger im Weg des Dachverbandes der Sozialversicherungsträger zu verständigen.“
  * § 460 Z 11 Satz 2: „Die Verständigung hat den Familien- und Vornamen, das Geburtsdatum, die Anschrift sowie die Sozialversicherungsnummer des Ehegatten zu enthalten.“
  * § 460 Z 11 Satz 3: „Der Versicherungsträger hat dem Ehegatten Informationen über die sozialversicherungsrechtlichen Folgen der Eheauflösung und die Möglichkeit der Fortsetzung des Versicherungsschutzes zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 460 (18 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 460, OGH **RS0041425** (`ECLI:AT:OGH0002:1975:RS0041425`, 3Ob37/75; 5Ob584/79; 6Ob579/88 (6Ob609/88); 3Ob317/97g; 9ObA113/14d; 9Ob82/14w; 2Ob46/19g; 5Ob224/18d; 4Ob166/19v (4Ob187/19g); 2019-10-24): »1./ Das dem Ergänzungsantrag stattgebende Urteil ist ein völlig selbständiges Urteil mit allen Urteilswirkungen, das mit Berufung und gegebenenfalls mit Revision anfechtbar ist. 2./ Dies gilt auch für Ergänzungsbeschlüsse, da für diese gemäß § 430 ZPO die §§ 423, 424 ZPO gelten. 3./ Ein Ergänzungsbeschluss ist mit Rekurs bekämpfbar, wenn die in ihm enthaltene Entscheidung - wäre sie als selbständiger Beschluss und nicht als Ergänzungsbeschluss ergangen - selbständig anfechtbar wäre. 4./ Diese für Ergänzungsurteile (Ergänzungsbeschlüsse) geltenden Grundsätze sind auch anwendbar, wenn die durch die Unvollständigkeit der Entscheidung beschwerte Partei den Weg der Berufung oder des Rekurses gewählt hat und in der Folge eine Entscheidung ergangen ist, mit der der bisher unerledigte Teil des Begehrens erledigt wurde. Auch in diesem Falle handelt es sich um eine selbständige Entscheidung, deren Anfechtbarkeit gesondert zu prüfen und zu beurteilen ist.« Einordnung: Das dem Ergänzungsantrag stattgebende Urteil ist ein selbständiges Urteil, das mit Berufung und gegebenenfalls Revision anfechtbar ist; dies gilt auch für Ergänzungsbeschlüsse, die mit Rekurs bekämpfbar sind, wenn die in ihnen enthaltene Entscheidung selbständig anfechtbar wäre; gehört zu § 430 und ist modelliert in `ergaenzungsbeschlussMitRekursBekaempfbar` im Modul `Beschluesse427`.
* § 460, OGH **RS0041671** (`ECLI:AT:OGH0002:1985:RS0041671`, 1Ob669/85 (1Ob670/85); 6Ob503/86; 1Ob538/86; 2Ob635/86; 2Ob615/86; 6Ob659/86; 2Ob691/86; 2Ob711/86 (2Ob712/86); 2Ob505/87; 8Ob685/86; 2Ob526/87 (2Ob527/87); 6Ob616/87; 2Ob703/87; 7Ob570/88; 8Ob564/88; 7Ob608/88; 4Ob591/88; 4Ob611/88; 7Ob713/88; 5Ob503/89; 6Ob635/89; 8Ob642/89; 3Ob543/93; 4Ob1571/95; 9Ob269/99w; 1Ob202/01i; 7Ob193/15f; 4Ob195/25t; 2026-02-20): »Da das Ehescheidungsverfahren seit der Novelle BGBl 1983/566 nicht mehr der Offizialmaxime unterliegt, ist nunmehr die Wiederholung einer von der zweiten Instanz verworfenen Mängelrüge in der Revision unzulässig.« Einordnung: Da das Ehescheidungsverfahren seit der Novelle BGBl 1983/566 nicht mehr der Offizialmaxime unterliegt, ist die Wiederholung einer von der zweiten Instanz verworfenen Mängelrüge in der Revision unzulässig; Rechtsmittelrecht, nicht modelliert.
* § 460, OGH **RS0041687** (`ECLI:AT:OGH0002:1991:RS0041687`, 5Ob526/91; 2Ob60/95; 1Ob2096/96h; 4Ob2331/96i; 1Ob2115/96b; 1Ob2327/96d; 2Ob46/00d (2Ob47/00a); 7Ob166/05w; 4Ob63/08f; 2Ob69/08y; 2Ob158/08m; 2008-12-17): »Die Erweiterung der Zweiseitigkeit des Rekursverfahrens auf andere als die in § 521a ZPO ausdrücklich geregelten Sachverhalte wird als zulässig erachtet, wenn es sich um Beschlüsse handelt, die über die Zulässigkeit des Verfahrens absprechen. Es ist daher konsequent, auch im Falle der Entscheidung über einen Antrag nach § 460 Z 5 ZPO ein zweiseitiges Rekursverfahren für erforderlich.« Einordnung: Die Zweiseitigkeit des Rekursverfahrens gilt auch bei der Entscheidung über einen Antrag nach § 460 Z 5; modelliert in `rekursverfahrenZweiseitig`.
* § 460, OGH **RS0041692** (`ECLI:AT:OGH0002:1979:RS0041692`, 6Ob532/79; 6Ob707/80; 5Ob764/80 (5Ob765/80); 6Ob527/85; 2Ob639/87 (2Ob640/87); 10Ob36/04y; 6Ob52/07a; 5Ob127/10b; 3Ob184/11x; 2011-12-14): »Stirbt eine Partei während des Revisionsverfahrens, bleibt eine rechtmäßig begründete funktionelle Zuständigkeit des Revisionsgerichtes zur Entscheidung über den Verfahrenskostenersatz aufrecht, das Rechtsmittel wird nicht - wegen gesetzlicher Einschränkung des Verfahrens auf den Kostenpunkt - nachträglich unzulässig (ausdrücklichen Ablehnung der gegenteiligen Entscheidung 3 Ob 535/77).« Einordnung: Stirbt eine Partei während des Revisionsverfahrens, bleibt die Zuständigkeit des Revisionsgerichts für den Verfahrenskostenersatz aufrecht, das Rechtsmittel wird nicht nachträglich unzulässig; modelliert in `revisionsgerichtBleibtFuerKostenZustaendig`.
* § 460, OGH **RS0041697** (`ECLI:AT:OGH0002:1988:RS0041697`, 4Ob602/88; 10ObS73/05s; 2005-08-09): »Wurde die Ehe im Vorprozeß aufgelöst und stirbt ein Ehepartner während des Aufhebungsverfahrens, dann ist in sinngemäßer Anwendung des § 460 Z 8 ZPO der Nichtigkeitsprozeß oder Wiederaufnahmsprozeß "einzustellen"; er kann nur wegen der Kosten fortgesetzt werden.« Einordnung: Wurde die Ehe im Vorprozess aufgelöst und stirbt ein Ehepartner während des Aufhebungsverfahrens, ist in sinngemäßer Anwendung der Z 8 der Nichtigkeits- oder Wiederaufnahmsprozess einzustellen und nur wegen der Kosten fortzusetzen; modelliert in `sinngemaesseAnwendungAufAufhebungsverfahren`, siehe die Spannung zu Z 8.
* § 460, OGH **RS0041701** (`ECLI:AT:OGH0002:1988:RS0041701`, 3Ob550/86; 6Ob80/06t; 2006-05-24): »Feststellung durch deklarativen Beschluß, daß die Scheidungsklage mit Eintritt der Rechtskraft des Scheidungsbeschlusses als zurückgenommen gilt.« Einordnung: Das Gericht kann durch deklarativen Beschluss feststellen, dass die Scheidungsklage mit Eintritt der Rechtskraft des Scheidungsbeschlusses als zurückgenommen gilt; modelliert in `scheidungsklageGiltAlsZurueckgenommen`.
* § 460, OGH **RS0129912** (`ECLI:AT:OGH0002:2014:RS0129912`, 4Ob198/14t; 8Ob77/15d; 6Ob40/18b; 2018-03-28): »Streitigkeiten über einen Anspruch nach § 97 ABGB sind auch dann als nicht rein vermögensrechtliche Streitigkeiten aus dem Eheverhältnis anzusehen, wenn das Leistungsbegehren auf Geld lautet. Ein Versäumungsurteil ist daher nicht zulässig.« Einordnung: Streitigkeiten über einen Anspruch nach § 97 ABGB sind auch bei einem auf Geld lautenden Leistungsbegehren nicht rein vermögensrechtliche Streitigkeiten aus dem Eheverhältnis, ein Versäumungsurteil ist daher nicht zulässig; modelliert in `nichtReinVermoegensrechtlicheEhegattenstreitigkeit` und `erledigungZulaessig` (Lesart `jedesVersaeumungsurteil`), siehe die Spannung zu Z 9.

Gelesen und als nicht einschlägig gestrichen: Rechtssätze ohne Bezug zu § 460 (Revisionsrekurs bei Ablehnung der Unterbrechung nach § 35 MG: RS0037058; Anfechtung verbundener Entscheidungen in einem einheitlichen Erkenntnis: RS0041670; Befugnis des Abwesenheitskurators: RS0107115).

## Spannungen

### Versäumungsurteil in Streitigkeiten nach § 97 ABGB
**Art:** Ergänzung

**Wortlaut:** § 460 Z 9 ZPO (`NOR40254132`): „Urteile auf Grund eines Verzichtes oder eines Anerkenntnisses sowie Vergleiche sind unzulässig, der § 442 ist nicht anzuwenden.“

**Rechtsprechung:** OGH RS0129912: »Streitigkeiten über einen Anspruch nach § 97 ABGB sind auch dann als nicht rein vermögensrechtliche Streitigkeiten aus dem Eheverhältnis anzusehen, wenn das Leistungsbegehren auf Geld lautet. Ein Versäumungsurteil ist daher nicht zulässig.«

**Modell:** `erledigungZulaessig` führt die Lesart als Pflichtparameter (`Lesart460Z9`) und die Eingabe `anspruchNachParagraph97Abgb` (der Rechtssatz betrifft nur Streitigkeiten über einen solchen Anspruch; bei einer Scheidungssache bleibt auch die Lesart `nichtGeregelt`, `lesart_z9_nur_bei_paragraph97`): Nach dem Wortlaut allein schließt Z 9 nur das Versäumungsurteil nach § 442 aus, nach OGH RS0129912 jedes Versäumungsurteil in solchen Streitigkeiten. Das Modell entscheidet nicht, `lesarten_z9_verschieden` zeigt den Unterschied für ein Versäumungsurteil außerhalb des § 442.

### Sinngemäße Anwendung der Z 8 im Nichtigkeits- und Wiederaufnahmsprozess
**Art:** Analogie

**Wortlaut:** § 460 Z 8 Satz 1 und 2 ZPO (`NOR40254132`): „Stirbt einer der Ehegatten vor der Rechtskraft des Urteils (§ 416 Abs. 1), so ist der Rechtsstreit in Ansehung der Hauptsache als erledigt anzusehen.“ „Er kann nur mehr wegen der Verfahrenskosten fortgesetzt werden.“

**Rechtsprechung:** OGH RS0041697: »Wurde die Ehe im Vorprozeß aufgelöst und stirbt ein Ehepartner während des Aufhebungsverfahrens, dann ist in sinngemäßer Anwendung des § 460 Z 8 ZPO der Nichtigkeitsprozeß oder Wiederaufnahmsprozeß "einzustellen"; er kann nur wegen der Kosten fortgesetzt werden.«

**Modell:** `fortsetzbar` und `hauptsacheErledigt` rechnen den Wortlaut (Tod eines Ehegatten vor der Rechtskraft des Urteils); `sinngemaesseAnwendungAufAufhebungsverfahren` führt die Analogie für den Nichtigkeits- und den Wiederaufnahmsprozess nach aufgelöster Ehe als eigene Regel (`besteht`), der Wortlaut allein regelte sie nicht (`nichtGeregelt`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Reichweite der Z 4 Satz 1 zweiter Teil, Satz 2 und 3:** Satz 1 nennt ausdrücklich das Verfahren über die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe für die amtswegige Aufklärung; ob der zweite Teil des Satzes 1 („der § 183 Abs. 2 gilt nicht“, hinter einem Semikolon, ohne eigenes Verfahren), Satz 2 (Unberücksichtigung verspäteten Vorbringens) und Satz 3 (§ 179 gilt nicht) nur dort oder in allen Verfahren des § 460 gelten, sagt der Wortlaut nicht. Das Modell führt die Lesart als Pflichtparameter ohne Standardwert (`Reichweite460Z4`, Sätze `lesarten_z4_verschieden`, `lesarten_z4_183_verschieden`). Eine dritte Lesart (nur Ehesachen im engeren Sinn, ohne die Streitigkeiten nach § 49 Abs 2 Z 2b JN) führt das Modell nicht.
* **‚Nicht erwiesenes Tatsachenvorbringen‘ (Z 4 Satz 2):** Der Satz spricht nur von nicht erwiesenem Tatsachenvorbringen und von Beweisangeboten; der Gegenstand ist eine Eingabe (`Vorbringen460`), bei bereits erwiesenem Vorbringen ist der Ausgang `nichtGeregelt` (`z4_beispiele`).
* **Beginn der sechs Wochen (Z 6a Satz 4):** Der Text nennt „sechs Wochen“, ohne den Beginn zu sagen; das Modell zählt ab dem Tag der Erstreckung (`sechsWochenFristEnde`). Es ist eine Sollvorschrift für das Gericht, keine Frist für eine Parteihandlung; der Karfreitag bleibt als offene Wertung des Kalenders erhalten.
* **„Offenbar“ und „wichtige Gründe“ (Z 1 und Z 11):** Wertungen der Eingabe (`aufforderungZumPersoenlichenErscheinen`, `verstaendigungDesSozialversicherungstraegers`).
* **„Tunlich“ (Z 7):** Ob der Versöhnungsversuch in jeder Lage tunlich ist, ist eine Wertung (`versoehnungInJederLage`).
* **Stelligmachen (Z 2):** Der Text nennt die Partei und schließt die informierte Person nach § 258 Abs 2 aus; für andere Personen sagt er nichts (`stelligZuMachenZurVorbereitendenTagsatzung`: `nichtGeregelt`).

## Befunde

Das Modul `Ehesachen460` bildet § 460 in 45 Definitionen und Typen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Geltungsbereich (`geltung460_beispiele`):** Die Bestimmungen gelten in Ehesachen und in anderen nicht rein vermögensrechtlichen Ehegattenstreitigkeiten; ein Anspruch nach § 97 ABGB zählt auch bei einem Geldbegehren dazu (OGH RS0129912).
* **Erscheinen und Öffentlichkeit (`erscheinen_beispiele`):** Das Gericht soll zum persönlichen Erscheinen auffordern, wenn nicht wichtige Gründe entgegenstehen; die Teilnahme per Bild- und Tonübertragung setzt anwaltliche Vertretung voraus; zur vorbereitenden Tagsatzung ist die Partei stellig zu machen, nicht die informierte Person; die Verhandlung ist nicht öffentlich.
* **Amtswegige Aufklärung und Präklusion (`z4_beispiele`, `lesarten_z4_verschieden`, `lesarten_z4_183_verschieden`):** Im Verfahren über Nichtigerklärung oder Feststellung klärt das Gericht von Amts wegen auf; dass § 183 Abs 2 nicht gilt, hängt ebenso von der Lesart ab wie die Präklusion; die Unberücksichtigung verspäteten Vorbringens verlangt Verspätung, fehlenden Zweifel an der Verschleppung und erhebliche Verzögerung, ihre Reichweite hängt von der Lesart ab.
* **Säumnis, Protokoll, Beratung (`saeumnis_protokoll_beispiele`, `beratung6a_beispiele`):** Bei Ausbleiben des Klägers ist die Klage auf Antrag des Beklagten als zurückgenommen zu erklären, der Rekurs ist zweiseitig; das Protokoll enthält die Angaben der Z 6; auf die Beratung ist hinzuweisen, die Tagsatzung zu erstrecken, eine neuerliche Erstreckung aus diesem Grund ist ausgeschlossen.
* **Sechs Wochen (`sechs_wochen_beispiel`):** Bei Erstreckung am 13. 11. 2026 liegt ein Termin bis zum 25. 12. 2026 sicher innerhalb der sechs Wochen, der 28. 12. nur, wenn der Feiertag das Ende verschiebt (offen), der 29. 12. nicht mehr.
* **Versöhnung und Tod (`versoehnung_tod_beispiele`):** Am Beginn der Verhandlung ist die Versöhnung zu versuchen; stirbt ein Ehegatte vor der Rechtskraft, ist die Hauptsache erledigt, der Rechtsstreit nur wegen der Kosten fortsetzbar und ein ergangenes Urteil wirkungslos; Ausfertigungen ohne Gründe sind auf Verlangen auszustellen.
* **Unzulässige Erledigungsarten (`erledigung9_beispiele`, `lesarten_z9_verschieden`, `lesart_z9_nur_bei_paragraph97`):** Verzichts- und Anerkenntnisurteile, Vergleiche und Versäumungsurteile nach § 442 sind ausgeschlossen, andere Versäumungsurteile nach der Lesart.
* **Scheidung und Krankenversicherung (`scheidung10_beispiele`, `krankenversicherung11_beispiele`, `wertungen460_monoton`):** Der Antrag nach § 55a EheG unterbricht den Scheidungsstreit, die Scheidungsklage gilt mit Rechtskraft des Beschlusses als zurückgenommen und die Kosten sind gegeneinander aufzuheben; die Verständigung des Sozialversicherungsträgers erfolgt nur mit Zustimmung des Ehegatten und mit den vorgeschriebenen Angaben.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* Die Reichweite der Z 4 Satz 2 und 3 und des Versäumungsurteilsverbots der Z 9 sind Pflichtparameter ohne Standardwert; das Modell wählt keine Lesart.
* ‚Wichtige Gründe‘, ‚erforderlich‘, ‚tunlich‘, ‚offenbar‘ und die Wertungen der Z 4 sind Eingaben; offene Eingaben bleiben `offen`.
* Die Frist von sechs Wochen (Z 6a Satz 4) beginnt am Tag der Erstreckung und ist eine Sollvorschrift für das Gericht.
* Der Anspruch nach § 97 ABGB ist stets eine nicht rein vermögensrechtliche Streitigkeit (OGH RS0129912).

## Nicht modelliert

Nicht abgebildet sind das Rechtsmittelrecht in Ehesachen (RS0041671), das materielle Eherecht (Scheidungsgründe, § 55a EheG im Einzelnen), die Voraussetzungen der Bild- und Tonübertragung nach § 132a und die Zwangsmittel des § 87 GOG im Einzelnen.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 98 Mutanten, 94 gültig, 93 getötet, 1 überlebt, 4 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (3 von 13):** `erledigung9_beispiele`, `lesarten_z9_verschieden`, `wertungen460_monoton`. Jeder ist durch mindestens einen Handmutanten gebrochen (gezielte Handmutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (4, Stand des ersten Laufs):** `aufforderungZumPersoenlichenErscheinen`, `erscheinenDurchsetzen`, `stelligZuMachenZurVorbereitendenTagsatzung`, `verhandlungInnerhalbSechsWochen`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; offene Wertungen entscheiden; Zweige und Literale ändern), siehe unten: alle gebildet, gültig und getötet, 0 überlebt.
* **Überlebende (1), alle gleichwertig:** Vertauschung von Erstreckungstag und Tagesanzahl in `sechsWochenFristEnde` (beide gehen nur als Summe in `tagesfristEndeOffen` ein, die Addition ist kommutativ).
* **Gezielte Handmutanten (28 des ersten Laufs, alle gültig und getötet; zu den nach dem Review geänderten Definitionen siehe den Nachlauf):**
  * `aufforderungZumPersoenlichenErscheinen`: offen als nicht geregelt; offen als besteht: bricht `erscheinen_beispiele`, `wertungen460_monoton`.
  * `erscheinenDurchsetzen`: offen als nicht geregelt; offen als besteht: bricht `erscheinen_beispiele`, `wertungen460_monoton`.
  * `stelligZuMachenZurVorbereitendenTagsatzung`: Partei nicht geregelt; informierte Person besteht; andere ausgeschlossen: bricht `erscheinen_beispiele`.
  * `verhandlungInnerhalbSechsWochen`: Termin plus eins; Termin minus eins; offen als nicht geregelt; offen als besteht: bricht `sechs_wochen_beispiel`.
  * `sechsWochenFristEnde`: 41 Tage; 43 Tage; Erstreckungstag plus eins: bricht `sechs_wochen_beispiel`.
  * `tagsatzungZuErstrecken`: offen als nicht geregelt; offen als besteht: bricht `beratung6a_beispiele`, `wertungen460_monoton`.
  * `versoehnungInJederLage`: offen als nicht geregelt; offen als besteht: bricht `versoehnung_tod_beispiele`, `wertungen460_monoton`.
  * `verstaendigungDesSozialversicherungstraegers`: offen als nicht geregelt; offen als besteht: bricht `krankenversicherung11_beispiele`, `wertungen460_monoton`.
  * `besondereBestimmungenDerEhesachenGelten`: offen als nicht geregelt; offen als besteht: bricht `geltung460_beispiele`, `wertungen460_monoton`.

* **Nachlauf nach dem Review (18. Dezember 2026, `tools/mutiere.py --def paragraph183Abs2Anwendbar --def z4SonderregelnGelten --def verspaetetesVorbringenUnberuecksichtigt --def erledigungZulaessig`, `-j 2`):** Diese Definitionen wurden nach dem Review geändert (Lesart und Eingabe zu Z 4 Satz 1 zweiter Teil, Gegenstand `Vorbringen460` in Z 4 Satz 2, Eingabe `anspruchNachParagraph97Abgb` in Z 9; `z4Satz2Satz3Gelten` heißt jetzt `z4SonderregelnGelten`): 15 Mutanten, 13 gültig, 13 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition; zählen nicht); jede hat gültige Mutanten. Gezielte Handmutanten dazu (alle gültig und getötet): `erledigungZulaessig`: Lesart ‚jedes Versäumungsurteil‘ ohne Eingabe zu § 97 ABGB: bricht `lesart_z9_nur_bei_paragraph97`. `paragraph183Abs2Anwendbar`: Lesart ignoriert (immer die enge): bricht `lesarten_z4_183_verschieden`, `z4_beispiele`. `verspaetetesVorbringenUnberuecksichtigt`: Gegenstand nicht gelesen; Beweisangebot wie erwiesenes Vorbringen: bricht `z4_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 460 ZPO, OGH RS0041425, RS0041687, RS0041692, RS0041697, RS0041701, RS0129912 | `geltung460_beispiele`, `erscheinen_beispiele`, `z4_beispiele`, `lesarten_z4_verschieden`, `saeumnis_protokoll_beispiele`, `beratung6a_beispiele`, `sechs_wochen_beispiel`, `versoehnung_tod_beispiele`, `erledigung9_beispiele`, `lesarten_z9_verschieden`, `scheidung10_beispiele`, `krankenversicherung11_beispiele`, `wertungen460_monoton`

namespace AustrianLawLean.ZPO.Ehesachen460

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEndeOffen)

/-! ## Geltungsbereich (§ 460 Einleitung) -/

/-- Ob eine Streitigkeit eine nicht rein vermögensrechtliche aus dem gegenseitigen Verhältnis zwischen Ehegatten entspringende ist (§ 49 Abs 2 Z 2b JN): Ein Anspruch nach § 97 ABGB (Wohnung, Mitwirkung am
    Unterhalt des Ehegatten) ist es auch dann, wenn das Leistungsbegehren auf Geld lautet (OGH RS0129912: `ja`); sonst gilt die Wertung `andereMerkmale`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 460. -/
def nichtReinVermoegensrechtlicheEhegattenstreitigkeit (anspruchNachParagraph97Abgb : Bool) (andereMerkmale : Wertung) : Wertung :=
  if anspruchNachParagraph97Abgb then .ja else andereMerkmale

/-- **§ 460 Satz 1:** In Ehesachen (§ 49 Abs 2 Z 2a JN) und Verfahren in anderen nicht rein vermögensrechtlichen aus dem gegenseitigen Verhältnis zwischen Ehegatten entspringenden Streitigkeiten (Z 2b) gelten die
    folgenden besonderen Bestimmungen: `besteht` in einer Ehesache und bei einer solchen Streitigkeit (Wertung); sonst regelt die Vorschrift nichts (`nichtGeregelt`); ist die Streitigkeit offen, bleibt es `offen`.
    Die Anmerkung des Rechtsinformationssystems („Z 7a aufgehoben durch BGBl. I Nr. 29/2003“) ist keine Rechtsnorm und trägt im Rechtsinformationssystem denselben Schlüssel.
    * @key p460/t1/satz1 -/
def besondereBestimmungenDerEhesachenGelten (ehesache : Bool) (nichtReinVermoegensrechtlicheEhegattenstreitigkeit : Wertung) : Ausgang :=
  if ehesache then .besteht else Ausgang.ausWertung nichtReinVermoegensrechtlicheEhegattenstreitigkeit

/-! ## Erscheinen, Öffentlichkeit, Amtswegigkeit (Z 1 bis 4) -/

/-- **§ 460 Z 1 Satz 1:** Das Gericht soll die Parteien zum persönlichen Erscheinen auffordern, wenn nicht wichtige Gründe dagegen sprechen: `besteht`, wenn keine wichtigen Gründe dagegen sprechen (Wertung;
    sprechen sie dagegen: `nichtGeregelt`, offen: `offen`).
    * @key p460/z1/satz1 -/
def aufforderungZumPersoenlichenErscheinen (wichtigeGruendeDagegen : Wertung) : Ausgang := Ausgang.ausWertung (Wertung.nicht wichtigeGruendeDagegen)

/-- **§ 460 Z 1 Satz 2:** Das Erscheinen der Parteien ist erforderlichenfalls nach § 87 GOG durchzusetzen: `besteht`, wenn die Durchsetzung erforderlich ist (Wertung).
    * @key p460/z1/satz2 -/
def erscheinenDurchsetzen (erforderlich : Wertung) : Ausgang := Ausgang.ausWertung erforderlich

/-- **§ 460 Z 1a:** Parteien dürfen nur dann unter Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung an einer nach § 132a anberaumten Tagsatzung teilnehmen, wenn sie durch
    einen Rechtsanwalt vertreten sind: Ohne anwaltliche Vertretung `ausgeschlossen`; mit ihr ist die Bedingung erfüllt, aber nicht hinreichend (`nichtGeregelt`; die Voraussetzungen des § 132a bleiben).
    * @key p460/z1a -/
def teilnahmePerBildUndTonuebertragung (anwaltlichVertreten : Bool) : Ausgang := if anwaltlichVertreten then .nichtGeregelt else .ausgeschlossen

/-- Wer zur vorbereitenden Tagsatzung stellig zu machen ist. -/
inductive Person460 where
  /-- Die Partei selbst. -/
  | partei
  /-- Eine informierte Person nach § 258 Abs 2. -/
  | informiertePerson
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 460 Z 2:** Zur vorbereitenden Tagsatzung ist die Partei, nicht aber eine informierte Person nach § 258 Abs 2 stellig zu machen: `besteht` für die Partei, `ausgeschlossen` für die informierte Person.
    * @key p460/z2 -/
def stelligZuMachenZurVorbereitendenTagsatzung : Person460 → Ausgang
  | .partei => .besteht
  | .informiertePerson => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- **§ 460 Z 3:** Die Verhandlung ist nicht öffentlich (`ausgeschlossen` ist die Öffentlichkeit, wenn eine Ehesache oder Ehegattenstreitigkeit verhandelt wird; sonst regelt die Ziffer nichts).
    * @key p460/z3 -/
def oeffentlichkeitDerVerhandlung (imVerfahrenNach460 : Bool) : Ausgang := if imVerfahrenNach460 then .ausgeschlossen else .nichtGeregelt

/-- Das Verfahren, auf das die Ziffer 4 bezogen wird. -/
inductive Verfahren460 where
  /-- Verfahren über die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe. -/
  | nichtigerklaerungOderFeststellung
  /-- Ein anderes Verfahren in Ehesachen (z. B. Scheidung). -/
  | andereEhesache
  /-- Eine Streitigkeit nach § 49 Abs 2 Z 2b JN. -/
  | ehegattenstreitigkeit
  deriving DecidableEq, Repr

/-- Die Lesart zur Reichweite der Sonderregeln der Ziffer 4 hinter Satz 1 erster Teil: Satz 1 nennt ausdrücklich das Verfahren über die Nichtigerklärung oder Feststellung für die amtswegige Aufklärung; ob der
    zweite Teil des Satzes 1 („der § 183 Abs. 2 gilt nicht“, hinter dem Semikolon, ohne eigenes Verfahren) und die Sätze 2 und 3 (Präklusion verspäteten Vorbringens, § 179) nur dort oder in allen Verfahren des
    § 460 gelten, sagt der Wortlaut nicht. Die Lesart ist ein Pflichtparameter ohne Standardwert; das Modell entscheidet sie nicht (Sätze `lesarten_z4_verschieden`, `lesarten_z4_183_verschieden`).
    * Wortlautfrage, keine Stelle des Gesetzes. -/
inductive Reichweite460Z4 where
  /-- Nur im Verfahren über Nichtigerklärung oder Feststellung. -/
  | nurNichtigerklaerungUndFeststellung
  /-- In allen Verfahren, in denen § 460 gilt. -/
  | alleVerfahrenNach460
  deriving DecidableEq, Repr

/-- Ob die Sonderregeln der Ziffer 4 (Satz 1 zweiter Teil, Sätze 2 und 3) im Verfahren gelten. -/
def z4SonderregelnGelten (l : Reichweite460Z4) (v : Verfahren460) : Bool :=
  match l with
  | .alleVerfahrenNach460 => true
  | .nurNichtigerklaerungUndFeststellung => v == .nichtigerklaerungOderFeststellung

/-- **§ 460 Z 4 Satz 1:** Im Verfahren über die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe hat das Gericht von Amts wegen dafür zu sorgen, dass alle für die Entscheidung
    maßgeblichen tatsächlichen Umstände aufgeklärt werden (`besteht`); in anderen Verfahren regelt der Satz nichts. Zu § 183 Abs 2 siehe `paragraph183Abs2Anwendbar` (Reichweite nach der Lesart).
    * @key p460/z4/satz1 -/
def amtswegigeAufklaerung (v : Verfahren460) : Ausgang :=
  if v == .nichtigerklaerungOderFeststellung then .besteht else .nichtGeregelt

/-- **§ 460 Z 4 Satz 1 zweiter Teil:** „§ 183 Abs. 2 gilt nicht“ steht hinter dem Semikolon und nennt kein eigenes Verfahren; ob es nur im Verfahren über die Nichtigerklärung oder Feststellung oder in allen
    Verfahren des § 460 gilt, sagt der Wortlaut nicht (wie bei Satz 2 und 3). Die Reichweite richtet sich nach der Lesart `l`: `ausgeschlossen` dort, wo sie gilt; sonst `nichtGeregelt`.
    * @key p460/z4/satz1 -/
def paragraph183Abs2Anwendbar (l : Reichweite460Z4) (v : Verfahren460) : Ausgang :=
  if z4SonderregelnGelten l v then .ausgeschlossen else .nichtGeregelt

/-- Der Gegenstand, den das Gericht nach Ziffer 4 Satz 2 verspätet vorgebracht bekommt. -/
inductive Vorbringen460 where
  /-- Tatsachenvorbringen, das nicht erwiesen ist (nur dieses kann „unberücksichtigt“ bleiben). -/
  | nichtErwiesenesTatsachenvorbringen
  /-- Tatsachenvorbringen, das schon erwiesen ist: Der Satz spricht nur von nicht erwiesenem Vorbringen. -/
  | erwiesenesTatsachenvorbringen
  /-- Ein Beweisangebot (die Aufnahme des Beweises kann unterbleiben). -/
  | beweisangebot
  deriving DecidableEq, Repr

/-- **§ 460 Z 4 Satz 2:** Das Gericht kann nicht erwiesenes Tatsachenvorbringen unberücksichtigt lassen und von der Aufnahme von Beweisen Abstand nehmen, wenn solche Tatsachen oder Beweise von einer Partei verspätet
    vorgebracht beziehungsweise angeboten werden und bei sorgfältiger Berücksichtigung aller Umstände kein vernünftiger Zweifel besteht, dass damit das Verfahren verschleppt werden soll und die Zulassung die
    Erledigung des Verfahrens erheblich verzögern würde. `besteht`, wenn alles zutrifft (die drei Wertungen); fehlt eine Voraussetzung feststehend: `nichtGeregelt`; sonst `offen`. Der Gegenstand ist ein nicht erwiesenes
    Tatsachenvorbringen oder ein Beweisangebot; bei bereits erwiesenem Vorbringen sagt der Satz nichts (`nichtGeregelt`). Die Reichweite richtet sich nach der Lesart.
    * @key p460/z4/satz2 -/
def verspaetetesVorbringenUnberuecksichtigt (l : Reichweite460Z4) (v : Verfahren460) (gegenstand : Vorbringen460) (verspaetetVorgebracht : Bool)
    (keinVernuenftigerZweifelAnVerschleppung erheblicheVerzoegerung : Wertung) : Ausgang :=
  if !z4SonderregelnGelten l v || gegenstand == .erwiesenesTatsachenvorbringen || !verspaetetVorgebracht then .nichtGeregelt
  else Ausgang.ausWertung (Wertung.und keinVernuenftigerZweifelAnVerschleppung erheblicheVerzoegerung)

/-- **§ 460 Z 4 Satz 3:** § 179 gilt nicht (`ausgeschlossen` dort, wo die Sätze 2 und 3 gelten; sonst `nichtGeregelt`).
    * @key p460/z4/satz3 -/
def paragraph179InEhesachenAnwendbar (l : Reichweite460Z4) (v : Verfahren460) : Ausgang :=
  if z4SonderregelnGelten l v then .ausgeschlossen else .nichtGeregelt

/-! ## Säumnis, Protokoll, Beratung (Z 5 bis 6a) -/

/-- **§ 460 Z 5:** Erscheint der Kläger zur mündlichen Verhandlung nicht, so ist die Klage auf Antrag des Beklagten vom Gericht als ohne Verzicht auf den Anspruch zurückgenommen zu erklären: `besteht`
    bei Ausbleiben des Klägers und Antrag des Beklagten; sonst regelt die Ziffer nichts. Über den Antrag ergeht ein Beschluss, gegen den ein zweiseitiges Rekursverfahren stattfindet (OGH RS0041687).
    * @key p460/z5 -/
def klageAlsZurueckgenommenZuErklaeren (klaegerErschienen antragDesBeklagten : Bool) : Ausgang :=
  if !klaegerErschienen && antragDesBeklagten then .besteht else .nichtGeregelt

/-- Der Rekurs gegen die Entscheidung über einen Antrag nach § 460 Z 5 ist zweiseitig (OGH RS0041687: `besteht`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 460 Z 5. -/
def rekursverfahrenZweiseitig (entscheidungUeberAntragNachZ5 : Bool) : Ausgang :=
  if entscheidungUeberAntragNachZ5 then .besteht else .nichtGeregelt

/-- Die Angaben, die das Protokoll nach § 460 Z 6 enthält. Alle Felder sind Pflichtfelder. -/
structure Protokollangaben460 where
  /-- Die Geburtsdaten der Parteien. -/
  geburtsdaten : Bool
  /-- Die Religion der Parteien. -/
  religion : Bool
  /-- Anzahl und Alter der Kinder. -/
  kinderAnzahlUndAlter : Bool
  /-- Der Zeitpunkt des Abschlusses der Ehe. -/
  zeitpunktDesEheabschlusses : Bool
  /-- Ob Ehepakte errichtet worden sind. -/
  ehepakteErrichtet : Bool

/-- **§ 460 Z 6:** Im Protokoll sind auch die Geburtsdaten und die Religion der Parteien, Anzahl und Alter ihrer Kinder und der Zeitpunkt des Abschlusses ihrer Ehe festzuhalten sowie, ob Ehepakte errichtet
    worden sind: `besteht`, wenn alle Angaben enthalten sind, sonst fehlt etwas (`ausgeschlossen`).
    * @key p460/z6 -/
def protokollVollstaendig (p : Protokollangaben460) : Ausgang :=
  if p.geburtsdaten && p.religion && p.kinderAnzahlUndAlter && p.zeitpunktDesEheabschlusses && p.ehepakteErrichtet then .besteht else .ausgeschlossen

/-- **§ 460 Z 6a Satz 1:** Ist eine Partei nicht durch einen Rechtsanwalt vertreten und hat sie keine Beratung über die gesamten Scheidungsfolgen in Anspruch genommen, hat das Gericht auf entsprechende
    Beratungsangebote und allgemein auf die Nachteile ungenügender Kenntnisse hinzuweisen: `besteht` unter beiden Voraussetzungen; sonst regelt die Vorschrift nichts.
    * @key p460/z6a/satz1 -/
def hinweisAufBeratung (anwaltlichVertreten beratungInAnspruchGenommen : Bool) : Ausgang :=
  if !anwaltlichVertreten && !beratungInAnspruchGenommen then .besteht else .nichtGeregelt

/-- **§ 460 Z 6a Satz 2:** Die Tagsatzung ist zu erstrecken, um der Partei Gelegenheit zur Einholung einer Beratung zu geben, es sei denn, dass dadurch der Prozess unverhältnismäßig verzögert oder offensichtlich
    verschleppt werden soll: `besteht` nach einem Hinweis nach Satz 1, wenn der Ausnahmegrund nicht vorliegt (Wertung; liegt er vor: `nichtGeregelt`); ohne Hinweis regelt der Satz nichts.
    * @key p460/z6a/satz2 -/
def tagsatzungZuErstrecken (hinweisErteilt : Bool) (unverhaeltnismaessigVerzoegertOderVerschleppt : Wertung) : Ausgang :=
  if !hinweisErteilt then .nichtGeregelt else Ausgang.ausWertung (Wertung.nicht unverhaeltnismaessigVerzoegertOderVerschleppt)

/-- **§ 460 Z 6a Satz 3:** Eine neuerliche Erstreckung aus diesem Grund ist unzulässig (`ausgeschlossen`, wenn schon einmal aus diesem Grund erstreckt wurde; sonst regelt der Satz nichts).
    * @key p460/z6a/satz3 -/
def neuerlicheErstreckung (schonEinmalAusDiesemGrundErstreckt : Bool) : Ausgang :=
  if schonEinmalAusDiesemGrundErstreckt then .ausgeschlossen else .nichtGeregelt

/-- Das Ende der Frist von sechs Wochen (42 Tage), innerhalb der das Gericht die nächste Verhandlung tunlichst anberaumen soll. Der Ausgangstag ist der Tag der Erstreckung (Annahme; der Wortlaut nennt keinen
    Beginn). Es ist eine Sollfrist für das Gericht, keine Frist für eine Parteihandlung: Ob § 126 Abs 2 ZPO das Ende von einem freien Tag verschiebt, ist offen (`tagesfristEndeOffen`).
    * @key p460/z6a/satz4 -/
def sechsWochenFristEnde (k : Fristkalender) (tagDerErstreckung : Tag) : Ende := tagesfristEndeOffen k tagDerErstreckung 42

/-- **§ 460 Z 6a Satz 4:** Das Gericht hat die nächste Verhandlung für einen Termin tunlichst innerhalb von sechs Wochen anzuberaumen: `besteht`, wenn der Termin innerhalb der Frist liegt (`ja`); liegt er
    danach (`nein`), ist die Soll-Vorschrift nicht verletzt, sofern die Einhaltung nicht tunlich war (`nichtGeregelt`); zwischen den möglichen Enden `offen`.
    * @key p460/z6a/satz4 -/
def verhandlungInnerhalbSechsWochen (k : Fristkalender) (tagDerErstreckung termin : Tag) : Ausgang :=
  Ausgang.ausWertung ((sechsWochenFristEnde k tagDerErstreckung).rechtzeitig termin)

/-! ## Versöhnung, Tod, Ausfertigung, Erledigungsarten (Z 7 bis 9) -/

/-- **§ 460 Z 7 erster Teil:** Im Verfahren wegen Scheidung der Ehe hat das Gericht am Beginn der mündlichen Streitverhandlung zunächst eine Versöhnung der Ehegatten anzustreben (`besteht` im Scheidungsverfahren;
    sonst `nichtGeregelt`).
    * @key p460/z7 -/
def versoehnungsversuchAmBeginn (scheidungsverfahren : Bool) : Ausgang := if scheidungsverfahren then .besteht else .nichtGeregelt

/-- **§ 460 Z 7 zweiter Teil:** Das Gericht hat überdies in jeder Lage des Verfahrens, soweit tunlich, auf eine Versöhnung hinzuwirken: `besteht` im Scheidungsverfahren, soweit es tunlich ist (Wertung).
    * @key p460/z7 -/
def versoehnungInJederLage (scheidungsverfahren : Bool) (tunlich : Wertung) : Ausgang :=
  if scheidungsverfahren then Ausgang.ausWertung tunlich else .nichtGeregelt

/-- **§ 460 Z 8 Satz 1:** Stirbt einer der Ehegatten vor der Rechtskraft des Urteils (§ 416 Abs 1), ist der Rechtsstreit in Ansehung der Hauptsache als erledigt anzusehen (`besteht`).
    * @key p460/z8/satz1 -/
def hauptsacheErledigt (einerStirbtVorRechtskraft : Bool) : Ausgang := if einerStirbtVorRechtskraft then .besteht else .nichtGeregelt

/-- Der Gegenstand der Fortsetzung des Rechtsstreits nach dem Tod. -/
inductive Fortsetzung460 where
  /-- Die Hauptsache. -/
  | hauptsache
  /-- Die Verfahrenskosten. -/
  | verfahrenskosten
  deriving DecidableEq, Repr

/-- **§ 460 Z 8 Satz 2:** Der Rechtsstreit kann nur mehr wegen der Verfahrenskosten fortgesetzt werden: `besteht` für die Kosten, `ausgeschlossen` für die Hauptsache (wenn einer der Ehegatten vor der Rechtskraft
    gestorben ist; sonst regelt der Satz nichts). Das Revisionsgericht bleibt für die Kosten zuständig (OGH RS0041692); die Regel gilt sinngemäß für Nichtigkeits- und Wiederaufnahmsprozesse nach aufgelöster Ehe
    (RS0041697: `besteht` die sinngemäße Anwendung).
    * @key p460/z8/satz2 -/
def fortsetzbar (einerStirbtVorRechtskraft : Bool) : Fortsetzung460 → Ausgang
  | .hauptsache => if einerStirbtVorRechtskraft then .ausgeschlossen else .nichtGeregelt
  | .verfahrenskosten => if einerStirbtVorRechtskraft then .besteht else .nichtGeregelt

/-- **§ 460 Z 8 Satz 3:** Ein bereits ergangenes Urteil ist wirkungslos (`ausgeschlossen` ist seine Wirksamkeit, wenn einer der Ehegatten vor der Rechtskraft gestorben ist; sonst regelt der Satz nichts).
    * @key p460/z8/satz3 -/
def ergangenesUrteilWirksam (einerStirbtVorRechtskraft : Bool) : Ausgang := if einerStirbtVorRechtskraft then .ausgeschlossen else .nichtGeregelt

/-- Stirbt ein Ehepartner während des Revisionsverfahrens, bleibt die Zuständigkeit des Revisionsgerichts für den Verfahrenskostenersatz aufrecht; das Rechtsmittel wird nicht nachträglich unzulässig (OGH RS0041692:
    `besteht`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 460 Z 8. -/
def revisionsgerichtBleibtFuerKostenZustaendig (stirbtWaehrendRevisionsverfahren : Bool) : Ausgang :=
  if stirbtWaehrendRevisionsverfahren then .besteht else .nichtGeregelt

/-- Wurde die Ehe im Vorprozess aufgelöst und stirbt ein Ehepartner während des Aufhebungsverfahrens (Nichtigkeits- oder Wiederaufnahmsprozess), gilt Z 8 sinngemäß: Der Prozess ist einzustellen und kann nur
    wegen der Kosten fortgesetzt werden (OGH RS0041697: `besteht`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 460 Z 8. -/
def sinngemaesseAnwendungAufAufhebungsverfahren (eheImVorprozessAufgeloest einerStirbtImAufhebungsverfahren : Bool) : Ausgang :=
  if eheImVorprozessAufgeloest && einerStirbtImAufhebungsverfahren then .besteht else .nichtGeregelt

/-- **§ 460 Z 8a:** Auf ihr Verlangen ist den Ehegatten jederzeit auch eine Ausfertigung der Entscheidung über die Auflösung der Ehe auszustellen, die keine Entscheidungsgründe enthält: `besteht` auf Verlangen
    bei einer Entscheidung über die Auflösung der Ehe; sonst regelt die Ziffer nichts.
    * @key p460/z8a -/
def ausfertigungOhneGruende (verlangtVonEhegatten entscheidungUeberAufloesungDerEhe : Bool) : Ausgang :=
  if verlangtVonEhegatten && entscheidungUeberAufloesungDerEhe then .besteht else .nichtGeregelt

/-- Die Art der Erledigung nach Ziffer 9. -/
inductive Erledigungsart460 where
  /-- Ein Urteil auf Grund eines Verzichts. -/
  | verzichtsurteil
  /-- Ein Urteil auf Grund eines Anerkenntnisses. -/
  | anerkenntnisurteil
  /-- Ein Vergleich. -/
  | vergleich
  /-- Ein Versäumungsurteil nach § 442 (Ausbleiben im bezirksgerichtlichen Verfahren). -/
  | versaeumungsurteilNach442
  /-- Ein anderes Versäumungsurteil (etwa im Gerichtshofverfahren nach § 396). -/
  | anderesVersaeumungsurteil
  /-- Eine andere Erledigung. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Lesart zur Reichweite des Versäumungsurteilsverbots der Ziffer 9: Der Wortlaut schließt nur § 442 aus; der OGH leitet für Ansprüche nach § 97 ABGB aus der Natur der nicht rein vermögensrechtlichen
    Streitigkeit ab, dass ein Versäumungsurteil überhaupt nicht zulässig ist (RS0129912). Pflichtparameter ohne Standardwert (Sätze `lesarten_z9_verschieden`, `lesart_z9_nur_bei_paragraph97`); die Lesart wirkt nur bei
    einem Anspruch nach § 97 ABGB.
    * Wortlautfrage und Spannung, keine Stelle des Gesetzes. -/
inductive Lesart460Z9 where
  /-- Nur der Wortlaut: § 442 ist nicht anzuwenden; zu anderen Versäumungsurteilen sagt Ziffer 9 nichts. -/
  | nurParagraph442
  /-- OGH RS0129912: Ein Versäumungsurteil ist in diesen Streitigkeiten überhaupt nicht zulässig. -/
  | jedesVersaeumungsurteil
  deriving DecidableEq, Repr

/-- **§ 460 Z 9:** Urteile auf Grund eines Verzichts oder eines Anerkenntnisses sowie Vergleiche sind unzulässig, § 442 ist nicht anzuwenden: `ausgeschlossen` für die drei ersten Arten und für das Versäumungsurteil
    nach § 442; zu anderen Versäumungsurteilen sagt der Wortlaut nichts (`nichtGeregelt`), nach RS0129912 sind auch sie `ausgeschlossen`, aber nur in »Streitigkeiten über einen Anspruch nach § 97 ABGB« (Eingabe
    `anspruchNachParagraph97Abgb`): In einer Scheidungssache oder einer anderen Streitigkeit bleibt es auch nach dieser Lesart `nichtGeregelt` (Satz `lesart_z9_nur_bei_paragraph97`).
    * @key p460/z9 -/
def erledigungZulaessig (l : Lesart460Z9) (anspruchNachParagraph97Abgb : Bool) : Erledigungsart460 → Ausgang
  | .verzichtsurteil => .ausgeschlossen
  | .anerkenntnisurteil => .ausgeschlossen
  | .vergleich => .ausgeschlossen
  | .versaeumungsurteilNach442 => .ausgeschlossen
  | .anderesVersaeumungsurteil =>
    match l with
    | .nurParagraph442 => .nichtGeregelt
    | .jedesVersaeumungsurteil => if anspruchNachParagraph97Abgb then .ausgeschlossen else .nichtGeregelt
  | .andere => .nichtGeregelt

/-! ## Einvernehmliche Scheidung (Z 10, 10a) -/

/-- **§ 460 Z 10 Satz 1:** Wird ein Antrag auf Scheidung nach § 55a EheG gestellt, ist ein wegen Ehescheidung anhängiger Rechtsstreit zu unterbrechen (`besteht`, wenn Antrag gestellt und Rechtsstreit anhängig).
    * @key p460/z10/satz1 -/
def scheidungsstreitUnterbrochen (antragNach55aEheGGestellt scheidungsstreitAnhaengig : Bool) : Ausgang :=
  if antragNach55aEheGGestellt && scheidungsstreitAnhaengig then .besteht else .nichtGeregelt

/-- **§ 460 Z 10 Satz 2 erster Teil:** Wird dem Scheidungsantrag stattgegeben, gilt die Scheidungsklage mit Eintritt der Rechtskraft des Scheidungsbeschlusses als zurückgenommen (`besteht`; OGH RS0041701: das
    Gericht kann dies durch deklarativen Beschluss feststellen).
    * @key p460/z10/satz2 -/
def scheidungsklageGiltAlsZurueckgenommen (antragStattgegeben beschlussRechtskraeftig : Bool) : Ausgang :=
  if antragStattgegeben && beschlussRechtskraeftig then .besteht else .nichtGeregelt

/-- **§ 460 Z 10 Satz 2 zweiter Teil:** Die Prozesskosten sind gegeneinander aufzuheben (`besteht`, wenn die Scheidungsklage nach dem ersten Teil als zurückgenommen gilt).
    * @key p460/z10/satz2 -/
def prozesskostenGegeneinanderAufheben (scheidungsklageGiltAlsZurueckgenommen : Ausgang) : Ausgang :=
  if scheidungsklageGiltAlsZurueckgenommen == .besteht then .besteht else .nichtGeregelt

/-- **§ 460 Z 10 Satz 3:** Wird der Scheidungsantrag zurückgezogen oder rechtskräftig abgewiesen, ist das unterbrochene Scheidungsverfahren auf Antrag wiederaufzunehmen: `besteht` bei Antragstellung nach
    Rücknahme oder Abweisung; ohne Antrag regelt der Satz nichts.
    * @key p460/z10/satz3 -/
def unterbrochenesVerfahrenWiederaufnehmen (antragZurueckgezogenOderRechtskraeftigAbgewiesen antragAufWiederaufnahme : Bool) : Ausgang :=
  if antragZurueckgezogenOderRechtskraeftigAbgewiesen && antragAufWiederaufnahme then .besteht else .nichtGeregelt

/-- **§ 460 Z 10a:** Die für das Verfahren über die Klage auf Scheidung einer Ehe bewilligte Verfahrenshilfe erstreckt sich auch auf ein Verfahren über den Antrag auf Scheidung nach § 55a EheG, der während
    des wegen Ehescheidung anhängigen Rechtsstreits gestellt wird (`besteht`).
    * @key p460/z10a -/
def verfahrenshilfeErstreckt (bewilligtFuerScheidungsklage antragNach55aWaehrendRechtsstreit : Bool) : Ausgang :=
  if bewilligtFuerScheidungsklage && antragNach55aWaehrendRechtsstreit then .besteht else .nichtGeregelt

/-! ## Krankenversicherung (Z 11) -/

/-- **§ 460 Z 11 Satz 1:** Verliert ein Ehegatte durch eine Entscheidung über die Auflösung der Ehe offenbar den Schutz der gesetzlichen Krankenversicherung, hat das Gericht mit Zustimmung dieses Ehegatten
    den zuständigen Sozialversicherungsträger im Weg des Dachverbandes zu verständigen: `ausgeschlossen` ohne Zustimmung; mit Zustimmung `besteht` die Pflicht, wenn der Verlust offenbar ist (Wertung).
    * @key p460/z11/satz1 -/
def verstaendigungDesSozialversicherungstraegers (zustimmungDesEhegatten : Bool) (verlustOffenbar : Wertung) : Ausgang :=
  if !zustimmungDesEhegatten then .ausgeschlossen else Ausgang.ausWertung verlustOffenbar

/-- Die Angaben der Verständigung. Alle Felder sind Pflichtfelder. -/
structure Verstaendigung460 where
  /-- Familienname. -/
  familienname : Bool
  /-- Vorname. -/
  vorname : Bool
  /-- Geburtsdatum. -/
  geburtsdatum : Bool
  /-- Anschrift. -/
  anschrift : Bool
  /-- Sozialversicherungsnummer. -/
  sozialversicherungsnummer : Bool

/-- **§ 460 Z 11 Satz 2:** Die Verständigung hat den Familien- und Vornamen, das Geburtsdatum, die Anschrift sowie die Sozialversicherungsnummer zu enthalten: `besteht`, wenn alle Angaben enthalten sind, sonst
    fehlt etwas (`ausgeschlossen`).
    * @key p460/z11/satz2 -/
def verstaendigungVollstaendig (v : Verstaendigung460) : Ausgang :=
  if v.familienname && v.vorname && v.geburtsdatum && v.anschrift && v.sozialversicherungsnummer then .besteht else .ausgeschlossen

/-- **§ 460 Z 11 Satz 3:** Der Versicherungsträger hat dem Ehegatten Informationen über die sozialversicherungsrechtlichen Folgen der Eheauflösung und die Möglichkeit der Fortsetzung des Versicherungsschutzes
    zu übermitteln (`besteht`, wenn der Träger verständigt wurde).
    * @key p460/z11/satz3 -/
def informationDurchVersicherungstraeger (traegerVerstaendigt : Bool) : Ausgang := if traegerVerstaendigt then .besteht else .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- Geltungsbereich: Ehesache immer; sonst die Wertung zur Streitigkeit; ein Anspruch nach § 97 ABGB zählt auch bei Geldbegehren (RS0129912). -/
theorem geltung460_beispiele :
    besondereBestimmungenDerEhesachenGelten true .nein = .besteht ∧ besondereBestimmungenDerEhesachenGelten false .ja = .besteht ∧
    besondereBestimmungenDerEhesachenGelten false .nein = .nichtGeregelt ∧ besondereBestimmungenDerEhesachenGelten false .offen = .offen ∧
    nichtReinVermoegensrechtlicheEhegattenstreitigkeit true .nein = .ja ∧ nichtReinVermoegensrechtlicheEhegattenstreitigkeit false .nein = .nein ∧
    nichtReinVermoegensrechtlicheEhegattenstreitigkeit false .offen = .offen := by decide

/-- Persönliches Erscheinen, Videoteilnahme, Stelligmachen, Nichtöffentlichkeit. -/
theorem erscheinen_beispiele :
    aufforderungZumPersoenlichenErscheinen .nein = .besteht ∧ aufforderungZumPersoenlichenErscheinen .ja = .nichtGeregelt ∧
    aufforderungZumPersoenlichenErscheinen .offen = .offen ∧
    erscheinenDurchsetzen .ja = .besteht ∧ erscheinenDurchsetzen .nein = .nichtGeregelt ∧ erscheinenDurchsetzen .offen = .offen ∧
    teilnahmePerBildUndTonuebertragung false = .ausgeschlossen ∧ teilnahmePerBildUndTonuebertragung true = .nichtGeregelt ∧
    stelligZuMachenZurVorbereitendenTagsatzung .partei = .besteht ∧ stelligZuMachenZurVorbereitendenTagsatzung .informiertePerson = .ausgeschlossen ∧ stelligZuMachenZurVorbereitendenTagsatzung .andere = .nichtGeregelt ∧
    oeffentlichkeitDerVerhandlung true = .ausgeschlossen ∧ oeffentlichkeitDerVerhandlung false = .nichtGeregelt := by decide

/-- Amtswegige Aufklärung und Präklusion nach Ziffer 4 in beiden Lesarten. -/
theorem z4_beispiele :
    amtswegigeAufklaerung .nichtigerklaerungOderFeststellung = .besteht ∧ amtswegigeAufklaerung .andereEhesache = .nichtGeregelt ∧
    paragraph183Abs2Anwendbar .nurNichtigerklaerungUndFeststellung .nichtigerklaerungOderFeststellung = .ausgeschlossen ∧
    paragraph183Abs2Anwendbar .nurNichtigerklaerungUndFeststellung .ehegattenstreitigkeit = .nichtGeregelt ∧
    paragraph183Abs2Anwendbar .alleVerfahrenNach460 .andereEhesache = .ausgeschlossen ∧
    paragraph183Abs2Anwendbar .alleVerfahrenNach460 .ehegattenstreitigkeit = .ausgeschlossen ∧
    verspaetetesVorbringenUnberuecksichtigt .nurNichtigerklaerungUndFeststellung .nichtigerklaerungOderFeststellung .nichtErwiesenesTatsachenvorbringen true .ja .ja = .besteht ∧
    verspaetetesVorbringenUnberuecksichtigt .nurNichtigerklaerungUndFeststellung .andereEhesache .nichtErwiesenesTatsachenvorbringen true .ja .ja = .nichtGeregelt ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .nichtErwiesenesTatsachenvorbringen true .ja .ja = .besteht ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .nichtErwiesenesTatsachenvorbringen false .ja .ja = .nichtGeregelt ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .nichtErwiesenesTatsachenvorbringen true .nein .ja = .nichtGeregelt ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .nichtErwiesenesTatsachenvorbringen true .ja .nein = .nichtGeregelt ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .nichtErwiesenesTatsachenvorbringen true .offen .ja = .offen ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .nichtErwiesenesTatsachenvorbringen true .nein .offen = .nichtGeregelt ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .erwiesenesTatsachenvorbringen true .ja .ja = .nichtGeregelt ∧
    verspaetetesVorbringenUnberuecksichtigt .alleVerfahrenNach460 .andereEhesache .beweisangebot true .ja .ja = .besteht ∧
    paragraph179InEhesachenAnwendbar .nurNichtigerklaerungUndFeststellung .nichtigerklaerungOderFeststellung = .ausgeschlossen ∧
    paragraph179InEhesachenAnwendbar .nurNichtigerklaerungUndFeststellung .andereEhesache = .nichtGeregelt ∧
    paragraph179InEhesachenAnwendbar .alleVerfahrenNach460 .andereEhesache = .ausgeschlossen := by decide

/-- Die beiden Lesarten zur Reichweite der Ziffer 4 führen für eine andere Ehesache zu verschiedenen Ergebnissen; das Modell entscheidet nicht. -/
theorem lesarten_z4_verschieden :
    paragraph179InEhesachenAnwendbar .nurNichtigerklaerungUndFeststellung .andereEhesache ≠ paragraph179InEhesachenAnwendbar .alleVerfahrenNach460 .andereEhesache := by decide

/-- Die beiden Lesarten zur Reichweite der Ziffer 4 führen auch für „§ 183 Abs. 2 gilt nicht“ (Satz 1 zweiter Teil) zu verschiedenen Ergebnissen: In einer anderen Ehesache oder einer Streitigkeit nach § 49 Abs 2 Z 2b JN
    ist es nach der engen Lesart `nichtGeregelt`, nach der weiten `ausgeschlossen`; das Modell entscheidet nicht. -/
theorem lesarten_z4_183_verschieden :
    paragraph183Abs2Anwendbar .nurNichtigerklaerungUndFeststellung .andereEhesache ≠ paragraph183Abs2Anwendbar .alleVerfahrenNach460 .andereEhesache ∧
    paragraph183Abs2Anwendbar .nurNichtigerklaerungUndFeststellung .ehegattenstreitigkeit ≠ paragraph183Abs2Anwendbar .alleVerfahrenNach460 .ehegattenstreitigkeit := by decide

/-- Säumnis des Klägers, Protokoll. -/
theorem saeumnis_protokoll_beispiele :
    klageAlsZurueckgenommenZuErklaeren false true = .besteht ∧ klageAlsZurueckgenommenZuErklaeren true true = .nichtGeregelt ∧
    klageAlsZurueckgenommenZuErklaeren false false = .nichtGeregelt ∧
    rekursverfahrenZweiseitig true = .besteht ∧ rekursverfahrenZweiseitig false = .nichtGeregelt ∧
    protokollVollstaendig ⟨true, true, true, true, true⟩ = .besteht ∧ protokollVollstaendig ⟨false, true, true, true, true⟩ = .ausgeschlossen ∧
    protokollVollstaendig ⟨true, false, true, true, true⟩ = .ausgeschlossen ∧ protokollVollstaendig ⟨true, true, false, true, true⟩ = .ausgeschlossen ∧
    protokollVollstaendig ⟨true, true, true, false, true⟩ = .ausgeschlossen ∧ protokollVollstaendig ⟨true, true, true, true, false⟩ = .ausgeschlossen := by decide

/-- Beratungshinweis, Erstreckung, keine neuerliche Erstreckung. -/
theorem beratung6a_beispiele :
    hinweisAufBeratung false false = .besteht ∧ hinweisAufBeratung true false = .nichtGeregelt ∧ hinweisAufBeratung false true = .nichtGeregelt ∧
    tagsatzungZuErstrecken true .nein = .besteht ∧ tagsatzungZuErstrecken true .ja = .nichtGeregelt ∧ tagsatzungZuErstrecken true .offen = .offen ∧
    tagsatzungZuErstrecken false .nein = .nichtGeregelt ∧
    neuerlicheErstreckung true = .ausgeschlossen ∧ neuerlicheErstreckung false = .nichtGeregelt := by decide

/-- Sechs Wochen ab der Erstreckung am 13. 11. 2026: das rechnerische Ende ist der 25. 12. (Feiertag), das mögliche verschobene Ende der 28. 12.; der Termin am 25. 12. oder früher ist sicher innerhalb, der Termin
    am 28. 12. nur bei verschobenem Ende (offen), der Termin am 29. 12. danach (nein, Soll-Vorschrift nicht verletzt: `nichtGeregelt`). -/
theorem sechs_wochen_beispiel :
    sechsWochenFristEnde kalender2026 (tagNr 2026 11 13) = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    verhandlungInnerhalbSechsWochen kalender2026 (tagNr 2026 11 13) (tagNr 2026 12 14) = .besteht ∧
    verhandlungInnerhalbSechsWochen kalender2026 (tagNr 2026 11 13) (tagNr 2026 12 25) = .besteht ∧
    verhandlungInnerhalbSechsWochen kalender2026 (tagNr 2026 11 13) (tagNr 2026 12 28) = .offen ∧
    verhandlungInnerhalbSechsWochen kalender2026 (tagNr 2026 11 13) (tagNr 2026 12 29) = .nichtGeregelt := by decide

/-- Versöhnung, Tod eines Ehegatten, Ausfertigung ohne Gründe. -/
theorem versoehnung_tod_beispiele :
    versoehnungsversuchAmBeginn true = .besteht ∧ versoehnungsversuchAmBeginn false = .nichtGeregelt ∧
    versoehnungInJederLage true .ja = .besteht ∧ versoehnungInJederLage true .nein = .nichtGeregelt ∧ versoehnungInJederLage true .offen = .offen ∧
    versoehnungInJederLage false .ja = .nichtGeregelt ∧
    hauptsacheErledigt true = .besteht ∧ hauptsacheErledigt false = .nichtGeregelt ∧
    fortsetzbar true .hauptsache = .ausgeschlossen ∧ fortsetzbar true .verfahrenskosten = .besteht ∧
    fortsetzbar false .hauptsache = .nichtGeregelt ∧ fortsetzbar false .verfahrenskosten = .nichtGeregelt ∧
    ergangenesUrteilWirksam true = .ausgeschlossen ∧ ergangenesUrteilWirksam false = .nichtGeregelt ∧
    revisionsgerichtBleibtFuerKostenZustaendig true = .besteht ∧ revisionsgerichtBleibtFuerKostenZustaendig false = .nichtGeregelt ∧
    sinngemaesseAnwendungAufAufhebungsverfahren true true = .besteht ∧ sinngemaesseAnwendungAufAufhebungsverfahren true false = .nichtGeregelt ∧
    sinngemaesseAnwendungAufAufhebungsverfahren false true = .nichtGeregelt ∧
    ausfertigungOhneGruende true true = .besteht ∧ ausfertigungOhneGruende false true = .nichtGeregelt ∧ ausfertigungOhneGruende true false = .nichtGeregelt := by decide

/-- Unzulässige Erledigungsarten: Verzicht, Anerkenntnis, Vergleich und § 442 immer; andere Versäumungsurteile je nach Lesart. -/
theorem erledigung9_beispiele :
    erledigungZulaessig .nurParagraph442 true .verzichtsurteil = .ausgeschlossen ∧ erledigungZulaessig .nurParagraph442 true .anerkenntnisurteil = .ausgeschlossen ∧
    erledigungZulaessig .nurParagraph442 true .vergleich = .ausgeschlossen ∧ erledigungZulaessig .nurParagraph442 true .versaeumungsurteilNach442 = .ausgeschlossen ∧
    erledigungZulaessig .nurParagraph442 true .anderesVersaeumungsurteil = .nichtGeregelt ∧
    erledigungZulaessig .jedesVersaeumungsurteil true .anderesVersaeumungsurteil = .ausgeschlossen ∧
    erledigungZulaessig .nurParagraph442 true .andere = .nichtGeregelt ∧ erledigungZulaessig .jedesVersaeumungsurteil true .andere = .nichtGeregelt := by decide

/-- Die beiden Lesarten zu Ziffer 9 führen für ein anderes Versäumungsurteil zu verschiedenen Ergebnissen; das Modell entscheidet nicht (Spannung zum Wortlaut). -/
theorem lesarten_z9_verschieden :
    erledigungZulaessig .nurParagraph442 true .anderesVersaeumungsurteil ≠ erledigungZulaessig .jedesVersaeumungsurteil true .anderesVersaeumungsurteil := by decide

/-- Die Lesart nach RS0129912 wirkt nur bei einem Anspruch nach § 97 ABGB: Ohne ihn (etwa bei einer Scheidungssache) bleibt ein anderes Versäumungsurteil auch nach dieser Lesart `nichtGeregelt`, beide Lesarten
    geben dasselbe Ergebnis; die Erledigungsarten des Wortlauts (Verzicht, Anerkenntnis, Vergleich, § 442) bleiben `ausgeschlossen`. -/
theorem lesart_z9_nur_bei_paragraph97 :
    erledigungZulaessig .jedesVersaeumungsurteil false .anderesVersaeumungsurteil = .nichtGeregelt ∧
    erledigungZulaessig .nurParagraph442 false .anderesVersaeumungsurteil = .nichtGeregelt ∧
    erledigungZulaessig .jedesVersaeumungsurteil false .versaeumungsurteilNach442 = .ausgeschlossen ∧
    erledigungZulaessig .jedesVersaeumungsurteil false .vergleich = .ausgeschlossen := by decide

/-- Einvernehmliche Scheidung und Verfahrenshilfe. -/
theorem scheidung10_beispiele :
    scheidungsstreitUnterbrochen true true = .besteht ∧ scheidungsstreitUnterbrochen true false = .nichtGeregelt ∧ scheidungsstreitUnterbrochen false true = .nichtGeregelt ∧
    scheidungsklageGiltAlsZurueckgenommen true true = .besteht ∧ scheidungsklageGiltAlsZurueckgenommen true false = .nichtGeregelt ∧
    scheidungsklageGiltAlsZurueckgenommen false true = .nichtGeregelt ∧
    prozesskostenGegeneinanderAufheben .besteht = .besteht ∧ prozesskostenGegeneinanderAufheben .nichtGeregelt = .nichtGeregelt ∧
    unterbrochenesVerfahrenWiederaufnehmen true true = .besteht ∧ unterbrochenesVerfahrenWiederaufnehmen true false = .nichtGeregelt ∧
    unterbrochenesVerfahrenWiederaufnehmen false true = .nichtGeregelt ∧
    verfahrenshilfeErstreckt true true = .besteht ∧ verfahrenshilfeErstreckt false true = .nichtGeregelt ∧ verfahrenshilfeErstreckt true false = .nichtGeregelt := by decide

/-- Krankenversicherung: Verständigung nur mit Zustimmung; Angaben vollständig; Information durch den Träger. -/
theorem krankenversicherung11_beispiele :
    verstaendigungDesSozialversicherungstraegers true .ja = .besteht ∧ verstaendigungDesSozialversicherungstraegers true .nein = .nichtGeregelt ∧
    verstaendigungDesSozialversicherungstraegers true .offen = .offen ∧ verstaendigungDesSozialversicherungstraegers false .ja = .ausgeschlossen ∧
    verstaendigungVollstaendig ⟨true, true, true, true, true⟩ = .besteht ∧ verstaendigungVollstaendig ⟨false, true, true, true, true⟩ = .ausgeschlossen ∧
    verstaendigungVollstaendig ⟨true, false, true, true, true⟩ = .ausgeschlossen ∧ verstaendigungVollstaendig ⟨true, true, false, true, true⟩ = .ausgeschlossen ∧
    verstaendigungVollstaendig ⟨true, true, true, false, true⟩ = .ausgeschlossen ∧ verstaendigungVollstaendig ⟨true, true, true, true, false⟩ = .ausgeschlossen ∧
    informationDurchVersicherungstraeger true = .besteht ∧ informationDurchVersicherungstraeger false = .nichtGeregelt := by decide

/-- Die Wertungsfunktionen der Ehesachen sind monoton: Wird eine offene Wertung festgelegt, ändert sich ein bereits feststehendes Ergebnis nicht. -/
theorem wertungen460_monoton :
    Monoton aufforderungZumPersoenlichenErscheinen ∧ Monoton erscheinenDurchsetzen ∧ Monoton (tagsatzungZuErstrecken true) ∧
    Monoton (versoehnungInJederLage true) ∧ Monoton (verstaendigungDesSozialversicherungstraegers true) ∧ Monoton (besondereBestimmungenDerEhesachenGelten false) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (intro z z' h; simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *; cases z <;> cases z' <;> revert h <;> decide)

end AustrianLawLean.ZPO.Ehesachen460
