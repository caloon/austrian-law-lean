import AustrianLawLean.ZPO.Wiederaufnahmsklage532

/-!
# Wiederaufnahmsklage und Rechtsmittelverfahren: Zurückweisung bei der Verhandlung, Unterbrechung, Hemmung (§§ 543 bis 547 ZPO)

Das Modul erfasst die Zurückweisung der Wiederaufnahms- oder Nichtigkeitsklage erst bei der mündlichen Verhandlung (§ 543), die Unterbrechung eines Rechtsmittelverfahrens wegen einer Wiederaufnahmsklage (§§ 544 und 545), die Unanfechtbarkeit der Entscheidung darüber und die Wiederaufnahme des unterbrochenen Verfahrens (§ 546) sowie die fehlende Hemmung von Rechtskraft und Vollstreckbarkeit (§ 547). Die Klage selbst steht in den Modulen `Wiederaufnahmsklage532` und `Wiederaufnahmsverfahren537`, die Gründe im Modul `NichtigkeitWiederaufnahme529`. Bausteine: `folgeWenn` (`Wiederaufnahmsklage532`) und `ausschlussWenn` (`Revisionszulaessigkeit502`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 543 (`NOR12020689`), § 544 (`NOR40243679`), § 545 (`NOR12020691`), § 546 (`NOR12020692`), § 547 (`NOR12020693`).

Zitate:
* **§ 543 ZPO:**
  * § 543: „Ergibt sich erst bei der mündlichen Verhandlung, daß die Wiederaufnahms- oder Nichtigkeitsklage auf einen gesetzlich unzulässigen Anfechtungsgrund gestützt wird oder verspätet überreicht ist, so ist die Klage durch Beschluss zurückzuweisen.“
* **§ 544 ZPO:**
  * § 544 Abs 1 Satz 1: „Über eine Wiederaufnahmsklage, welche gleichzeitig mit der Erhebung eines Rechtsmittels gegen dieselbe Entscheidung oder während des anhängigen Rechtsmittelverfahrens eingebracht wird, ist von amtswegen oder auf Antrag unverzüglich die Unterbrechung des Rechtsmittelverfahrens anzuordnen, wenn einer der im §.“
  * § 544 Abs 1 Satz 2: „530, Z 1 bis 5, angeführten Wiederaufnahmsgründe geltend gemacht und das ergangene rechtskräftige strafgerichtliche Urtheil der Klage beigelegt wird.“
  * § 544 Abs 2: „Das Gericht, bei welchem die Wiederaufnahmsklage angebracht wurde, hat im Falle einer solchen Beschlussfassung das Gericht, bei welchem über das eingelegte Rechtsmittel zur Zeit verhandelt wird, von der angeordneten Unterbrechung des Rechtsmittelverfahrens sofort zu verständigen.“
* **§ 545 ZPO:**
  * § 545 Abs 1: „Ob in den übrigen Fällen wegen Einbringung einer Wiederaufnahmsklage das in Bezug auf dieselbe Entscheidung eingeleitete oder anhängige Rechtsmittelverfahren unterbrochen werden soll, darüber hat das zur Verhandlung über die Klage berufene Gericht von amtswegen oder auf Antrag mit Rücksicht auf die besonderen Verhältnisse des Falles und die für das Vorhandensein des Wiederaufnahmsgrundes vorgebrachten Beweise zu entscheiden.“
  * § 545 Abs 2 Satz 1: „Eine solche Unterbrechung kann auch noch während der mündlichen Verhandlung über die Wiederaufnahmsklage beschlossen werden.“
  * § 545 Abs 2 Satz 2: „Bei Anordnung der Unterbrechung kommen die Bestimmungen des §.“
  * § 545 Abs 2 Satz 3: „544 Absatz 2 zur Anwendung.“
* **§ 546 ZPO:**
  * § 546 Abs 1 Satz 1: „Gegen den Beschluss, durch welchen über einen gemäß §§.“
  * § 546 Abs 1 Satz 2: „544 und 545 gestellten Antrag entschieden wird, ist ein Rechtsmittel nicht statthaft.“
  * § 546 Abs 2 Satz 1: „Ist die Wiederaufnahmsklage rechtskräftig abgewiesen, so ist das unterbrochene Rechtsmittelverfahren von amtswegen oder auf Antrag wieder aufzunehmen.“
  * § 546 Abs 2 Satz 2: „Der Antrag ist bei dem Gerichte zu stellen, vor welchem das Rechtsmittelverfahren zur Zeit der angeordneten Unterbrechung anhängig war.“
  * § 546 Abs 2 Satz 3: „Dieses Gericht hat die rechtzeitige Wiedervorlage der zur Fortsetzung der Verhandlung erforderlichen Acten von amtswegen zu veranlassen.“
* **§ 547 ZPO:**
  * § 547 Abs 1: „Sofern nicht nach den vorstehenden Bestimmungen infolge Einbringung der Wiederaufnahmsklage eine Unterbrechung eines anhängigen Rechtsmittelverfahrens angeordnet wird, hat die Erhebung einer Wiederaufnahmsklage in Bezug auf den Eintritt der Rechtskraft und Vollstreckbarkeit der angefochtenen Entscheidung keine hemmende Wirkung.“
  * § 547 Abs 2: „Auf die Vollstreckbarkeit einer angefochtenen rechtskräftigen Entscheidung ist die Einbringung einer Nichtigkeitsklage oder einer Wiederaufnahmsklage ohne Einfluss.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 543 (28 Treffer), § 544 (4 Treffer), § 545 (2 Treffer), § 546 (3 Treffer); § 547 (0 Treffer: Unter dieser Norm ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Sehr alte Rechtssätze (letzte Entscheidung vor 1990) sind in den Einordnungen mit dem Jahr genannt. Rechtssätze im Wortlaut:
* § 543, OGH **RS0044619** (`ECLI:AT:OGH0002:1975:RS0044619`, 1Ob185/75; 3Ob587/78; 4Ob598/81; 8Ob631/86; 2Ob674/87; 4Ob578/89; 8Ob509/94; 6Ob558/94; 1Ob375/97x; 4Ob206/98t; 1Ob270/98g; 8Ob334/99x; 8Ob272/00h; 7Ob104/01x; 5Ob131/01b; 10Ob127/00z; 6Ob253/02b; 6Ob15/03d; 9Ob8/04y; 5Ob7/04x; 10Ob106/08y; 6Ob84/09k; 6Ob230/09f; 9Ob19/10z; 9Ob66/11p; 3Ob231/14p; 10Ob37/15m; 9ObA102/17s; 4Ob139/17w; 7Ob98/18i; 9ObA57/18z; 7Ob55/19t; 1Ob178/19m; 5Ob120/24v; 1Ob103/26t; 2026-08-27): »Ein Verschulden liegt vor, wenn die Partei im Hauptprozess Zeugen zu führen unterlässt, von denen sie voraussetzen musste, dass die zu erweisenden Tatsachen bekannt sind, ebenso, wenn die Partei nichts unternommen hat, um während des Verfahrens den Aufenthalt eines Zeugens zu ermitteln (Fasching IV 518 f).« Einordnung: Verschulden der Partei im Hauptprozess bei unterlassener Zeugenführung oder Nachforschung (Fasching IV); Verschulden nach § 530 Abs 2, Modul `NichtigkeitWiederaufnahme529`, nicht modelliert.
* § 543, OGH **RS0044558** (`ECLI:AT:OGH0002:1973:RS0044558`, 5Ob140/73; 4Ob70/75; 4Ob505/76; 1Ob574/78; 8Ob558/82; 1Ob710/88 (1Ob711/88); 9ObA236/91; 1Ob512/92; 3Ob15/92; 6Ob593/92; 8Ob509/94; 6Ob558/94; 2Ob537/95 (2Ob538/95); 5Ob514/95; 7Ob589/94; 6Ob1662/95; 1Ob46/95; 6Ob2163/96y; 2Ob235/97s; 1Ob375/97x; 4Ob206/98t; 1Ob270/98g; 6Ob127/00w; 8Ob272/00h; 10Ob73/01k; 10Ob127/00z; 9ObA253/01y; 6Ob253/02b; 6Ob15/03d; 1Ob258/02a; 9Ob3/04p; 3Ob186/04f; 3Ob204/04b; 1Ob194/06w; 8Ob141/06b; 9Ob106/06p; 2Ob230/06x; 4Ob77/07p; 3Ob275/08z; 10Ob106/08y; 3Ob121/09d; 6Ob30/09v; 6Ob230/09f; 2Ob47/11t; 9Ob52/11d; 9Ob66/11p; 3Ob70/12h; 10Ob15/15a; 3Ob231/14p; 1Ob3/15w; 5Ob215/16b; 8ObA31/17t; 6Ob46/17h; 9ObA102/17s; 4Ob139/17w; 9Ob33/18w; 7Ob98/18i; 9ObA57/18z; 7Ob55/19t; 3Ob170/19z; 1Ob178/19m; 6Ob161/19y; 1Ob16/23v; 1Ob109/24x; 5Ob120/24v; 1Ob174/25g; 1Ob103/26t; 2026-08-27): »Eine Zurückweisung der Wiederaufnahmsklage wegen Verschuldens des Klägers im Sinne des § 530 Abs 2 ZPO ist nur dann möglich, wenn sich das Verschulden des Wiederaufnahmsklägers bereits aus den - als richtig angenommenen - Tatsachenbehauptungen der Klage ergibt oder wenn in der Klage jede Behauptung fehlt, dass die Geltendmachung des als Wiederaufnahmsgrund angeführten Beweismittels im Vorprozess ohne Verschulden unmöglich war.« Einordnung: Zurückweisung wegen Verschuldens im Vorprüfungsverfahren nur, wenn es sich schon aus den als richtig angenommenen Behauptungen ergibt oder jede Behauptung fehlt; Prüfung im Verfahren nach § 538, Modul `Wiederaufnahmsverfahren537`, hier nicht eigens modelliert.
* § 543, OGH **RS0043836** (`ECLI:AT:OGH0002:1957:RS0043836`, 2Ob106/57; 2Ob286/57; 2Ob410/52; 2Ob94/62; 8Ob66/74; 5Ob768/79; 6Ob717/81; 8Ob558/82; 8Ob607/86; 5Ob11/04k; 3Ob160/05h; 7Ob3/10g; 6Ob120/11g; 9Ob134/25h; 2026-01-27): »Wenn das Erstgericht das Wiederaufnahmebegehren mit Sachurteil abgewiesen hat, weil der Kläger aus Verschulden die Anschrift eines Zeugen nicht rechtzeitig erhoben hatte, das Zweitgericht aber aus Anlass der Berufung das Ersturteil aufhebt, und die Wiederaufnahmsklage gemäß § 543 ZPO zurückweist, ist der Rekurs gegen diesen Beschluss analog § 519 Z 2 ZPO zulässig. Seiner Zulässigkeit steht auch nicht § 528 Abs 1 ZPO entgegen, weil es sich bei der erstgerichlichen Entscheidung nicht um eine bloß versehentlich in Urteilsform ergangene Zurückweisung der Wiederaufnahmsklage mangels eines gesetzlich zulässigen Anfechtungsgrundes handelt.« Einordnung: Gegen die Zurückweisung nach § 543 durch das Zweitgericht aus Anlass der Berufung ist der Rekurs analog § 519 Z 2 zulässig (Entscheidungen 1957 bis 2026); modelliert in `rekursGegenZurueckweisungDurchZweitgericht543` mit den Lesarten `Lesart543.wortlaut` und `Lesart543.analogParagraph519Z2`, siehe Spannungen.
* § 543, OGH **RS0044613** (`ECLI:AT:OGH0002:1982:RS0044613`, 7Ob766/82; 1Ob4/99s; 3Ob298/03z; 3Ob186/04f; 1Ob121/16z; 10ObS82/22i; 6Ob169/25h; 2025-10-16): »Ablehnung der in JBl 1957,596 vertretenen Rechtsansicht, dass die Wiederaufnahmsklage nur bei erwiesener Verspätung zurückgewiesen werden dürfe (ob der Kläger Rechtzeitigkeit beweisen oder nur glaubhaft machen muss, wurde offen gelassen).« Einordnung: Die Zurückweisung ist nicht auf erwiesene Verspätung beschränkt; ob der Kläger die Rechtzeitigkeit beweisen oder nur glaubhaft machen muss, blieb offen (Entscheidungen von 1982 bis 2025); siehe Spannungen im Modul `Wiederaufnahmsverfahren537`, hier nicht modelliert.
* § 543, OGH **RS0044527** (`ECLI:AT:OGH0002:1971:RS0044527`, 4Ob545/71; 8Ob33/72; 5Ob140/73; 1Ob201/74 (1Ob202/74); 1Ob185/75; 3Ob548/78; 1Ob574/78; 7Ob766/82; 8Ob558/82; 8Ob547/87; 10Os91/87; 6Ob596/88; 9ObA236/91; 1Ob512/92; 8Ob509/94; 6Ob558/94; 10Ob89/97d; 1Ob375/97x; 1Ob270/98g; 6Ob127/00w; 3Ob204/04b; 3Ob70/12h; 10ObS66/16b; 4Ob139/17w; 2Ob162/20t; 6Ob59/24f; 2025-03-26): »Das Fehlen der Zulässigkeitsvoraussetzung für eine Wiederaufnahmsklage ist in jeder Lage des Verfahrens auch von Amts wegen wahrzunehmen (hier Mangel eines Verschuldens im Sinne des § 530 Abs 2 ZPO). Hängt die Wahrnehmung eines solchen Verschuldens von strittigen Tatsachen ab, so ist nicht schon im Vorprüfungsverfahren (§ 538 ZPO), sondern erst in der mündlichen Verhandlung mit Urteil zu entscheiden.« Einordnung: Das Fehlen der Zulässigkeitsvoraussetzung ist in jeder Lage des Verfahrens von Amts wegen wahrzunehmen; hängt die Wahrnehmung eines fehlenden Verschuldens von strittigen Tatsachen ab, ist erst in der mündlichen Verhandlung mit Urteil zu entscheiden; modelliert in `vorpruefungBeiStrittigenTatsachen543`.
* § 543, OGH **RS0044620** (`ECLI:AT:OGH0002:1990:RS0044620`, 10ObS438/89; 10ObS348/90; 5Ob1562/92 (5Ob1563/92); 7Ob268/98g; 2Ob214/99f; 5Ob11/04k; 2Ob8/06z; 7Ob65/09y; 6Ob230/09v; 2Ob206/09x; 7Ob3/10g; 2Ob68/17i; 4Ob139/17w; 10ObS77/19z; 2Ob105/22p; 18OCg2/22a; 2Ob31/24h; 2024-03-21): »Bei Unschlüssigkeit ist die Wiederaufnahmsklage in jeder Lage des Verfahrens mit Beschluss zurückzuweisen.« Einordnung: Bei Unschlüssigkeit ist die Klage in jeder Lage des Verfahrens mit Beschluss zurückzuweisen; im Modell als weiterer Mangel in `zurueckweisungBeiVerhandlung543` (Eingabe `unzulaessigerAnfechtungsgrund`) eingeordnet.
* § 543, OGH **RS0023346** (`ECLI:AT:OGH0002:1936:RS0023346`, 3Ob253/36; 7Ob457/56; 4Ob34/57; 5Ob296/59; 1Ob939/54; 3Ob394/57; 2Ob500/57; 2Ob132/53; 1Ob153/55; 2Ob588/54; 2Ob217/60; 1Ob282/60; 3Ob351/60; 6Ob336/60; 5Ob402/60; 1Ob408/60; 2Ob298/61; 5Ob225/62 (5Ob226/62); 6Ob5/65; 6Ob324/65; 8Ob67/66; 6Ob119/66; 5Ob274/66; 6Ob101/67; 6Ob61/68 (6Ob62/68); 6Ob46/70; 7Ob49/70 (7Ob50/70); 6Ob18/71; 6Ob23/71; 6Ob63/71; 1Ob335/71; 8Ob33/72; 6Ob212/72 (6Ob213/72); 6Ob157/73; 8Ob82/74; 1Ob145/74; 7Ob176/74; 7Ob538/77; 6Ob717/81; 4Ob129/84; 6Ob683/85; 10ObS91/87; 2Ob674/87; 4Ob519/88; 6Ob596/88; 2Ob565/88; 4Ob507/89; 1Ob699/89; 7Ob728/89; 7Ob268/98g; 2Ob214/99f; 6Ob319/00f; 1Ob13/03y; 1Ob251/04z; 2Ob23/06f; 2Ob8/06z; 10Ob15/09t; 7Ob3/10g; 8Ob85/12a; 5Ob85/13f; 8ObA19/14y; 10ObS34/14v; 1Ob128/14a; 9ObA44/15h; 2Ob68/17i; 9Ob33/18w; 8Ob87/22k; 10ObS82/22i; 10ObS56/23t; 2023-06-22): »Hat die zweite Instanz die irrig mit Urteil erfolgte Zurückweisung der Wiederaufnahmsklage dem Inhalte nach mit Beschluss bestätigt, so ist ein weiterer Rekurs nach § 528 ZPO ausgeschlossen.« Einordnung: Hat die zweite Instanz die irrig mit Urteil erfolgte Zurückweisung inhaltlich mit Beschluss bestätigt, ist ein weiterer Rekurs nach § 528 ausgeschlossen (Entscheidungen von 1936 bis 2023); Rechtsmittelrecht, nicht modelliert.
* § 543, OGH **RS0044681** (`ECLI:AT:OGH0002:1956:RS0044681`, 3Ob417/56; 2Ob146/72; 1Ob148/74; 7Ob28/76; 6Ob621/84; 8Ob699/86; 10Ob89/97d; 9ObA351/98b; 9ObA349/98h; 5Ob11/04k; 1Ob251/04z; 7Ob99/05t; 2Ob8/06z; 7Ob62/09g; 6Ob120/11g; 4Ob139/17w; 2017-11-21): »Kommt das Berufungsgericht zu dem Ergebnis, dass die Wiederaufnahmsklage, über die das Erstgericht mit Urteil entschieden hat, auf keinen gesetzlichen Anfechtungsgrund gestützt ist, so hat es aus Anlass der Berufung das angefochtene Urteil aufzuheben und die Klage mit Beschluss zurückzuweisen.« Einordnung: Kommt das Berufungsgericht zum Ergebnis, dass kein gesetzlicher Anfechtungsgrund geltend gemacht ist, hebt es aus Anlass der Berufung das Urteil auf und weist die Klage mit Beschluss zurück; modelliert in `aufhebungUndZurueckweisungDurchBerufungsgericht543`.
* § 543, OGH **RS0111400** (`ECLI:AT:OGH0002:1999:RS0111400`, 9ObA351/98b; 5Ob11/04k; 1Ob61/07p; 3Ob281/08g; 6Ob120/11g; 10ObS29/13g; 6Ob225/14b; 1Ob121/16z; 4Ob139/17w; 2017-11-21): »Das Fehlen der Zulässigkeitsvoraussetzung für das Wiederaufnahmeverfahren führt zur Nichtigkeit des Verfahrens und der Entscheidung, sodass nicht nur die Urteile der Vorinstanzen sondern auch das ihnen vorangegangene Verfahren als nichtig aufzuheben sind.« Einordnung: Fehlt die Zulässigkeitsvoraussetzung, sind Verfahren und Entscheidung nichtig, auch das den Vorinstanzen vorangegangene Verfahren; modelliert in `nichtigkeitBeiFehlenderZulaessigkeit543`.
* § 543, OGH **RS0111401** (`ECLI:AT:OGH0002:1999:RS0111401`, 9ObA351/98b; 5Ob11/04k; 6Ob120/11g; 4Ob139/17w; 2017-11-21): »Die Zulässigkeit der Wiederaufnahmeklage (auch des Aufhebungsverfahrens) stellt eine vom Gesetzgeber an eng umgrenzte Voraussetzungen geknüpfte Ausnahme von der aus der Rechtskraft der Vorentscheidung abgeleiteten Einmaligkeitswirkung dar. Liegen die hiefür erforderlichen Voraussetzungen nicht vor, ist ein dessenungeachtet durchgeführtes Verfahren (und zwar auch schon das Aufhebungsverfahren) wegen des darin liegenden Verstoßes gegen die Einmaligkeitswirkung des Vorprozesses nichtig.« Einordnung: Die Zulässigkeit der Klage ist eine eng umgrenzte Ausnahme von der Einmaligkeitswirkung; ohne die Voraussetzungen ist schon das Aufhebungsverfahren nichtig; modelliert in `nichtigkeitBeiFehlenderZulaessigkeit543`.
* § 544, OGH **RS0044667** (`ECLI:AT:OGH0002:1967:RS0044667`, 6Ob207/67 (6Ob208/67); 1Ob38/72; 5Ob565/87; 3Ob22/97z; 3Ob108/01f; 4Ob64/04x; 5Ob30/06g; 6Ob203/22d; 2022-11-18): »Zur Unterbrechung des Berufungsverfahrens auf Grund einer Wiederaufnahmsklage ist ausschließlich das Gericht, bei dem die Wiederaufnahmsklage eingebracht wurde, zuständig.« Einordnung: Zur Unterbrechung des Berufungsverfahrens ist ausschließlich das Gericht zuständig, bei dem die Klage eingebracht wurde (Entscheidungen von 1967 bis 2022); modelliert in `zustaendigFuerUnterbrechung544`.
* § 544, OGH **RS0093834** (`ECLI:AT:OGH0002:1996:RS0093834`, 4Ob2014/96x; 7Ob91/19m; 2019-08-28): »Während der Dauer einer gemäß § 545 Abs 1 ZPO erfolgten Unterbrechung des Revisionsverfahrens ist über das vorgelegte Rechtsmittel nicht zu entscheiden, und sind die Akten dem Erstgericht zurückzustellen.« Einordnung: Während der Unterbrechung des Revisionsverfahrens nach § 545 Abs 1 ist über das vorgelegte Rechtsmittel nicht zu entscheiden, die Akten gehen an das Erstgericht zurück; modelliert in `entscheidungWaehrendUnterbrechung544`.
* § 544, OGH **RS0042930** (`ECLI:AT:OGH0002:1951:RS0042930`, 2Ob491/51; 8Ob18/98z; 1998-03-12): »Die Entscheidung über die Berufung gegen ein Urteil, welches auf Grund einer Wiederaufnahmsklage aufgehoben wurde, ist nichtig.« Einordnung: Die Entscheidung über die Berufung gegen ein auf Grund einer Wiederaufnahmsklage aufgehobenes Urteil ist nichtig (Entscheidungen 1951 und 1998); modelliert in `nichtigkeitDerBerufungsentscheidung544`.
* § 544, OGH **RS0044660** (`ECLI:AT:OGH0002:1959:RS0044660`, 2Ob547/58; 1959-02-18): »Vorgang bei Unterbrechung des Revisionsverfahrens wegen Wiederaufnahmsklage (Revotierung der bereits beschlossenen aber noch nicht ausgefertigten Revisionsentscheidung).« Einordnung: Vorgang bei Unterbrechung des Revisionsverfahrens (Revotierung einer noch nicht ausgefertigten Revisionsentscheidung; einzige Entscheidung 1959); innere Geschäftsbehandlung des Gerichts, nicht modelliert.
* § 545, OGH **RS0044654** (`ECLI:AT:OGH0002:1992:RS0044654`, 4Ob526/92; 1992-05-26): »Ist der in der Berufung gestellte "Unterbrechungsantrag" nur als Hinweis auf den - gemäß § 545 Abs 1 ZPO richtigerweise - in der Wiederaufnahmsklage erhobenen Antrag auf Unterbrechung des Berufungsverfahrens aufzufassen, steht ein solcher Hinweis aber der Sachentscheidung über eine Berufung nicht entgegen.« Einordnung: Ein im Rechtsmittel gestellter Unterbrechungsantrag, der nur als Hinweis auf den Antrag in der Klage aufzufassen ist, steht der Sachentscheidung nicht entgegen (einzige Entscheidung 1992); modelliert in `hinderungDerSachentscheidung545`.
* § 546, OGH **RS0115510** (`ECLI:AT:OGH0002:2001:RS0115510`, 1Ob109/01p; 2001-05-29): »Im Verfahren nach § 7 Abs 3 EO richtet sich die Zulässigkeit eines Rechtsmittels gegen einen Unterbrechungsbeschluss wegen einer anhängigen Nichtigkeitsklage nicht nach § 546 Abs 1 ZPO, sondern ausschließlich nach § 192 Abs 2 ZPO.« Einordnung: Im Verfahren nach § 7 Abs 3 EO richtet sich die Zulässigkeit eines Rechtsmittels gegen einen Unterbrechungsbeschluss nach § 192 Abs 2, nicht nach § 546 Abs 1 (einzige Entscheidung 2001); modelliert als Eingabe `imVerfahrenNachParagraph7Abs3EO` in `rechtsmittelGegenBeschlussUeberUnterbrechung546`.
* § 546, OGH **RS0108006** (`ECLI:AT:OGH0002:1997:RS0108006`, 8Ob117/97g; 1997-07-10): »Wurde mit Beschluß des Erstgerichtes das Revisionsverfahren bis zur Erledigung einer eingebrachten Wiederaufnahmsklage unterbrochen, hat dieses auch über einen Antrag auf Fortsetzung des Verfahrens zu entscheiden.« Einordnung: Hat das Erstgericht das Revisionsverfahren unterbrochen, entscheidet es auch über einen Fortsetzungsantrag (einzige Entscheidung 1997); im Doc-Kommentar von `antragsgericht546` genannt, siehe Annahmen.
* § 546, OGH **RS0044656** (`ECLI:AT:OGH0002:1973:RS0044656`, 4Ob580/73; 5Ob593/79; 1979-06-26): »Die Rechtsmittelbeschränkung des § 546 Abs 1 ZPO schließt nach Wortlaut und Sinn jedes Rechtsmittel gegen den Beschluß, durch welchen über einen gemäß den §§ 544 und 545 ZPO gestellten Antrag entschieden wird, aus, gleichgültig, ob die eingebrachte Wiederaufnahmsklage zur Anberaumung einer Tagsatzung zur mündlichen Verhandlung geeignet erscheint oder mangels solcher Eignung die Zurückweisung der Wiederaufnahmsklage erfolgt und gleichzeitig auch der Antrag auf Unterbrechung abgewiesen wird. Daß die angeführte Rechtsmittelbeschränkung nicht bloß dann gilt, wenn die Unterbrechung verfügt wird, sondern auch, wenn sie abgelehnt wird, ist durch den Wortlaut der gesetzlichen Bestimmung, die keine Einschränkung für den Fall enthält, daß der Unterbrechungsantrag abgewiesen wird, gedeckt.« Einordnung: Die Rechtsmittelbeschränkung des § 546 Abs 1 gilt für jede Entscheidung über einen Antrag nach §§ 544 und 545, auch wenn die Unterbrechung abgelehnt wird (Entscheidungen 1973 und 1979); modelliert in `rechtsmittelGegenBeschlussUeberUnterbrechung546`.

## Spannungen

### Rekurs gegen die Zurückweisung nach § 543 durch das Zweitgericht
**Art:** Analogie

**Wortlaut:** § 543 ZPO: „Ergibt sich erst bei der mündlichen Verhandlung, daß die Wiederaufnahms- oder Nichtigkeitsklage auf einen gesetzlich unzulässigen Anfechtungsgrund gestützt wird oder verspätet überreicht ist, so ist die Klage durch Beschluss zurückzuweisen.“ (`NOR12020689`).

**Rechtsprechung:** OGH RS0043836, Entscheidungen von 1957 bis 2026: »Wenn das Erstgericht das Wiederaufnahmebegehren mit Sachurteil abgewiesen hat, weil der Kläger aus Verschulden die Anschrift eines Zeugen nicht rechtzeitig erhoben hatte, das Zweitgericht aber aus Anlass der Berufung das Ersturteil aufhebt, und die Wiederaufnahmsklage gemäß § 543 ZPO zurückweist, ist der Rekurs gegen diesen Beschluss analog § 519 Z 2 ZPO zulässig. Seiner Zulässigkeit steht auch nicht § 528 Abs 1 ZPO entgegen, weil es sich bei der erstgerichlichen Entscheidung nicht um eine bloß versehentlich in Urteilsform ergangene Zurückweisung der Wiederaufnahmsklage mangels eines gesetzlich zulässigen Anfechtungsgrundes handelt.«

**Modell:** Der Wortlaut nennt kein Rechtsmittel gegen den Beschluss; die Rechtsprechung lässt den Rekurs analog § 519 Z 2 zu, wenn das Zweitgericht aus Anlass der Berufung das Ersturteil aufhebt und die Klage zurückweist. `rekursGegenZurueckweisungDurchZweitgericht543` rechnet beide Lesarten (`Lesart543.wortlaut`, `Lesart543.analogParagraph519Z2`); der Satz `rekurs543_lesarten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Unschlüssigkeit‘ (§ 543):** Der Text nennt als Zurückweisungsgründe nur den gesetzlich unzulässigen Anfechtungsgrund und die Verspätung; nach OGH RS0044620 ist auch eine unschlüssige Klage in jeder Lage des Verfahrens zurückzuweisen. Das Modell führt die Unschlüssigkeit in der Eingabe für den unzulässigen Anfechtungsgrund von `zurueckweisungBeiVerhandlung543` mit.
* **‚Mit Rücksicht auf die besonderen Verhältnisse des Falles‘ (§ 545 Abs 1):** Der Text gibt keinen Maßstab für das Ermessen; das Modell lässt die Entscheidung in `unterbrechungImErmessen545` offen.


## Befunde

Das Modul `WiederaufnahmeRechtsmittel543` bildet §§ 543 bis 547 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Zurückweisung bei der Verhandlung (`zurueckweisung543_beispiele`, `rekurs543_lesarten`):** Ein unzulässiger Anfechtungsgrund oder die Verspätung führt zur Zurückweisung (`besteht`), fehlen beide, ist die Folge ‚nicht geregelt‘; die Lesarten zum Rekurs unterscheiden sich.
* **Unterbrechung (`unterbrechung544_beispiele`, `ermessen545_beispiele`):** Nur wenn alle drei Voraussetzungen des § 544 Abs 1 vorliegen, ist die Unterbrechung geboten; in den übrigen Fällen steht sie im Ermessen des Gerichts.
* **Rechtsmittel und Wiederaufnahme (`rechtsmittel546_beispiele`):** Gegen den Beschluss über einen Antrag nach §§ 544 und 545 ist ein Rechtsmittel `ausgeschlossen`; das unterbrochene Verfahren wird nach rechtskräftiger Abweisung der Klage wieder aufgenommen.
* **Hemmung (`hemmung547_beispiele`):** Ohne angeordnete Unterbrechung hemmt die Klage Rechtskraft und Vollstreckbarkeit nicht.


**Annahmen:**

* Kodierung: Pflicht erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). § 543 und § 544 Abs 1 sind hinreichend formuliert („so ist“, „wenn“).
* Die Voraussetzungen sind Wertungen ohne Voreinstellung; ‚verspätet überreicht‘ und ‚gesetzlich unzulässiger Anfechtungsgrund‘ sind Eingaben, die das Gericht feststellt.
* Das Gericht für den Fortsetzungsantrag (§ 546 Abs 2 Satz 2) ist das Gericht, vor dem das Rechtsmittelverfahren zur Zeit der Unterbrechung anhängig war; die Aussage von OGH RS0108006 (das Erstgericht, das das Revisionsverfahren unterbrochen hat, entscheidet auch über den Fortsetzungsantrag) wird nicht eigens modelliert.
* Die Rechtssätze RS0044654, RS0115510 und RS0108006 stützen sich je auf eine Entscheidung; sie sind im Modell als Eingaben geführt, ohne eigene Geltungsangabe.


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 37 Mutanten, 36 gültig, 34 getötet, 2 überlebt, 1 ungültig. Beide Überlebenden sind gleichwertig: Operandentausch in `Wertung.oder` (`zurueckweisungBeiVerhandlung543`) und Umgruppierung der kommutativen und assoziativen `Wertung.und` (`unterbrechungAnzuordnen544`).

Definitionen ohne gültigen Werkzeug-Mutanten (`vorpruefungBeiStrittigenTatsachen543`, `aufhebungUndZurueckweisungDurchBerufungsgericht543`, `nichtigkeitBeiFehlenderZulaessigkeit543`; reine Weiterleitungen an `folgeWenn` und `ausschlussWenn`): 6 Handmutanten (`folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` getauscht, `Wertung.nicht` entfernt), alle gültig und getötet. Alle 6 Sätze brechen mindestens einen Mutanten.

## Nicht modelliert

Nicht abgebildet sind das Verschulden nach § 530 Abs 2 (RS0044619, RS0044558), die Rechtsmittel gegen bestätigende Beschlüsse nach § 528 (RS0023346) und die innere Geschäftsbehandlung bei der Unterbrechung des Revisionsverfahrens (RS0044660).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 543 bis 547 ZPO, OGH RS0043836, RS0044527, RS0044620, RS0044681, RS0111400, RS0111401, RS0044667, RS0093834, RS0042930, RS0044654, RS0115510, RS0108006, RS0044656 | `zurueckweisung543_beispiele`, `rekurs543_lesarten`, `unterbrechung544_beispiele`, `ermessen545_beispiele`, `rechtsmittel546_beispiele`, `hemmung547_beispiele`

namespace AustrianLawLean.ZPO.WiederaufnahmeRechtsmittel543

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn)
open AustrianLawLean.ZPO.Wiederaufnahmsklage532 (folgeWenn)

/-! ## Zurückweisung bei der Verhandlung (§ 543) -/

/-- **§ 543 Satz 1:** Ergibt sich erst bei der mündlichen Verhandlung, dass die Wiederaufnahms- oder Nichtigkeitsklage auf einen gesetzlich unzulässigen Anfechtungsgrund gestützt wird oder verspätet überreicht ist, ist die Klage durch Beschluss zurückzuweisen: `besteht` (Zurückweisung geboten), wenn einer der beiden Mängel feststeht; ‚nicht geregelt‘, wenn keiner vorliegt; `offen`, wenn einer offen ist und keiner feststeht. Dass die Zurückweisung bei Unschlüssigkeit in jeder Lage des Verfahrens, auch von Amts wegen, geboten ist (OGH RS0044620, RS0044527), fügt keinen weiteren Grund hinzu, sondern wird als weiterer Mangel in `unzulaessigerGrund` eingeordnet.
    * @key p543/t1 -/
def zurueckweisungBeiVerhandlung543 (unzulaessigerAnfechtungsgrund verspaetet : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder unzulaessigerAnfechtungsgrund verspaetet)

/-- Hängt die Wahrnehmung eines fehlenden Verschuldens (§ 530 Abs 2) von strittigen Tatsachen ab, ist nicht schon im Vorprüfungsverfahren nach § 538, sondern erst in der mündlichen Verhandlung mit Urteil zu entscheiden (OGH RS0044527): `ausgeschlossen` ist die Zurückweisung im Vorprüfungsverfahren, wenn die Wahrnehmung von strittigen Tatsachen abhängt; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 543 und § 538. -/
def vorpruefungBeiStrittigenTatsachen543 (abhaengigVonStrittigenTatsachen : Wertung) : Ausgang :=
  ausschlussWenn abhaengigVonStrittigenTatsachen

/-- Kommt das Berufungsgericht zum Ergebnis, dass die Wiederaufnahmsklage, über die das Erstgericht mit Urteil entschieden hat, auf keinen gesetzlichen Anfechtungsgrund gestützt ist, hat es aus Anlass der Berufung das Urteil aufzuheben und die Klage mit Beschluss zurückzuweisen (OGH RS0044681): `besteht`, wenn der Anfechtungsgrund fehlt (`nein`); ‚nicht geregelt‘ bei `ja`; `offen` bei `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 543. -/
def aufhebungUndZurueckweisungDurchBerufungsgericht543 (gestuetztAufGesetzlichenAnfechtungsgrund : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht gestuetztAufGesetzlichenAnfechtungsgrund)

/-- Fehlt die Zulässigkeitsvoraussetzung für das Wiederaufnahmsverfahren, ist das Verfahren und die Entscheidung nichtig, und nicht nur die Urteile der Vorinstanzen, sondern auch das ihnen vorangegangene Verfahren sind als nichtig aufzuheben (OGH RS0111400, RS0111401, wegen der Einmaligkeitswirkung des Vorprozesses): `besteht` (Nichtigkeit), wenn die Voraussetzung fehlt (`nein`); ‚nicht geregelt‘ bei `ja`; `offen` bei `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 543. -/
def nichtigkeitBeiFehlenderZulaessigkeit543 (zulaessigkeitsvoraussetzungVorhanden : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht zulaessigkeitsvoraussetzungVorhanden)

/-- Die Lesart beim Rekurs gegen die Zurückweisung der Wiederaufnahmsklage durch das Zweitgericht aus Anlass der Berufung: Der Wortlaut des § 543 nennt kein Rechtsmittel; die Rechtsprechung (OGH RS0043836) lässt den Rekurs analog § 519 Z 2 zu. -/
inductive Lesart543 where
  | wortlaut
  | analogParagraph519Z2
  deriving DecidableEq, Repr

/-- Wenn das Erstgericht das Wiederaufnahmebegehren mit Sachurteil abgewiesen hat, das Zweitgericht aber aus Anlass der Berufung das Ersturteil aufhebt und die Klage nach § 543 zurückweist, ist nach der Rechtsprechung (RS0043836) der Rekurs gegen diesen Beschluss analog § 519 Z 2 zulässig: `besteht`, wenn dieser Fall vorliegt; sonst ‚nicht geregelt‘. Nach dem Wortlaut allein regelt § 543 nichts über ein Rechtsmittel.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 543 (Analogie zu § 519 Z 2). -/
def rekursGegenZurueckweisungDurchZweitgericht543 (l : Lesart543) (zweitgerichtHebtAufUndWeistZurueck : Bool) : Ausgang :=
  match l with
  | .wortlaut => .nichtGeregelt
  | .analogParagraph519Z2 => if zweitgerichtHebtAufUndWeistZurueck then .besteht else .nichtGeregelt

/-! ## Unterbrechung des Rechtsmittelverfahrens (§§ 544 und 545) -/

/-- **§ 544 Abs 1 Satz 1 und 2:** Über eine Wiederaufnahmsklage, die gleichzeitig mit der Erhebung eines Rechtsmittels gegen dieselbe Entscheidung oder während des anhängigen Rechtsmittelverfahrens eingebracht wird, ist von Amts wegen oder auf Antrag unverzüglich die Unterbrechung des Rechtsmittelverfahrens anzuordnen, wenn einer der in § 530 Z 1 bis 5 angeführten Wiederaufnahmsgründe geltend gemacht und das ergangene rechtskräftige strafgerichtliche Urteil der Klage beigelegt wird: `besteht` (Unterbrechung geboten), wenn alle drei Voraussetzungen vorliegen; ‚nicht geregelt‘, wenn eine fehlt (in den übrigen Fällen gilt § 545 Abs 1); `offen`, wenn eine offen ist und keine fehlt.
    * @key p544/abs1/satz1
    * @key p544/abs1/satz2 -/
def unterbrechungAnzuordnen544 (klageGleichzeitigOderWaehrendRechtsmittel grundZ1bis5Geltendgemacht strafurteilBeigelegt : Wertung) : Ausgang :=
  folgeWenn (Wertung.und klageGleichzeitigOderWaehrendRechtsmittel (Wertung.und grundZ1bis5Geltendgemacht strafurteilBeigelegt))

/-- Zur Unterbrechung des Berufungsverfahrens auf Grund einer Wiederaufnahmsklage ist ausschließlich das Gericht zuständig, bei dem die Wiederaufnahmsklage eingebracht wurde (OGH RS0044667): `besteht` für dieses Gericht, `ausgeschlossen` für jedes andere.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 544. -/
def zustaendigFuerUnterbrechung544 (gerichtIstDasDerKlageeinbringung : Bool) : Ausgang :=
  if gerichtIstDasDerKlageeinbringung then .besteht else .ausgeschlossen

/-- **§ 544 Abs 2 und § 545 Abs 2 Satz 2 und 3:** Das Gericht, bei dem die Wiederaufnahmsklage angebracht wurde, hat im Falle einer solchen Beschlussfassung das Gericht, bei dem über das eingelegte Rechtsmittel zur Zeit verhandelt wird, von der angeordneten Unterbrechung sofort zu verständigen (bei § 545 gilt dies bei Anordnung der Unterbrechung entsprechend): `besteht`, wenn die Unterbrechung angeordnet ist; sonst ‚nicht geregelt‘.
    * @key p544/abs2
    * @key p545/abs2/satz2
    * @key p545/abs2/satz3 -/
def verstaendigungDesRechtsmittelgerichts544 (unterbrechungAngeordnet : Bool) : Ausgang :=
  if unterbrechungAngeordnet then .besteht else .nichtGeregelt

/-- Während der Dauer einer Unterbrechung nach § 545 Abs 1 ist über das vorgelegte Rechtsmittel nicht zu entscheiden, und die Akten sind dem Erstgericht zurückzustellen (OGH RS0093834, zum Revisionsverfahren): `ausgeschlossen` ist die Entscheidung über das Rechtsmittel während der Unterbrechung; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 544 und § 545. -/
def entscheidungWaehrendUnterbrechung544 (rechtsmittelverfahrenUnterbrochen : Bool) : Ausgang :=
  if rechtsmittelverfahrenUnterbrochen then .ausgeschlossen else .nichtGeregelt

/-- Die Entscheidung über die Berufung gegen ein Urteil, das auf Grund einer Wiederaufnahmsklage aufgehoben wurde, ist nichtig (OGH RS0042930): `besteht` (Nichtigkeit), wenn das Urteil so aufgehoben wurde; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 544. -/
def nichtigkeitDerBerufungsentscheidung544 (urteilAufGrundWiederaufnahmeAufgehoben : Bool) : Ausgang :=
  if urteilAufGrundWiederaufnahmeAufgehoben then .besteht else .nichtGeregelt

/-- **§ 545 Abs 1:** Ob in den übrigen Fällen (also außerhalb des § 544 Abs 1) wegen Einbringung einer Wiederaufnahmsklage das in Bezug auf dieselbe Entscheidung eingeleitete oder anhängige Rechtsmittelverfahren unterbrochen werden soll, hat das zur Verhandlung über die Klage berufene Gericht von Amts wegen oder auf Antrag mit Rücksicht auf die besonderen Verhältnisse des Falles und die für das Vorhandensein des Wiederaufnahmsgrundes vorgebrachten Beweise zu entscheiden: Der Text gibt keinen Maßstab vor; die Unterbrechung ist daher in diesen Fällen `offen` (Würdigung des Gerichts, weder geboten noch ausgeschlossen); im Fall des § 544 Abs 1 ist die Frage dort geregelt (‚nicht geregelt‘ hier).
    * @key p545/abs1 -/
def unterbrechungImErmessen545 (fallDesParagraph544Abs1 : Bool) : Ausgang :=
  if fallDesParagraph544Abs1 then .nichtGeregelt else .offen

/-- **§ 545 Abs 2 Satz 1:** Eine solche Unterbrechung kann auch noch während der mündlichen Verhandlung über die Wiederaufnahmsklage beschlossen werden: `besteht` (die Befugnis), wenn die Verhandlung über die Klage noch nicht geschlossen ist; sonst ‚nicht geregelt‘.
    * @key p545/abs2/satz1 -/
def unterbrechungWaehrendVerhandlung545 (verhandlungNochNichtGeschlossen : Bool) : Ausgang :=
  if verhandlungNochNichtGeschlossen then .besteht else .nichtGeregelt

/-- Ein im Rechtsmittel gestellter ‚Unterbrechungsantrag‘ ist, wenn er nur als Hinweis auf den in der Wiederaufnahmsklage gestellten Antrag aufzufassen ist, kein Hindernis für die Sachentscheidung über die Berufung (OGH RS0044654): `ausgeschlossen` ist das Hindernis; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 545. -/
def hinderungDerSachentscheidung545 (unterbrechungsantragNurHinweisAufKlageantrag : Bool) : Ausgang :=
  if unterbrechungsantragNurHinweisAufKlageantrag then .ausgeschlossen else .nichtGeregelt

/-! ## Rechtsmittel, Wiederaufnahme des Rechtsmittelverfahrens und Hemmung (§§ 546 und 547) -/

/-- **§ 546 Abs 1:** Gegen den Beschluss, durch den über einen nach §§ 544 und 545 gestellten Antrag entschieden wird, ist ein Rechtsmittel nicht statthaft: `ausgeschlossen` für diesen Beschluss, auch wenn die Unterbrechung abgelehnt wurde (OGH RS0044656); ‚nicht geregelt‘ für andere Beschlüsse. Im Verfahren nach § 7 Abs 3 EO richtet sich die Zulässigkeit nicht nach § 546 Abs 1, sondern nach § 192 Abs 2 (RS0115510): auch dort ‚nicht geregelt‘.
    * @key p546/abs1/satz1
    * @key p546/abs1/satz2 -/
def rechtsmittelGegenBeschlussUeberUnterbrechung546 (beschlussUeberAntragNach544Oder545 : Bool) (imVerfahrenNachParagraph7Abs3EO : Bool) : Ausgang :=
  if beschlussUeberAntragNach544Oder545 && !imVerfahrenNachParagraph7Abs3EO then .ausgeschlossen else .nichtGeregelt

/-- **§ 546 Abs 2 Satz 1:** Ist die Wiederaufnahmsklage rechtskräftig abgewiesen, ist das unterbrochene Rechtsmittelverfahren von Amts wegen oder auf Antrag wieder aufzunehmen: `besteht` (die Wiederaufnahme ist geboten), wenn die Abweisung rechtskräftig ist und das Rechtsmittelverfahren unterbrochen war; sonst ‚nicht geregelt‘.
    * @key p546/abs2/satz1 -/
def wiederaufnahmeDesRechtsmittelverfahrens546 (klageRechtskraeftigAbgewiesen rechtsmittelverfahrenUnterbrochen : Bool) : Ausgang :=
  if klageRechtskraeftigAbgewiesen && rechtsmittelverfahrenUnterbrochen then .besteht else .nichtGeregelt

/-- **§ 546 Abs 2 Satz 2:** Der Antrag ist bei dem Gericht zu stellen, vor dem das Rechtsmittelverfahren zur Zeit der angeordneten Unterbrechung anhängig war: `besteht` für dieses Gericht, `ausgeschlossen` für jedes andere (bei einer Unterbrechung des Revisionsverfahrens durch das Erstgericht entscheidet dieses auch über den Fortsetzungsantrag, OGH RS0108006).
    * @key p546/abs2/satz2 -/
def antragsgericht546 (gerichtIstDasZurZeitDerUnterbrechung : Bool) : Ausgang :=
  if gerichtIstDasZurZeitDerUnterbrechung then .besteht else .ausgeschlossen

/-- **§ 546 Abs 2 Satz 3:** Dieses Gericht hat die rechtzeitige Wiedervorlage der zur Fortsetzung der Verhandlung erforderlichen Akten von Amts wegen zu veranlassen: `besteht`, wenn das Rechtsmittelverfahren wieder aufzunehmen ist; sonst ‚nicht geregelt‘.
    * @key p546/abs2/satz3 -/
def wiedervorlageDerAkten546 (wiederaufnahmeGeboten : Ausgang) : Ausgang :=
  if wiederaufnahmeGeboten = .besteht then .besteht else .nichtGeregelt

/-- **§ 547 Abs 1:** Sofern nicht nach den vorstehenden Bestimmungen infolge Einbringung der Wiederaufnahmsklage eine Unterbrechung eines anhängigen Rechtsmittelverfahrens angeordnet wird, hat die Erhebung einer Wiederaufnahmsklage in Bezug auf den Eintritt der Rechtskraft und Vollstreckbarkeit der angefochtenen Entscheidung keine hemmende Wirkung: `ausgeschlossen` ist die Hemmung, wenn keine Unterbrechung angeordnet wird; bei angeordneter Unterbrechung ‚nicht geregelt‘ (der Satz sagt dazu nichts).
    * @key p547/abs1 -/
def hemmungDurchWiederaufnahmsklage547 (unterbrechungAngeordnet : Bool) : Ausgang :=
  if unterbrechungAngeordnet then .nichtGeregelt else .ausgeschlossen

/-- **§ 547 Abs 2:** Auf die Vollstreckbarkeit einer angefochtenen rechtskräftigen Entscheidung ist die Einbringung einer Nichtigkeitsklage oder einer Wiederaufnahmsklage ohne Einfluss: `ausgeschlossen` ist ein Einfluss, wenn die Entscheidung rechtskräftig ist; sonst ‚nicht geregelt‘.
    * @key p547/abs2 -/
def einflussAufVollstreckbarkeit547 (entscheidungRechtskraeftig : Bool) : Ausgang :=
  if entscheidungRechtskraeftig then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

theorem zurueckweisung543_beispiele :
    zurueckweisungBeiVerhandlung543 .ja .nein = .besteht ∧ zurueckweisungBeiVerhandlung543 .nein .ja = .besteht ∧
    zurueckweisungBeiVerhandlung543 .nein .nein = .nichtGeregelt ∧
    zurueckweisungBeiVerhandlung543 .offen .ja = .besteht ∧ zurueckweisungBeiVerhandlung543 .offen .nein = .offen ∧
    vorpruefungBeiStrittigenTatsachen543 .ja = .ausgeschlossen ∧ vorpruefungBeiStrittigenTatsachen543 .nein = .nichtGeregelt ∧
    vorpruefungBeiStrittigenTatsachen543 .offen = .offen ∧
    aufhebungUndZurueckweisungDurchBerufungsgericht543 .nein = .besteht ∧
    aufhebungUndZurueckweisungDurchBerufungsgericht543 .ja = .nichtGeregelt ∧
    aufhebungUndZurueckweisungDurchBerufungsgericht543 .offen = .offen ∧
    nichtigkeitBeiFehlenderZulaessigkeit543 .nein = .besteht ∧ nichtigkeitBeiFehlenderZulaessigkeit543 .ja = .nichtGeregelt ∧
    nichtigkeitBeiFehlenderZulaessigkeit543 .offen = .offen := by decide

/-- § 543: Wortlaut und Rechtsprechung (Analogie zu § 519 Z 2) unterscheiden sich im Ergebnis. -/
theorem rekurs543_lesarten :
    rekursGegenZurueckweisungDurchZweitgericht543 .wortlaut true = .nichtGeregelt ∧
    rekursGegenZurueckweisungDurchZweitgericht543 .analogParagraph519Z2 true = .besteht ∧
    rekursGegenZurueckweisungDurchZweitgericht543 .analogParagraph519Z2 false = .nichtGeregelt := by decide

theorem unterbrechung544_beispiele :
    unterbrechungAnzuordnen544 .ja .ja .ja = .besteht ∧
    unterbrechungAnzuordnen544 .nein .ja .ja = .nichtGeregelt ∧
    unterbrechungAnzuordnen544 .ja .nein .ja = .nichtGeregelt ∧
    unterbrechungAnzuordnen544 .ja .ja .nein = .nichtGeregelt ∧
    unterbrechungAnzuordnen544 .ja .ja .offen = .offen ∧
    unterbrechungAnzuordnen544 .ja .nein .offen = .nichtGeregelt ∧
    zustaendigFuerUnterbrechung544 true = .besteht ∧ zustaendigFuerUnterbrechung544 false = .ausgeschlossen ∧
    verstaendigungDesRechtsmittelgerichts544 true = .besteht ∧ verstaendigungDesRechtsmittelgerichts544 false = .nichtGeregelt ∧
    entscheidungWaehrendUnterbrechung544 true = .ausgeschlossen ∧ entscheidungWaehrendUnterbrechung544 false = .nichtGeregelt ∧
    nichtigkeitDerBerufungsentscheidung544 true = .besteht ∧ nichtigkeitDerBerufungsentscheidung544 false = .nichtGeregelt := by decide

theorem ermessen545_beispiele :
    unterbrechungImErmessen545 false = .offen ∧ unterbrechungImErmessen545 true = .nichtGeregelt ∧
    unterbrechungWaehrendVerhandlung545 true = .besteht ∧ unterbrechungWaehrendVerhandlung545 false = .nichtGeregelt ∧
    hinderungDerSachentscheidung545 true = .ausgeschlossen ∧ hinderungDerSachentscheidung545 false = .nichtGeregelt := by decide

theorem rechtsmittel546_beispiele :
    rechtsmittelGegenBeschlussUeberUnterbrechung546 true false = .ausgeschlossen ∧
    rechtsmittelGegenBeschlussUeberUnterbrechung546 true true = .nichtGeregelt ∧
    rechtsmittelGegenBeschlussUeberUnterbrechung546 false false = .nichtGeregelt ∧
    wiederaufnahmeDesRechtsmittelverfahrens546 true true = .besteht ∧
    wiederaufnahmeDesRechtsmittelverfahrens546 false true = .nichtGeregelt ∧
    wiederaufnahmeDesRechtsmittelverfahrens546 true false = .nichtGeregelt ∧
    antragsgericht546 true = .besteht ∧ antragsgericht546 false = .ausgeschlossen ∧
    wiedervorlageDerAkten546 .besteht = .besteht ∧ wiedervorlageDerAkten546 .nichtGeregelt = .nichtGeregelt ∧
    wiedervorlageDerAkten546 .offen = .nichtGeregelt := by decide

theorem hemmung547_beispiele :
    hemmungDurchWiederaufnahmsklage547 false = .ausgeschlossen ∧ hemmungDurchWiederaufnahmsklage547 true = .nichtGeregelt ∧
    einflussAufVollstreckbarkeit547 true = .ausgeschlossen ∧ einflussAufVollstreckbarkeit547 false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.WiederaufnahmeRechtsmittel543