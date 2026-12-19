import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Zuständigkeit des Schiedsgerichts und vorläufige oder sichernde Maßnahmen (§§ 592, 593 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 592 (`NOR40072273`), § 593 (`NOR40072274`).

Zitate:
* **§ 592 ZPO:**
  * § 592 Abs 1 Satz 1: „Das Schiedsgericht entscheidet selbst über seine Zuständigkeit.“
  * § 592 Abs 1 Satz 2: „Die Entscheidung kann mit der Entscheidung in der Sache getroffen werden, aber auch gesondert in einem eigenen Schiedsspruch.“
  * § 592 Abs 2 Satz 1: „Die Einrede der Unzuständigkeit des Schiedsgerichts ist spätestens mit dem ersten Vorbringen zur Sache zu erheben.“
  * § 592 Abs 2 Satz 2: „Von der Erhebung dieser Einrede ist eine Partei nicht dadurch ausgeschlossen, dass sie einen Schiedsrichter bestellt oder an der Bestellung eines Schiedsrichters mitgewirkt hat.“
  * § 592 Abs 2 Satz 3: „Die Einrede, eine Angelegenheit überschreite die Befugnisse des Schiedsgerichts, ist zu erheben, sobald diese zum Gegenstand eines Sachantrags erhoben wird.“
  * § 592 Abs 2 Satz 4: „In beiden Fällen ist eine spätere Erhebung der Einrede ausgeschlossen; wird die Versäumung jedoch nach Überzeugung des Schiedsgerichts genügend entschuldigt, so kann die Einrede nachgeholt werden.“
  * § 592 Abs 3: „Auch wenn eine Klage auf Aufhebung eines Schiedsspruches, mit welchem das Schiedsgericht seine Zuständigkeit bejaht hat, noch bei Gericht anhängig ist, kann das Schiedsgericht vorerst das Schiedsverfahren fortsetzen und auch einen Schiedsspruch fällen.“
* **§ 593 ZPO:**
  * § 593 Abs 1 Satz 1: „Haben die Parteien nichts anderes vereinbart, so kann das Schiedsgericht auf Antrag einer Partei vorläufige oder sichernde Maßnahmen gegen eine andere Partei nach deren Anhörung anordnen, die es in Bezug auf den Streitgegenstand für erforderlich hält, weil sonst die Durchsetzung des Anspruchs vereitelt oder erheblich erschwert werden würde oder ein unwiederbringlicher Schaden droht.“
  * § 593 Abs 1 Satz 2: „Das Schiedsgericht kann von jeder Partei im Zusammenhang mit einer solchen Maßnahme angemessene Sicherheit fordern.“
  * § 593 Abs 2 Satz 1: „Maßnahmen nach Abs. 1 sind schriftlich anzuordnen; jeder Partei ist ein unterfertigtes Exemplar der Anordnung zuzustellen.“
  * § 593 Abs 2 Satz 2: „In Schiedsverfahren mit mehr als einem Schiedsrichter genügt die Unterschrift des Vorsitzenden oder im Falle seiner Verhinderung eines anderen Schiedsrichters, sofern der Vorsitzende oder der andere Schiedsrichter auf der Anordnung vermerkt, welches Hindernis der Unterfertigung entgegensteht.“
  * § 593 Abs 2 Satz 3: „§ 606 Abs. 2, 3, 5 und 6 gelten entsprechend.“
  * § 593 Abs 3 Satz 1: „Auf Antrag einer Partei hat das Bezirksgericht, bei dem der Gegner der gefährdeten Partei zur Zeit der ersten Antragstellung seinen Sitz, Wohnsitz oder gewöhnlichen Aufenthalt im Inland hat, sonst das Bezirksgericht, in dessen Sprengel die dem Vollzug der einstweiligen Verfügung dienende Handlung vorzunehmen ist, eine solche Maßnahme zu vollziehen.“
  * § 593 Abs 3 Satz 2: „Sieht die Maßnahme ein dem inländischen Recht unbekanntes Sicherungsmittel vor, so kann das Gericht auf Antrag nach Anhörung des Antragsgegners jenes Sicherungsmittel des inländischen Rechts vollziehen, welches der Maßnahme des Schiedsgerichts am nächsten kommt.“
  * § 593 Abs 3 Satz 3: „Dabei kann es die Maßnahme des Schiedsgerichts auf Antrag auch abweichend fassen, um die Verwirklichung ihres Zwecks zu gewährleisten.“
  * § 593 Abs 4 Satz 1: „Das Gericht hat die Vollziehung einer Maßnahme nach Abs. 1 abzulehnen, wenn“
  * § 593 Abs 4 Z 1: „der Sitz des Schiedsgerichts im Inland liegt und die Maßnahme an einem Mangel leidet, der bei einem inländischen Schiedsspruch einen Aufhebungsgrund nach § 611 Abs. 2, § 617 Abs. 6 und 7 oder § 618 darstellen würde;“
  * § 593 Abs 4 Z 2: „der Sitz des Schiedsgerichts nicht im Inland liegt und die Maßnahme an einem Mangel leidet, der bei einem ausländischen Schiedsspruch einen Grund für die Versagung der Anerkennung oder Vollstreckbarerklärung darstellen würde;“
  * § 593 Abs 4 Z 3: „die Vollziehung der Maßnahme mit einer früher beantragten oder erlassenen inländischen oder früher erlassenen und anzuerkennenden ausländischen gerichtlichen Maßnahme unvereinbar ist;“
  * § 593 Abs 4 Z 4: „die Maßnahme ein dem inländischen Recht unbekanntes Sicherungsmittel vorsieht und kein geeignetes Sicherungsmittel des inländischen Rechts beantragt wurde.“
  * § 593 Abs 5 Satz 1: „Das Gericht kann den Antragsgegner vor Entscheidung über die Vollziehung der Maßnahme nach Abs. 1 hören.“
  * § 593 Abs 5 Satz 2: „Wenn der Antragsgegner vor der Beschlussfassung nicht gehört wurde, kann er gegen die Bewilligung der Vollziehung Widerspruch im Sinne von § 397 EO einlegen.“
  * § 593 Abs 5 Satz 3: „In beiden Fällen kann der Antragsgegner nur geltend machen, dass ein Grund zur Versagung der Vollziehung nach Abs. 4 vorliegt.“
  * § 593 Abs 5 Satz 4: „In diesem Verfahren ist das Gericht nicht befugt, gemäß § 394 EO über Schadenersatzansprüche zu entscheiden.“
  * § 593 Abs 6 Satz 1: „Das Gericht hat die Vollziehung auf Antrag aufzuheben, wenn“
  * § 593 Abs 6 Z 1: „die vom Schiedsgericht bestimmte Geltungsdauer der Maßnahme abgelaufen ist;“
  * § 593 Abs 6 Z 2: „das Schiedsgericht die Maßnahme eingeschränkt oder aufgehoben hat;“
  * § 593 Abs 6 Z 3: „ein Fall von § 399 Abs. 1 Z 1 bis 4 EO vorliegt, sofern ein solcher Umstand nicht bereits vor dem Schiedsgericht erfolglos geltend gemacht wurde und der diesbezüglichen Entscheidung des Schiedsgerichts keine Anerkennungshindernisse (Abs. 4) entgegenstehen;“
  * § 593 Abs 6 Z 4: „eine Sicherheit nach Abs. 1 geleistet wurde, welche die Vollziehung der Maßnahme entbehrlich macht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 592 (9 Treffer), § 593 (1 Treffer). Zu § 592 gibt es nur 9 und zu § 593 nur 1 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 592, OGH **RS0143692** (`ECLI:AT:OGH0002:2026:RS0143692`, 18OCg1/26k; 2026-04-07): »Wird die Unzuständigkeitseinrede im Schiedsverfahren nicht oder nicht rechtzeitig erhoben, ist diese nicht nur im (weiteren) Schiedsverfahren präkludiert, sondern kann auch nicht mehr zum Gegenstand eines Aufhebungsverfahrens gemacht werden.« Einordnung: Wer die Unzuständigkeitseinrede nicht oder nicht rechtzeitig erhebt, kann sie auch im Aufhebungsverfahren nicht mehr geltend machen (eine Entscheidung von 2026); modelliert in `einredeImAufhebungsverfahrenBeachtlich592`, siehe Spannungen.
* § 592, OGH **RS0135431** (`ECLI:AT:OGH0002:2025:RS0135431`, 18OCg4/24y; 2025-05-26): »Ein Schiedsgericht ist bei der Zuständigkeitsprüfung auch dann nicht an die Klagebehauptungen gebunden, wenn diese sowohl zuständigkeitsbegründend als auch Anspruchsvoraussetzung sind. Vielmehr kann es bei Gegenbehauptungen des Beklagten seine Zuständigkeit beweisfest prüfen.« Einordnung: Das Schiedsgericht ist bei der Zuständigkeitsprüfung nicht an Klagebehauptungen gebunden, die zugleich zuständigkeitsbegründend und Anspruchsvoraussetzung sind, und kann bei Gegenbehauptungen beweisfest prüfen (eine Entscheidung von 2025); Beweisaufnahme und Würdigung, nicht modelliert (`entscheidetUeberEigeneZustaendigkeit592` regelt nur, dass das Schiedsgericht entscheidet).
* § 592, OGH **RS0118799** (`ECLI:AT:OGH0002:2004:RS0118799`, 5Ob123/03d; 3Ob24/15y; 2015-11-18): »Weil ein Schiedsspruch die in Schriftform durch Schiedsrichter gefällte Sachentscheidung über einen objektiv schiedsfähigen Gegenstand aufgrund eines Parteienantrags ist, hat das Fehlen einer dieser Grundvoraussetzungen zur Folge, dass kein Schiedsspruch, also ein Nicht-Schiedsspruch vorliegt, der ipso facto wirkungslos ist, ohne dass es der Aufhebung nach § 595 ZPO bedürfte. Weil es sich in allen Fällen um zwingendes Recht im öffentlichen Interesse geordneter Rechtsprechung handelt, muss es den Parteien verwehrt sein, solche Nicht-Schiedssprüche durch Unterlassung der Anfechtung zu wirksamen Schiedssprüchen werden zu lassen. Die Anfechtbarkeit setzt grundsätzlich die Wirksamkeit voraus, die in solchen Fällen fehlt.« Einordnung: Rechtssatz zu früherer Gliederung (geltender Text anders): Er nennt die Aufhebung „nach § 595 ZPO“; im geltenden Text regelt § 595 den Sitz des Schiedsverfahrens (Modul `DurchfuehrungSchiedsverfahren594`). Aussage: Fehlt eine Grundvoraussetzung eines Schiedsspruchs (Schriftform, Schiedsrichter, objektive Schiedsfähigkeit, Parteienantrag), liegt ein wirkungsloser Nicht-Schiedsspruch vor, der keiner Aufhebung bedarf (Entscheidungen von 2004 bis 2015); Aufhebungsverfahren, nicht modelliert.
* § 592, OGH **RS0123531** (`ECLI:AT:OGH0002:2008:RS0123531`, 5Ob272/07x; 4Ob185/12b; 2012-11-28): »Auch im schiedsgerichtlichen Verfahren kann ein Aufhebungsgrund, soweit er Besetzungsmängel betrifft und damit dem Nichtigkeitsgrund des § 477 Abs 1 Z 2 ZPO entspricht, nach § 260 Abs 4 ZPO durch Einlassung der Parteien geheilt werden.« Einordnung: Im schiedsgerichtlichen Verfahren kann ein auf Besetzungsmängel gestützter Aufhebungsgrund nach § 260 Abs 4 ZPO durch Einlassung der Parteien geheilt werden (Entscheidungen von 2008 bis 2012); Aufhebungsverfahren, nicht modelliert.
* § 592, OGH **RS0035739** (`ECLI:AT:OGH0002:1992:RS0035739`, 7Ob545/92; 1992-06-25): »Die Inländische Gerichtsbarkeit ist gegeben, wenn Österreich aufgrund eines völkerrechtlichen Vertrages zur Ausübung der Gerichtsbarkeit verpflichtet ist (Übereinkommen über die Anerkennung und Vollstreckung ausländischer Schiedssprüche vom 10.6.1958, BGBl 1961/200).« Einordnung: Die inländische Gerichtsbarkeit ist gegeben, wenn Österreich nach einem völkerrechtlichen Vertrag (New Yorker Übereinkommen von 1958) zur Ausübung verpflichtet ist (eine Entscheidung von 1992); Entscheidung zur Vollstreckung ausländischer Schiedssprüche, nicht modelliert (die inländische Gerichtsbarkeit für Schiedsverfahren regelt § 577 Abs 3, Modul `Schiedsverfahren577`, `inlaendischeGerichtsbarkeit577`).
* § 592, OGH **RS0045064** (`ECLI:AT:OGH0002:1991:RS0045064`, 1Ob582/91; 1991-09-18): »Das Fehlen des Datums der Abfassung des Schiedsspruchs ist nicht unter die Sanktion der Aufhebungsklage gestellt.« Einordnung: Das Fehlen des Datums der Abfassung des Schiedsspruchs ist nicht mit der Aufhebungsklage sanktioniert (eine Entscheidung von 1991); der Rechtssatz nennt keine Bestimmung und betrifft den Inhalt des Schiedsspruchs (siehe § 606, Modul `Schiedsspruch603`), nicht die Zuständigkeit; Aufhebungsverfahren, nicht modelliert.
* § 592, OGH **RS0004485** (`ECLI:AT:OGH0002:1971:RS0004485`, 5Ob208/71; 1971-12-15): »Mit der Rechtskraft des Urteils, mit dem ein Schiedsrichter zur Unterfertigung des unter seiner Mitwirkung zustande gekommenen Schiedsspruches verurteilt wird, gilt die Unterfertigung als abgegeben. Dies gilt umsomehr wenn diese Wirkung im Spruch des Urteils zum Ausdruck gebracht wird. Eine Exekutionsführung nach § 354 EO ist daher entbehrlich. Das Urteil wirkt für und gegen alle Parteien des Schiedsgerichtsverfahrens, also auch für jene, die den säumigen Schiedsrichter nicht auf Unterfertigung des Spruches geklagt haben.« Einordnung: Mit der Rechtskraft des Urteils, das einen Schiedsrichter zur Unterfertigung verurteilt, gilt die Unterfertigung als abgegeben; es wirkt für und gegen alle Parteien des Schiedsverfahrens (eine Entscheidung von 1971); der Rechtssatz nennt keine Bestimmung und betrifft die Unterfertigung des Schiedsspruchs (siehe § 606 Abs 1, Modul `Schiedsspruch603`, `unterfertigungGenuegt606`), nicht die Zuständigkeit; nicht modelliert.
* § 592, OGH **RS0045022** (`ECLI:AT:OGH0002:1970:RS0045022`, 1Ob252/69; 1970-01-29): »Die Klage auf Unterfertigung der Urschrift und der Ausfertigungen des gefällten Schiedsspruches ist zulässig (mit umfangreichen Judikaturangaben und Literaturangaben).« Einordnung: Die Klage auf Unterfertigung der Urschrift und der Ausfertigungen des gefällten Schiedsspruchs ist zulässig (eine Entscheidung von 1970); der Rechtssatz nennt keine Bestimmung, die Unterfertigung betrifft § 606 (Modul `Schiedsspruch603`); Klage vor Gericht, nicht modelliert.
* § 592, OGH **RS0045020** (`ECLI:AT:OGH0002:1964:RS0045020`, 3Ob138/64; 1964-12-16): »Fehlt es an einer vom Schiedsrichter gefertigten Urschrift des Schiedsspruches und ebensolcher Ausfertigungen, so kann dieser Mangel nicht durch ein auf Vollstreckbarkeit lautendes Urteil ersetzt werden, vielmehr ist eine darauf gerichtete Klage abzuweisen.« Einordnung: Fehlt es an einer vom Schiedsrichter gefertigten Urschrift des Schiedsspruchs und der Ausfertigungen, kann der Mangel nicht durch ein auf Vollstreckbarkeit lautendes Urteil ersetzt werden; die darauf gerichtete Klage ist abzuweisen (eine Entscheidung von 1964); der Rechtssatz nennt keine Bestimmung, die Unterfertigung betrifft § 606 (Modul `Schiedsspruch603`); nicht modelliert.
* § 593, OGH **RS0045070** (`ECLI:AT:OGH0002:1970:RS0045070`, 1Ob282/70; 6Ob603/92; 1993-01-21): »Die Hinterlegung des Schiedsspruches bei einem Notar begründet keinen privatrechtlichen Verwahrungsvertrag, sondern ist öffentlich - rechtlicher Natur. Für das Begehren des Notars auf Bezahlung der mit dieser Verwahrung verbundenen Gebühren ist der Rechtsweg unzulässig; er hat vielmehr nach § 179 NO vorzugehen.« Einordnung: Die Hinterlegung des Schiedsspruchs bei einem Notar begründet keinen privatrechtlichen Verwahrungsvertrag, sondern ist öffentlich-rechtlicher Natur, der Rechtsweg für die Gebühren ist unzulässig, der Notar hat nach § 179 NO vorzugehen (Entscheidungen von 1970 bis 1993); der Rechtssatz nennt keine Bestimmung der ZPO, der geltende § 593 regelt vorläufige oder sichernde Maßnahmen und keine Hinterlegung; nicht modelliert.

## Spannungen

### Nicht oder nicht rechtzeitig erhobene Unzuständigkeitseinrede ist auch im Aufhebungsverfahren ausgeschlossen
**Art:** Ergänzung

**Wortlaut:** § 592 Abs 2 Satz 4 ZPO: „In beiden Fällen ist eine spätere Erhebung der Einrede ausgeschlossen; wird die Versäumung jedoch nach Überzeugung des Schiedsgerichts genügend entschuldigt, so kann die Einrede nachgeholt werden.“ (`NOR40072273`).

**Rechtsprechung:** OGH RS0143692, eine Entscheidung von 2026: »Wird die Unzuständigkeitseinrede im Schiedsverfahren nicht oder nicht rechtzeitig erhoben, ist diese nicht nur im (weiteren) Schiedsverfahren präkludiert, sondern kann auch nicht mehr zum Gegenstand eines Aufhebungsverfahrens gemacht werden.«

**Modell:** Der Wortlaut sagt „spätere Erhebung“ und nennt das Aufhebungsverfahren nicht; der Rechtssatz erstreckt den Ausschluss darauf. `einredeErhebbar592` folgt dem Wortlaut (Erhebung im Schiedsverfahren), `einredeImAufhebungsverfahrenBeachtlich592` bildet den Rechtssatz ab (Rechtzeitigkeit der Einrede im Schiedsverfahren als notwendige Bedingung, verfehlt: `ausgeschlossen`, erfüllt: ‚nicht geregelt‘); die Entschuldigung der Versäumung (Satz 4 zweiter Halbsatz) wird dabei als Eingabe der Rechtzeitigkeit behandelt, der Rechtssatz sagt dazu nichts.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sobald‘ in § 592 Abs 2 Satz 3:** Der Text nennt keinen Zeitpunkt für die Einrede, eine Angelegenheit überschreite die Befugnisse des Schiedsgerichts, außer ‚sobald diese zum Gegenstand eines Sachantrags erhoben wird‘; das Modell nimmt als spätesten Schritt den Schritt der Sachantragstellung an (Annahme in `spaetesterSchritt592`).
* **‚Sofern‘ in § 593 Abs 6 Z 3:** Ob die Einschränkung (kein Umstand, der bereits vor dem Schiedsgericht erfolglos geltend gemacht wurde, und keine Anerkennungshindernisse) den Fall nach § 399 Abs 1 Z 1 bis 4 EO ganz ausschließt, sagt der Text nicht; das Modell rechnet beide Lesarten (Ausnahme oder beide Voraussetzungen, `Lesart593Z3` als Eingabe in `aufhebungDerVollziehung593`); der Satz `lesarten593z3_gehen_auseinander` zeigt, wo sie sich unterscheiden (Anerkennungshindernisse liegen vor).
* **‚Kann auf Antrag‘ in § 593 Abs 3 Satz 2 und 3:** Der Text sagt nicht ‚nur‘, die Befugnis des Gerichts ist keine notwendige Bedingung; das Modell rechnet sie als hinreichende Folge.

## Befunde

Das Modul `ZustaendigkeitSchiedsgericht592` bildet §§ 592 und 593 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Eigene Zuständigkeit (`entscheidung592_beispiele`):** Das Schiedsgericht entscheidet selbst über seine Zuständigkeit, mit der Sachentscheidung oder gesondert in einem eigenen Schiedsspruch (`entscheidetUeberEigeneZustaendigkeit592`).
* **Einrede (`einrede592_beispiele`):** Zeitpunkt der Erhebung, Verlust der Einrede, Nachholung bei entschuldigter Versäumung, kein Ausschluss durch Bestellung eines Schiedsrichters, Fortsetzung des Verfahrens trotz Aufhebungsklage, Präklusion im Aufhebungsverfahren (OGH RS0143692).
* **Maßnahmen des Schiedsgerichts (`massnahme593_abs1_beispiele`, `form593_beispiele`):** Voraussetzungen der Anordnung und Sicherheitsleistung, Form der Anordnung (schriftlich, unterfertigtes Exemplar je Partei, Unterschrift des Vorsitzenden bei mehreren Schiedsrichtern).
* **Vollziehung durch das Gericht (`vollzug593_beispiele`, `ablehnung593_beispiele`, `verfahren593_beispiele`, `aufhebung593_beispiele`):** Zuständiges Bezirksgericht, Ersatzsicherungsmittel und abweichende Fassung, Ablehnungsgründe, Widerspruch und Einwände des Antragsgegners, Aufhebung der Vollziehung.
* **Entsprechende Anwendung des § 606 (Abs 2 Satz 3):** Sie wird im Modul `Schiedsspruch603` in `entsprechendAnzuwendenBeiMassnahme593` geführt.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ bedeutet notwendige Bedingung (§ 592 Abs 2, § 593 Abs 5 Satz 3), ‚wenn‘ eine hinreichende.
* § 592 Abs 2 Satz 3: ‚Sobald diese zum Gegenstand eines Sachantrags erhoben wird‘ ist spätestens der Schritt der Sachantragstellung (Annahme).
* § 593 Abs 1 Satz 1: Die Voraussetzungen (Antrag, Anhörung, Erforderlichkeit wegen einer der beiden Gefahren) sind Wertungen ohne Voreinstellung; ‚weil sonst die Durchsetzung vereitelt oder erheblich erschwert werden würde oder ein unwiederbringlicher Schaden droht‘ ist eine Alternative (‚oder‘).
* § 593 Abs 4: Die Ablehnungsgründe sind Alternativen; Z 1 und Z 2 unterscheiden nach dem Sitz des Schiedsgerichts; der Verweis auf die Aufhebungs- und Versagungsgründe (§§ 611, 617, 618) wird als Eingabe `mangelWaereAufhebungsgrund` bzw. `mangelWaereVersagungsgrund` übernommen, nicht gerechnet.
* § 593 Abs 6 Z 3: ‚Sofern‘ ist offen und als Eingabe `Lesart593Z3` geführt (Ausnahme oder beide Voraussetzungen); keine Lesart ist im Code entschieden.
* Die Rechtssätze zu §§ 592 und 593 betreffen bis auf RS0143692 und RS0135431 nicht den geltenden Text: RS0118799 nennt eine frühere Gliederung („§ 595“ als Aufhebung), RS0045064, RS0004485, RS0045022, RS0045020 und RS0045070 nennen keine Bestimmung und betreffen den Schiedsspruch oder seine Hinterlegung. Sie sind in der Einordnung so gekennzeichnet; die Fassungsgeschichte wurde nicht geprüft.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 2`): 73 Mutanten, 69 gültig, 60 getötet, 9 überlebt, 4 ungültig (Fehler in einer Definition).

* **Nach dem Review-Fix (19. Dezember 2026, `-j 2`, `~/scratch/mut/z16-fix/`; die Zahlen oben sind der Stand davor):** geänderte Definitionen `unterfertigungGenuegt593`, `vollziehungDurchGericht593`, `aufhebungDerVollziehung593`: 34 Mutanten, 33 gültig, 30 getötet, 3 überlebt, 1 ungültig; die drei Überlebenden sind gleichwertig (Operanden von `Wertung.und` und `Wertung.oder` vertauscht oder umgeklammert in beiden Lesarten von Z 3). Keine Definition ohne Killer.

* **Sätze ohne brechenden Mutanten (1/8):** `entscheidung592_beispiele`; `entscheidetUeberEigeneZustaendigkeit592` hat keinen gültigen Werkzeug-Mutanten, zwei Handmutanten (je eine der beiden Formen auf ‚nicht geregelt‘) brechen den Satz.
* **Definitionen ohne Killer:** keine.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `entscheidetUeberEigeneZustaendigkeit592`, `spaetesterSchritt592`, `verlustDerEinredeDurch592`, `einredeImAufhebungsverfahrenBeachtlich592`, `sicherheitFordern593`, `einwandDesAntragsgegners593`, `entscheidungImVollziehungsverfahren593`; elf Handmutanten (Ergebnisse vertauscht, `notwendigeBedingung` durch `folgeWenn` ersetzt), alle von einem Satz getötet (ein weiterer Handmutant von `verlustDerEinredeDurch592` war nicht anwendbar, die Definition ist durch den ersten Handmutanten abgedeckt).
* **Überlebende (9), alle gleichwertig:** `massnahmeAnordenbar593`, `anordnungFormgerecht593`, `naechstesInlaendischesSicherungsmittel593`, `abweichendeFassung593` (zwei Stellen), `ablehnungDerVollziehung593` (zwei Stellen) und `aufhebungDerVollziehung593` (zwei Stellen): Argumente von `Wertung.und` oder `Wertung.oder` vertauscht oder umgeklammert; `Wertung.und` und `Wertung.oder` sind kommutativ und assoziativ (in Lean über alle Wertungen durch Fallunterscheidung bewiesen, Hilfsdatei außerhalb des Repos).

## Nicht modelliert

Nicht abgebildet sind die Beweiswürdigung bei der Zuständigkeitsprüfung (RS0135431), das Aufhebungsverfahren und der Nicht-Schiedsspruch (RS0118799, RS0123531, RS0045064), die Klage auf Unterfertigung des Schiedsspruchs (RS0004485, RS0045022, RS0045020), die Gerichtsbarkeit für die Vollstreckung ausländischer Schiedssprüche (RS0035739) und die Hinterlegung bei einem Notar (RS0045070).
* @nicht-modelliert p593/abs5/satz1: Das Gericht „kann“ den Antragsgegner hören: eine Ermessensbefugnis ohne Voraussetzung und ohne Folge im Text; die Folgen der Anhörung oder Nichtanhörung regeln Satz 2 (`widerspruchGegenBewilligung593`) und Satz 3 (`einwandDesAntragsgegners593`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 592, 593 ZPO, OGH RS0143692, RS0135431, RS0118799, RS0123531, RS0035739, RS0045064, RS0004485, RS0045022, RS0045020, RS0045070 | `entscheidung592_beispiele`, `einrede592_beispiele`, `massnahme593_abs1_beispiele`, `form593_beispiele`, `vollzug593_beispiele`, `ablehnung593_beispiele`, `verfahren593_beispiele`, `aufhebung593_beispiele`, `lesarten593z3_gehen_auseinander`

namespace AustrianLawLean.ZPO.ZustaendigkeitSchiedsgericht592

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)

/-! ## Entscheidung über die eigene Zuständigkeit (§ 592) -/

/-- Worüber das Schiedsgericht entscheidet (§ 592 Abs 1). -/
inductive Gegenstand592 where
  | eigeneZustaendigkeit
  | andererGegenstand
  deriving DecidableEq, Repr

/-- In welcher Form das Schiedsgericht die Entscheidung trifft (§ 592 Abs 1 Satz 2). -/
inductive Form592 where
  | mitDerEntscheidungInDerSache
  | gesondertInEigenemSchiedsspruch
  | andereForm
  deriving DecidableEq, Repr

/-- **§ 592 Abs 1:** Das Schiedsgericht entscheidet selbst über seine Zuständigkeit (Satz 1); die Entscheidung kann mit der Entscheidung in der Sache oder gesondert in einem eigenen Schiedsspruch getroffen werden (Satz 2): `besteht` die Befugnis für die eigene Zuständigkeit in einer der beiden Formen; für jede andere Form des Satzes 2 und jeden anderen Gegenstand regelt die Bestimmung nichts (‚nicht geregelt‘).
    * @key p592/abs1/satz1
    * @key p592/abs1/satz2 -/
def entscheidetUeberEigeneZustaendigkeit592 (g : Gegenstand592) (f : Form592) : Ausgang :=
  match g, f with
  | .eigeneZustaendigkeit, .mitDerEntscheidungInDerSache => .besteht
  | .eigeneZustaendigkeit, .gesondertInEigenemSchiedsspruch => .besteht
  | _, _ => .nichtGeregelt

/-- Die Einrede nach § 592 Abs 2. -/
inductive Einrede592 where
  | unzustaendigkeitDesSchiedsgerichts
  | befugnisueberschreitung
  deriving DecidableEq, Repr

/-- Der Schritt im Schiedsverfahren (laufende Nummer), bis zu dem die Einrede spätestens zu erheben ist: bei der Einrede der Unzuständigkeit der Schritt des ersten Vorbringens zur Sache (Satz 1), bei der Einrede der Befugnisüberschreitung der Schritt, in dem die Angelegenheit zum Gegenstand eines Sachantrags erhoben wird (Satz 3; Annahme: ‚sobald‘ ist als ‚spätestens in diesem Schritt‘ zu lesen).
    * @key p592/abs2/satz1
    * @key p592/abs2/satz3 -/
def spaetesterSchritt592 (e : Einrede592) (ersterSchrittZurSache sachantragsSchritt : Nat) : Nat :=
  match e with
  | .unzustaendigkeitDesSchiedsgerichts => ersterSchrittZurSache
  | .befugnisueberschreitung => sachantragsSchritt

/-- Ob die Einrede rechtzeitig (spätestens im Schritt nach `spaetesterSchritt592`) erhoben wurde. Eine Frist im Rechtssinn ist das nicht; es ist ein Verfahrensschritt.
    * @key p592/abs2/satz1
    * @key p592/abs2/satz3 -/
def einredeRechtzeitig592 (e : Einrede592) (ersterSchrittZurSache sachantragsSchritt erhobenImSchritt : Nat) : Wertung :=
  if erhobenImSchritt ≤ spaetesterSchritt592 e ersterSchrittZurSache sachantragsSchritt then .ja else .nein

/-- **§ 592 Abs 2 Satz 1, 3 und 4:** Die Einrede ist rechtzeitig zu erheben; eine spätere Erhebung ist ausgeschlossen, doch kann sie nachgeholt werden, wenn die Versäumung nach Überzeugung des Schiedsgerichts genügend entschuldigt wird. Rechtzeitig erhoben: die Frist steht der Einrede nicht entgegen (‚nicht geregelt‘, ob sie begründet ist); verspätet und nicht entschuldigt: `ausgeschlossen`; verspätet und entschuldigt: `besteht` (die Einrede kann nachgeholt werden); verspätet und offen, ob entschuldigt: `offen`.
    * @key p592/abs2/satz1
    * @key p592/abs2/satz3
    * @key p592/abs2/satz4 -/
def einredeErhebbar592 (e : Einrede592) (ersterSchrittZurSache sachantragsSchritt erhobenImSchritt : Nat) (versaeumungEntschuldigt : Wertung) : Ausgang :=
  match einredeRechtzeitig592 e ersterSchrittZurSache sachantragsSchritt erhobenImSchritt with
  | .ja => .nichtGeregelt
  | _ =>
    match versaeumungEntschuldigt with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Ein Umstand, der den Verlust der Einrede bewirken könnte. -/
inductive Verlustgrund592 where
  | schiedsrichterBestelltOderAnBestellungMitgewirkt
  | andererUmstand
  deriving DecidableEq, Repr

/-- **§ 592 Abs 2 Satz 2:** Von der Erhebung der Einrede ist eine Partei nicht dadurch ausgeschlossen, dass sie einen Schiedsrichter bestellt oder an der Bestellung mitgewirkt hat: Als Verlustgrund der Einrede ist die Bestellung oder Mitwirkung `ausgeschlossen`; für andere Umstände regelt der Satz nichts (‚nicht geregelt‘).
    * @key p592/abs2/satz2 -/
def verlustDerEinredeDurch592 (g : Verlustgrund592) : Ausgang :=
  match g with
  | .schiedsrichterBestelltOderAnBestellungMitgewirkt => .ausgeschlossen
  | .andererUmstand => .nichtGeregelt

/-- **Rechtsprechung zu § 592 Abs 2 (OGH RS0143692):** Wird die Unzuständigkeitseinrede im Schiedsverfahren nicht oder nicht rechtzeitig erhoben, kann sie auch nicht mehr zum Gegenstand eines Aufhebungsverfahrens gemacht werden: Rechtzeitigkeit ist notwendige Bedingung (verfehlt: `ausgeschlossen`; erfüllt: für das Aufhebungsverfahren folgt daraus allein nichts, ‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtssatz zu § 592 Abs 2. -/
def einredeImAufhebungsverfahrenBeachtlich592 (einredeImSchiedsverfahrenRechtzeitigErhoben : Wertung) : Ausgang :=
  notwendigeBedingung einredeImSchiedsverfahrenRechtzeitigErhoben

/-- **§ 592 Abs 3:** Auch wenn eine Klage auf Aufhebung eines Schiedsspruchs, mit dem das Schiedsgericht seine Zuständigkeit bejaht hat, noch bei Gericht anhängig ist, kann das Schiedsgericht vorerst das Schiedsverfahren fortsetzen und auch einen Schiedsspruch fällen: `besteht` die Befugnis bei anhängiger Klage gegen einen Schiedsspruch, der die Zuständigkeit bejaht hat; sonst regelt der Satz nichts (‚nicht geregelt‘).
    * @key p592/abs3 -/
def fortsetzungTrotzAufhebungsklage592 (aufhebungsklageAnhaengig schiedsspruchBejahtZustaendigkeit : Bool) : Ausgang :=
  if aufhebungsklageAnhaengig && schiedsspruchBejahtZustaendigkeit then .besteht else .nichtGeregelt

/-! ## Vorläufige und sichernde Maßnahmen (§ 593) -/

/-- **§ 593 Abs 1 Satz 1:** Haben die Parteien nichts anderes vereinbart, so kann das Schiedsgericht auf Antrag einer Partei vorläufige oder sichernde Maßnahmen gegen eine andere Partei nach deren Anhörung anordnen, die es in Bezug auf den Streitgegenstand für erforderlich hält, weil sonst die Durchsetzung des Anspruchs vereitelt oder erheblich erschwert werden würde oder ein unwiederbringlicher Schaden droht: `besteht` die Befugnis, wenn Antrag, Anhörung und (eine der beiden) Gefahren vorliegen und nichts anderes vereinbart ist; sonst ‚nicht geregelt‘ (der Text sagt nicht ‚nur‘), `offen`, wo ein Merkmal offen ist. Eine Vereinbarung anderer Art geht dem Satz vor (‚nicht geregelt‘).
    * @key p593/abs1/satz1 -/
def massnahmeAnordenbar593 (anderesVereinbart antragEinerPartei anhoerungDerAnderenPartei durchsetzungVereitelt unwiederbringlicherSchaden : Wertung) : Ausgang :=
  if anderesVereinbart = .ja then .nichtGeregelt
  else folgeWenn (Wertung.und (Wertung.nicht anderesVereinbart)
    (Wertung.und antragEinerPartei (Wertung.und anhoerungDerAnderenPartei (Wertung.oder durchsetzungVereitelt unwiederbringlicherSchaden))))

/-- **§ 593 Abs 1 Satz 2:** Das Schiedsgericht kann von jeder Partei im Zusammenhang mit einer solchen Maßnahme angemessene Sicherheit fordern: `besteht` die Befugnis, wenn eine Maßnahme nach Satz 1 anordenbar ist (`offen` bei offenem Satz 1), sonst ‚nicht geregelt‘.
    * @key p593/abs1/satz2 -/
def sicherheitFordern593 (anordnung : Ausgang) : Ausgang :=
  match anordnung with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 593 Abs 2 Satz 1:** Maßnahmen sind schriftlich anzuordnen; jeder Partei ist ein unterfertigtes Exemplar der Anordnung zuzustellen: `besteht`, wenn beides erfüllt ist (die Anordnung entspricht der Form); sonst ‚nicht geregelt‘ (der Text nennt keine Folge des Mangels), `offen`, wo ein Merkmal offen ist.
    * @key p593/abs2/satz1 -/
def anordnungFormgerecht593 (schriftlich unterfertigtesExemplarJederParteiZugestellt : Wertung) : Ausgang :=
  folgeWenn (Wertung.und schriftlich unterfertigtesExemplarJederParteiZugestellt)

/-- Wer die Anordnung unterfertigt hat (§ 593 Abs 2 Satz 2). -/
inductive Unterzeichner593 where
  | vorsitzender
  | andererSchiedsrichter
  deriving DecidableEq, Repr

/-- **§ 593 Abs 2 Satz 2:** In Schiedsverfahren mit mehr als einem Schiedsrichter genügt die Unterschrift des Vorsitzenden oder im Falle seiner Verhinderung eines anderen Schiedsrichters, sofern der Vorsitzende oder der andere Schiedsrichter auf der Anordnung vermerkt, welches Hindernis der Unterfertigung entgegensteht: Der Vermerk wird vom jeweils Unterzeichnenden verlangt, also in beiden Fällen (Vorsitzender: Hindernis für die Unterschriften der übrigen Schiedsrichter; anderer Schiedsrichter: Verhinderung des Vorsitzenden, `vorsitzenderVerhindert`). `besteht` (die Unterfertigung genügt) bei mehr als einem Schiedsrichter und Unterschrift des Vorsitzenden mit Vermerk, oder eines anderen bei Verhinderung des Vorsitzenden mit Vermerk; ohne Vermerk oder, beim anderen Schiedsrichter, ohne Verhinderung des Vorsitzenden ‚nicht geregelt‘ (‚sofern‘ ist hinreichend, der Text sagt nicht ‚nur‘); bei einem Einzelschiedsrichter gilt der Satz nicht.
    * @key p593/abs2/satz2 -/
def unterfertigungGenuegt593 (anzahlSchiedsrichter : Nat) (u : Unterzeichner593) (vorsitzenderVerhindert vermerkDesHindernisses : Bool) : Ausgang :=
  if 1 < anzahlSchiedsrichter then
    match u with
    | .vorsitzender => if vermerkDesHindernisses then .besteht else .nichtGeregelt
    | .andererSchiedsrichter => if vorsitzenderVerhindert && vermerkDesHindernisses then .besteht else .nichtGeregelt
  else .nichtGeregelt

/-- **§ 593 Abs 3 Satz 1:** Auf Antrag einer Partei hat das Bezirksgericht, bei dem der Gegner der gefährdeten Partei zur Zeit der ersten Antragstellung seinen Sitz, Wohnsitz oder gewöhnlichen Aufenthalt im Inland hat, sonst das Bezirksgericht, in dessen Sprengel die dem Vollzug dienende Handlung vorzunehmen ist, die Maßnahme zu vollziehen: das zuständige Bezirksgericht, `none`, wenn keines von beiden besteht. (Der Typ `G` steht für ein Bezirksgericht.)
    * @key p593/abs3/satz1 -/
def zustaendigesBezirksgericht593 {G : Type} (gerichtAmInlandsaufenthaltDesGegners : Option G) (gerichtDesVollzugsorts : Option G) : Option G :=
  match gerichtAmInlandsaufenthaltDesGegners with
  | some g => some g
  | none => gerichtDesVollzugsorts

/-- **§ 593 Abs 3 Satz 2:** Sieht die Maßnahme ein dem inländischen Recht unbekanntes Sicherungsmittel vor, so kann das Gericht auf Antrag nach Anhörung des Antragsgegners jenes Sicherungsmittel des inländischen Rechts vollziehen, welches der Maßnahme des Schiedsgerichts am nächsten kommt: `besteht` die Befugnis bei unbekanntem Sicherungsmittel, Antrag und Anhörung; sonst ‚nicht geregelt‘; `offen`, wo ein Merkmal offen ist.
    * @key p593/abs3/satz2 -/
def naechstesInlaendischesSicherungsmittel593 (sicherungsmittelUnbekannt antrag anhoerungDesAntragsgegners : Wertung) : Ausgang :=
  folgeWenn (Wertung.und sicherungsmittelUnbekannt (Wertung.und antrag anhoerungDesAntragsgegners))

/-- **§ 593 Abs 3 Satz 3:** Dabei kann das Gericht die Maßnahme des Schiedsgerichts auf Antrag auch abweichend fassen, um die Verwirklichung ihres Zwecks zu gewährleisten: `besteht` die Befugnis, wenn Satz 2 anwendbar ist (`ersatzmittel` ist `besteht`), ein Antrag gestellt ist und die abweichende Fassung den Zweck gewährleistet; sonst ‚nicht geregelt‘; `offen` bei offenem Merkmal.
    * @key p593/abs3/satz3 -/
def abweichendeFassung593 (ersatzmittel : Ausgang) (antrag zweckWirdGewaehrleistet : Wertung) : Ausgang :=
  match ersatzmittel with
  | .besteht => folgeWenn (Wertung.und antrag zweckWirdGewaehrleistet)
  | .offen => (if Wertung.und antrag zweckWirdGewaehrleistet = .nein then .nichtGeregelt else .offen)
  | _ => .nichtGeregelt

/-- **§ 593 Abs 4:** Das Gericht hat die Vollziehung einer Maßnahme abzulehnen, wenn (Z 1) der Sitz des Schiedsgerichts im Inland liegt und die Maßnahme an einem Mangel leidet, der bei einem inländischen Schiedsspruch ein Aufhebungsgrund nach § 611 Abs 2, § 617 Abs 6 und 7 oder § 618 wäre, (Z 2) der Sitz nicht im Inland liegt und die Maßnahme an einem Mangel leidet, der bei einem ausländischen Schiedsspruch ein Grund für die Versagung der Anerkennung oder Vollstreckbarerklärung wäre, (Z 3) die Vollziehung mit einer früher beantragten oder erlassenen inländischen oder früher erlassenen und anzuerkennenden ausländischen gerichtlichen Maßnahme unvereinbar ist oder (Z 4) die Maßnahme ein dem inländischen Recht unbekanntes Sicherungsmittel vorsieht und kein geeignetes Sicherungsmittel des inländischen Rechts beantragt wurde: `besteht` die Pflicht zur Ablehnung, wenn eine der vier Ziffern erfüllt ist (Alternativen); sonst ‚nicht geregelt‘; `offen`, wo ein Merkmal offen ist.
    * @key p593/abs4/satz1
    * @key p593/abs4/z1
    * @key p593/abs4/z2
    * @key p593/abs4/z3
    * @key p593/abs4/z4 -/
def ablehnungDerVollziehung593 (sitzImInland : Bool) (mangelWaereAufhebungsgrund mangelWaereVersagungsgrund unvereinbarMitGerichtlicherMassnahme : Wertung)
    (sicherungsmittelUnbekannt geeignetesInlaendischesMittelBeantragt : Wertung) : Ausgang :=
  let z1 := if sitzImInland then mangelWaereAufhebungsgrund else .nein
  let z2 := if sitzImInland then .nein else mangelWaereVersagungsgrund
  let z4 := Wertung.und sicherungsmittelUnbekannt (Wertung.nicht geeignetesInlaendischesMittelBeantragt)
  folgeWenn (Wertung.oder z1 (Wertung.oder z2 (Wertung.oder unvereinbarMitGerichtlicherMassnahme z4)))

/-- **§ 593 Abs 3 Satz 1 mit Abs 4:** Das Gericht hat auf Antrag die Maßnahme zu vollziehen, sofern keine Ablehnungsgründe nach Abs 4 vorliegen. Voraussetzungen des Satzes sind außer dem Antrag, dass eine Maßnahme des Schiedsgerichts vorliegt (`massnahmeAngeordnet`) und das angerufene Bezirksgericht nach Satz 1 zuständig ist (`zustaendigesBezirksgerichtAngerufen`, siehe `zustaendigesBezirksgericht593`); fehlt eine dieser Voraussetzungen, regelt Satz 1 nichts (‚nicht geregelt‘). `besteht` die Pflicht bei allen Voraussetzungen ohne Ablehnungspflicht; `ablehnung` ist das Ergebnis von `ablehnungDerVollziehung593`, und ‚nicht geregelt‘ heißt dort: alle vier Ablehnungsgründe stehen als nicht gegeben fest (kein Grund feststellbar). `ausgeschlossen`, wenn die Ablehnung besteht, `offen`, wenn offen.
    * @key p593/abs3/satz1 -/
def vollziehungDurchGericht593 (antrag massnahmeAngeordnet zustaendigesBezirksgerichtAngerufen : Bool) (ablehnung : Ausgang) : Ausgang :=
  if !antrag || !massnahmeAngeordnet || !zustaendigesBezirksgerichtAngerufen then .nichtGeregelt
  else match ablehnung with
    | .besteht => .ausgeschlossen
    | .offen => .offen
    | _ => .besteht

/-- Ob eine Entscheidung des Gerichts im Verfahren über die Vollziehung zu treffen ist, die § 593 Abs 5 Satz 4 ausschließt. -/
inductive Entscheidungsgegenstand593 where
  | schadenersatzNachParagraph394EO
  | andererGegenstand
  deriving DecidableEq, Repr

/-- **§ 593 Abs 5 Satz 2:** Wenn der Antragsgegner vor der Beschlussfassung nicht gehört wurde, kann er gegen die Bewilligung der Vollziehung Widerspruch im Sinn von § 397 EO einlegen: `besteht` der Widerspruch bei bewilligter Vollziehung ohne vorherige Anhörung; wurde er gehört, regelt der Satz nichts (‚nicht geregelt‘).
    * @key p593/abs5/satz2 -/
def widerspruchGegenBewilligung593 (antragsgegnerVorBeschlussGehoert vollziehungBewilligt : Bool) : Ausgang :=
  if vollziehungBewilligt && !antragsgegnerVorBeschlussGehoert then .besteht else .nichtGeregelt

/-- **§ 593 Abs 5 Satz 3:** In beiden Fällen (Anhörung vor der Entscheidung nach Satz 1 oder Widerspruch nach Satz 2) kann der Antragsgegner nur geltend machen, dass ein Grund zur Versagung der Vollziehung nach Abs 4 vorliegt: Der Einwand ist nur zulässig, wenn ein Grund nach Abs 4 geltend gemacht wird (notwendige Bedingung: fehlt er, ist der Einwand `ausgeschlossen`; liegt er vor, folgt daraus allein nichts, ‚nicht geregelt‘).
    * @key p593/abs5/satz3 -/
def einwandDesAntragsgegners593 (machtGrundNachAbs4Geltend : Wertung) : Ausgang :=
  notwendigeBedingung machtGrundNachAbs4Geltend

/-- **§ 593 Abs 5 Satz 4:** In diesem Verfahren ist das Gericht nicht befugt, gemäß § 394 EO über Schadenersatzansprüche zu entscheiden: Die Entscheidung über Schadenersatz nach § 394 EO ist `ausgeschlossen`; für jeden anderen Gegenstand regelt der Satz nichts (‚nicht geregelt‘).
    * @key p593/abs5/satz4 -/
def entscheidungImVollziehungsverfahren593 (g : Entscheidungsgegenstand593) : Ausgang :=
  match g with
  | .schadenersatzNachParagraph394EO => .ausgeschlossen
  | .andererGegenstand => .nichtGeregelt

/-- Ob eine Geltungsdauer der Maßnahme abgelaufen ist: die vom Schiedsgericht bestimmte Geltungsdauer endet mit dem letzten Tag; am Stichtag danach ist sie abgelaufen. Ohne bestimmte Geltungsdauer (`none`) ist sie nicht abgelaufen.
    * @key p593/abs6/z1 -/
def geltungsdauerAbgelaufen593 (letzterTagDerGeltungsdauer : Option Tag) (stichtag : Tag) : Bool :=
  match letzterTagDerGeltungsdauer with
  | some t => t < stichtag
  | none => false

/-- Lesarten des ‚sofern‘-Satzes in § 593 Abs 6 Z 3 (Wortlautfrage ohne Rechtsprechung): ‚Ausnahme‘ liest ihn als Ausnahme (der Fall entfällt nur, wenn der Umstand bereits vor dem Schiedsgericht erfolglos geltend gemacht wurde und keine Anerkennungshindernisse entgegenstehen), ‚beide Voraussetzungen‘ verlangt beides (der Fall besteht nur, wenn der Umstand nicht bereits erfolglos geltend gemacht wurde und keine Anerkennungshindernisse entgegenstehen). -/
inductive Lesart593Z3 where
  | ausnahme
  | beideVoraussetzungen
  deriving DecidableEq, Repr

/-- **§ 593 Abs 6:** Das Gericht hat die Vollziehung auf Antrag aufzuheben, wenn (Z 1) die vom Schiedsgericht bestimmte Geltungsdauer abgelaufen ist, (Z 2) das Schiedsgericht die Maßnahme eingeschränkt oder aufgehoben hat, (Z 3) ein Fall von § 399 Abs 1 Z 1 bis 4 EO vorliegt, sofern ein solcher Umstand nicht bereits vor dem Schiedsgericht erfolglos geltend gemacht wurde und der diesbezüglichen Entscheidung des Schiedsgerichts keine Anerkennungshindernisse (Abs 4) entgegenstehen, oder (Z 4) eine Sicherheit nach Abs 1 geleistet wurde, welche die Vollziehung entbehrlich macht: `besteht` die Pflicht bei Antrag und einer der vier Ziffern (Alternativen); ohne Antrag oder ohne Ziffer regelt die Bestimmung nichts (‚nicht geregelt‘); `offen`, wo ein Merkmal offen ist. Z 3 hat zwei Lesarten (`Lesart593Z3`, Eingabe ohne Voreinstellung): als Ausnahme gelesen entfällt der Fall nur bei bereits erfolglos geltend gemachtem Umstand ohne Anerkennungshindernisse (`besteht` also auch bei Anerkennungshindernissen der Entscheidung des Schiedsgerichts), nach der zweiten Lesart besteht der Fall nur, wenn der Umstand nicht bereits erfolglos geltend gemacht wurde und keine Anerkennungshindernisse entgegenstehen. Beide Lesarten gehen auseinander, wo Anerkennungshindernisse vorliegen (Satz `lesarten593z3_gehen_auseinander`).
    * @key p593/abs6/satz1
    * @key p593/abs6/z1
    * @key p593/abs6/z2
    * @key p593/abs6/z3
    * @key p593/abs6/z4 -/
def aufhebungDerVollziehung593 (l : Lesart593Z3) (antrag : Bool) (geltungsdauerAbgelaufen schiedsgerichtHatMassnahmeEingeschraenktOderAufgehoben : Bool)
    (fallNach399Abs1Z1bis4EO bereitsVorSchiedsgerichtErfolglosGeltendGemacht anerkennungshindernisseStehenEntgegen sicherheitMachtVollziehungEntbehrlich : Wertung) : Ausgang :=
  if !antrag then .nichtGeregelt
  else
    let z3 := match l with
      | .ausnahme => Wertung.und fallNach399Abs1Z1bis4EO
          (Wertung.nicht (Wertung.und bereitsVorSchiedsgerichtErfolglosGeltendGemacht (Wertung.nicht anerkennungshindernisseStehenEntgegen)))
      | .beideVoraussetzungen => Wertung.und fallNach399Abs1Z1bis4EO
          (Wertung.und (Wertung.nicht bereitsVorSchiedsgerichtErfolglosGeltendGemacht) (Wertung.nicht anerkennungshindernisseStehenEntgegen))
    let z1 : Wertung := if geltungsdauerAbgelaufen then .ja else .nein
    let z2 : Wertung := if schiedsgerichtHatMassnahmeEingeschraenktOderAufgehoben then .ja else .nein
    folgeWenn (Wertung.oder z1 (Wertung.oder z2 (Wertung.oder z3 sicherheitMachtVollziehungEntbehrlich)))

/-! ## Sätze -/

theorem entscheidung592_beispiele :
    entscheidetUeberEigeneZustaendigkeit592 .eigeneZustaendigkeit .mitDerEntscheidungInDerSache = .besteht ∧
    entscheidetUeberEigeneZustaendigkeit592 .eigeneZustaendigkeit .gesondertInEigenemSchiedsspruch = .besteht ∧
    entscheidetUeberEigeneZustaendigkeit592 .eigeneZustaendigkeit .andereForm = .nichtGeregelt ∧
    entscheidetUeberEigeneZustaendigkeit592 .andererGegenstand .mitDerEntscheidungInDerSache = .nichtGeregelt ∧
    entscheidetUeberEigeneZustaendigkeit592 .andererGegenstand .gesondertInEigenemSchiedsspruch = .nichtGeregelt := by decide

/-- § 592 Abs 2: Erster Schritt zur Sache ist Schritt 3, Sachantrag zur Befugnisüberschreitung in Schritt 5. Die Unzuständigkeitseinrede in Schritt 3 ist rechtzeitig, in Schritt 4 verspätet; die Einrede der Befugnisüberschreitung ist in Schritt 5 rechtzeitig, in Schritt 6 verspätet. Verspätete Einrede: ausgeschlossen, wenn nicht entschuldigt, nachholbar, wenn entschuldigt, offen, wenn offen. -/
theorem einrede592_beispiele :
    einredeRechtzeitig592 .unzustaendigkeitDesSchiedsgerichts 3 5 3 = .ja ∧
    einredeRechtzeitig592 .unzustaendigkeitDesSchiedsgerichts 3 5 4 = .nein ∧
    einredeRechtzeitig592 .unzustaendigkeitDesSchiedsgerichts 3 5 2 = .ja ∧
    einredeRechtzeitig592 .befugnisueberschreitung 3 5 5 = .ja ∧
    einredeRechtzeitig592 .befugnisueberschreitung 3 5 6 = .nein ∧
    einredeRechtzeitig592 .befugnisueberschreitung 3 5 4 = .ja ∧
    spaetesterSchritt592 .unzustaendigkeitDesSchiedsgerichts 3 5 = 3 ∧ spaetesterSchritt592 .befugnisueberschreitung 3 5 = 5 ∧
    einredeErhebbar592 .unzustaendigkeitDesSchiedsgerichts 3 5 3 .nein = .nichtGeregelt ∧
    einredeErhebbar592 .unzustaendigkeitDesSchiedsgerichts 3 5 4 .nein = .ausgeschlossen ∧
    einredeErhebbar592 .unzustaendigkeitDesSchiedsgerichts 3 5 4 .ja = .besteht ∧
    einredeErhebbar592 .unzustaendigkeitDesSchiedsgerichts 3 5 4 .offen = .offen ∧
    einredeErhebbar592 .befugnisueberschreitung 3 5 5 .nein = .nichtGeregelt ∧
    einredeErhebbar592 .befugnisueberschreitung 3 5 6 .nein = .ausgeschlossen ∧
    einredeErhebbar592 .befugnisueberschreitung 3 5 6 .ja = .besteht ∧
    einredeErhebbar592 .befugnisueberschreitung 3 5 4 .nein = .nichtGeregelt ∧
    verlustDerEinredeDurch592 .schiedsrichterBestelltOderAnBestellungMitgewirkt = .ausgeschlossen ∧
    verlustDerEinredeDurch592 .andererUmstand = .nichtGeregelt ∧
    einredeImAufhebungsverfahrenBeachtlich592 .nein = .ausgeschlossen ∧ einredeImAufhebungsverfahrenBeachtlich592 .ja = .nichtGeregelt ∧
    einredeImAufhebungsverfahrenBeachtlich592 .offen = .offen ∧
    fortsetzungTrotzAufhebungsklage592 true true = .besteht ∧ fortsetzungTrotzAufhebungsklage592 true false = .nichtGeregelt ∧
    fortsetzungTrotzAufhebungsklage592 false true = .nichtGeregelt ∧ fortsetzungTrotzAufhebungsklage592 false false = .nichtGeregelt := by decide

theorem massnahme593_abs1_beispiele :
    massnahmeAnordenbar593 .nein .ja .ja .ja .nein = .besteht ∧
    massnahmeAnordenbar593 .nein .ja .ja .nein .ja = .besteht ∧
    massnahmeAnordenbar593 .nein .ja .ja .nein .nein = .nichtGeregelt ∧
    massnahmeAnordenbar593 .nein .nein .ja .ja .ja = .nichtGeregelt ∧
    massnahmeAnordenbar593 .nein .ja .nein .ja .ja = .nichtGeregelt ∧
    massnahmeAnordenbar593 .ja .ja .ja .ja .ja = .nichtGeregelt ∧
    massnahmeAnordenbar593 .offen .ja .ja .ja .ja = .offen ∧
    massnahmeAnordenbar593 .nein .offen .ja .ja .ja = .offen ∧
    massnahmeAnordenbar593 .nein .ja .offen .ja .ja = .offen ∧
    massnahmeAnordenbar593 .nein .ja .ja .offen .nein = .offen ∧
    massnahmeAnordenbar593 .nein .ja .ja .offen .ja = .besteht ∧
    sicherheitFordern593 .besteht = .besteht ∧ sicherheitFordern593 .offen = .offen ∧
    sicherheitFordern593 .nichtGeregelt = .nichtGeregelt ∧ sicherheitFordern593 .ausgeschlossen = .nichtGeregelt := by decide

theorem form593_beispiele :
    anordnungFormgerecht593 .ja .ja = .besteht ∧ anordnungFormgerecht593 .nein .ja = .nichtGeregelt ∧
    anordnungFormgerecht593 .ja .nein = .nichtGeregelt ∧ anordnungFormgerecht593 .offen .ja = .offen ∧
    anordnungFormgerecht593 .nein .offen = .nichtGeregelt ∧
    unterfertigungGenuegt593 3 .vorsitzender false true = .besteht ∧
    unterfertigungGenuegt593 3 .vorsitzender false false = .nichtGeregelt ∧
    unterfertigungGenuegt593 3 .andererSchiedsrichter true true = .besteht ∧
    unterfertigungGenuegt593 3 .andererSchiedsrichter true false = .nichtGeregelt ∧
    unterfertigungGenuegt593 3 .andererSchiedsrichter false true = .nichtGeregelt ∧
    unterfertigungGenuegt593 1 .vorsitzender false false = .nichtGeregelt ∧
    unterfertigungGenuegt593 2 .vorsitzender false true = .besteht ∧
    unterfertigungGenuegt593 2 .vorsitzender false false = .nichtGeregelt ∧
    unterfertigungGenuegt593 1 .vorsitzender false true = .nichtGeregelt ∧
    unterfertigungGenuegt593 2 .andererSchiedsrichter true true = .besteht := by decide

/-- § 593 Abs 3: Gerichte stehen als Nummern (hier 1 = Gericht am Inlandsaufenthalt des Gegners, 2 = Gericht des Vollzugsorts). -/
theorem vollzug593_beispiele :
    zustaendigesBezirksgericht593 (some 1) (some 2) = some 1 ∧ zustaendigesBezirksgericht593 (some 1) none = some 1 ∧
    zustaendigesBezirksgericht593 none (some 2) = some 2 ∧ zustaendigesBezirksgericht593 (G := Nat) none none = none ∧
    naechstesInlaendischesSicherungsmittel593 .ja .ja .ja = .besteht ∧ naechstesInlaendischesSicherungsmittel593 .nein .ja .ja = .nichtGeregelt ∧
    naechstesInlaendischesSicherungsmittel593 .ja .nein .ja = .nichtGeregelt ∧ naechstesInlaendischesSicherungsmittel593 .ja .ja .nein = .nichtGeregelt ∧
    naechstesInlaendischesSicherungsmittel593 .offen .ja .ja = .offen ∧
    abweichendeFassung593 .besteht .ja .ja = .besteht ∧ abweichendeFassung593 .besteht .nein .ja = .nichtGeregelt ∧
    abweichendeFassung593 .besteht .ja .nein = .nichtGeregelt ∧ abweichendeFassung593 .besteht .ja .offen = .offen ∧
    abweichendeFassung593 .nichtGeregelt .ja .ja = .nichtGeregelt ∧ abweichendeFassung593 .offen .ja .ja = .offen ∧
    abweichendeFassung593 .offen .nein .ja = .nichtGeregelt ∧ abweichendeFassung593 .ausgeschlossen .ja .ja = .nichtGeregelt := by decide

theorem ablehnung593_beispiele :
    ablehnungDerVollziehung593 true .ja .nein .nein .nein .nein = .besteht ∧
    ablehnungDerVollziehung593 true .nein .ja .nein .nein .nein = .nichtGeregelt ∧
    ablehnungDerVollziehung593 false .nein .ja .nein .nein .nein = .besteht ∧
    ablehnungDerVollziehung593 false .ja .nein .nein .nein .nein = .nichtGeregelt ∧
    ablehnungDerVollziehung593 true .nein .nein .ja .nein .nein = .besteht ∧
    ablehnungDerVollziehung593 true .nein .nein .nein .ja .nein = .besteht ∧
    ablehnungDerVollziehung593 true .nein .nein .nein .ja .ja = .nichtGeregelt ∧
    ablehnungDerVollziehung593 true .nein .nein .nein .nein .nein = .nichtGeregelt ∧
    ablehnungDerVollziehung593 true .offen .nein .nein .nein .nein = .offen ∧
    ablehnungDerVollziehung593 false .offen .nein .nein .nein .nein = .nichtGeregelt ∧
    ablehnungDerVollziehung593 true .nein .nein .nein .ja .offen = .offen ∧
    vollziehungDurchGericht593 true true true .nichtGeregelt = .besteht ∧ vollziehungDurchGericht593 true true true .besteht = .ausgeschlossen ∧
    vollziehungDurchGericht593 true true true .offen = .offen ∧ vollziehungDurchGericht593 false true true .nichtGeregelt = .nichtGeregelt ∧
    vollziehungDurchGericht593 false true true .besteht = .nichtGeregelt ∧
    vollziehungDurchGericht593 true false true .nichtGeregelt = .nichtGeregelt ∧
    vollziehungDurchGericht593 true true false .nichtGeregelt = .nichtGeregelt ∧
    vollziehungDurchGericht593 true false false .besteht = .nichtGeregelt := by decide

theorem verfahren593_beispiele :
    widerspruchGegenBewilligung593 false true = .besteht ∧ widerspruchGegenBewilligung593 true true = .nichtGeregelt ∧
    widerspruchGegenBewilligung593 false false = .nichtGeregelt ∧
    einwandDesAntragsgegners593 .ja = .nichtGeregelt ∧ einwandDesAntragsgegners593 .nein = .ausgeschlossen ∧
    einwandDesAntragsgegners593 .offen = .offen ∧
    entscheidungImVollziehungsverfahren593 .schadenersatzNachParagraph394EO = .ausgeschlossen ∧
    entscheidungImVollziehungsverfahren593 .andererGegenstand = .nichtGeregelt := by decide

/-- § 593 Abs 6: Geltungsdauer bis 31. 3. 2026; am 31. 3. noch nicht abgelaufen, am 1. 4. abgelaufen; ohne Geltungsdauer nie. Die Aufhebung setzt den Antrag voraus; Z 3 entfällt, wenn der Umstand schon vor dem Schiedsgericht erfolglos geltend gemacht wurde und keine Anerkennungshindernisse entgegenstehen. -/
theorem aufhebung593_beispiele :
    geltungsdauerAbgelaufen593 (some (tagNr 2026 3 31)) (tagNr 2026 3 31) = false ∧
    geltungsdauerAbgelaufen593 (some (tagNr 2026 3 31)) (tagNr 2026 4 1) = true ∧
    geltungsdauerAbgelaufen593 (some (tagNr 2026 3 31)) (tagNr 2026 3 30) = false ∧
    geltungsdauerAbgelaufen593 none (tagNr 2026 4 1) = false ∧
    aufhebungDerVollziehung593 .ausnahme true true false .nein .nein .nein .nein = .besteht ∧
    aufhebungDerVollziehung593 .ausnahme true false true .nein .nein .nein .nein = .besteht ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .nein .nein .nein = .besteht ∧
    aufhebungDerVollziehung593 .ausnahme true false false .nein .nein .nein .ja = .besteht ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .ja .nein .nein = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .ja .ja .nein = .besteht ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .nein .ja .nein = .besteht ∧
    aufhebungDerVollziehung593 .ausnahme true false false .nein .nein .nein .nein = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .ausnahme false true true .ja .nein .nein .ja = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .ausnahme true false false .offen .nein .nein .nein = .offen ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .offen .nein .nein = .offen ∧
    aufhebungDerVollziehung593 .ausnahme true false false .nein .nein .nein .offen = .offen := by decide

/-- § 593 Abs 6 Z 3: Die beiden Lesarten des ‚sofern‘-Satzes gehen auseinander, wo Anerkennungshindernisse vorliegen: Umstand nach § 399 EO, nicht bereits vor dem Schiedsgericht geltend gemacht, aber ‚Anerkennungshindernis‘ gegeben (Fall: bereits = nein, Hindernis = ja): als Ausnahme gelesen `besteht` die Aufhebungspflicht, nach der Lesart ‚beide Voraussetzungen‘ ‚nicht geregelt‘; ebenso, wenn der Umstand bereits erfolglos geltend gemacht wurde und Anerkennungshindernisse vorliegen (bereits = ja, Hindernis = ja). Wo kein Anerkennungshindernis besteht, stimmen beide überein (bereits = nein: `besteht`; bereits = ja: ‚nicht geregelt‘). -/
theorem lesarten593z3_gehen_auseinander :
    aufhebungDerVollziehung593 .ausnahme true false false .ja .nein .ja .nein = .besteht ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .ja .nein .ja .nein = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .ja .ja .nein = .besteht ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .ja .ja .ja .nein = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .nein .nein .nein = .besteht ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .ja .nein .nein .nein = .besteht ∧
    aufhebungDerVollziehung593 .ausnahme true false false .ja .ja .nein .nein = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .ja .ja .nein .nein = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .nein .nein .nein .nein = .nichtGeregelt ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .ja .offen .nein .nein = .offen ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .ja .nein .offen .nein = .offen ∧
    aufhebungDerVollziehung593 .beideVoraussetzungen true false false .ja .nein .ja .ja = .besteht := by decide

end AustrianLawLean.ZPO.ZustaendigkeitSchiedsgericht592
