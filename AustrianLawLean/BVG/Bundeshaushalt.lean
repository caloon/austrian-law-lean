import AustrianLawLean.BVG.ParlamentOrganisation
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Bundeshaushalt: Finanzrahmen, Bundesfinanzgesetz, Zusatzmittel und Überschreitungen (Art 51 bis 51d B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 51 (`NOR40094603`), Art. 51a (`NOR40094604`), Art. 51b (`NOR40094606`), Art. 51c (`NOR40094607`), Art. 51d (`NOR40094608`).

Das Modul erfasst, was an Art 51 bis 51d eine Rechenregel hat: die Vorlagefristen (zehn Wochen), die vier Jahre des Rahmens, die Obergrenzen mit ihren Ausnahmen (2 vT bei Gefahr im Verzug, 10 vH im Verteidigungsfall), die Haushaltsführung ohne Bundesfinanzgesetz (Hälfte der Höchstbeträge), die Bindung, die Überschreitungen und die Berichtsfristen. Der Budgetausschuss ist im B-VG „der mit der Vorberatung von Bundesfinanzgesetzen betraute Ausschuss des Nationalrates“. Das Haushaltsrecht im Einzelnen (Bundeshaushaltsgesetz) ist hier nicht modelliert.

Zitate:
* **Art. 51 B-VG:**
  * Art 51 Abs 1: „Der Nationalrat beschließt das Bundesfinanzrahmengesetz sowie innerhalb dessen Grenzen das Bundesfinanzgesetz; den Beratungen ist der jeweilige Entwurf der Bundesregierung zugrunde zu legen.“
  * Art 51 Abs 2 Satz 1: „Die Bundesregierung hat dem Nationalrat jährlich spätestens bis zu einem in einem Bundesgesetz festgesetzten Zeitpunkt den Entwurf eines Bundesfinanzrahmengesetzes oder den Entwurf eines Bundesgesetzes, mit dem das Bundesfinanzrahmengesetz geändert wird, vorzulegen.“
  * Art 51 Abs 2 Satz 2: „Das Bundesfinanzrahmengesetz hat für das folgende Finanzjahr und die drei nächstfolgenden Finanzjahre Obergrenzen der vom Nationalrat im jeweiligen Bundesfinanzgesetz zu genehmigenden Mittelverwendung auf der Ebene von Rubriken sowie die Grundzüge des Personalplanes zu enthalten; ausgenommen hievon sind die Mittelverwendungen für die Rückzahlung von Finanzschulden und zur vorübergehenden Kassenstärkung eingegangene Geldverbindlichkeiten sowie die Mittelverwendungen infolge eines Kapitalaustausches bei Währungstauschverträgen.“
  * Art 51 Abs 2 Satz 3: „Für weitere Untergliederungen sind Obergrenzen für das folgende Finanzjahr und die drei nächstfolgenden Finanzjahre vorzusehen.“
  * Art 51 Abs 3 Satz 1: „Die Bundesregierung hat dem Nationalrat den Entwurf eines Bundesfinanzgesetzes für das folgende Finanzjahr spätestens zehn Wochen vor Beginn jenes Finanzjahres vorzulegen, für das ein Bundesfinanzgesetz beschlossen werden soll.“
  * Art 51 Abs 3 Satz 2: „Ausnahmsweise kann die Bundesregierung den Entwurf eines Bundesfinanzgesetzes auch für das folgende und das nächstfolgende Finanzjahr, nach Jahren getrennt, dem Nationalrat vorlegen.“
  * Art 51 Abs 4 Satz 1: „Wird ausnahmsweise ein Bundesfinanzgesetz für das folgende und das nächstfolgende Finanzjahr beschlossen, so ist in der zweiten Hälfte des folgenden Finanzjahres der Entwurf eines Bundesgesetzes, mit dem das Bundesfinanzgesetz geändert wird, von der Bundesregierung bis spätestens zehn Wochen vor Beginn des nächstfolgenden Finanzjahres dem Nationalrat vorzulegen.“
  * Art 51 Abs 4 Satz 2: „Die darin enthaltenen Änderungen des Bundesfinanzgesetzes haben sich jedenfalls auf das nächstfolgende Finanzjahr zu beziehen.“
  * Art 51 Abs 4 Satz 3: „Der Entwurf ist bis zum Ende des folgenden Finanzjahres vom Nationalrat in Verhandlung zu nehmen. Art. 51a Abs. 1 und 2 gilt sinngemäß.“
  * Art 51 Abs 5: „Das Bundesfinanzgesetz hat als Anlagen den Bundesvoranschlag und den Personalplan sowie weitere für die Haushaltsführung wesentliche Grundlagen zu enthalten.“
  * Art 51 Abs 6 Satz 1: „Für die Haushaltsführung des Bundes gilt:“
  * Art 51 Abs 6 Z 1: „Es dürfen die Obergrenzen der Rubriken des Bundesfinanzrahmengesetzes weder überschritten werden, noch darf zu einer solchen Überschreitung ermächtigt werden.“
  * Art 51 Abs 6 Z 2: „Es dürfen die Obergrenzen der durch ein Bundesgesetz gemäß Abs. 9 zu bestimmenden Untergliederungen des Bundesfinanzrahmengesetzes für das folgende Finanzjahr nicht überschritten werden noch darf zu einer solchen Überschreitung ermächtigt werden, es sei denn, es wird durch ein Bundesgesetz gemäß Abs. 9 vorgesehen, dass diese Obergrenzen mit Zustimmung des Bundesministers für Finanzen überschritten werden dürfen.“
  * Art 51 Abs 6 Schlussteil: „Wird ausnahmsweise ein Bundesfinanzgesetz für das folgende und nächstfolgende Finanzjahr beschlossen, sind die Bestimmungen der Z 2 mit der Maßgabe anzuwenden, dass die in Abs. 2 letzter Satz genannten Obergrenzen für das folgende und das nächstfolgende Finanzjahr gelten.“
  * Art 51 Abs 7 Satz 1: „Die Obergrenzen des Abs. 6 Z 1 und 2 können in folgenden Fällen überschritten werden:“
  * Art 51 Abs 7 Z 1 Satz 1: „Bei Gefahr im Verzug dürfen auf Grund einer Verordnung der Bundesregierung im Einvernehmen mit dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates unvorhersehbare und unabweisbare zusätzliche Mittel im Ausmaß von höchstens 2 vT der durch Bundesfinanzgesetz vorgesehenen Summe an Mittelverwendungen geleistet werden, wenn die Bedeckung sichergestellt ist.“
  * Art 51 Abs 7 Z 1 Satz 2: „Trifft der mit der Vorberatung von Bundesfinanzgesetzen betraute Ausschuss des Nationalrates innerhalb von zwei Wochen keine Entscheidung, so gilt das Einvernehmen als hergestellt.“
  * Art 51 Abs 7 Z 2 Satz 1: „Im Verteidigungsfall dürfen für Zwecke der umfassenden Landesverteidigung (Art. 9a) unabweisliche zusätzliche Mittel innerhalb eines Finanzjahres bis zur Höhe von insgesamt 10 vH der durch Bundesfinanzgesetz vorgesehenen Summe an Mittelverwendungen auf Grund einer Verordnung der Bundesregierung im Einvernehmen mit dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates geleistet werden.“
  * Art 51 Abs 7 Z 2 Satz 2: „Soweit die Bereitstellung solcher zusätzlicher Mittel nicht durch Mitteleinsparungen oder zusätzlich aufgebrachte Mittel sichergestellt werden kann, hat die Verordnung der Bundesregierung den Bundesminister für Finanzen zu ermächtigen, durch Eingehen oder Umwandlung von Finanzschulden für die erforderliche Mittelbereitstellung zu sorgen.“
  * Art 51 Abs 8: „Bei der Haushaltsführung des Bundes sind die Grundsätze der Wirkungsorientierung insbesondere auch unter Berücksichtigung des Ziels der tatsächlichen Gleichstellung von Frauen und Männern, der Transparenz, der Effizienz und der möglichst getreuen Darstellung der finanziellen Lage des Bundes zu beachten.“
  * Art 51 Abs 9 Satz 1: „Die näheren Bestimmungen über die Erstellung des Bundesfinanzrahmengesetzes, des Bundesfinanzgesetzes und über die sonstige Haushaltsführung des Bundes sind nach einheitlichen Grundsätzen entsprechend den Bestimmungen des Abs. 8 durch Bundesgesetz zu treffen.“
  * Art 51 Abs 9 Satz 2: „In diesem sind insbesondere zu regeln:“
  * Art 51 Abs 9 Z 1: „die Maßnahmen für eine wirkungsorientierte Verwaltung insbesondere auch unter Berücksichtigung des Ziels der tatsächlichen Gleichstellung von Frauen und Männern;“
  * Art 51 Abs 9 Z 2: „die Maßnahmen zur Sicherstellung der Transparenz einschließlich der Pflicht zur Erstattung von Berichten an den mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates;“
  * Art 51 Abs 9 Z 3: „Erstellung, Gliederung und Bindungswirkung des Bundesfinanzrahmengesetzes;“
  * Art 51 Abs 9 Z 4: „die Gliederung des Bundesvoranschlages;“
  * Art 51 Abs 9 Z 5: „die Bindungswirkung des Bundesfinanzgesetzes insbesondere in zeitlicher und betraglicher Hinsicht;“
  * Art 51 Abs 9 Z 6: „die Begründung von Vorbelastungen einschließlich der Voraussetzungen, bei deren Vorliegen Vorbelastungen einer Verordnung des Bundesministers für Finanzen im Einvernehmen mit dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates oder einer gesetzlichen Ermächtigung bedürfen;“
  * Art 51 Abs 9 Z 7: „die Bildung von positiven und negativen Haushaltsrücklagen;“
  * Art 51 Abs 9 Z 8: „Verfügungen über Bundesvermögen einschließlich der Voraussetzungen, bei deren Vorliegen Verfügungen über Bundesvermögen einer Verordnung des Bundesministers für Finanzen im Einvernehmen mit dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates oder einer gesetzlichen Ermächtigung bedürfen;“
  * Art 51 Abs 9 Z 9: „die Übernahme von Haftungen durch den Bund;“
  * Art 51 Abs 9 Z 10: „die Eingehung und Umwandlung von Verbindlichkeiten aus Geldmittelbeschaffungen, die nicht innerhalb desselben Finanzjahres getilgt werden, oder aus langfristigen Finanzierungen (Finanzschulden);“
  * Art 51 Abs 9 Z 11: „Anreiz- und Sanktionsmechanismen;“
  * Art 51 Abs 9 Z 12: „das Controlling;“
  * Art 51 Abs 9 Z 13: „die Mitwirkung des Rechnungshofes an der Ordnung des Rechnungswesens.“
* **Art. 51a B-VG:**
  * Art 51a Abs 1: „Hat die Bundesregierung dem Nationalrat nicht rechtzeitig (Art. 51 Abs. 2 und 3) den Entwurf eines Bundesfinanzrahmengesetzes oder eines Bundesfinanzgesetzes vorgelegt, so kann ein Entwurf eines Bundesfinanzrahmengesetzes oder eines Bundesfinanzgesetzes im Nationalrat auch durch Antrag seiner Mitglieder eingebracht werden.“
  * Art 51a Abs 2: „Legt die Bundesregierung den Entwurf eines Bundesfinanzrahmengesetzes oder eines Bundesfinanzgesetzes nach der Stellung eines solchen Antrages vor, so kann der Nationalrat beschließen, den jeweiligen Entwurf seinen Beratungen zugrunde zu legen.“
  * Art 51a Abs 3: „Hat der Nationalrat in einem Finanzjahr kein Bundesfinanzrahmengesetz beschlossen, so gelten die Obergrenzen des letzten Finanzjahres, für welches Obergrenzen festgelegt wurden, weiter.“
  * Art 51a Abs 4 Satz 1: „Hat der Nationalrat für ein Finanzjahr kein Bundesfinanzgesetz beschlossen und trifft er auch keine vorläufige Vorsorge durch Bundesgesetz, so ist der Bundeshaushalt nach den Bestimmungen des zuletzt beschlossenen Bundesfinanzgesetzes zu führen.“
  * Art 51a Abs 4 Satz 2: „Finanzschulden können dann nur bis zur Hälfte der jeweils vorgesehenen Höchstbeträge und kurzfristige Verpflichtungen zur vorübergehenden Kassenstärkung bis zur Höhe der jeweils vorgesehenen Höchstbeträge eingegangen werden.“
* **Art. 51b B-VG:**
  * Art 51b Abs 1: „Der Bundesminister für Finanzen hat dafür zu sorgen, dass bei der Haushaltsführung zuerst die fälligen Verpflichtungen abgedeckt und sodann die übrigen Mittelverwendungen getätigt werden, diese jedoch nur nach Maßgabe der Bedeckbarkeit und unter Beachtung der Grundsätze gemäß Art. 51 Abs. 8.“
  * Art 51b Abs 2 Satz 1: „Wenn es die Entwicklung des Bundeshaushaltes erfordert oder sich im Verlauf des Finanzjahres eine wesentliche Änderung der gesamtwirtschaftlichen Entwicklung abzeichnet, kann der Bundesminister für Finanzen zur Steuerung des Bundeshaushaltes mit Zustimmung der Bundesregierung oder auf Grund bundesfinanzgesetzlicher Ermächtigung einen bestimmten Anteil der im Bundesfinanzgesetz vorgesehenen Mittelverwendung binden, sofern dadurch die Erfüllung fälliger Verpflichtungen des Bundes nicht berührt wird.“
  * Art 51b Abs 2 Satz 2: „Er hat innerhalb von einem Monat nach Verfügung der Bindung dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates zu berichten.“
  * Art 51b Abs 3: „Der Bundesminister für Finanzen hat die Mitglieder der Bundesregierung und die übrigen haushaltsleitenden Organe regelmäßig über den Budgetvollzug zu informieren.“
* **Art. 51c B-VG:**
  * Art 51c Abs 1: „Mittelverwendungen, die im Bundesfinanzgesetz nicht vorgesehen sind oder die die vom Nationalrat genehmigten Mittelverwendungen überschreiten, dürfen im Rahmen der Haushaltsführung nur auf Grund bundesfinanzgesetzlicher Ermächtigung geleistet werden.“
  * Art 51c Abs 2 Satz 1: „Der Nationalrat kann im Bundesfinanzgesetz den Bundesminister für Finanzen ermächtigen, der Überschreitung der im Bundesfinanzgesetz vorgesehenen Mittelverwendungen zuzustimmen.“
  * Art 51c Abs 2 Satz 2: „Diese Ermächtigung darf nur erteilt werden, sofern die Überschreitung sachlich an Bedingungen geknüpft und ziffernmäßig bestimmt oder errechenbar ist.“
  * Art 51c Abs 2 Satz 3: „Darüber hinaus dürfen mit Zustimmung des Bundesministers für Finanzen Überschreitungen der im Bundesfinanzgesetz vorgesehenen Mittelverwendungen erfolgen, wenn diese“
  * Art 51c Abs 2 Z 1: „auf Grund einer gesetzlichen Verpflichtung,“
  * Art 51c Abs 2 Z 2: „aus einer bestehenden Finanzschuld oder auf Grund von Währungstauschverträgen oder“
  * Art 51c Abs 2 Z 3: „auf Grund einer bereits im Zeitpunkt des Inkrafttretens des Bundesfinanzgesetzes bestehenden sonstigen Verpflichtung“
  * Art 51c Abs 2 Schlussteil Satz 1: „erforderlich werden.“
  * Art 51c Abs 2 Schlussteil Satz 2: „Die Zustimmung auf Grund der Bestimmungen dieses Absatzes darf nur im Falle eines unvorhergesehenen Erfordernisses und nur insoweit erteilt werden, als die Bedeckung sichergestellt ist und die jeweils verbindlich geltenden Obergrenzen gemäß Art. 51 Abs. 2 und 6 für das jeweilige Finanzjahr nicht überschritten werden.“
  * Art 51c Abs 2 Schlussteil Satz 3: „Der Bundesminister für Finanzen kann die auf Grund der Bestimmungen dieses Absatzes erteilten Ermächtigungen zur Zustimmung zu Überschreitungen vorgesehener Mittelverwendungen – ausgenommen jene gemäß Z 2 – im Einvernehmen mit dem zuständigen haushaltsleitenden Organ an Leiter von Dienststellen übertragen, sofern dies für die Umsetzung einer wirkungsorientierten Verwaltung erforderlich ist.“
  * Art 51c Abs 3: „Der Bundesminister für Finanzen hat dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates über die gemäß Abs. 2 getroffenen Maßnahmen vierteljährlich zu berichten.“
* **Art. 51d B-VG:**
  * Art 51d Abs 1 Satz 1: „Die Mitwirkung des Nationalrates an der Haushaltsführung obliegt dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates.“
  * Art 51d Abs 1 Satz 2: „Dieser kann bestimmte Aufgaben einem ständigen Unterausschuss übertragen, dem auch die Mitwirkung an der Haushaltsführung obliegt, wenn der Nationalrat vom Bundespräsidenten gemäß Art. 29 Abs. 1 aufgelöst wird.“
  * Art 51d Abs 1 Satz 3: „Der mit der Vorberatung von Bundesfinanzgesetzen betraute Ausschuss und sein ständiger Unterausschuss sind auch außerhalb der Tagungen des Nationalrates (Art. 28) einzuberufen, wenn sich die Notwendigkeit dazu ergibt.“
  * Art 51d Abs 1 Satz 4: „Nähere Bestimmungen trifft das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
  * Art 51d Abs 2: „Weitere über Art. 51b Abs. 2 und 51c Abs. 3 hinausgehende Berichte sind dem mit der Vorberatung von Bundesfinanzgesetzen betrauten Ausschuss des Nationalrates nach Maßgabe besonderer bundesgesetzlicher Vorschriften zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (OGH, `ris.py judikatur`, je Artikel): Art 51, 51a, 51b, 51c und 51d ohne Treffer. VwGH und VfGH nicht abgefragt. Keine Rechtssätze, daher keine Rechtsprechungssätze.

## Spannungen

Keine belegten.

## Befunde

* **Zehn Wochen sind 70 Tage vor Beginn des Finanzjahres (`vorlageSpaetestens`, `vorlage_grenze`):** Der 70. Tag davor zählt noch dazu; Abs 3 und Abs 4 haben dieselbe Frist (`fristen_gleich`). Der Beginn des Finanzjahres steht nicht im B-VG.
* **Der Rahmen deckt vier Jahre ab (`rahmen_vier_jahre`):** das folgende und die drei nächstfolgenden Finanzjahre.
* **Die Grenzen der Zusatzmittel sind Promille und Prozent der Summe (`zusatzmittel_grenzen`):** 2 vT bei Gefahr im Verzug, 10 vH im Verteidigungsfall; Z 2 spricht von „insgesamt“ innerhalb eines Finanzjahres, Z 1 nicht (das Modell rechnet Z 1 je Verordnung, Annahme).
* **Das Einvernehmen gilt nach zwei Wochen ohne Entscheidung als hergestellt (`einvernehmen_grenzen`):** am 14. Tag steht es noch aus, ab dem 15. gilt es als hergestellt; ein ausstehendes Einvernehmen macht das Ergebnis offen, ein verweigertes entscheidet es.
* **Ohne Bundesfinanzgesetz gilt das zuletzt beschlossene, mit halbierten Schuldenhöchstbeträgen (`haushaltsgrundlage`, `schulden_grenzen`):** die vorläufige Vorsorge durch Bundesgesetz geht vor.
* **Die Zustimmung des Finanzministers nach Art 51c Abs 2 Satz 3 hängt an mehreren Voraussetzungen zugleich (`zustimmungMoeglich`):** unvorhergesehenes Erfordernis, Bedeckung und eingehaltene Obergrenzen; die Ermächtigung nach Z 2 kann nie auf Dienststellenleiter übertragen werden (`uebertragbar_beispiele`).
* **Bei Auflösung des Nationalrates durch den Bundespräsidenten wirkt der ständige Unterausschuss mit (Art 51d Abs 1 Satz 2):** der Baustein steht in `ParlamentOrganisation.mitwirkungNachPeriodenende`.

**Annahmen:** (1) Beträge in Cent, Fristen in Kalendertagen bzw. Monaten mit der Klemmregel von `Datum.plusMonate`; der letzte Tag der Frist zählt noch dazu. (2) „vT“ ist vom Tausend (Promille), „vH“ vom Hundert. (3) Wertungen (Gefahr im Verzug, unvorhersehbar und unabweisbar, Verteidigungsfall, unvorhergesehenes Erfordernis, Anlass einer Bindung) sind Eingaben. (4) Die Mitwirkung des Budgetausschusses (Art 51d Abs 1 Satz 1) ist Zuständigkeitszuweisung, nicht modelliert.

## Nicht modelliert

* @nicht-modelliert art51/abs3/satz2: Ausnahmeregel („kann“) für die Vorlage eines Entwurfs für zwei Finanzjahre, ohne Zahl oder Frist; die Fristen stehen in Satz 1 und Abs 4
* @nicht-modelliert art51/abs8: Grundsätze der Wirkungsorientierung, Transparenz, Effizienz und getreuen Darstellung als Programmnorm ohne Zahl, Frist oder prüfbare Voraussetzung
* @nicht-modelliert art51/abs9/satz1: Regelungsauftrag an den Bundesgesetzgeber (Haushaltsrecht); der Inhalt steht nicht im B-VG
* @nicht-modelliert art51/abs9/satz2: Einleitung der Aufzählung der zu regelnden Gegenstände; ohne eigene Rechenregel
* @nicht-modelliert art51/abs9/z1: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Maßnahmen für eine wirkungsorientierte Verwaltung); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z2: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Maßnahmen zur Sicherung der Transparenz und Berichtspflicht); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z3: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Erstellung, Gliederung und Bindungswirkung des Bundesfinanzrahmengesetzes); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z4: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Gliederung des Bundesvoranschlages); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z5: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Bindungswirkung des Bundesfinanzgesetzes); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z6: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Begründung von Vorbelastungen); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z7: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Bildung von Haushaltsrücklagen); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z8: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Verfügungen über Bundesvermögen); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z9: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Übernahme von Haftungen); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z10: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Eingehung und Umwandlung von Finanzschulden); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z11: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Anreiz- und Sanktionsmechanismen); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z12: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (das Controlling); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51/abs9/z13: Gegenstand des Regelungsauftrags an den Bundesgesetzgeber (Mitwirkung des Rechnungshofes an der Ordnung des Rechnungswesens); der Inhalt steht im Haushaltsrecht, nicht im B-VG
* @nicht-modelliert art51a/abs2: Befugnis des Nationalrates, den später vorgelegten Entwurf der Regierung seinen Beratungen zugrunde zu legen (Ermessen ohne Zahl, Frist oder Voraussetzung)
* @nicht-modelliert art51b/abs1: Pflicht des Bundesministers für Finanzen zur Rangordnung der Zahlungen (fällige Verpflichtungen zuerst, nach Maßgabe der Bedeckbarkeit); Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art51b/abs3: Informationspflicht des Bundesministers für Finanzen „regelmäßig“ ohne Zahl oder Frist
* @nicht-modelliert art51d/abs1/satz1: Zuweisung der Mitwirkung an der Haushaltsführung an den Budgetausschuss (Zuständigkeitszuweisung ohne Zahl, Frist oder Ausnahme)
* @nicht-modelliert art51d/abs1/satz3: Einberufung des Ausschusses auch außerhalb der Tagungen, wenn sich die Notwendigkeit ergibt: hängt allein an der Wertung Notwendigkeit, ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art51d/abs1/satz4: Verweis auf das Geschäftsordnungsgesetz für nähere Bestimmungen; der Inhalt steht nicht im B-VG
* @nicht-modelliert art51d/abs2: Verweis auf besondere bundesgesetzliche Vorschriften für weitere Berichte; der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Bundeshaushalt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton Verfeinerbar)

/-! ## Fristen und Umfang von Bundesfinanzrahmengesetz und Bundesfinanzgesetz (Art 51) -/

/-- Zehn Wochen sind 70 Tage (Art 51 Abs 3 und 4). -/
def vorlagefristTage : Nat := 70

/-- Der Tag, der `n` Tage vor `d` liegt. -/
def tageVor (d : Datum) (n : Nat) : Datum := Datum.ofTag (d.toTag - n)

/-- Art 51 Abs 3 Satz 1: Die Bundesregierung hat den Entwurf eines Bundesfinanzgesetzes spätestens zehn
    Wochen vor Beginn jenes Finanzjahres vorzulegen, für das es beschlossen werden soll. Der Beginn des
    Finanzjahres steht nicht im B-VG (Parameter `beginn`).
    @key art51/abs3/satz1 -/
def vorlageSpaetestens (beginn : Datum) : Datum := tageVor beginn vorlagefristTage

/-- Art 51 Abs 3 Satz 1: Ist die Vorlage rechtzeitig? Der 70. Tag vor dem Beginn zählt noch dazu.
    @key art51/abs3/satz1 -/
def vorlageRechtzeitig (beginn vorlage : Datum) : Bool := vorlage.le (vorlageSpaetestens beginn)

/-- Grenzfälle beidseitig für ein Finanzjahr ab 1. 1. 2027: Die Vorlage am 23. 10. 2026 (70. Tag
    davor) ist rechtzeitig, am 24. 10. 2026 nicht. -/
theorem vorlage_grenze :
    vorlageSpaetestens ⟨2027, 1, 1⟩ = ⟨2026, 10, 23⟩ ∧
    vorlageRechtzeitig ⟨2027, 1, 1⟩ ⟨2026, 10, 23⟩ = true ∧
    vorlageRechtzeitig ⟨2027, 1, 1⟩ ⟨2026, 10, 24⟩ = false := by
  decide +kernel

/-- Art 51 Abs 4 Satz 1: Wird ausnahmsweise ein Bundesfinanzgesetz für zwei Finanzjahre beschlossen, ist der
    Entwurf eines Änderungsgesetzes spätestens zehn Wochen vor Beginn des nächstfolgenden Finanzjahres
    vorzulegen (und zwar in der zweiten Hälfte des folgenden Finanzjahres): dieselbe Frist.
    @key art51/abs4/satz1 -/
def aenderungsentwurfRechtzeitig (beginnNaechstfolgendesJahr vorlage : Datum) : Bool :=
  vorlage.le (tageVor beginnNaechstfolgendesJahr vorlagefristTage)

/-- Die Fristen des Abs 3 und 4 sind dieselben. -/
theorem fristen_gleich (b v : Datum) : aenderungsentwurfRechtzeitig b v = vorlageRechtzeitig b v := rfl

/-- Art 51 Abs 4 Satz 2: Die Änderungen haben sich jedenfalls auf das nächstfolgende Finanzjahr zu
    beziehen: Dieses muss unter den betroffenen Finanzjahren sein (weitere sind nicht ausgeschlossen).
    @key art51/abs4/satz2 -/
def bezugAufNaechstfolgendes (betroffeneJahre : List Nat) (folgendesJahr : Nat) : Bool :=
  betroffeneJahre.contains (folgendesJahr + 1)

/-- Grenzfälle: Mit dem nächstfolgenden Jahr (2028 bei folgendem Jahr 2027) ist es in Ordnung, nur mit dem
    folgenden Jahr nicht. -/
theorem bezug_beispiele :
    bezugAufNaechstfolgendes [2028] 2027 = true ∧ bezugAufNaechstfolgendes [2027, 2028] 2027 = true ∧
    bezugAufNaechstfolgendes [2027] 2027 = false := by
  decide

/-- Art 51 Abs 4 Satz 3: Der Entwurf ist bis zum Ende des folgenden Finanzjahres vom Nationalrat in Verhandlung
    zu nehmen (der letzte Tag des Finanzjahres zählt noch dazu). Die sinngemäße Geltung von Art 51a Abs 1
    und 2 steht bei `initiativrechtDerMitglieder`.
    @key art51/abs4/satz3 -/
def inVerhandlungGenommen (ende verhandlungsbeginn : Datum) : Bool := verhandlungsbeginn.le ende

/-- Grenzfälle: Verhandlung am letzten Tag des Finanzjahres ist rechtzeitig, am Tag danach nicht. -/
theorem verhandlung_grenze :
    inVerhandlungGenommen ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ = true ∧
    inVerhandlungGenommen ⟨2027, 12, 31⟩ ⟨2028, 1, 1⟩ = false := by
  decide

/-- Art 51 Abs 2 Satz 2 und 3: Die Obergrenzen gelten für das folgende Finanzjahr und die drei
    nächstfolgenden (vier Finanzjahre), auf der Ebene von Rubriken und für weitere Untergliederungen.
    @key art51/abs2/satz2
    @key art51/abs2/satz3 -/
def rahmenJahre (folgendesJahr : Nat) : List Nat :=
  [folgendesJahr, folgendesJahr + 1, folgendesJahr + 2, folgendesJahr + 3]

/-- Der Rahmen umfasst genau vier Jahre, das folgende und die drei nächstfolgenden. -/
theorem rahmen_vier_jahre (j : Nat) :
    (rahmenJahre j).length = 4 ∧ j ∈ rahmenJahre j ∧ j + 3 ∈ rahmenJahre j ∧ j + 4 ∉ rahmenJahre j := by
  simp [rahmenJahre]

/-- Art 51 Abs 2 Satz 1: Die Bundesregierung hat den Entwurf eines Bundesfinanzrahmengesetzes jährlich
    spätestens bis zu einem in einem Bundesgesetz festgesetzten Zeitpunkt (`stichtag`, steht nicht im
    B-VG) vorzulegen; der Stichtag zählt noch dazu.
    @key art51/abs2/satz1 -/
def rahmenVorlageRechtzeitig (stichtag vorlage : Datum) : Bool := vorlage.le stichtag

/-- Grenzfälle. -/
theorem rahmenvorlage_grenze :
    rahmenVorlageRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 4, 30⟩ = true ∧
    rahmenVorlageRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 5, 1⟩ = false := by
  decide

/-- Art 51 Abs 5: Das Bundesfinanzgesetz hat als Anlagen den Bundesvoranschlag und den Personalplan sowie
    weitere für die Haushaltsführung wesentliche Grundlagen zu enthalten (`weitere` ist eine Wertung). Fehlt
    eine der beiden genannten Anlagen, fehlt es feststehend.
    @key art51/abs5 -/
def anlagenVollstaendig (voranschlag personalplan : Bool) (weitere : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool voranschlag) (Wertung.und (Wertung.ofBool personalplan) weitere)

/-- Grenzfälle: Fehlt eine Pflichtanlage, ist es `nein`, auch wenn die weiteren offen sind. -/
theorem anlagen_beispiele :
    anlagenVollstaendig true true .ja = .ja ∧ anlagenVollstaendig true true .offen = .offen ∧
    anlagenVollstaendig false true .offen = .nein ∧ anlagenVollstaendig true false .ja = .nein := by
  decide

/-- **Satz (Monotonie).** -/
theorem anlagen_monoton (v p : Bool) : Monoton (fun w : Wertung => anlagenVollstaendig v p w) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) h)

/-! ## Obergrenzen und Haushaltsführung (Art 51 Abs 6 bis 7) -/

/-- Art 51 Abs 1 und Abs 6 Z 1: Die Obergrenzen der Rubriken des Bundesfinanzrahmengesetzes dürfen weder
    überschritten werden noch darf zu einer solchen Überschreitung ermächtigt werden (`obergrenze` und
    `mittelverwendung` in Cent; das Bundesfinanzgesetz bewegt sich innerhalb der Grenzen des
    Rahmengesetzes).
    @key art51/abs1
    @key art51/abs6/satz1
    @key art51/abs6/z1 -/
def rubrikEingehalten (obergrenze mittelverwendung : Nat) (ermaechtigtZurUeberschreitung : Bool) : Bool :=
  decide (mittelverwendung ≤ obergrenze) && !ermaechtigtZurUeberschreitung

/-- Grenzfälle beidseitig: Genau die Obergrenze ist erlaubt, ein Cent mehr nicht; die Ermächtigung zur
    Überschreitung verletzt die Regel auch dann, wenn nichts überschritten wird. -/
theorem rubrik_grenze :
    rubrikEingehalten 1000 1000 false = true ∧ rubrikEingehalten 1000 1001 false = false ∧
    rubrikEingehalten 1000 500 true = false := by
  decide

/-- Art 51 Abs 6 Z 2 (und Schlussteil): Die Obergrenzen der Untergliederungen für das folgende Finanzjahr
    dürfen nicht überschritten werden und es darf nicht zu einer Überschreitung ermächtigt werden, es sei
    denn, ein Bundesgesetz nach Abs 9 sieht vor, dass sie mit Zustimmung des Bundesministers für Finanzen
    überschritten werden dürfen (`ueberschreitungMitZustimmungVorgesehen`); dann hängt es an der Zustimmung.
    @key art51/abs6/z2
    @key art51/abs6/s1 -/
def untergliederungEingehalten (obergrenze mittelverwendung : Nat) (ermaechtigtZurUeberschreitung : Bool)
    (ueberschreitungMitZustimmungVorgesehen zustimmungDesFinanzministers : Bool) : Bool :=
  if decide (mittelverwendung ≤ obergrenze) then !ermaechtigtZurUeberschreitung || ueberschreitungMitZustimmungVorgesehen
  else ueberschreitungMitZustimmungVorgesehen && zustimmungDesFinanzministers

/-- Grenzfälle: Ohne gesetzliche Vorsehung ist jede Überschreitung verboten; mit Vorsehung genügt die
    Zustimmung des Finanzministers. -/
theorem untergliederung_grenzen :
    untergliederungEingehalten 1000 1001 false false true = false ∧
    untergliederungEingehalten 1000 1001 false true false = false ∧
    untergliederungEingehalten 1000 1001 false true true = true ∧
    untergliederungEingehalten 1000 1000 false false false = true ∧
    untergliederungEingehalten 1000 900 true false false = false := by
  decide

/-- Einvernehmen mit dem Budgetausschuss des Nationalrates. -/
inductive Einvernehmen where
  /-- Hergestellt: der Ausschuss hat zugestimmt oder keine Entscheidung getroffen (Art 51 Abs 7 Z 1 Satz 2). -/
  | hergestellt
  /-- Nicht hergestellt: der Ausschuss hat verweigert. -/
  | nichtHergestellt
  /-- Noch offen: keine Entscheidung und die Frist von zwei Wochen läuft noch. -/
  | ausstehend
  deriving DecidableEq, Repr

/-- Art 51 Abs 7 Z 1 Satz 2: Trifft der Ausschuss innerhalb von zwei Wochen keine Entscheidung, gilt das
    Einvernehmen als hergestellt. `entscheidung`: `some true` Zustimmung, `some false` Verweigerung, `none`
    keine Entscheidung; `tageSeitBefassung`: vergangene Tage. Die Entscheidung gilt auch nach Ablauf der
    Frist (keine Aussage dazu, ob eine späte Verweigerung wirkt; Modell: die Verweigerung innerhalb der
    Frist wirkt).
    @key art51/abs7/z1/satz2 -/
def einvernehmen (entscheidung : Option Bool) (tageSeitBefassung : Nat) : Einvernehmen :=
  match entscheidung with
  | some true => .hergestellt
  | some false => .nichtHergestellt
  | none => if 14 < tageSeitBefassung then .hergestellt else .ausstehend

/-- Grenzfälle beidseitig: Am 14. Tag ohne Entscheidung steht es noch aus, am 15. gilt es als hergestellt. -/
theorem einvernehmen_grenzen :
    einvernehmen none 14 = .ausstehend ∧ einvernehmen none 15 = .hergestellt ∧
    einvernehmen (some true) 3 = .hergestellt ∧ einvernehmen (some false) 20 = .nichtHergestellt := by
  decide

instance : Verfeinerbar Einvernehmen := Verfeinerbar.flach Einvernehmen.ausstehend

/-- Die Wertung des Einvernehmens: hergestellt `ja`, nicht hergestellt `nein`, ausstehend `offen`. -/
def Einvernehmen.wertung : Einvernehmen → Wertung
  | .hergestellt => .ja
  | .nichtHergestellt => .nein
  | .ausstehend => .offen

/-- Art 51 Abs 7 Z 1: Bei Gefahr im Verzug dürfen auf Grund einer Verordnung der Bundesregierung im
    Einvernehmen mit dem Budgetausschuss unvorhersehbare und unabweisbare zusätzliche Mittel im Ausmaß von
    höchstens 2 vT der im Bundesfinanzgesetz vorgesehenen Summe geleistet werden, wenn die Bedeckung
    sichergestellt ist. `gefahrImVerzug` und `unvorhersehbarUnabweisbar` sind Wertungen, `summe` und `zusatz`
    in Cent. Eine feststehende Überschreitung der Grenze oder fehlende Bedeckung schlägt offene Wertungen.
    Annahme: Die 2 vT gelten je Verordnung; der Wortlaut nennt keine Summierung (anders als Z 2: „insgesamt“).
    @key art51/abs7/satz1
    @key art51/abs7/z1/satz1 -/
def zusatzmittelBeiGefahr (gefahrImVerzug unvorhersehbarUnabweisbar : Wertung) (bedeckung verordnung : Bool)
    (e : Einvernehmen) (summe zusatz : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (1000 * zusatz ≤ 2 * summe) && bedeckung && verordnung))
    (Wertung.und gefahrImVerzug (Wertung.und unvorhersehbarUnabweisbar e.wertung))

/-- Art 51 Abs 7 Z 2 Satz 1: Im Verteidigungsfall dürfen für Zwecke der umfassenden Landesverteidigung
    unabweisliche zusätzliche Mittel innerhalb eines Finanzjahres bis zur Höhe von insgesamt 10 vH der
    vorgesehenen Summe auf Grund einer Verordnung der Bundesregierung im Einvernehmen mit dem Budgetausschuss
    geleistet werden (`bisher` bereits geleistete Zusatzmittel, `neu` die weiteren).
    @key art51/abs7/z2/satz1 -/
def zusatzmittelImVerteidigungsfall (verteidigungsfall unabweislich : Wertung) (verordnung : Bool)
    (e : Einvernehmen) (summe bisher neu : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (10 * (bisher + neu) ≤ summe) && verordnung))
    (Wertung.und verteidigungsfall (Wertung.und unabweislich e.wertung))

/-- Grenzfälle beidseitig bei einer Summe von 1 000 000 Cent: Z 1 erlaubt höchstens 2 000 Cent (2 vT), 2 001
    nicht; Z 2 erlaubt insgesamt 100 000 Cent (10 vH), 100 001 nicht; fehlende Bedeckung bzw. verweigertes
    Einvernehmen schlägt offene Wertungen; ausstehendes Einvernehmen macht es offen. -/
theorem zusatzmittel_grenzen :
    zusatzmittelBeiGefahr .ja .ja true true .hergestellt 1000000 2000 = .ja ∧
    zusatzmittelBeiGefahr .ja .ja true true .hergestellt 1000000 2001 = .nein ∧
    zusatzmittelBeiGefahr .offen .offen false true .hergestellt 1000000 100 = .nein ∧
    zusatzmittelBeiGefahr .ja .ja true true .nichtHergestellt 1000000 100 = .nein ∧
    zusatzmittelBeiGefahr .ja .ja true true .ausstehend 1000000 100 = .offen ∧
    zusatzmittelBeiGefahr .offen .ja true true .hergestellt 1000000 100 = .offen ∧
    zusatzmittelImVerteidigungsfall .ja .ja true .hergestellt 1000000 60000 40000 = .ja ∧
    zusatzmittelImVerteidigungsfall .ja .ja true .hergestellt 1000000 60000 40001 = .nein ∧
    zusatzmittelImVerteidigungsfall .ja .ja false .hergestellt 1000000 0 100 = .nein := by
  decide

/-- Art 51 Abs 7 Z 2 Satz 2: Soweit die Bereitstellung nicht durch Mitteleinsparungen oder zusätzlich
    aufgebrachte Mittel sichergestellt werden kann, hat die Verordnung den Bundesminister für Finanzen zu
    ermächtigen, durch Eingehen oder Umwandlung von Finanzschulden für die Mittelbereitstellung zu sorgen.
    @key art51/abs7/z2/satz2 -/
def finanzschuldenErmaechtigungNoetig (durchEinsparungenOderZusatzmittelGedeckt : Bool) : Bool :=
  !durchEinsparungenOderZusatzmittelGedeckt

/-- Beide Ausgänge. -/
theorem schuldenermaechtigung_beispiele :
    finanzschuldenErmaechtigungNoetig false = true ∧ finanzschuldenErmaechtigungNoetig true = false := by
  decide

/-! ## Fehlendes Bundesfinanzgesetz (Art 51a) -/

/-- Art 51a Abs 1 (und Art 51 Abs 4 Satz 3 sinngemäß): Hat die Bundesregierung den Entwurf nicht rechtzeitig
    vorgelegt, kann er auch durch Antrag von Mitgliedern des Nationalrates eingebracht werden (`ja`). Wurde
    rechtzeitig vorgelegt, sagt Art 51a Abs 1 nichts (`offen`; Art 41 Abs 1 gilt allgemein).
    @key art51a/abs1 -/
def initiativrechtDerMitglieder (regierungRechtzeitig : Bool) : Wertung :=
  if regierungRechtzeitig then .offen else .ja

/-- Beide Ausgänge. -/
theorem initiativrecht_beispiele :
    initiativrechtDerMitglieder false = .ja ∧ initiativrechtDerMitglieder true = .offen := by decide

/-- Art 51a Abs 3: Hat der Nationalrat in einem Finanzjahr kein Bundesfinanzrahmengesetz beschlossen, gelten
    die Obergrenzen des letzten Finanzjahres, für welches Obergrenzen festgelegt wurden, weiter
    (`beschlossen`: die neuen Obergrenzen, falls beschlossen).
    @key art51a/abs3 -/
def geltendeObergrenze (beschlossen : Option Nat) (letzte : Nat) : Nat := beschlossen.getD letzte

/-- Mit Beschluss gelten die neuen, ohne die letzten Obergrenzen. -/
theorem obergrenze_beispiele :
    geltendeObergrenze (some 500) 400 = 500 ∧ geltendeObergrenze none 400 = 400 := by decide

/-- Grundlage der Haushaltsführung. -/
inductive Haushaltsgrundlage where
  /-- Ein für das Finanzjahr beschlossenes Bundesfinanzgesetz. -/
  | beschlossenesGesetz
  /-- Eine vorläufige Vorsorge durch Bundesgesetz. -/
  | vorlaeufigeVorsorge
  /-- Das zuletzt beschlossene Bundesfinanzgesetz (Art 51a Abs 4 Satz 1). -/
  | zuletztBeschlossenesGesetz
  deriving DecidableEq, Repr

/-- Art 51a Abs 4 Satz 1: Hat der Nationalrat für ein Finanzjahr kein Bundesfinanzgesetz beschlossen und
    trifft er auch keine vorläufige Vorsorge durch Bundesgesetz, ist der Bundeshaushalt nach dem zuletzt
    beschlossenen Bundesfinanzgesetz zu führen.
    @key art51a/abs4/satz1 -/
def haushaltsgrundlage (gesetzBeschlossen vorlaeufigeVorsorge : Bool) : Haushaltsgrundlage :=
  if gesetzBeschlossen then .beschlossenesGesetz
  else if vorlaeufigeVorsorge then .vorlaeufigeVorsorge else .zuletztBeschlossenesGesetz

/-- Alle drei Ausgänge. -/
theorem haushaltsgrundlage_beispiele :
    haushaltsgrundlage true false = .beschlossenesGesetz ∧
    haushaltsgrundlage false true = .vorlaeufigeVorsorge ∧
    haushaltsgrundlage false false = .zuletztBeschlossenesGesetz := by decide

/-- Art 51a Abs 4 Satz 2: In diesem Fall können Finanzschulden nur bis zur Hälfte der jeweils
    vorgesehenen Höchstbeträge eingegangen werden, kurzfristige Verpflichtungen zur vorübergehenden
    Kassenstärkung bis zur Höhe der Höchstbeträge (alle Beträge in Cent).
    @key art51a/abs4/satz2 -/
def schuldenGrenzeEingehalten (hoechstbetragFinanzschulden finanzschulden hoechstbetragKassenstaerke kassenstaerke : Nat) : Bool :=
  decide (2 * finanzschulden ≤ hoechstbetragFinanzschulden) && decide (kassenstaerke ≤ hoechstbetragKassenstaerke)

/-- Grenzfälle beidseitig: Die Hälfte von 1000 Cent (500) ist erlaubt, 501 nicht; die Kassenstärke bis
    zum vollen Höchstbetrag. -/
theorem schulden_grenzen :
    schuldenGrenzeEingehalten 1000 500 200 200 = true ∧ schuldenGrenzeEingehalten 1000 501 200 200 = false ∧
    schuldenGrenzeEingehalten 1000 500 200 201 = false := by
  decide

/-! ## Steuerung des Haushalts (Art 51b und 51c) -/

/-- Art 51b Abs 2 Satz 1: Der Bundesminister für Finanzen kann einen bestimmten Anteil der Mittelverwendung
    binden, wenn es die Entwicklung des Bundeshaushaltes erfordert oder sich eine wesentliche Änderung der
    gesamtwirtschaftlichen Entwicklung abzeichnet (`anlass`, Wertung), mit Zustimmung der Bundesregierung oder
    auf Grund bundesfinanzgesetzlicher Ermächtigung, sofern dadurch die Erfüllung fälliger Verpflichtungen
    nicht berührt wird. Eine feststehend fehlende Voraussetzung schlägt einen offenen Anlass.
    @key art51b/abs2/satz1 -/
def bindungMoeglich (anlass : Wertung) (zustimmungOderErmaechtigung beruehrtFaelligeVerpflichtungen : Bool) : Wertung :=
  Wertung.und anlass (Wertung.ofBool (zustimmungOderErmaechtigung && !beruehrtFaelligeVerpflichtungen))

/-- Grenzfälle. -/
theorem bindung_beispiele :
    bindungMoeglich .ja true false = .ja ∧ bindungMoeglich .ja false false = .nein ∧
    bindungMoeglich .ja true true = .nein ∧ bindungMoeglich .offen true false = .offen ∧
    bindungMoeglich .offen false false = .nein := by decide

/-- **Satz (Monotonie).** -/
theorem bindung_monoton (z b : Bool) : Monoton (fun w : Wertung => bindungMoeglich w z b) := by
  intro w w' h
  exact Wertung.und_mono h (Wertung.verfeinert_refl _)

/-- Art 51b Abs 2 Satz 2: Der Bundesminister für Finanzen hat innerhalb von einem Monat nach Verfügung der
    Bindung dem Budgetausschuss zu berichten (Monatsfrist mit Klemmregel, `Datum.plusMonate`; der letzte Tag
    zählt noch dazu).
    @key art51b/abs2/satz2 -/
def bindungsberichtRechtzeitig (verfuegung bericht : Datum) : Bool := bericht.le (verfuegung.plusMonate 1)

/-- Grenzfälle: Verfügung am 31. 1. 2026: Bericht bis 28. 2. 2026 (Klemmregel) rechtzeitig, am 1. 3. 2026 nicht. -/
theorem bindungsbericht_grenzen :
    bindungsberichtRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = true ∧
    bindungsberichtRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = false ∧
    bindungsberichtRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = true ∧
    bindungsberichtRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = false := by
  decide +kernel

/-- Art 51c Abs 1: Mittelverwendungen, die im Bundesfinanzgesetz nicht vorgesehen sind oder die genehmigten
    Mittelverwendungen überschreiten, dürfen im Rahmen der Haushaltsführung nur auf Grund
    bundesfinanzgesetzlicher Ermächtigung geleistet werden. Hier: ob die Mittelverwendung im Rahmen der
    genehmigten Mittel bleibt oder einer Ermächtigung bedarf (Beträge in Cent).
    @key art51c/abs1 -/
def ermaechtigungNoetig (genehmigt verwendung : Nat) : Bool := decide (genehmigt < verwendung)

/-- Grenzfälle beidseitig. -/
theorem ermaechtigung_noetig_grenzen :
    ermaechtigungNoetig 1000 1000 = false ∧ ermaechtigungNoetig 1000 1001 = true := by decide

/-- Art 51c Abs 2 Satz 1 und 2: Der Nationalrat kann im Bundesfinanzgesetz den Bundesminister für Finanzen
    ermächtigen, der Überschreitung zuzustimmen; die Ermächtigung darf nur erteilt werden, sofern die
    Überschreitung sachlich an Bedingungen geknüpft und ziffernmäßig bestimmt oder errechenbar ist.
    @key art51c/abs2/satz1
    @key art51c/abs2/satz2 -/
def ermaechtigungDarfErteiltWerden (anBedingungenGeknuepft zifferMaessigBestimmtOderErrechenbar : Bool) : Bool :=
  anBedingungenGeknuepft && zifferMaessigBestimmtOderErrechenbar

/-- Beide Voraussetzungen sind nötig. -/
theorem ermaechtigung_voraussetzungen :
    ermaechtigungDarfErteiltWerden true true = true ∧ ermaechtigungDarfErteiltWerden true false = false ∧
    ermaechtigungDarfErteiltWerden false true = false := by decide

/-- Gründe, aus denen eine Überschreitung ohne Ermächtigung mit Zustimmung des Finanzministers erfolgen
    darf (Art 51c Abs 2 Satz 3 Z 1 bis 3). -/
inductive Ueberschreitungsgrund where
  /-- Z 1: auf Grund einer gesetzlichen Verpflichtung. -/
  | gesetzlicheVerpflichtung
  /-- Z 2: aus einer bestehenden Finanzschuld oder auf Grund von Währungstauschverträgen. -/
  | finanzschuldOderWaehrungstausch
  /-- Z 3: auf Grund einer bereits bei Inkrafttreten des Bundesfinanzgesetzes bestehenden sonstigen
      Verpflichtung. -/
  | bestehendeVerpflichtung
  /-- Ein anderer Grund: Art 51c Abs 2 Satz 3 nennt ihn nicht. -/
  | anderer
  deriving DecidableEq, Repr

/-- Art 51c Abs 2 Satz 3 und Schlussteil: Darüber hinaus dürfen mit Zustimmung des Bundesministers für
    Finanzen Überschreitungen erfolgen, wenn sie aus einem der drei Gründe erforderlich werden; die
    Zustimmung darf nur im Falle eines unvorhergesehenen Erfordernisses (Wertung) und nur erteilt werden, soweit
    die Bedeckung sichergestellt ist und die verbindlichen Obergrenzen nach Art 51 Abs 2 und 6 nicht
    überschritten werden. Bei einem anderen Grund sagt der Satz nichts (`offen`).
    @key art51c/abs2/satz3
    @key art51c/abs2/z1
    @key art51c/abs2/z2
    @key art51c/abs2/z3
    @key art51c/abs2/s1/satz1
    @key art51c/abs2/s1/satz2 -/
def zustimmungMoeglich (g : Ueberschreitungsgrund) (unvorhergesehen : Wertung) (bedeckung obergrenzenEingehalten : Bool) :
    Wertung :=
  match g with
  | .anderer => .offen
  | _ => Wertung.und (Wertung.ofBool (bedeckung && obergrenzenEingehalten)) unvorhergesehen

/-- Grenzfälle. -/
theorem zustimmung_beispiele :
    zustimmungMoeglich .gesetzlicheVerpflichtung .ja true true = .ja ∧
    zustimmungMoeglich .gesetzlicheVerpflichtung .ja false true = .nein ∧
    zustimmungMoeglich .gesetzlicheVerpflichtung .ja true false = .nein ∧
    zustimmungMoeglich .bestehendeVerpflichtung .offen true true = .offen ∧
    zustimmungMoeglich .bestehendeVerpflichtung .offen false true = .nein ∧
    zustimmungMoeglich .anderer .ja true true = .offen := by decide

/-- Art 51c Abs 2 Schlussteil Satz 3: Der Bundesminister für Finanzen kann die Ermächtigungen zur Zustimmung
    zu Überschreitungen, ausgenommen die nach Z 2, im Einvernehmen mit dem zuständigen haushaltsleitenden
    Organ an Leiter von Dienststellen übertragen, sofern dies für die Umsetzung einer wirkungsorientierten
    Verwaltung erforderlich ist (Wertung). Die Ermächtigung nach Z 2 kann nie übertragen werden (`nein`).
    @key art51c/abs2/s1/satz3 -/
def uebertragbar (g : Ueberschreitungsgrund) (einvernehmenMitHaushaltsleitendemOrgan : Bool)
    (erforderlich : Wertung) : Wertung :=
  match g with
  | .finanzschuldOderWaehrungstausch => .nein
  | .anderer => .offen
  | _ => Wertung.und (Wertung.ofBool einvernehmenMitHaushaltsleitendemOrgan) erforderlich

/-- Grenzfälle: Z 2 ist ausgenommen, auch bei Einvernehmen und Erforderlichkeit. -/
theorem uebertragbar_beispiele :
    uebertragbar .finanzschuldOderWaehrungstausch true .ja = .nein ∧
    uebertragbar .gesetzlicheVerpflichtung true .ja = .ja ∧
    uebertragbar .gesetzlicheVerpflichtung false .ja = .nein ∧
    uebertragbar .bestehendeVerpflichtung true .offen = .offen ∧
    uebertragbar .anderer true .ja = .offen := by decide

/-- Art 51c Abs 3: Der Bundesminister für Finanzen hat dem Budgetausschuss über die nach Abs 2 getroffenen
    Maßnahmen vierteljährlich zu berichten (drei Monate nach dem letzten Bericht, mit Klemmregel; der letzte
    Tag zählt noch dazu).
    @key art51c/abs3 -/
def vierteljahresberichtRechtzeitig (letzterBericht bericht : Datum) : Bool :=
  bericht.le (letzterBericht.plusMonate 3)

/-- Grenzfälle: Nach dem Bericht vom 15. 1. 2026 ist der 15. 4. 2026 rechtzeitig, der 16. 4. nicht. -/
theorem vierteljahresbericht_grenzen :
    vierteljahresberichtRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true ∧
    vierteljahresberichtRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by
  decide +kernel

/-- Der Rahmen ist genau die Liste der vier Jahre. -/
theorem rahmenJahre_genau (j : Nat) : rahmenJahre j = [j, j + 1, j + 2, j + 3] := rfl

/-- Das Vertauschen der Argumente der Kleene-Und-Verknüpfung ändert nichts. -/
theorem und_vertauschbar (a b : Wertung) : Wertung.und a b = Wertung.und b a := by
  cases a <;> cases b <;> rfl

/-- Z 2 verlangt alle Voraussetzungen zugleich: Jede einzelne offene oder verneinte Voraussetzung schlägt
    durch, auch wenn die anderen erfüllt sind. -/
theorem verteidigungsfall_alle_noetig :
    zusatzmittelImVerteidigungsfall .ja .ja true .hergestellt 1000000 0 100 = .ja ∧
    zusatzmittelImVerteidigungsfall .nein .ja true .hergestellt 1000000 0 100 = .nein ∧
    zusatzmittelImVerteidigungsfall .offen .ja true .hergestellt 1000000 0 100 = .offen ∧
    zusatzmittelImVerteidigungsfall .ja .nein true .hergestellt 1000000 0 100 = .nein ∧
    zusatzmittelImVerteidigungsfall .ja .offen true .hergestellt 1000000 0 100 = .offen ∧
    zusatzmittelImVerteidigungsfall .ja .ja false .hergestellt 1000000 0 100 = .nein := by
  decide

end AustrianLawLean.BVG.Bundeshaushalt
