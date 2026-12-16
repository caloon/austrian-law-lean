import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Betriebskosten; Umstellung der Verteilungsschlüssel (§§ 47, 48, 49, 49a, 49b, 49c MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 47 (`NOR12032537`), § 48 (`NOR12032538`), § 49 (`NOR40008335`), § 49a (`NOR12037230`), § 49b (`NOR40048042`), § 49c (`NOR40008336`).

Zitate:
* **§ 47 MRG:**
  * § 47 Abs 1: „Die vor dem Inkrafttreten dieses Bundesgesetzes auf Grund der bisherigen Vorschriften fällig gewordenen Betriebskosten dürfen nach Maßgabe der bisherigen Vorschriften eingehoben werden.“
  * § 47 Abs 2 Satz 1: „Die bei Inkrafttreten dieses Bundesgesetzes für die Berechnung des Anteiles an den Betriebskosten oder besonderen Aufwendungen maßgebenden Verteilungsschlüssel darf der Vermieter bis 31. Dezember 1983 anwenden.“
  * § 47 Abs 2 Satz 2: „Eine frühere Umstellung auf die in § 17 geregelte Verteilung hat jedenfalls zu erfolgen, wenn vor diesem Zeitpunkt“
  * § 47 Abs 2 Z 1: „eine Erhöhung der Hauptmietzinse nach den §§ 18 und 19 bewilligt oder“
  * § 47 Abs 2 Z 2: „ein Erhaltungsbeitrag nach § 45 eingehoben wird.“
* **§ 48 MRG:**
  * § 48 Abs 1 Satz 1: „Die im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bei Gericht (der Gemeinde, § 39) anhängigen Verfahren sind nach den bisher in Geltung gestandenen Vorschriften durchzuführen.“
  * § 48 Abs 1 Satz 2: „Wird auf Grund einer Entscheidung über eine Mietzinserhöhung nach § 7, § 28 Abs. 2 des Mietengesetzes innerhalb eines Jahres nach dem Inkrafttreten dieses Bundesgesetzes bei Gericht (der Gemeinde, § 39) das Verfahren über die Mietzinserhöhung der Höhe nach eingeleitet, so ist auch dieses Verfahren nach den bisherigen Vorschriften durchzuführen.“
  * § 48 Abs 2 Satz 1: „Der Vermieter ist berechtigt, die im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes nach § 7, § 28 Abs. 2 oder 3 des Mietengesetzes oder § 2 des Zinsstoppgesetzes erhöhten Hauptmietzinse bis zum Ablauf der seinerzeit bewilligten Laufzeit einzuheben.“
  * § 48 Abs 2 Satz 2: „Das gleiche gilt für die Mietzinserhöhungen, die nach Abs. 1 bewilligt werden.“
* **§ 49 MRG:**
  * § 49 Abs 1 Satz 1: „Für die Mietverträge über die Exerzier-, Schieß- und sonstigen Übungsplätze des Bundesheeres, die bei Inkrafttreten dieses Bundesgesetzes bereits bestanden haben, gelten die Kündigungsbeschränkungen des § 30.“
  * § 49 Abs 1 Satz 2: „Insoweit für andere Mietverträge, die dem Geltungsbereich dieses Bundesgesetzes (§ 1) nicht unterliegen, vor dem Inkrafttreten dieses Bundesgesetzes die Kündigungsbeschränkungen des § 19 des Mietengesetzes anzuwenden waren, gelten die §§ 19 bis 23 des Mietengesetzes bis zum 31. Dezember 1988 weiter.“
  * § 49 Abs 1 Satz 3: „Für solche Mietverhältnisse gilt:“
  * § 49 Abs 1 Z 1: „Der Bundesminister für Justiz kann für bestimmte Bundesländer für die Zeit bis längstens 31. Dezember 1990 durch Verordnung für gemietete Grundflächen, die als Sportstätten, Kinderspielplätze oder Verkehrsübungsplätze für Kinder verwendet werden, Regelungen treffen, die den §§ 19 bis 23 des Mietengesetzes entsprechen, wenn nach Anhörung des Landeshauptmannes feststeht, daß im Land Maßnahmen der Raumordnung zur Erhaltung der Widmung von Grundflächen als Sportstätten, Kinderspielplätze oder Verkehrsübungsplätze für Kinder vorbereitet oder getroffen werden.“
  * § 49 Abs 1 Z 2 Satz 1: „Endet ein Mietverhältnis, für das nach dem zweiten Satz dieses Absatzes die §§ 19 bis 23 des Mietengesetzes bis zum 31. Dezember 1988 weiter gelten oder für das eine Verordnung nach Z 1 gilt, mit oder nach dem 31. Dezember 1988 durch Kündigung des Vermieters oder durch Zeitablauf, so hat der Mieter, der während der Dauer des Mietverhältnisses auf den Mietgegenstand bauliche Aufwendungen gemacht hat, die über die Mietdauer hinaus wirksam und von Nutzen sind, bei Beendigung des Mietverhältnisses Anspruch auf Ersatz dieser Aufwendungen durch den Vermieter nach ihrem gegenwärtigen Wert, soweit dieser den wirklich gemachten Aufwand nicht übersteigt.“
  * § 49 Abs 1 Z 2 Satz 2: „Dieser Anspruch besteht nicht, wenn der Vermieter seine Zustimmung zu den Aufwendungen verweigert oder an die Verpflichtung zur Wiederherstellung des früheren Zustandes gebunden hat oder wenn der Vermieter verhindert war, das eine oder das andere zu tun, weil ihm der Mieter die beabsichtigten Aufwendungen nicht angezeigt hat.“
  * § 49 Abs 1 Z 2 Satz 3: „Der Wert ist objektiv unter der Annahme zu ermitteln, daß der Mietgegenstand weiter zu dem Zweck verwendet wird, zu dem ihn der Mieter vertragsgemäß verwendet hat.“
  * § 49 Abs 2 Satz 1: „Wurde in einem vor dem Inkrafttreten dieses Bundesgesetzes geschlossenen Hauptmietvertrag über einen Mietgegenstand, der nach dem 31. Dezember 1967 durch Neu-, Um-, Auf-, Ein- oder Zubau ohne Zuhilfenahme öffentlicher Mittel neu geschaffen worden ist, weder die Anwendbarkeit der Kündigungsbeschränkungen des § 19 des Mietengesetzes, noch eine Bestandsdauer vereinbart, die über den Zeitpunkt des Inkrafttretens dieses Bundesgesetzes hinaus wirksam ist, so gelten für diesen Hauptmietvertrag die Kündigungsbeschränkungen des § 30, sofern es der Vermieter bis 30. Juni 1982 unterläßt, dem Hauptmieter einen befristeten Hauptmietvertrag nach § 29 Abs. 1 Z 3 lit. a in der Stammfassung dieses Gesetzes anzubieten, der zumindest bis 31. Dezember 1984 wirksam ist.“
  * § 49 Abs 2 Satz 2: „Nimmt der Hauptmieter ein diesbezügliches Anbot des Vermieters binnen sechs Monaten nach dem Zugang des Anbotes nicht an und wird auch keine andere Vereinbarung über die Bestandsdauer geschlossen, so gelten für dieses Hauptmietverhältnis die Kündigungsbeschränkungen des § 30 nicht.“
  * § 49 Abs 3: „Haben für einen vor dem Inkrafttreten dieses Bundesgesetzes geschlossenen Untermietvertrag die Kündigungsbeschränkungen des § 19 des Mietengesetzes nicht gegolten, so gelten hiefür auch nicht die Kündigungsbeschränkungen des § 30.“
* **§ 49a MRG:**
  * § 49a Abs 1 Satz 1: „Eine vor dem 1. März 1994 geschlossene und nach den damaligen Bestimmungen rechtswirksame Vereinbarung über die Befristung eines Mietvertrages behält ihre Rechtswirksamkeit.“
  * § 49a Abs 1 Satz 2: „Eine nach den damaligen Bestimmungen rechtsunwirksame Befristung bleibt rechtsunwirksam.“
  * § 49a Abs 2: „Wird ein vor dem 1. März 1994 geschlossener und nach den damaligen Bestimmungen des § 1 Abs. 2 Z 3 oder des § 29 Abs. 1 Z 3 lit. c rechtswirksam befristeter Mietvertrag nach dem 28. Februar 1994 erneuert, so gilt diese Erneuerung als Abschluß eines neuen Mietvertrages.“
* **§ 49b MRG:**
  * § 49b Abs 1: „Die Änderungen der § 16 Abs. 7 bis 8, § 17 Abs. 3, § 20 Abs. 1 Z 2, § 21 Abs. 6, § 29 Abs. 1 Z 3 lit. b und c, Abs. 4 bis Abs. 6, § 34 Abs. 5, § 37 Abs. 1 Z 12 und 12a, Abs. 3 Z 2 und Z 20a durch das Bundesgesetz BGBl. I Nr. 22/1997 treten mit 1. März 1997 in Kraft.“
  * § 49b Abs 2: „§ 10 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 gilt für Aufwendungen, die nach dem 28. Februar 1997 vorgenommen werden.“
  * § 49b Abs 3 Satz 1: „§ 16 Abs. 7 und 7a in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 gilt für“
  * § 49b Abs 3 Z 1: „Mietverhältnisse, die nach dem 28. Februar 1997 beginnen, und“
  * § 49b Abs 3 Z 2: „Verlängerung früherer Mietverhältnisse für einen nach dem 28. Februar 1997 beginnenden Zeitraum.“
  * § 49b Abs 4 Satz 1: „§ 16 Abs. 7b in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 gilt für Umwandlungen von Mietverhältnissen in ein Mietverhältnis auf unbestimmte Zeit, die für einen nach dem 28. Februar 1997 liegenden Zeitraum vereinbart werden.“
  * § 49b Abs 4 Satz 2: „Bei der Berechnung der Differenz ist für den Zeitraum vor dem 1. März 1997 § 16 Abs. 7 in der damaligen Fassung zugrunde zu legen.“
  * § 49b Abs 5 Satz 1: „§ 18 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 gilt für“
  * § 49b Abs 5 Z 1: „Mietverhältnisse, die nach dem 28. Februar 1997 beginnen, und“
  * § 49b Abs 5 Z 2: „Verlängerung früherer Mietverhältnisse für einen nach dem 28. Februar 1997 beginnenden Zeitraum.“
  * § 49b Abs 7 Satz 1: „Eine vor dem 1. März 1997 geschlossene und nach den damaligen Bestimmungen rechtswirksame Vereinbarung über die Befristung eines Mietvertrages bleibt rechtswirksam.“
  * § 49b Abs 7 Satz 2: „Eine nach den damaligen Bestimmungen rechtsunwirksame Befristung bleibt rechtsunwirksam.“
  * § 49b Abs 8: „Wird ein vor dem 1. März 1997 geschlossener und nach den damaligen Bestimmungen des § 29 Abs. 1 Z 3 lit. b oder c in der Fassung des 3. Wohnrechtsänderungsgesetzes, BGBl. Nr. 800/1993, rechtswirksam befristeter Mietvertrag für einen Zeitraum nach dem 28. Februar 1997 verlängert, so ist § 29 Abs. 1 Z 3 lit. b oder c in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 anzuwenden.“
  * § 49b Abs 9 Satz 1: „§ 29 Abs. 4a in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 ist auch auf Mietverhältnisse anzuwenden, die vor dem 1. März 1997 begonnen haben.“
  * § 49b Abs 9 Satz 2: „Endet das Mietverhältnis jedoch bereits vor dem 1. September 1997, so kann der Vermieter diese Verlängerung nur in sinngemäßer Anwendung des § 569 ZPO verhindern.“
  * § 49b Abs 10: „§ 29 Abs. 4b in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 ist nur auf Mietverhältnisse anzuwenden, die nach dem 28. Februar 1997 begonnen haben oder nach diesem Zeitpunkt schon einmal rechtswirksam verlängert worden sind.“
  * § 49b Abs 11: „§ 37 Abs. 1 Z 12 und 12a, Abs. 2a sowie Abs. 3 Z 2 erster Satz und Abs. 3 Z 20a in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 sind auf Verfahren anzuwenden, die nach dem 28. Februar 1997 anhängig gemacht worden sind; auf Verfahren, die zu diesem Zeitpunkt anhängig sind, sind die bisherigen Vorschriften anzuwenden.“
  * § 49b Abs 12: „§ 37 Abs. 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 ist für Abrechnungsperioden anzuwenden, die nach dem 31. Dezember 1997 beginnen.“
  * § 49b Abs 13: „Im übrigen ist das Bundesgesetz BGBl. I Nr. 22/1997 ab dem 1. März 1997 auch auf Mietverträge anzuwenden, die vor seinem Inkrafttreten geschlossen worden sind.“
* **§ 49c MRG:**
  * § 49c Abs 1: „Die Änderungen der §§ 3, 16, 17, 18, 20, 21, 23, 26, 29, 34, 37, 45 und 49 sowie die Aufhebung der §§ 29a und 44 durch die Wohnrechtsnovelle 2000, BGBl. I Nr. 36/2000, treten mit 1. Juli 2000 in Kraft.“
  * § 49c Abs 2 Satz 1: „Solange auf Grund eines vor dem 1. Juli 2000 eingegangenen und nach dem 30. Juni 2000 weiter aufrechten Dienstverhältnisses nach dem Hausbesorgergesetz eine Wohnung des Hauses als Hausbesorgerdienstwohnung benützt wird, zählt diese Wohnung zu den allgemeinen Teilen des Hauses im Sinn des § 3 Abs. 2 Z 1 und des § 17 Abs. 1a vierter Satz und hat die Nutzfläche dieser Wohnung im Sinn des § 17 Abs. 1 außer Betracht zu bleiben.“
  * § 49c Abs 2 Satz 2: „Die diesbezüglich durch die Beendigung des Dienstverhältnisses eintretende Änderung ist erst ab der dieser Beendigung nachfolgenden Abrechnungsperiode wirksam.“
  * § 49c Abs 3 Satz 1: „§ 16 Abs. 7 und § 26 Abs. 3 jeweils in der Fassung der Wohnrechtsnovelle 2000, BGBl. I Nr. 36/2000, gelten für Mietverhältnisse, die nach dem 30. Juni 2000 beginnen, sowie für die Verlängerung früherer Mietverhältnisse für einen nach dem 30. Juni 2000 beginnenden Zeitraum.“
  * § 49c Abs 3 Satz 2: „Bei einem befristeten Mietverhältnis, das vor dem 1. Juli 2000 begonnen hat, gilt eine allfällige Verminderung des höchstzulässigen Mietzinses ab dem Zeitpunkt der Umwandlung in einen Mietvertrag auf unbestimmte Zeit nicht mehr, ohne dass dies von einer schriftlichen Ausweisung der Verminderung im ursprünglichen Mietvertrag oder in einer Verlängerungsvereinbarung abhängig wäre.“
  * § 49c Abs 4: „§ 16 Abs. 7b in der Fassung vor dem Inkrafttreten der Wohnrechtsnovelle 2000, BGBl. I Nr. 36/2000, ist auf Mietverhältnisse weiter anzuwenden, die vor dem 1. Juli 2000 begonnen haben oder verlängert wurden, bei Verlängerung jedoch nur hinsichtlich jenes Verlängerungszeitraums, der vor dem 1. Juli 2000 begonnen hat.“
  * § 49c Abs 5: „Solange ein vor dem 1. Juli 2000 eingegangenes Dienstverhältnis nach dem Hausbesorgergesetz nach dem 30. Juni 2000 weiter aufrecht ist, gilt anstelle von § 23 Abs. 2 der § 23 Abs. 1 in seiner vor dem Inkrafttreten der Wohnrechtsnovelle 2000, BGBl. I Nr. 36/2000, geltenden Fassung und sind § 21 Abs. 1 Z 8 und § 37 Abs. 1 Z 12 weiterhin in ihrer vor dem Inkrafttreten der Wohnrechtsnovelle 2000, BGBl. I Nr. 36/2000, geltenden Fassung anzuwenden.“
  * § 49c Abs 6 Satz 1: „Eine vor dem 1. Juli 2000 geschlossene und nach den damaligen Bestimmungen rechtswirksame Vereinbarung über die Befristung eines Mietverhältnisses - einschließlich einer befristeten Erneuerung - bleibt rechtswirksam.“
  * § 49c Abs 6 Satz 2: „Eine nach den damaligen Bestimmungen rechtsunwirksame Befristung bleibt rechtsunwirksam.“
  * § 49c Abs 7: „§ 29 Abs. 4a, 4b und 4c und § 34 Abs. 5 jeweils in der Fassung vor dem Inkrafttreten der Wohnrechtsnovelle 2000, BGBl. I Nr. 36/2000, sind auf Mietverhältnisse weiter anzuwenden, die vor dem 1. Juli 2000 begonnen haben oder verlängert wurden, bei Verlängerung jedoch nur hinsichtlich jenes Verlängerungszeitraums, der vor dem 1. Juli 2000 begonnen hat.“
  * § 49c Abs 8: „§ 44 MRG in der Fassung der Wohnrechtsnovelle 1999, BGBl. I Nr. 147/1999, ist auf Verfahren über die Unwirksamkeit von Mietzinsvereinbarungen, die vor dem 1. Juli 2000 bei Gericht (bei der Gemeinde, § 39) anhängig gemacht worden sind, weiter anzuwenden.“
  * § 49c Abs 9: „Im übrigen ist die Wohnrechtsnovelle 2000, BGBl. I Nr. 36/2000, ab dem 1. Juli 2000 auch auf Mietverträge anzuwenden, die vor ihrem Inkrafttreten geschlossen worden sind.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen sind die hier aufgeführten Rechtssätze; die übrigen Rechtssätze des RIS-Abrufs zu diesen Paragraphen (überwiegend Einzelfälle zu Betriebskosten und Altverträgen) wurden nicht übernommen. VwGH und VfGH nicht abgefragt.
Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 47 (4 Treffer), § 48 (7 Treffer), § 49 (27 Treffer), § 49a (4 Treffer), § 49b (5 Treffer), § 49c (3 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 47, OGH **RS0070439** (`ECLI:AT:OGH0002:1985:RS0070439`, 5Ob88/84; 8Ob545/90; 1990-03-22): »Der Grundsatz, daß vor dem 01.01.1982 verwirklichte Tatbestände weiterhin nach altem Recht zu beurteilen und nur darauf beruhende rechtsgestaltende Verfügungen nicht mehr möglich sind, gilt ausdrücklich für die Betriebskosten, aber auch für die öffentlichen Abgaben.«
* § 47, OGH **RS0069832** (`ECLI:AT:OGH0002:1986:RS0069832`, 5Ob40/86; 1986-05-27): »Die Kosten für die angemessene Versicherung des Hauses gegen Brandschaden sind spätestens seit dem 01.01.1984 nach dem Verteilungsschlüssel des § 17 MRG zu verteilen (§ 47 Abs 2 MRG). Die vom Vermieter aufgewendeten Kosten für die angemessene Versicherung des Hauses gegen Brandschaden werden auch durch den Anteil der Nutzung durch gewerbliche Betriebe oder Verkaufsgeschäfte oder Lagerräume beeinflußt, ohne daß sich der Gesetzgeber veranlaßt sah, dafür ein Abgehen vom allgemeinen Verteilungsschlüssel vorzusehen. Für den Wohnungsmieter geht es darum, daß die Entrichtung der Feuerversicherungsprämie die Wiederherstellung des Hauses sichert, wenn ein Brandschaden eintritt. Die Angemessenheit der Versicherung wird auch durch andere Faktoren bestimmt, wie Bauweise und Dachung des Hauses, örtliche Lage usw, ohne daß gesagt werden kann, der Mehraufwand an Prämie sei von einem oder dem anderen Geschäftsraummieter durch die Erhöhung der Feuergefahr verursacht. Es handelt sich vielmehr um eine nach den Tarifierungsbestimmungen der Versicherungsunternehmungen allgemein vorgenommene Bemessung der Prämie, die alle Mieter des Hauses trifft. Daraus kann ein auf Ausnahmefälle zu beschränkendes Abgehen vom Verteilungsschlüssel in berichtigender Auslegung der gesetzlichen Anordnung des § 17 Abs 1 MRG nicht abgeleitet werden.«
* § 48, OGH **RS0116820** (`ECLI:AT:OGH0002:2002:RS0116820`, 5Ob113/02g; 2002-05-14): »Der Zeitpunkt des Einlangens des Sachantrages ist der Zeitpunkt, an den jene Übergangsregelungen anknüpfen, die - wie zB § 48 Abs 1 MRG anordnen, dass "anhängige" Verfahren noch nach den bisher in Geltung gestandenen Vorschriften durchzuführen sind. Ein vom Eingangsgericht erteilter Auftrag zur Behebung von Formgebrechen ändert daran nichts.«
* § 48, OGH **RS0070663** (`ECLI:AT:OGH0002:1992:RS0070663`, 5Ob117/92; 5Ob154/92; 5Ob128/94; 5Ob12/96; 5Ob78/00g; 2000-03-28): »Mit der Übergangsregelung des Art V Abs 3 Z 3 des 2.WÄG wollte der Gesetzgeber sicherstellen, daß die neuen Rechtsvorschriften auf die am 01.03.1991 bereits anhängigen Verfahren nicht zurückwirken. Er nahm sich dabei § 48 MRG zum Vorbild, der von der Rechtsprechung so interpretiert wurde, daß unter den weiterhin anzuwendenden Vorschriften nicht nur die Verfahrensvorschriften zu verstehen sind, sondern auch die materiellrechtlichen Normen.«
* § 48, OGH **RS0070666** (`ECLI:AT:OGH0002:1982:RS0070666`, 1Ob800/81; 1Ob777/81; 1Ob795/81; 5Ob564/82; 5Ob593/82; 1Ob526/82; 1Ob575/82; 1Ob618/82; 7Ob707/82; 5Ob683/82; 5Ob686/82; 1Ob708/82; 1Ob704/82; 3Ob646/82; 1Ob711/82; 8Ob575/82; 5Ob69/82; 7Ob544/83; 1Ob830/82; 5Ob797/81; 1Ob602/83; 4Ob549/83; 3Ob509/83; 5Ob64/82; 6Ob534/83; 3Ob505/84; 5Ob562/84; 6Ob731/83; 6Ob733/83; 5Ob70/84; 7Ob562/85; 6Ob556/87; 1987-04-30): »Die Bestimmung, daß die im Zeitpunkt des Inkrafttreten des MRG (01.01.1982: § 58 Abs 1 MRG) bei Gericht anhängigen Verfahren nach den bisher in Geltung gestandenen Vorschriften "durchzuführen" sind, bedeutet jedenfalls für Verfahren, die im Zeitpunkt des Inkrafttretens des MRG in erster Instanz geschlossen waren, daß auch die bisherigen materiellrechtlichen Vorschriften weiterhin anzuwenden sind.«
* § 48, OGH **RS0070641** (`ECLI:AT:OGH0002:1985:RS0070641`, 5Ob25/84; 1985-03-12): »Für die Frage der Zulässigkeit des Rechtsmittels ist entscheidend, daß das gegenständliche Verfahren (§ 28 Abs 3 MG) im Hinblick auf den Zeitpunkt seiner Einleitung vor der Schlichtungsstelle (23.12.1982) und das Vorliegen einer rechtskräftigen Grundsatzentscheidung der Schlichtungsstelle nach der Übergangsregelung des § 48 Abs 1 Satz 2 MRG nach den diesbezüglichen Bestimmungen des MG durchzuführen ist.«
* § 49, OGH **RS0069302** (`ECLI:AT:OGH0002:1986:RS0069302`, 6Ob614/85; 3Ob556/95 (3Ob557/95); 5Ob184/98i; 7Ob300/98p; 5Ob183/25k; 2026-03-12): »Unter den dort genannten öffentlichen Mitteln sind nur Mittel der Wohnbauförderung zu verstehen (Übernahme der Rechtsprechung zu § 1 Abs 3 Z 1 MG).«
* § 49, OGH **RS0070741** (`ECLI:AT:OGH0002:1989:RS0070741`, 6Ob679/89; 4Ob2273/96k; 5Ob141/08h; 5Ob152/10d; 1Ob221/12z; 5Ob175/13s; 5Ob81/14v; 5Ob174/15x; 5Ob70/19h; 5Ob170/20s; 5Ob177/20w; 2021-04-29): »Der Begriff der Neuschaffung eines Mietgegenstandes im Sinne dieser Gesetzesstelle ist streng auszulegen. Es muss sich um die Gewinnung neuen und nicht um die bauliche Umgestaltung schon vorhandenen Raumes für Wohnzwecke und Geschäftszwecke handeln.«
* § 49, OGH **RS0111549** (`ECLI:AT:OGH0002:1998:RS0111549`, 1Ob286/98k; 4Ob132/99m; 5Ob144/08z; 2Ob196/11d; 6Ob79/13f; 10Ob88/18s; 2019-10-15): »Die Regelung des § 49a Abs 1 MRG idF 3.WÄG, für die Durchsetzbarkeit der Befristung komme es auf das Recht des Abschlusszeitpunkts an, wurde in § 49b Abs 7 MRG nF wiederholt. Die Wirksamkeit einer vor diesem Zeitpunkt geschlossenen Befristungsvereinbarung richtet sich demnach nach den damals in Geltung gestandenen Bestimmungen. Die neue "automatische" Verlängerung eines Zeitmietvertrags nach § 29 Abs 4a MRG nF gilt indes zufolge der Übergangsregelung des § 49b Abs 9 MRG nF auch für solche Zeitmietverträge, die noch vor Inkrafttreten der Wohnrechtsnovelle 1997 geschlossen wurden, aber erst nach dem 1. September 1997 enden.«
* § 49, OGH **RS0103690** (`ECLI:AT:OGH0002:1996:RS0103690`, 1Ob2073/96a; 1Ob62/98v; 1Ob280/98b; 2Ob127/13k; 2Ob98/14x; 7Ob60/14w; 2014-10-29): »Eine bestimmte "Bestandsdauer" im Sinne des § 49 Abs 2 MRG wird sowohl durch ein befristetes als auch durch ein an sich unbefristetes, aber mit einem Kündigungsverzicht beider Vertragsteile auf bestimmte Zeit verbundenes Mietverhältnis gewährleistet.«
* § 49, OGH **RS0069396** (`ECLI:AT:OGH0002:1988:RS0069396`, 5Ob576/87; 3Ob1556/91; 2Ob98/14x; 2014-10-23): »Keinesfalls werden durch die den Vermieter privilegierende Bestimmung des § 49 Abs 2 MRG über den § 1 MRG hinaus Mietgegenstände dem § 30 MRG unterworfen. § 49 Abs 2 MRG ist deshalb auf die von § 49 Abs 1 2.Satz MRG erfaßten Gegenstände von vornherein unanwendbar.«
* § 49a, OGH **RS0111549** (`ECLI:AT:OGH0002:1998:RS0111549`, 1Ob286/98k; 4Ob132/99m; 5Ob144/08z; 2Ob196/11d; 6Ob79/13f; 10Ob88/18s; 2019-10-15): »Die Regelung des § 49a Abs 1 MRG idF 3.WÄG, für die Durchsetzbarkeit der Befristung komme es auf das Recht des Abschlusszeitpunkts an, wurde in § 49b Abs 7 MRG nF wiederholt. Die Wirksamkeit einer vor diesem Zeitpunkt geschlossenen Befristungsvereinbarung richtet sich demnach nach den damals in Geltung gestandenen Bestimmungen. Die neue "automatische" Verlängerung eines Zeitmietvertrags nach § 29 Abs 4a MRG nF gilt indes zufolge der Übergangsregelung des § 49b Abs 9 MRG nF auch für solche Zeitmietverträge, die noch vor Inkrafttreten der Wohnrechtsnovelle 1997 geschlossen wurden, aber erst nach dem 1. September 1997 enden.«
* § 49a, OGH **RS0106017** (`ECLI:AT:OGH0002:1996:RS0106017`, 7Ob2075/96i; 7Ob335/98k; 5Ob144/08z; 3Ob145/08g; 2Ob196/11d; 1Ob221/12z; 10Ob88/18s; 2019-10-15): »§ 49a MRG ist dahin auszulegen, dass die Durchsetzbarkeit des Endtermines nach der Rechtslage im Zeitpunkt des Mietvertragsabschlusses zu beurteilen ist. Eine während der Geltungsdauer des MRG in seiner Urfassung vereinbarte zehnjährige Mietvertragsdauer ist unter Beurteilung der durch das 3. WÄG eingeführten Bestimmung § 49a MRG als unzulässig und daher unwirksam anzusehen.«
* § 49a, OGH **RS0112080** (`ECLI:AT:OGH0002:1999:RS0112080`, 4Ob132/99m; 1999-05-18): »§ 49a MRG folgt dem allgemeinen Prinzip, daß auf Dauerschuldverhältnisse die jeweils geltenden Normen anzuwenden seien, falls keine speziellen (gegenteiligen) Regelungen eingreifen.«
* § 49a, OGH **RS0111958** (`ECLI:AT:OGH0002:1999:RS0111958`, 7Ob335/98k; 1999-04-28): »§ 49a MRG ist mit Ausnahme der nach § 1 Abs 2 MRG nicht in den Anwendungsbereich dieses Gesetzes fallenden Fälle stets anwendbar (Hier: Superädifikat).«
* § 49b, OGH **RS0111549** (`ECLI:AT:OGH0002:1998:RS0111549`, 1Ob286/98k; 4Ob132/99m; 5Ob144/08z; 2Ob196/11d; 6Ob79/13f; 10Ob88/18s; 2019-10-15): »Die Regelung des § 49a Abs 1 MRG idF 3.WÄG, für die Durchsetzbarkeit der Befristung komme es auf das Recht des Abschlusszeitpunkts an, wurde in § 49b Abs 7 MRG nF wiederholt. Die Wirksamkeit einer vor diesem Zeitpunkt geschlossenen Befristungsvereinbarung richtet sich demnach nach den damals in Geltung gestandenen Bestimmungen. Die neue "automatische" Verlängerung eines Zeitmietvertrags nach § 29 Abs 4a MRG nF gilt indes zufolge der Übergangsregelung des § 49b Abs 9 MRG nF auch für solche Zeitmietverträge, die noch vor Inkrafttreten der Wohnrechtsnovelle 1997 geschlossen wurden, aber erst nach dem 1. September 1997 enden.«
* § 49b, OGH **RS0113243** (`ECLI:AT:OGH0002:2000:RS0113243`, 5Ob19/00f; 5Ob52/02m; 5Ob102/04t; 2004-11-23): »Die Verlängerung der 3-Jahres-Frist des § 16 Abs 8 Satz 2 MRG ist ab dem Inkrafttreten der WRN 1997 ist auch bei befristeten Mietverträgen über Alteigentumswohnungen anzuwenden, wenn die genannte Präklusivfrist zu diesem Zeitpunkt (1. 3. 1997) noch nicht abgelaufen war (so schon 5 Ob 147/98y).«
* § 49b, OGH **RS0116609** (`ECLI:AT:OGH0002:2002:RS0116609`, 5Ob85/02i; 2002-04-09): »Durch §10 MRG idF der Novelle 1997 wurden die dort genannten Aufwendungen, die ersatzfähig sind, um solche Aufwendungen erweitert, die dem Vormieter oder dem Vermieter abgegolten wurden. §49b Abs2 der Novelle 1997 stellt dazu als Spezialvorschrift klar, dass davon nur nach dem 28. 2.1997 getätigte Aufwendungen umfasst sind.«
* § 49c, OGH **RS0119644** (`ECLI:AT:OGH0002:2004:RS0119644`, 5Ob189/04m; 2004-09-14): »§ 49c Abs 8 MRG idF der WRN 2000 stellt klar, dass zufolge der Aufhebung des § 44 MRG idF der WRN 1999 durch die WRN 2000 für nach dem 30.6.2000 eingebrachte Mietzinsüberprüfungsanträge, wieder die Präklusivfrist des § 16 Abs 8 MRG auch für "Altmietzinsvereinbarungen", also solche, die vor dem Inkrafttreten des 3.WÄG mit 1.3.1994 geschlossen wurden, anzuwenden ist.«

**Einordnung:** RS0116820 (Einlangen des Antrags als Anknüpfung für „anhängige“ Verfahren) stützt, dass `anhaengigeVerfahren` mit dem Tag des Einlangens rechnet. RS0070666 und RS0070663 (bisheriges Recht auch materiellrechtlich) sind im Modell nur als Ergebnis `.bisherig` abgebildet, ohne die Unterscheidung von Verfahrens- und Sachrecht. RS0069832 bestätigt für die Brandschadenversicherung die Umstellung auf § 17 spätestens ab 1. Jänner 1984 (`bisherigerSchluesselZulaessig`). RS0113243 und RS0119644 betreffen Präklusivfristen des § 16 Abs 8 und sind nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 47 Abs 2 Satz 2 verlangt die frühere Umstellung, wenn „vor diesem Zeitpunkt“ eine Erhöhung bewilligt oder ein Erhaltungsbeitrag eingehoben wird. Ob der Tag der Bewilligung selbst schon »vor« dem Zeitpunkt liegt, sagt der Wortlaut nicht; das Modell rechnet den Tag der Bewilligung zur Umstellung (`betriebskosten_und_schluessel_grenzen`).
* § 49 Abs 1 Satz 2 nennt Mietverträge, die nicht unter § 1 fallen und für die § 19 des Mietengesetzes anzuwenden war; das Mietengesetz selbst gehört nicht zum Modell und die Tatsache ist Eingabe.
* § 49 Abs 2 Satz 2 sagt nur, was bei Nichtannahme des Anbots gilt; bei Annahme oder anderer Vereinbarung bleibt das Ergebnis offen.
* § 49b Abs 5 trägt im RIS neben dem Normtext eine Anmerkung zur Aufhebung des Abs 6 durch den VfGH mit demselben Schlüssel; beide sind durch dieselbe Zuordnung gedeckt.

## Befunde

* **Betriebskosten, Verteilungsschlüssel, Verfahren (§§ 47, 48; `betriebskosten_und_schluessel_grenzen`):** Bis 31. Dezember 1983 darf der bisherige Schlüssel gelten, solange nicht eine Erhöhung bewilligt oder ein Erhaltungsbeitrag eingehoben wird; anhängige Verfahren laufen nach bisherigem Recht.
* **Kündigungsschutz (§ 49; `kuendigungsschutz_grenzen`):** Übungsplätze des Bundesheeres und Altverträge nach Mietengesetz bis 31. Dezember 1988; Ersatz baulicher Aufwendungen höchstens in Höhe des Aufwands.
* **Befristungen (§ 49a; `befristung_grenzen`):** Eine damals wirksame Befristung bleibt wirksam, eine unwirksame unwirksam; die Erneuerung gilt als neuer Vertrag.
* **Wohnrechtsänderungsgesetz 1997 (§ 49b; `abs49b_grenzen`):** Stichtag 28. Februar beziehungsweise 1. März 1997; Verfahren nach dem Stichtag neu, anhängige bisherig.
* **Wohnrechtsnovelle 2000 (§ 49c; `abs49c_grenzen`, `verminderung_ausweisung_unerheblich`):** Stichtag 30. Juni beziehungsweise 1. Juli 2000; Hausbesorger-Dienstverhältnisse bleiben bis zu ihrem Ende beim bisherigen Recht.

**Annahmen:** Lesart zu § 48 Abs 1 Satz 2: »Innerhalb eines Jahres nach dem Inkrafttreten« reicht bis zum Tag gleicher Zahl ein Jahr danach einschließlich, also bis 1. Jänner 1983 (`folgeverfahren`); der Wortlaut sagt es nicht. Alle Tage sind Eingaben ohne Voreinstellung; Tatsachen wie `warMietengesetz19`, `ausgeschlossen` und `angehoertUndFestgestellt` sind Pflichtfelder. Die Höhe von Ersatzansprüchen ist nur in Gestalt des Höchstbetrags (`ersatzbetrag`) modelliert.

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47, 48, 49, 49a, 49b, 49c MRG (Betriebskosten, Verteilungsschlüssel, Kündigungsschutz, Befristung, Wohnrechtsänderung 1997, Wohnrechtsnovelle 2000), OGH RS0070439, RS0116820, RS0106017 u. a. | `betriebskosten_und_schluessel_grenzen`, `kuendigungsschutz_grenzen`, `befristung_grenzen`, `inkraft1997_tag`, `abs49b_grenzen`, `inkraft2000_tag`, `verminderung_ausweisung_unerheblich`, `abs49c_grenzen`

namespace AustrianLawLean.MRG.BetriebskostenUmstellungVerteilungsschluessel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (inkraft auchVorherBegruendet anhaengigZumStichtag Bestand wirksamkeitBleibt neuWennNach bisherigWennVor)

/-! ## §§ 47 und 48: Betriebskosten, Verteilungsschlüssel, anhängige Verfahren -/

/-- § 47 Abs 1 MRG:
    @key p47/abs1
    Betriebskosten, die vor dem Inkrafttreten (1. Jänner 1982, Baustein `inkraft` aus `Ausserkrafttreten`) auf Grund der bisherigen Vorschriften fällig wurden, dürfen nach diesen Vorschriften eingehoben werden (`.bisherig`). Für später fällig gewordene sagt Abs 1 nichts. -/
def betriebskostenBisherig (faelligAm : Datum) : Anwendung :=
  bisherigWennVor inkraft faelligAm

/-- Der letzte Tag, bis zu dem der Vermieter den bisherigen Verteilungsschlüssel anwenden darf (§ 47 Abs 2 Satz 1). -/
def schluesselFrist : Datum := ⟨1983, 12, 31⟩

/-- § 47 Abs 2 Satz 1 und 2 sowie Z 1 und 2 MRG:
    @key p47/abs2/satz1
    @key p47/abs2/satz2
    @key p47/abs2/z1
    @key p47/abs2/z2
    Ob der Vermieter am `tag` den bei Inkrafttreten maßgebenden Verteilungsschlüssel noch anwenden darf: `ja` bis 31. Dezember 1983, solange nicht vorher eine Erhöhung der Hauptmietzinse nach den §§ 18 und 19 bewilligt wurde (`erhoehungBewilligtAm`) oder ein Erhaltungsbeitrag nach § 45 eingehoben wird (`erhaltungsbeitragAb`); dann hat die frühere Umstellung auf § 17 zu erfolgen (`nein`). Nach dem 31. Dezember 1983 sagt § 47 nichts zum Schlüssel (`offen`; es gilt § 17). -/
def bisherigerSchluesselZulaessig (tag : Datum) (erhoehungBewilligtAm erhaltungsbeitragAb : Option Datum) : Wertung :=
  if Datum.lt schluesselFrist tag then offen
  else
    let ausgeloest (e : Option Datum) := match e with | none => false | some d => Datum.le d tag
    if ausgeloest erhoehungBewilligtAm || ausgeloest erhaltungsbeitragAb then nein else ja

/-- § 48 Abs 1 Satz 1 MRG:
    @key p48/abs1/satz1
    Verfahren, die bei Inkrafttreten bei Gericht oder der Gemeinde anhängig waren, sind nach den bisherigen Vorschriften durchzuführen (Baustein `anhaengigZumStichtag`). -/
def anhaengigeVerfahren (anhaengigGemacht : Datum) (beendet : Option Datum) : Anwendung :=
  anhaengigZumStichtag inkraft anhaengigGemacht beendet

/-- § 48 Abs 1 Satz 2 MRG:
    @key p48/abs1/satz2
    Wird auf Grund einer Entscheidung über eine Mietzinserhöhung nach § 7 oder § 28 Abs 2 des Mietengesetzes (`entscheidungNachMietengesetz`) innerhalb eines Jahres nach dem Inkrafttreten das Verfahren über die Höhe eingeleitet (`eingeleitetAm`: ab dem Inkrafttreten bis zum Tag gleicher Zahl nach einem Jahr), gilt auch hier das bisherige Recht. -/
def folgeverfahren (entscheidungNachMietengesetz : Bool) (eingeleitetAm : Datum) : Anwendung :=
  if entscheidungNachMietengesetz && Datum.le inkraft eingeleitetAm && Datum.le eingeleitetAm (Datum.plusJahre inkraft 1) then .bisherig else .ungeregelt

/-- § 48 Abs 2 Satz 1 und 2 MRG:
    @key p48/abs2/satz1
    @key p48/abs2/satz2
    Der Vermieter darf die nach dem Mietengesetz oder dem Zinsstoppgesetz erhöhten (Satz 1) beziehungsweise nach Abs 1 bewilligten (Satz 2) Hauptmietzinse bis zum Ablauf der bewilligten Laufzeit einheben (`ja`); danach sagt die Bestimmung nichts (`offen`). `bewilligt` ist die Tatsache, dass die Erhöhung nach einer dieser Vorschriften bewilligt wurde. -/
def erhoehterZinsEinhebbar (bewilligt : Bool) (laufzeitEnde tag : Datum) : Wertung :=
  if bewilligt && Datum.le tag laufzeitEnde then ja else offen

theorem betriebskosten_und_schluessel_grenzen :
    betriebskostenBisherig ⟨1981, 12, 31⟩ = .bisherig ∧ betriebskostenBisherig ⟨1982, 1, 1⟩ = .ungeregelt ∧
    bisherigerSchluesselZulaessig ⟨1983, 12, 31⟩ none none = ja ∧ bisherigerSchluesselZulaessig ⟨1984, 1, 1⟩ none none = offen ∧
    bisherigerSchluesselZulaessig ⟨1983, 6, 1⟩ (some ⟨1983, 6, 1⟩) none = nein ∧ bisherigerSchluesselZulaessig ⟨1983, 6, 1⟩ (some ⟨1983, 6, 2⟩) none = ja ∧
    bisherigerSchluesselZulaessig ⟨1983, 6, 1⟩ none (some ⟨1983, 1, 1⟩) = nein ∧ bisherigerSchluesselZulaessig ⟨1983, 6, 1⟩ none (some ⟨1983, 7, 1⟩) = ja ∧
    anhaengigeVerfahren ⟨1981, 12, 31⟩ none = .bisherig ∧ anhaengigeVerfahren ⟨1982, 1, 1⟩ none = .ungeregelt ∧
    anhaengigeVerfahren ⟨1981, 6, 1⟩ (some ⟨1981, 12, 31⟩) = .ungeregelt ∧
    folgeverfahren true ⟨1982, 1, 1⟩ = .bisherig ∧ folgeverfahren true ⟨1983, 1, 1⟩ = .bisherig ∧ folgeverfahren true ⟨1983, 1, 2⟩ = .ungeregelt ∧
    folgeverfahren true ⟨1981, 12, 31⟩ = .ungeregelt ∧ folgeverfahren false ⟨1982, 6, 1⟩ = .ungeregelt ∧
    erhoehterZinsEinhebbar true ⟨1985, 1, 1⟩ ⟨1985, 1, 1⟩ = ja ∧ erhoehterZinsEinhebbar true ⟨1985, 1, 1⟩ ⟨1985, 1, 2⟩ = offen ∧
    erhoehterZinsEinhebbar false ⟨1985, 1, 1⟩ ⟨1984, 1, 1⟩ = offen := by
  decide +kernel

/-! ## § 49: Kündigungsschutz in Altverhältnissen -/

/-- § 49 Abs 1 Satz 1 MRG:
    @key p49/abs1/satz1
    Für Mietverträge über Exerzier-, Schieß- und sonstige Übungsplätze des Bundesheeres, die bei Inkrafttreten bereits bestanden haben (abgeschlossen vor dem 1. Jänner 1982), gelten die Kündigungsbeschränkungen des § 30 (`.neu`); sonst sagt Satz 1 nichts. -/
def uebungsplaetze (abschluss : Datum) : Anwendung :=
  if vor abschluss inkraft then .neu else .ungeregelt

/-- Der letzte Tag der Weitergeltung der §§ 19 bis 23 des Mietengesetzes. -/
def mietengesetzBis : Datum := ⟨1988, 12, 31⟩

/-- § 49 Abs 1 Satz 2 und 3 MRG:
    @key p49/abs1/satz2
    @key p49/abs1/satz3
    Für andere, nicht unter § 1 fallende Mietverträge, für die vor dem Inkrafttreten § 19 des Mietengesetzes galt (`warMietengesetz19`), gelten die §§ 19 bis 23 des Mietengesetzes bis 31. Dezember 1988 weiter (`.bisherig`); danach sagt Satz 2 nichts. Satz 3 ist die Einleitung zu Z 1 und 2. -/
def mietengesetzWeiter (warMietengesetz19 : Bool) (tag : Datum) : Anwendung :=
  if warMietengesetz19 && Datum.le tag mietengesetzBis then .bisherig else .ungeregelt

/-- § 49 Abs 1 Z 1 MRG:
    @key p49/abs1/z1
    Der Bundesminister für Justiz kann bis längstens 31. Dezember 1990 für Sportstätten, Kinderspielplätze und Verkehrsübungsplätze für Kinder Regelungen entsprechend den §§ 19 bis 23 des Mietengesetzes erlassen, wenn nach Anhörung des Landeshauptmannes feststeht, dass im Land Raumordnungsmaßnahmen zur Erhaltung der Widmung vorbereitet oder getroffen werden (`raumordnung`). Ob die Voraussetzung gegeben ist, ist eine Tatsache. -/
def verordnungMoeglich (tag : Datum) (angehoertUndFestgestellt : Bool) : Bool :=
  Datum.le tag ⟨1990, 12, 31⟩ && angehoertUndFestgestellt

/-- § 49 Abs 1 Z 2 Satz 1 und 2 MRG:
    @key p49/abs1/z2/satz1
    @key p49/abs1/z2/satz2
    Endet das Mietverhältnis mit oder nach dem 31. Dezember 1988 durch Kündigung des Vermieters oder Zeitablauf, hat der Mieter Anspruch auf Ersatz baulicher Aufwendungen, die über die Mietdauer wirksam und von Nutzen sind (`nuetzlich`, Wertung); er besteht nicht, wenn der Vermieter die Zustimmung verweigert oder an die Wiederherstellung gebunden hat oder daran durch die fehlende Anzeige verhindert war (`ausgeschlossen`). Voraussetzung ist ein Mietverhältnis, für das nach Satz 2 die §§ 19 bis 23 des Mietengesetzes weitergelten oder für das eine Verordnung nach Z 1 gilt (`mietengesetzWeiterOderVerordnung`); sonst sagt Z 2 nichts (`offen`). -/
def ersatzanspruch (mietengesetzWeiterOderVerordnung : Bool) (endeAm : Datum) (durchKuendigungOderZeitablauf : Bool) (nuetzlich : Wertung) (ausgeschlossen : Bool) : Wertung :=
  if !mietengesetzWeiterOderVerordnung then offen
  else if ausgeschlossen then nein
  else if durchKuendigungOderZeitablauf && Datum.le mietengesetzBis endeAm then nuetzlich else offen

/-- § 49 Abs 1 Z 2 Satz 3 MRG:
    @key p49/abs1/z2/satz3
    Der Ersatz bemisst sich nach dem gegenwärtigen Wert, soweit dieser den wirklich gemachten Aufwand nicht übersteigt (Satz 1): der Betrag ist das Kleinere von beiden. -/
def ersatzbetrag (gegenwaertigerWert aufwand : Nat) : Nat := min gegenwaertigerWert aufwand

/-- Die Angaben zu § 49 Abs 2 MRG. -/
structure Abs2 where
  /-- Der Hauptmietvertrag wurde vor dem Inkrafttreten geschlossen. -/
  vorInkraftGeschlossen : Bool
  /-- Der Mietgegenstand wurde nach dem 31. Dezember 1967 ohne öffentliche Mittel neu geschaffen. -/
  neuGeschaffen : Bool
  /-- Die Anwendbarkeit des § 19 des Mietengesetzes wurde vereinbart. -/
  mietengesetzVereinbart : Bool
  /-- Eine über das Inkrafttreten hinaus wirksame Bestandsdauer wurde vereinbart. -/
  bestandsdauerVereinbart : Bool
  /-- Der Tag, an dem dem Hauptmieter ein Anbot eines befristeten Vertrags (wirksam mindestens bis 31. Dezember 1984) zuging, falls ein solches gemacht wurde. -/
  anbotZugegangenAm : Option Datum
  /-- Der Tag der Annahme durch den Hauptmieter, falls er annahm. -/
  angenommenAm : Option Datum
  /-- Eine andere Vereinbarung über die Bestandsdauer wurde geschlossen. -/
  andereVereinbarung : Bool

/-- § 49 Abs 2 Satz 1 und 2 MRG:
    @key p49/abs2/satz1
    @key p49/abs2/satz2
    Der Kündigungsschutz des § 30 gilt für diesen Vertrag (`ja`), wenn der Vermieter es bis 30. Juni 1982 unterlässt, ein befristetes Anbot zu machen; nimmt der Mieter das Anbot nicht binnen sechs Monaten nach Zugang an und wird keine andere Vereinbarung geschlossen, gilt § 30 nicht (`nein`). Bei fristgerechter Annahme oder anderer Vereinbarung sagt § 49 nichts (`offen`), ebenso wenn die Voraussetzungen des Satzes 1 nicht vorliegen. -/
def kuendigungsschutz (a : Abs2) : Wertung :=
  if !(a.vorInkraftGeschlossen && a.neuGeschaffen && !a.mietengesetzVereinbart && !a.bestandsdauerVereinbart) then offen
  else match a.anbotZugegangenAm with
    | none => ja
    | some z =>
      if Datum.lt ⟨1982, 6, 30⟩ z then ja
      else
        let rechtzeitig := match a.angenommenAm with | none => false | some t => Datum.le t (Datum.plusMonate z 6)
        if !rechtzeitig && !a.andereVereinbarung then nein else offen

/-- § 49 Abs 3 MRG:
    @key p49/abs3
    Hat für einen vor dem Inkrafttreten geschlossenen Untermietvertrag § 19 des Mietengesetzes nicht gegolten (`mietengesetzGalt` falsch), gilt auch § 30 nicht (`nein`); sonst sagt Abs 3 nichts (`offen`). -/
def untermiete (abschluss : Datum) (mietengesetzGalt : Bool) : Wertung :=
  if vor abschluss inkraft && !mietengesetzGalt then nein else offen

def muster49 : Abs2 := ⟨true, true, false, false, none, none, false⟩

theorem kuendigungsschutz_grenzen :
    uebungsplaetze ⟨1981, 12, 31⟩ = .neu ∧ uebungsplaetze ⟨1982, 1, 1⟩ = .ungeregelt ∧
    mietengesetzWeiter true ⟨1988, 12, 31⟩ = .bisherig ∧ mietengesetzWeiter true ⟨1989, 1, 1⟩ = .ungeregelt ∧ mietengesetzWeiter false ⟨1985, 1, 1⟩ = .ungeregelt ∧
    verordnungMoeglich ⟨1990, 12, 31⟩ true = true ∧ verordnungMoeglich ⟨1991, 1, 1⟩ true = false ∧ verordnungMoeglich ⟨1989, 1, 1⟩ false = false ∧
    ersatzanspruch false ⟨1990, 1, 1⟩ true ja false = offen ∧ ersatzanspruch false ⟨1990, 1, 1⟩ true ja true = offen ∧
    ersatzanspruch true ⟨1988, 12, 31⟩ true ja false = ja ∧ ersatzanspruch true ⟨1988, 12, 30⟩ true ja false = offen ∧
    ersatzanspruch true ⟨1990, 1, 1⟩ true ja true = nein ∧ ersatzanspruch true ⟨1990, 1, 1⟩ false ja false = offen ∧
    ersatzanspruch true ⟨1990, 1, 1⟩ true offen false = offen ∧ ersatzanspruch true ⟨1990, 1, 1⟩ true nein false = nein ∧
    ersatzbetrag 100 80 = 80 ∧ ersatzbetrag 80 100 = 80 ∧
    kuendigungsschutz muster49 = ja ∧
    kuendigungsschutz { muster49 with anbotZugegangenAm := some ⟨1982, 6, 30⟩ } = nein ∧
    kuendigungsschutz { muster49 with anbotZugegangenAm := some ⟨1982, 6, 30⟩, angenommenAm := some ⟨1982, 12, 30⟩ } = offen ∧
    kuendigungsschutz { muster49 with anbotZugegangenAm := some ⟨1982, 6, 30⟩, angenommenAm := some ⟨1982, 12, 31⟩ } = nein ∧
    kuendigungsschutz { muster49 with anbotZugegangenAm := some ⟨1982, 6, 30⟩, angenommenAm := some ⟨1983, 1, 1⟩ } = nein ∧
    kuendigungsschutz { muster49 with anbotZugegangenAm := some ⟨1982, 6, 30⟩, andereVereinbarung := true } = offen ∧
    kuendigungsschutz { muster49 with anbotZugegangenAm := some ⟨1982, 7, 1⟩ } = ja ∧
    kuendigungsschutz { muster49 with mietengesetzVereinbart := true } = offen ∧
    kuendigungsschutz { muster49 with bestandsdauerVereinbart := true } = offen ∧
    kuendigungsschutz { muster49 with neuGeschaffen := false } = offen ∧
    kuendigungsschutz { muster49 with vorInkraftGeschlossen := false } = offen ∧
    untermiete ⟨1981, 1, 1⟩ false = nein ∧ untermiete ⟨1981, 1, 1⟩ true = offen ∧ untermiete ⟨1982, 1, 1⟩ false = offen := by
  decide +kernel

/-! ## § 49a: Befristung vor dem 1. März 1994 -/

/-- § 49a Abs 1 MRG:
    @key p49a/abs1/satz1
    @key p49a/abs1/satz2
    Eine vor dem 1. März 1994 geschlossene Befristung bleibt wirksam, wenn sie nach den damaligen Bestimmungen wirksam war, und unwirksam, wenn sie es damals nicht war (Baustein `wirksamkeitBleibt`). -/
def befristung1994 (abschluss : Datum) (damalsWirksam : Wertung) : Bestand :=
  wirksamkeitBleibt ⟨1994, 3, 1⟩ abschluss damalsWirksam

/-- § 49a Abs 2 MRG:
    @key p49a/abs2
    Wird ein vor dem 1. März 1994 geschlossener, nach den damaligen Bestimmungen des § 1 Abs 2 Z 3 oder § 29 Abs 1 Z 3 lit c wirksam befristeter Mietvertrag (`damalsWirksamBefristet`, Wertung) nach dem 28. Februar 1994 erneuert, gilt die Erneuerung als Abschluss eines neuen Mietvertrags (`ja`); sonst sagt Abs 2 nichts (`offen`). -/
def erneuerung1994 (abschluss erneuertAm : Datum) (damalsWirksamBefristet : Wertung) : Wertung :=
  if vor abschluss ⟨1994, 3, 1⟩ && nach ⟨1994, 2, 28⟩ erneuertAm then damalsWirksamBefristet else offen

theorem befristung_grenzen :
    befristung1994 ⟨1994, 2, 28⟩ ja = .bleibtWirksam ∧ befristung1994 ⟨1994, 2, 28⟩ nein = .bleibtUnwirksam ∧
    befristung1994 ⟨1994, 2, 28⟩ offen = .offen ∧ befristung1994 ⟨1994, 3, 1⟩ ja = .ungeregelt ∧
    erneuerung1994 ⟨1993, 1, 1⟩ ⟨1994, 3, 1⟩ ja = ja ∧ erneuerung1994 ⟨1993, 1, 1⟩ ⟨1994, 2, 28⟩ ja = offen ∧
    erneuerung1994 ⟨1994, 3, 1⟩ ⟨1994, 6, 1⟩ ja = offen ∧ erneuerung1994 ⟨1993, 1, 1⟩ ⟨1994, 3, 1⟩ nein = nein ∧
    erneuerung1994 ⟨1993, 1, 1⟩ ⟨1994, 3, 1⟩ offen = offen ∧ erneuerung1994 ⟨1994, 2, 28⟩ ⟨1994, 3, 1⟩ ja = ja := by
  decide

/-! ## § 49b: Wohnrechtsänderungsgesetz 1997 (BGBl. I Nr. 22/1997) -/

/-- Inkrafttreten nach § 49b Abs 1 (und Abs 13). -/
def inkraft1997 : Datum := ⟨1997, 3, 1⟩

/-- § 49b Abs 1 MRG:
    @key p49b/abs1
    Die aufgezählten Änderungen treten mit 1. März 1997 in Kraft. -/
theorem inkraft1997_tag : inkraft1997 = ⟨1997, 3, 1⟩ := rfl

/-- § 49b Abs 2, 3, 4 (Satz 1), 5 (Satz 1 und Z 1 und 2) MRG:
    @key p49b/abs2
    @key p49b/abs3/satz1
    @key p49b/abs3/z1
    @key p49b/abs3/z2
    @key p49b/abs4/satz1
    @key p49b/abs5/satz1
    @key p49b/abs5/z1
    @key p49b/abs5/z2
    Die neue Fassung gilt für Aufwendungen, Mietverhältnisse, Verlängerungszeiträume und Umwandlungszeiträume, die nach dem 28. Februar 1997 beginnen beziehungsweise vorgenommen werden (`neuWennNach`). Das RIS führt zu § 49b Abs 5 zusätzlich eine Anmerkung zur Aufhebung des Abs 6 durch den VfGH (gleicher Schlüssel). -/
def neuNach1997 (beginn : Datum) : Anwendung := neuWennNach ⟨1997, 2, 28⟩ beginn

/-- § 49b Abs 4 Satz 2 MRG:
    @key p49b/abs4/satz2
    Bei der Berechnung der Differenz ist für den Zeitraum vor dem 1. März 1997 § 16 Abs 7 in der damaligen Fassung zugrunde zu legen (`.bisherig`). -/
def differenzZeitraum (tag : Datum) : Anwendung := bisherigWennVor inkraft1997 tag

/-- § 49b Abs 7 MRG:
    @key p49b/abs7/satz1
    @key p49b/abs7/satz2
    Eine vor dem 1. März 1997 geschlossene Befristung bleibt wirksam beziehungsweise unwirksam, je nachdem, wie sie nach den damaligen Bestimmungen zu beurteilen war (Baustein `wirksamkeitBleibt`). -/
def befristung1997 (abschluss : Datum) (damalsWirksam : Wertung) : Bestand :=
  wirksamkeitBleibt inkraft1997 abschluss damalsWirksam

/-- § 49b Abs 8 MRG:
    @key p49b/abs8
    Wird ein vor dem 1. März 1997 geschlossener, nach den damaligen Bestimmungen wirksam befristeter Mietvertrag (`damalsWirksam`, Wertung) für einen Zeitraum nach dem 28. Februar 1997 verlängert (`verlaengerungBeginn`), gilt § 29 Abs 1 Z 3 lit b oder c in der neuen Fassung. -/
def verlaengerung1997 (abschluss verlaengerungBeginn : Datum) (damalsWirksam : Wertung) : Wertung :=
  if vor abschluss inkraft1997 && nach ⟨1997, 2, 28⟩ verlaengerungBeginn then damalsWirksam else offen

/-- § 49b Abs 9 Satz 1 MRG:
    @key p49b/abs9/satz1
    § 29 Abs 4a in der neuen Fassung gilt auch für Mietverhältnisse, die vor dem 1. März 1997 begonnen haben (Baustein `auchVorherBegruendet`, ab dem Inkrafttreten). -/
def abs4aAuchFruehere (begonnen tag : Datum) : Anwendung := auchVorherBegruendet inkraft1997 begonnen tag false

/-- § 49b Abs 9 Satz 2 MRG:
    @key p49b/abs9/satz2
    Endet das Mietverhältnis vor dem 1. September 1997, kann der Vermieter die Verlängerung nur in sinngemäßer Anwendung des § 569 ZPO verhindern (`ja`); sonst sagt Satz 2 nichts (`offen`). -/
def verhinderungNurNachZpo (endeAm : Datum) : Wertung :=
  if vor endeAm ⟨1997, 9, 1⟩ then ja else offen

/-- § 49b Abs 10 MRG:
    @key p49b/abs10
    § 29 Abs 4b in der neuen Fassung ist nur auf Mietverhältnisse anzuwenden, die nach dem 28. Februar 1997 begonnen haben oder nach diesem Zeitpunkt schon einmal rechtswirksam verlängert worden sind (`.neu`); sonst gilt sie nicht (`.neuGiltNicht`). -/
def abs4b (begonnenAm : Datum) (erstmaligVerlaengertAm : Option Datum) : Anwendung :=
  if nach ⟨1997, 2, 28⟩ begonnenAm then .neu
  else match erstmaligVerlaengertAm with
    | some v => if nach ⟨1997, 2, 28⟩ v then .neu else .neuGiltNicht
    | none => .neuGiltNicht

/-- § 49b Abs 11 MRG:
    @key p49b/abs11
    Die Verfahrensvorschriften in der neuen Fassung gelten für Verfahren, die nach dem 28. Februar 1997 anhängig gemacht wurden (`.neu`); auf zu diesem Zeitpunkt anhängige gelten die bisherigen (`.bisherig`, Baustein `anhaengigZumStichtag`). -/
def verfahren1997 (anhaengigGemacht : Datum) (beendet : Option Datum) : Anwendung :=
  if nach ⟨1997, 2, 28⟩ anhaengigGemacht then .neu else anhaengigZumStichtag inkraft1997 anhaengigGemacht beendet

/-- § 49b Abs 12 MRG:
    @key p49b/abs12
    § 37 Abs 2a in der neuen Fassung gilt für Abrechnungsperioden, die nach dem 31. Dezember 1997 beginnen (`neuWennNach`). -/
def abrechnungsperiode1997 (beginn : Datum) : Anwendung := neuWennNach ⟨1997, 12, 31⟩ beginn

/-- § 49b Abs 13 MRG:
    @key p49b/abs13
    Im Übrigen gilt das Gesetz ab dem 1. März 1997 auch für früher geschlossene Mietverträge (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege1997 (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft1997 abschluss tag abweichend

theorem abs49b_grenzen :
    neuNach1997 ⟨1997, 3, 1⟩ = .neu ∧ neuNach1997 ⟨1997, 2, 28⟩ = .ungeregelt ∧
    differenzZeitraum ⟨1997, 2, 28⟩ = .bisherig ∧ differenzZeitraum ⟨1997, 3, 1⟩ = .ungeregelt ∧
    befristung1997 ⟨1997, 2, 28⟩ ja = .bleibtWirksam ∧ befristung1997 ⟨1997, 2, 28⟩ nein = .bleibtUnwirksam ∧
    befristung1997 ⟨1997, 2, 28⟩ offen = .offen ∧ befristung1997 ⟨1997, 3, 1⟩ ja = .ungeregelt ∧
    verlaengerung1997 ⟨1996, 1, 1⟩ ⟨1997, 3, 1⟩ ja = ja ∧ verlaengerung1997 ⟨1996, 1, 1⟩ ⟨1997, 2, 28⟩ ja = offen ∧
    verlaengerung1997 ⟨1997, 3, 1⟩ ⟨1997, 6, 1⟩ ja = offen ∧ verlaengerung1997 ⟨1996, 1, 1⟩ ⟨1997, 3, 1⟩ nein = nein ∧
    abs4aAuchFruehere ⟨1996, 1, 1⟩ ⟨1997, 3, 1⟩ = .neu ∧ abs4aAuchFruehere ⟨1996, 1, 1⟩ ⟨1997, 2, 28⟩ = .ungeregelt ∧
    abs4aAuchFruehere ⟨1997, 3, 1⟩ ⟨1997, 3, 1⟩ = .ungeregelt ∧
    verhinderungNurNachZpo ⟨1997, 8, 31⟩ = ja ∧ verhinderungNurNachZpo ⟨1997, 9, 1⟩ = offen ∧
    abs4b ⟨1997, 3, 1⟩ none = .neu ∧ abs4b ⟨1997, 2, 28⟩ none = .neuGiltNicht ∧
    abs4b ⟨1996, 1, 1⟩ (some ⟨1997, 3, 1⟩) = .neu ∧ abs4b ⟨1996, 1, 1⟩ (some ⟨1997, 2, 28⟩) = .neuGiltNicht ∧
    verfahren1997 ⟨1997, 3, 1⟩ none = .neu ∧ verfahren1997 ⟨1997, 2, 28⟩ none = .bisherig ∧
    verfahren1997 ⟨1997, 2, 1⟩ (some ⟨1997, 2, 28⟩) = .ungeregelt ∧
    abrechnungsperiode1997 ⟨1998, 1, 1⟩ = .neu ∧ abrechnungsperiode1997 ⟨1997, 12, 31⟩ = .ungeregelt ∧
    auchFruehereVertraege1997 ⟨1997, 2, 28⟩ ⟨1997, 3, 1⟩ false = .neu ∧ auchFruehereVertraege1997 ⟨1997, 2, 28⟩ ⟨1997, 3, 1⟩ true = .ungeregelt ∧
    auchFruehereVertraege1997 ⟨1997, 3, 1⟩ ⟨1997, 3, 1⟩ false = .ungeregelt := by
  decide

/-! ## § 49c: Wohnrechtsnovelle 2000 (BGBl. I Nr. 36/2000) -/

/-- Inkrafttreten nach § 49c Abs 1 (und Abs 9). -/
def inkraft2000 : Datum := ⟨2000, 7, 1⟩

/-- § 49c Abs 1 MRG:
    @key p49c/abs1
    Die aufgezählten Änderungen sowie die Aufhebung der §§ 29a und 44 treten mit 1. Juli 2000 in Kraft. -/
theorem inkraft2000_tag : inkraft2000 = ⟨2000, 7, 1⟩ := rfl

/-- Besteht das vor dem 1. Juli 2000 eingegangene Hausbesorger-Dienstverhältnis am `tag` noch (also über den 30. Juni 2000 hinaus)? -/
def dienstverhaeltnisBesteht (beginn : Datum) (beendetAm : Option Datum) (tag : Datum) : Bool :=
  vor beginn inkraft2000 && Datum.le inkraft2000 tag && (match beendetAm with | none => true | some e => Datum.le tag e)

/-- § 49c Abs 2 Satz 2 MRG:
    @key p49c/abs2/satz2
    Die durch die Beendigung des Dienstverhältnisses eintretende Änderung wird erst ab der der Beendigung nachfolgenden Abrechnungsperiode wirksam: der Tag nach dem Ende der Abrechnungsperiode, in die die Beendigung fällt (`periodenEnde`). -/
def aenderungWirksamAb (periodenEnde : Datum) : Datum := Datum.folgetag periodenEnde

/-- § 49c Abs 2 Satz 1 und 2 MRG:
    @key p49c/abs2/satz1
    Solange auf Grund eines vor dem 1. Juli 2000 eingegangenen, nach dem 30. Juni 2000 weiter aufrechten Dienstverhältnisses nach dem Hausbesorgergesetz eine Wohnung als Hausbesorgerdienstwohnung benützt wird, zählt sie zu den allgemeinen Teilen des Hauses (`ja`). Nach Satz 2 wirkt die Beendigung erst ab der folgenden Abrechnungsperiode (`aenderungWirksamAb`): Bis zum Ende der Abrechnungsperiode der Beendigung (`periodenEnde`) zählt die Wohnung weiter dazu. Sonst sagt Satz 1 nichts (`offen`). -/
def zaehltZuAllgemeinenTeilen (beginn : Datum) (beendetAm : Option Datum) (periodenEnde tag : Datum) : Wertung :=
  if vor beginn inkraft2000 && Datum.le inkraft2000 tag &&
      (match beendetAm with | none => true | some _ => Datum.lt tag (aenderungWirksamAb periodenEnde)) then ja else offen

/-- § 49c Abs 3 Satz 1 MRG:
    @key p49c/abs3/satz1
    § 16 Abs 7 und § 26 Abs 3 in der neuen Fassung gelten für Mietverhältnisse, die nach dem 30. Juni 2000 beginnen, und für Verlängerungszeiträume, die nach dem 30. Juni 2000 beginnen (`neuWennNach`). -/
def neuNach2000 (beginn : Datum) : Anwendung := neuWennNach ⟨2000, 6, 30⟩ beginn

/-- § 49c Abs 3 Satz 2 MRG:
    @key p49c/abs3/satz2
    Bei einem vor dem 1. Juli 2000 begonnenen befristeten Mietverhältnis (`befristet`) gilt eine Verminderung des höchstzulässigen Mietzinses ab dem Zeitpunkt der Umwandlung in einen Mietvertrag auf unbestimmte Zeit (`umwandlungAm`) nicht mehr (`ja`, ab dem Umwandlungstag); ob die Verminderung schriftlich ausgewiesen war, ist ausdrücklich unerheblich (kein Parameter, siehe `verminderung_ausweisung_unerheblich`). Sonst sagt Satz 2 nichts (`offen`). -/
def verminderungEntfaellt (begonnenAm : Datum) (befristet : Bool) (umwandlungAm : Option Datum) (tag : Datum) : Wertung :=
  match umwandlungAm with
  | some u => if vor begonnenAm inkraft2000 && befristet && Datum.le u tag then ja else offen
  | none => offen

/-- § 49c Abs 4 und 7 MRG:
    @key p49c/abs4
    @key p49c/abs7
    Die bisherigen Fassungen von § 16 Abs 7b, § 29 Abs 4a bis 4c und § 34 Abs 5 gelten weiter für Mietverhältnisse und Verlängerungszeiträume, die vor dem 1. Juli 2000 begonnen haben (`.bisherig`). -/
def bisherigFuerZeitraum (beginn : Datum) : Anwendung := bisherigWennVor inkraft2000 beginn

/-- § 49c Abs 5 MRG:
    @key p49c/abs5
    Solange ein vor dem 1. Juli 2000 eingegangenes Hausbesorger-Dienstverhältnis nach dem 30. Juni 2000 aufrecht ist, gelten § 23 Abs 1, § 21 Abs 1 Z 8 und § 37 Abs 1 Z 12 in der bisherigen Fassung (`.bisherig`). -/
def hausbesorgerBisherig (beginn : Datum) (beendetAm : Option Datum) (tag : Datum) : Anwendung :=
  if dienstverhaeltnisBesteht beginn beendetAm tag then .bisherig else .ungeregelt

/-- § 49c Abs 6 MRG:
    @key p49c/abs6/satz1
    @key p49c/abs6/satz2
    Eine vor dem 1. Juli 2000 geschlossene Befristung bleibt wirksam beziehungsweise unwirksam, je nachdem, wie sie nach den damaligen Bestimmungen zu beurteilen war (Baustein `wirksamkeitBleibt`). -/
def befristung2000 (abschluss : Datum) (damalsWirksam : Wertung) : Bestand :=
  wirksamkeitBleibt inkraft2000 abschluss damalsWirksam

/-- § 49c Abs 8 MRG:
    @key p49c/abs8
    § 44 MRG in der Fassung der Wohnrechtsnovelle 1999 ist auf Verfahren über die Unwirksamkeit von Mietzinsvereinbarungen weiter anzuwenden, die vor dem 1. Juli 2000 anhängig gemacht worden sind (`.bisherig`). -/
def verfahrenP44 (anhaengigGemacht : Datum) : Anwendung := bisherigWennVor inkraft2000 anhaengigGemacht

/-- § 49c Abs 9 MRG:
    @key p49c/abs9
    Im Übrigen gilt die Wohnrechtsnovelle 2000 ab dem 1. Juli 2000 auch für früher geschlossene Mietverträge (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege2000 (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft2000 abschluss tag abweichend

/-- Die Ausweisung der Verminderung spielt für § 49c Abs 3 Satz 2 keine Rolle: das Ergebnis hängt allein vom Beginn des Mietverhältnisses ab. -/
theorem verminderung_ausweisung_unerheblich (b : Datum) (f : Bool) (u : Option Datum) (t : Datum) :
    verminderungEntfaellt b f u t = (match u with | some u' => if vor b inkraft2000 && f && Datum.le u' t then ja else offen | none => offen) := rfl

theorem abs49c_grenzen :
    dienstverhaeltnisBesteht ⟨1999, 1, 1⟩ none ⟨2000, 7, 1⟩ = true ∧ dienstverhaeltnisBesteht ⟨1999, 1, 1⟩ none ⟨2000, 6, 30⟩ = false ∧
    dienstverhaeltnisBesteht ⟨2000, 7, 1⟩ none ⟨2000, 7, 1⟩ = false ∧
    dienstverhaeltnisBesteht ⟨1999, 1, 1⟩ (some ⟨2000, 8, 1⟩) ⟨2000, 8, 1⟩ = true ∧ dienstverhaeltnisBesteht ⟨1999, 1, 1⟩ (some ⟨2000, 8, 1⟩) ⟨2000, 8, 2⟩ = false ∧
    zaehltZuAllgemeinenTeilen ⟨1999, 1, 1⟩ none ⟨2001, 12, 31⟩ ⟨2001, 1, 1⟩ = ja ∧ zaehltZuAllgemeinenTeilen ⟨1999, 1, 1⟩ none ⟨2001, 12, 31⟩ ⟨2000, 7, 1⟩ = ja ∧ zaehltZuAllgemeinenTeilen ⟨2001, 1, 1⟩ none ⟨2001, 12, 31⟩ ⟨2001, 2, 1⟩ = offen ∧
    zaehltZuAllgemeinenTeilen ⟨1999, 1, 1⟩ (some ⟨2001, 3, 15⟩) ⟨2001, 6, 30⟩ ⟨2001, 6, 30⟩ = ja ∧ zaehltZuAllgemeinenTeilen ⟨1999, 1, 1⟩ (some ⟨2001, 3, 15⟩) ⟨2001, 6, 30⟩ ⟨2001, 7, 1⟩ = offen ∧
    zaehltZuAllgemeinenTeilen ⟨1999, 1, 1⟩ none ⟨2001, 12, 31⟩ ⟨2000, 6, 30⟩ = offen ∧
    aenderungWirksamAb ⟨2001, 12, 31⟩ = ⟨2002, 1, 1⟩ ∧
    neuNach2000 ⟨2000, 7, 1⟩ = .neu ∧ neuNach2000 ⟨2000, 6, 30⟩ = .ungeregelt ∧
    verminderungEntfaellt ⟨2000, 6, 30⟩ true (some ⟨2001, 1, 1⟩) ⟨2001, 1, 1⟩ = ja ∧ verminderungEntfaellt ⟨2000, 6, 30⟩ true (some ⟨2001, 1, 1⟩) ⟨2000, 12, 31⟩ = offen ∧
    verminderungEntfaellt ⟨2000, 7, 1⟩ true (some ⟨2001, 1, 1⟩) ⟨2001, 1, 1⟩ = offen ∧ verminderungEntfaellt ⟨2000, 6, 30⟩ false (some ⟨2001, 1, 1⟩) ⟨2001, 1, 1⟩ = offen ∧
    verminderungEntfaellt ⟨2000, 6, 30⟩ true none ⟨2001, 1, 1⟩ = offen ∧
    bisherigFuerZeitraum ⟨2000, 6, 30⟩ = .bisherig ∧ bisherigFuerZeitraum ⟨2000, 7, 1⟩ = .ungeregelt ∧
    hausbesorgerBisherig ⟨1999, 1, 1⟩ none ⟨2000, 7, 1⟩ = .bisherig ∧ hausbesorgerBisherig ⟨1999, 1, 1⟩ (some ⟨2000, 7, 1⟩) ⟨2000, 7, 2⟩ = .ungeregelt ∧
    hausbesorgerBisherig ⟨2000, 7, 1⟩ none ⟨2000, 7, 2⟩ = .ungeregelt ∧
    befristung2000 ⟨2000, 6, 30⟩ ja = .bleibtWirksam ∧ befristung2000 ⟨2000, 6, 30⟩ nein = .bleibtUnwirksam ∧
    befristung2000 ⟨2000, 6, 30⟩ offen = .offen ∧ befristung2000 ⟨2000, 7, 1⟩ ja = .ungeregelt ∧
    verfahrenP44 ⟨2000, 6, 30⟩ = .bisherig ∧ verfahrenP44 ⟨2000, 7, 1⟩ = .ungeregelt ∧
    auchFruehereVertraege2000 ⟨2000, 6, 30⟩ ⟨2000, 7, 1⟩ false = .neu ∧ auchFruehereVertraege2000 ⟨2000, 6, 30⟩ ⟨2000, 7, 1⟩ true = .ungeregelt ∧
    auchFruehereVertraege2000 ⟨2000, 7, 1⟩ ⟨2000, 7, 1⟩ false = .ungeregelt := by
  decide

end AustrianLawLean.MRG.BetriebskostenUmstellungVerteilungsschluessel
