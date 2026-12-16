import AustrianLawLean.Grundlagen.Wertung

/-!
# Anspruchsberechtigung: Zweck, Personenkreis und Zuständigkeit bei mehreren Ansprüchen (§§ 1, 2, 3, 3a, 3b, 6 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 1 (`NOR40130104`), § 2 (`NOR12106997`), § 3 (`NOR40277590`), § 3a (`NOR40168006`), § 3b (`NOR40130111`), § 6 (`NOR40154073`).

Das Modul erfasst den ersten Abschnitt des Bundespflegegeldgesetzes (BPGG): wer überhaupt Pflegegeld bekommen kann (§ 3: Bezieher einer Grundleistung wie Pension oder Rente, § 3a: österreichische Staatsbürger und Gleichgestellte ohne Grundleistung, § 3b: Ausbildung im Ausland) und welcher Entscheidungsträger bei mehreren Ansprüchen zuständig ist (§ 6). Die Stufen und Beträge (§§ 4, 5) stehen in `AustrianLawLean.BPGG.Pflegegeld`, die Einstufung in `AustrianLawLean.BPGG.Einstufung`. Die einzelnen Entscheidungsträger nach § 22 stehen in `AustrianLawLean.BPGG.Entscheidungstraeger`. Hier wird nichts doppelt modelliert.

Zitate:
* **§ 1 BPGG:**
  * § 1: „Das Pflegegeld hat den Zweck, in Form eines Beitrages pflegebedingte Mehraufwendungen pauschaliert abzugelten, um pflegebedürftigen Personen soweit wie möglich die notwendige Betreuung und Hilfe zu sichern sowie die Möglichkeit zu verbessern, ein selbstbestimmtes, bedürfnisorientiertes Leben zu führen.“
* **§ 2 BPGG:**
  * § 2 Satz 1: „Soweit im folgenden personenbezogene Bezeichnungen nur in männlicher Form angeführt sind, beziehen sie sich auf Frauen und Männer in gleicher Weise.“
  * § 2 Satz 2: „Bei der Anwendung auf bestimmte Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 3 BPGG:**
  * § 3 Abs 1 Satz 1: „Anspruch auf Pflegegeld nach Maßgabe der Bestimmungen dieses Bundesgesetzes besteht für nachstehende Personen, sofern sie ihren gewöhnlichen Aufenthalt im Inland haben:“
  * § 3 Abs 1 Z 1 Satz 1: „Bezieher einer Vollrente, deren Pflegebedarf durch den Arbeits(Dienst)unfall oder die Berufskrankheit verursacht wurde, oder einer Pension (ausgenommen die Knappschaftspension) nach dem“
  * § 3 Abs 1 Z 1 lit a: „Allgemeinen Sozialversicherungsgesetz (ASVG), BGBl. Nr. 189/1955;“
  * § 3 Abs 1 Z 1 lit b: „Gewerblichen Sozialversicherungsgesetz (GSVG), BGBl. Nr. 560/1978;“
  * § 3 Abs 1 Z 1 lit c: „Freiberuflichen Sozialversicherungsgesetz (FSVG), BGBl. Nr. 624/1978;“
  * § 3 Abs 1 Z 1 lit d: „Bauern-Sozialversicherungsgesetz (BSVG), BGBl. Nr. 559/1978;“
  * § 3 Abs 1 Z 1 lit e: „Notarversicherungsgesetz 1972 (NVG 1972), BGBl. Nr. 66;“
  * § 3 Abs 1 Z 1 lit f: „Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967;“
  * § 3 Abs 1 Z 1 lit g: „§ 80 des Strafvollzugsgesetzes (StVG), BGBl. Nr. 144/1969;“
  * § 3 Abs 1 Z 1 lit h: „Allgemeinen Pensionsgesetz (APG), BGBl. I Nr. 142/2004;“
  * § 3 Abs 1 Z 2: „die nach § 8 Abs.1 Z 3 lit. h, i und l ASVG teilversicherten Kinder, Schüler und Studenten, deren Pflegebedarf durch den Arbeitsunfall oder die Berufskrankheit verursacht wurde, in der Zeit vom Tag nach Abschluss der Heilbehandlung bis zu dem Zeitpunkt, in dem der Schulbesuch voraussichtlich abgeschlossen gewesen und der Eintritt in das Erwerbsleben erfolgt wäre;“
  * § 3 Abs 1 Z 3: „Personen, deren Rente nach den sozialversicherungsrechtlichen Vorschriften abgefunden worden ist, wenn deren Pflegebedarf durch den Arbeits(Dienst)unfall oder die Berufskrankheit verursacht wurde;“
  * § 3 Abs 1 Z 4 Satz 1: „Bezieher eines Ruhe- oder Versorgungsgenusses, Übergangsbeitrages, Versorgungsgeldes, Unterhaltsbeitrages oder Emeritierungsbezuges nach“
  * § 3 Abs 1 Z 4 lit a: „dem Pensionsgesetz 1965 (PG 1965), BGBl. Nr. 340;“
  * § 3 Abs 1 Z 4 lit b: „dem Landeslehrer-Dienstrechtsgesetz (LDG 1984), BGBl. Nr. 302;“
  * § 3 Abs 1 Z 4 lit c: „dem Land- und forstwirtschaftlichen Landeslehrer-Dienstrechtsgesetz (LLDG 1985), BGBl. Nr. 296;“
  * § 3 Abs 1 Z 4 lit d: „dem Bezügegesetz, BGBl. Nr. 273/1972;“
  * § 3 Abs 1 Z 4 lit e: „dem Verfassungsgerichtshofgesetz (VerfGG 1953), BGBl. Nr. 85;“
  * § 3 Abs 1 Z 4 lit f: „dem Dorotheumsgesetz, BGBl. Nr. 66/1979;“
  * § 3 Abs 1 Z 4 lit g: „dem Bundestheaterpensionsgesetz (BThPG), BGBl. Nr. 159/1958;“
  * § 3 Abs 1 Z 4 lit h: „dem Epidemiegesetz 1950, BGBl. Nr. 186;“
  * § 3 Abs 1 Z 4 lit i: „Entschließungen des Bundespräsidenten, mit denen außerordentliche Versorgungsgenüsse gewährt wurden;“
  * § 3 Abs 1 Z 4 lit j: „der Bundesbahn-Pensionsordnung 1966, BGBl. Nr. 313;“
  * § 3 Abs 1 Z 4 lit k: „Artikel V des Bundesgesetzes BGBl. Nr. 148/1988 und nach § 163 des Beamten-Dienstrechtsgesetzes 1979 (BDG 1979), BGBl. Nr. 333, in der bis 28. Februar 1998 geltenden Fassung;“
  * § 3 Abs 1 Z 4 lit l: „dem Bundesbahn-Pensionsgesetz (BB-PG), BGBl. I Nr. 95/2000;“
  * § 3 Abs 1 Z 5 Satz 1: „Bezieher von Renten, Beihilfen oder Ausgleichen nach dem“
  * § 3 Abs 1 Z 5 lit a: „Kriegsopferversorgungsgesetz 1957 (KOVG 1957), BGBl. Nr. 152;“
  * § 3 Abs 1 Z 5 lit b: „Heeresversorgungsgesetz (HVG), BGBl. Nr. 27/1964;“
  * § 3 Abs 1 Z 5 lit c: „Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947;“
  * § 3 Abs 1 Z 5 lit d: „Impfschadengesetz, BGBl. Nr. 371/1973;“
  * § 3 Abs 1 Z 6 Satz 1: „Personen, deren Rente gemäß“
  * § 3 Abs 1 Z 6 lit a: „§ 56 KOVG 1957;“
  * § 3 Abs 1 Z 6 lit b: „§ 61 HVG;“
  * § 3 Abs 1 Z 6 lit c: „§ 2 OFG umgewandelt wurde;“
  * § 3 Abs 1 Z 7: „Bezieher eines Sonderruhegeldes nach Art. X des Nachtschwerarbeitsgesetzes (NSchG), BGBl. Nr. 354/1981;“
  * § 3 Abs 1 Z 8: „Bezieher einer Hilfeleistung nach § 2 Z 1 des Verbrechensopfergesetzes (VOG), BGBl. Nr. 288/1972, oder von gleichartigen Ausgleichen nach § 14a VOG;“
  * § 3 Abs 1 Z 9: „Bezieher eines Ruhe- oder Versorgungsgenusses, Versorgungsgeldes, Unterhaltsbeitrages (auf Pensionsleistungen), Übergangsbeitrages, Ruhebezuges, einer Zuwendung, Rente, Versehrtenrente oder vergleichbaren Leistung nach landesgesetzlichen Bestimmungen in den jeweils geltenden Fassungen;“
  * § 3 Abs 1 Z 10: „Bezieher eines Rehabilitationsgeldes gemäß § 143a ASVG oder § 84 B-KUVG.“
  * § 3 Abs 2: „Als Bezieher nach Abs. 1 gelten auch Personen, denen ein Anspruch auf eine Grundleistung rechtskräftig zuerkannt wurde, die Grundleistung jedoch zur Gänze ruht, noch nicht angefallen ist oder auf Grund von Anrechnungsbestimmungen zur Gänze nicht ausgezahlt wird.“
  * § 3 Abs 3 Satz 1: „Der Bundesminister für Arbeit, Gesundheit und Soziales ist ermächtigt, mit Zustimmung des Bundesministers für Finanzen nach Anhörung der für das Bundesgebiet jeweils in Betracht kommenden gesetzlichen beruflichen Vertretung mit Verordnung folgende Personen in den anspruchsberechtigten Personenkreis nach Abs. 1 einzubeziehen, wenn sie keinen Anspruch auf eine Pension oder eine gleichartige Leistung nach bundes- oder landesgesetzlichen Vorschriften haben:“
  * § 3 Abs 3 Z 1: „Bezieher von wiederkehrenden Versorgungsleistungen gemäß § 64 Abs. 1 Z 1, 2, 4 und 5 des Ärztegesetzes 1984 (ÄrzteG), BGBl. Nr. 373;“
  * § 3 Abs 3 Z 2: „Bezieher von wiederkehrenden Versorgungsleistungen gemäß § 50 der Rechtsanwaltsordnung, RGBl. Nr. 96/1868;“
  * § 3 Abs 3 Z 3: „Bezieher von wiederkehrenden Leistungen gemäß § 29 des Ziviltechnikerkammergesetzes 1993, BGBl. Nr. 157/1994.“
  * § 3 Abs 4: „Der Bundesminister für Arbeit und Soziales ist ermächtigt, mit Zustimmung des Bundesministers für Finanzen nach Anhörung der in Betracht kommenden Interessenvertretungen mit Verordnung weitere Personengruppen, die nicht der gesetzlichen Pensionsversicherung unterliegen, in den anspruchsberechtigten Personenkreis nach Abs. 1 einzubeziehen, sofern der Anspruch auf eine Pension, einen Ruhe(Versorgungs)genuß oder eine gleichartige Leistung auf einer privatrechtlichen Vereinbarung beruht.“
  * § 3 Abs 5: „Voraussetzung für die Erlassung einer Verordnung gemäß Abs. 3 oder 4 ist das Vorliegen eines der Gesamtfinanzierung dieses Bundesgesetzes vergleichbaren Beitrages der einzubeziehenden Personengruppen zu dem durch die Einbeziehung entstehenden Mehraufwand.“
  * § 3 Abs 6: „In der gemäß Abs. 3 oder 4 erlassenen Verordnung ist der Entscheidungsträger (§ 22) zu bezeichnen, dem die Durchführung des Bundespflegegeldgesetzes hinsichtlich der einbezogenen Personengruppen obliegt.“
* **§ 3a BPGG:**
  * § 3a Abs 1: „Anspruch auf Pflegegeld nach Maßgabe der Bestimmungen dieses Bundesgesetzes besteht auch ohne Grundleistung gemäß § 3 Abs. 1 und 2 für österreichische Staatsbürger, die ihren gewöhnlichen Aufenthalt im Inland haben, sofern nach der Verordnung (EG) Nr. 883/2004 zur Koordinierung der Systeme der sozialen Sicherheit, ABl. Nr. L 166 vom 30.04.2004 S. 1, zuletzt berichtigt ABl. Nr. L 204 vom 04.08.2007 S. 30, zuletzt geändert durch die Verordnung (EU) Nr. 1372/2013, ABl. Nr. L 346 vom 20.12.2013 S. 27 nicht ein anderer Mitgliedstaat für Pflegeleistungen zuständig ist.“
  * § 3a Abs 2 Satz 1: „Den österreichischen Staatsbürgern sind gleichgestellt:“
  * § 3a Abs 2 Z 1: „Fremde, die nicht unter eine der folgenden Ziffern fallen, insoweit sich eine Gleichstellung aus Staatsverträgen oder Unionsrecht ergibt, oder“
  * § 3a Abs 2 Z 2: „Fremde, denen gemäß § 3 des Asylgesetzes 2005, BGBl. I Nr. 100/2005, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 38/2011, Asyl gewährt wurde, oder“
  * § 3a Abs 2 Z 3: „Personen, die über ein unionsrechtliches Aufenthaltsrecht gemäß §§ 15a und 15b des Fremdenpolizeigesetzes 2005 (FPG), BGBl. I Nr. 100/2005, oder gemäß §§ 51 bis 54a und 57 des Niederlassungs- und Aufenthaltsgesetzes (NAG), BGBl. I Nr. 100/2005, verfügen, oder“
  * § 3a Abs 2 Z 4 Satz 1: „Personen, die über einen Aufenthaltstitel“
  * § 3a Abs 2 Z 4 lit a: „Blaue Karte EU … gemäß § 42 NAG,“
  * § 3a Abs 2 Z 4 lit b: „Daueraufenthalt-EG … gemäß § 45 NAG,“
  * § 3a Abs 2 Z 4 lit c: „Daueraufenthalt-Familienangehöriger … gemäß § 48 NAG,“
  * § 3a Abs 2 Z 4 lit d: „Familienangehöriger … gemäß § 47 Abs. 2 NAG oder“
  * § 3a Abs 2 Z 4 lit e: „gemäß § 49 NAG verfügen.“
  * § 3a Abs 3 Satz 1: „Keinen Anspruch auf Pflegegeld gemäß Abs. 1 haben insbesondere“
  * § 3a Abs 3 Z 1: „Personen, die gemäß § 3 Abs. 3 und 4 in den anspruchsberechtigten Personenkreis nach § 3 Abs. 1 einbezogen werden können, aber noch nicht einbezogen worden sind,“
  * § 3a Abs 3 Z 2: „nicht erwerbstätige EWR-Bürger, Schweizer Staatsangehörige und deren Angehörige jeweils in den ersten drei Monaten ihres Aufenthaltes,“
  * § 3a Abs 3 Z 3: „Personen während ihres visumsfreien oder visumspflichtigen Aufenthaltes im Inland,“
  * § 3a Abs 3 Z 4: „Personen, die nur ein vorübergehendes Aufenthaltsrecht gemäß § 13 Abs. 1 des Asylgesetzes 2005, BGBl. I Nr. 100/2005, haben.“
* **§ 3b BPGG:**
  * § 3b: „Von der Anspruchsvoraussetzung des gewöhnlichen Aufenthaltes im Inland gemäß § 3 Abs. 1 bis 4 und § 3a Abs. 1 ist abzusehen, wenn der Aufenthalt im Ausland im Interesse einer erforderlichen Ausbildung gelegen ist.“
* **§ 6 BPGG:**
  * § 6 Abs 1: „Bei Zusammentreffen mehrerer Ansprüche auf Pflegegeld nach diesem Bundesgesetz wird das Pflegegeld nur einmal geleistet.“
  * § 6 Abs 2 Satz 1: „In den Fällen des Abs. 1 richtet sich die Zuständigkeit zur Entscheidung und Leistung nach folgender Rangordnung:“
  * § 6 Abs 2 Z 1: „Träger der Unfallversicherung,“
  * § 6 Abs 2 Z 2: „Träger der Pensionsversicherung,“
  * § 6 Abs 2 Z 3: „Entscheidungsträger gemäß § 22 Abs. 1 Z 3 und 4,“
  * § 6 Abs 2 Z 4: „Entscheidungsträger gemäß § 22 Abs. 1 Z 5.“
  * § 6 Abs 3 Satz 1: „Bei gleichrangigen Ansprüchen ist zuständig:“
  * § 6 Abs 3 Z 1: „der Träger, gegenüber dem ein Eigenanspruch besteht, vor dem, gegenüber dem ein Hinterbliebenenanspruch besteht;“
  * § 6 Abs 3 Z 2: „subsidiär der Träger, gegenüber dem der höchste Leistungsanspruch besteht.“
  * § 6 Abs 4 Satz 1: „Die Zuständigkeit zur Gewährung des Pflegegeldes gemäß Abs. 2 und 3 wird durch eine später erworbene zusätzliche Anspruchsberechtigung gemäß § 3 nicht berührt.“
  * § 6 Abs 4 Satz 2: „Dies gilt nicht in Fällen des § 3 Abs. 1 Z 10 und des § 3a.“
  * § 6 Abs 5: „Bestehen über die Zuständigkeit zur Entscheidung und Leistung Zweifel, bestimmt der Bundesminister für Arbeit, Soziales und Konsumentenschutz, welcher Entscheidungsträger zuständig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 1: 14, § 2: 0, § 3: 41, § 3a: 15, § 3b: 0, § 6: 2 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen und übernommen sind nur Rechtssätze, die an einer Rechenregel des Moduls hängen; die übrigen Treffer (etwa zu Einstufung, Bobath-Methode, Unterhalt) betreffen andere Paragraphen und sind hier nicht wiedergegeben. Rechtssätze im Wortlaut:
* Zum gewöhnlichen Aufenthalt (§ 3, Wertung im Modell):
* § 3, OGH **RS0106709** (`ECLI:AT:OGH0002:1996:RS0106709`, 10ObS2207/96y; 10ObS401/97m; 10ObS197/98p; 10ObS247/98x; 10ObS28/99m; 10ObS129/04z; 10ObS28/11g; 10ObS172/10g; 10ObS87/11h; 10ObS181/10f; 10ObS191/13f; 10ObS74/14a; 10ObS62/21x; 10ObS145/21b; 10ObS137/22b; 10ObS54/26b; 2026-06-30): »Der Begriff "gewöhnlicher Aufenthalt im Inland" wird weder im BPGG definiert, noch enthalten die Materialien entsprechende Hinweise. Im Hinblick auf die besondere Bedeutung, die der Zuständigkeitsnorm des § 66 JN sonst in der österreichischen Rechtsordnung zukommt, wird der gewöhnliche Aufenthalt in § 3 Abs 1 BPGG im Sinne der Definition des § 66 Abs 2 zu verstehen sein.«
* § 3, OGH **RS0106711** (`ECLI:AT:OGH0002:1996:RS0106711`, 10ObS2207/96y; 10ObS401/97m; 10ObS197/98p; 10ObS347/98x; 10ObS28/99m; 10ObS103/01x; 10ObS166/01m; 10ObS129/04z; 10ObS74/14a; 10ObS137/22b; 2023-07-24): »Der Anspruch auf Pflegegeld hängt zunächst nur von der tatsächlichen physischen Anwesenheit im Bundesgebiet ab. Auf rechtliche Aspekte, insbesondere die Erlaubtheit des Aufenthaltes (insbesondere nach fremdenpolizeilichen Vorschriften), kommt es daher ebensowenig an wie auf die allfällige Motivation für den Aufenthalt in Österreich. Der faktische Aufenthalt allein genügt freilich nicht. Die örtliche Nahebeziehung des Pflegegeldwerbers muß vielmehr eine höhere Intensität erreichen. Für die Qualifizierung des Aufenthaltes als "gewöhnlich" sind seine Dauer und Beständigkeit sowie andere Umstände persönlicher oder beruflicher Art zu berücksichtigen, die dauerhafte Beziehungen zwischen einer Person und ihrem Aufenthalt anzeigen. Auf ein besonderes voluntatives Element ("Verbleibeabsicht") kommt es - im Gegensatz zum ordentlichen Wohnsitz bzw nunmehr zum Hauptwohnsitz - nicht an.«
* § 3, OGH **RS0106712** (`ECLI:AT:OGH0002:1996:RS0106712`, 10ObS2207/96y; 10ObS401/97m; 10ObS197/98p; 10ObS347/98x; 10ObS28/99m; 10ObS103/01x; 10ObS166/01m; 10ObS83/04k; 10ObS129/04z; 10ObS145/21b; 10ObS137/22b; 10ObS76/26p; 2026-08-25): »Nur vorübergehende bzw kurzfristige Auslandsaufenthalte beeinträchtigen den Anspruch auf Pflegegeld nicht. Abwesenheiten bis zu vier Wochen sind daher - ohne Rücksicht auf ihre Gründe - jedenfalls als unschädlich anzusehen. Wegen des engen Zusammenhanges zwischen Pflegegeld und Grundleistung im Sinne des § 3 BPGG gehen die Kommentatoren grundsätzlich davon aus, daß bei einem Auslandsaufenthalt, der im Kalenderjahr zwei Monate (vgl. § 89 Abs 2 ASVG) überschreitet, kein gewöhnlicher Aufenthalt im Inland mehr gegeben ist. Seine oberste Begrenzung wird ein Auslandsaufenthalt jedenfalls dann finden müssen, wenn er eine Dauer erreicht hat, die geeignet ist, einen gewöhnlichen Aufenthalt im Ausland zu begründen. Ein Auslandsaufenthalt, der die Hälfte des Jahres übersteigt, führt auf jeden Fall zum Wegfall der Voraussetzungen für die Gewährung von Pflegegeld. Der Auslandsaufenthalt überwiegt in einem solchen Fall eindeutig. Zur Frage, bis zu welcher Dauer eines Auslandsaufenthaltes noch von einem vorübergehenden Auslandsaufenthalt gesprochen werden kann, der nicht zur Entziehung des Pflegegeldes nach § 9 Abs 2 BPGG führt, wurde in der Entscheidung nicht abschließend Stellung genommen.« Einordnung: Hinweis auf eine Grenze bei vier Wochen (unschädlich), zwei Monaten (Kommentatoren) und der Hälfte des Jahres; das Modell rechnet keine Tage Auslandsaufenthalt, sondern übernimmt das Ergebnis als Wertung.
* § 3, OGH **RS0119112** (`ECLI:AT:OGH0002:2004:RS0119112`, 10ObS83/04k; 10ObS34/11i; 10ObS191/13f; 10ObS62/21x; 10ObS145/21b; 10ObS137/22b; 10ObS54/26b; 2026-06-30): »Wenn sich ein Pensionsberechtigter mehr als die Hälfte des Jahres im Ausland aufhält, kann nicht davon ausgegangen werden, dass er noch einen gewöhnlichen Aufenthalt im Inland hat. Der Auslandsaufenthalt überwiegt in einem solchen Fall eindeutig. Dass der Kläger daneben auch noch Beziehungen zu Österreich unterhielt, ändert nichts an der Tatsache, dass er in der Zeit seines Auslandsaufenthaltes keinen gewöhnlichen Aufenthalt im Inland hatte. Ein Anspruch auf Ausgleichszulage besteht daher nicht.«
* § 3, OGH **RS0106713** (`ECLI:AT:OGH0002:1996:RS0106713`, 10ObS2207/96y; 10ObS191/13f; 2014-01-28): »Die Erteilung einer Härten vermeidenden Ausnahmegenehmigung ist im Bundespflegegeldgesetz selbst dann nicht möglich, wenn der betreffende Aufenthalt im Ausland durch die Pflege bedingt ist bzw der Verbesserung des Zustands der pflegebedürftigen Person dient.« Einordnung: stützt, dass § 3b die einzige Ausnahme vom gewöhnlichen Aufenthalt im Inland ist (Modell: `aufenthaltVoraussetzung`).
* Zum Personenkreis (§ 3):
* § 3, OGH **RS0117519** (`ECLI:AT:OGH0002:2003:RS0117519`, 10ObS1/03z; 10ObS177/04h; 10ObS36/14p; 10ObS2/14p; 10ObS86/14s; 2014-08-26): »"EWR-Pensionisten" wurden bisher nicht in den anspruchsberechtigten Personenkreis nach dem BPGG einbezogen und sie gehören auch nicht zu der im § 3 Abs 3 und 4 BPGG umschriebenen Personengruppe, die in den Kreis der nach dem BPGG anspruchsberechtigten Personen einbezogen werden kann (vgl auch 10 ObS 321/00d; 10 ObS 286/02k).«
* § 3, OGH **RS0061689** (`ECLI:AT:OGH0002:1995:RS0061689`, 10ObS93/95; 10ObS2418/96b; 10ObS2351/96z; 10ObS2207/96y; 10ObS278/98z; 10ObS333/98p; 10ObS103/01x; 10ObS166/01m; 10ObS165/16m; 10ObS137/22b; 2023-07-24): »Die Entziehung setzt den Wegfall einer Voraussetzungen für die Gewährung von Pflegegeld voraus. Eine Voraussetzung für die Gewährung von Pflegegeld fällt insbesondere dann weg, wenn die bisher berechtigte Person ihren gewöhnlichen Aufenthalt nicht mehr im Inland hat, wenn ihr keine Grundleistung mehr gebührt (§ 3 Abs 1 BPGG) oder ihr Pflegebedarf infolge einer Änderung der tatsächlichen Verhältnisse durchschnittlich nicht mehr als fünfzig Stunden monatlich beträgt (§ 4 Abs 1 und Abs 2 leg cit).«
* Zu § 3a:
* § 3a, OGH **RS0131205** (`ECLI:AT:OGH0002:2016:RS0131205`, 10ObS83/16b; 10ObS123/16k; 10ObS101/18b; 10ObS34/20b; 10ObS56/21i; 10ObS202/21k; 10ObS31/22i; 10ObS112/22a; 10ObS40/25t; 2025-06-03): »Für die Bestimmung des zuständigen Mitgliedstaates auch nach § 3a Abs 1 BPGG idF BGBl I 2015/12 sind allein die Kollisionsregeln nach Art 11 ff der VO 883/2004 heranzuziehen.«
* § 3a, OGH **RS0134492** (`ECLI:AT:OGH0002:2023:RS0134492`, 10ObS62/23z; 10ObS79/23z; 10ObS106/23w; 10ObS115/23v; 2023-12-19): »Personen, die vorübergehenden Schutz nach der MassenzustromRL genießen, zählen zu dem gemäß § 3a Abs 2 Z 1 BPGG erfassten Personenkreis und haben daher bei Erfüllung der übrigen Anspruchsvoraussetzungen einen Anspruch auf Pflegegeld.«
* § 3a, OGH **RS0129314** (`ECLI:AT:OGH0002:2013:RS0129314`, 10ObS153/13t; 10ObS161/13v; 10ObS1/14s; 10ObS3/14k; 10ObS62/23z; 10ObS79/23z; 2023-09-28): »Da Pflegegeld europarechtlich eine Leistung bei Krankheit darstellt« und »haben subsidiär Schutzberechtigte gemäß § 3a Abs 2 Z 1 BPGG iVm Art 28 RL 2004/83/EG Anspruch auf Pflegegeld, weil sich ein Anspruch auf Gleichstellung mit österreichischen Staatsbürgern aus dem Unionsrecht ergibt.« (der Rechtssatz sagt dazwischen, dass der Begriff der Kernleistungen auch die Unterstützung bei Krankheit umfasst)
* § 3a, OGH **RS0132088** (`ECLI:AT:OGH0002:2018:RS0132088`, 10ObS51/18z; 10ObS43/18y; 10ObS81/18m; 10ObS116/20m; 2020-10-13): »Mangels planwidriger Unvollständigkeit kommt eine analoge Ausdehnung des § 3a Abs 2 Z 4 BPGG auf Personen, die lediglich über einen Aufenthaltstitel nach § 47 Abs 3 NAG verfügen, nicht in Betracht.«
* Zu § 6:
* § 6, OGH **RS0110593** (`ECLI:AT:OGH0002:1998:RS0110593`, 10ObS283/98k; 10ObS44/17v; 10ObS86/18x; 10ObS80/22w; 2022-09-13): »Beim Anspruch einer gewerblich Selbständigen auf Pflegegeld nach dem BPGG, den dieser gegen den Träger der Unfallversicherung (vgl. § 6 Abs 2 Z 1 BPGG) geltend macht, handelt es sich um eine "Streitsache nach dem GSVG" im Sinne des § 12 Abs 3 ASGG, sodaß alle fachkundigen Laienrichter dem Kreis der Arbeitgeber anzugehören haben.« Einordnung: betrifft die Gerichtsbesetzung bei einem Anspruch gegen den Unfallversicherungsträger, nicht die Rangordnung; keine Rechenregel.

Nicht übernommen (gelesen, ohne Beitrag zu den modellierten Regeln): RS0106555, RS0106399, RS0106398, RS0106237 (zu § 1: Zweck, Auslegungsleitlinie, Einstufung von Kindern, Verrichtungen), RS0125815, RS0111053, RS0113136, RS0113135, RKL0000051, RS0119596 (§ 1), RS0085478, RS0106710, RS0131278 (§ 3, Aufenthaltsbegriff und Verfassungsmäßigkeit, ohne eigene Rechenregel), RS0135425, RS0134479, RS0134061 (§ 3a, Kollisionsrecht der Koordinierungsverordnung: das Modell führt die Frage nur als Wertung `anderenMitgliedstaatZustaendig`), RW0000455 (§ 6, Einstufung).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt. Zu den Rechtssätzen über den gewöhnlichen Aufenthalt gilt: Der Wortlaut des § 3 Abs 1 Satz 1 nennt den Begriff nur; die Auslegung nach § 66 JN (RS0106709) und die Tagesgrenzen (RS0106712) stammen allein aus der Rechtsprechung. Das ist keine Abweichung vom Wortlaut, sondern dessen Ausfüllung; das Modell führt sie als Wertung.

## Befunde

* **Ohne Grundleistung kein Pflegegeld nach § 3, aber nach § 3a möglich (`anspruchGesamt`):** Wer zu keinem Personenkreis des § 3 Abs 1 gehört, hat dennoch Anspruch, wenn er nach § 3a gleichgestellt ist und kein anderer Mitgliedstaat zuständig ist. Ein feststehender Ausschlussgrund nach § 3a Abs 3 schlägt offene Merkmale (`anspruch3a_ausschluss_schlaegt_offen`).
* **Das Fehlen des Bezugs steht fest (`zugehoerig_ohne_bezug`):** Hat jemand weder eine Grundleistung noch gilt Abs 2 oder die Abfindung, ist die Zugehörigkeit „nein“, auch wenn die Unfallkausalität offen ist.
* **Unfallkausalität gilt nur für Vollrente, Z 2 und Z 3 (`kausalNoetig`):** Bei einer Pension (Z 1) und bei den übrigen Ziffern ist die Frage, ob der Pflegebedarf durch einen Arbeitsunfall verursacht wurde, ohne Bedeutung (`zugehoerig_pension_ohne_kausalitaet`).
* **§ 3b macht aus „nein“ ein „ja“ nur bei Ausbildung im Ausland (`aufenthaltVoraussetzung_ausbildung`):** Fehlt der gewöhnliche Aufenthalt im Inland und liegt keine erforderliche Ausbildung im Ausland vor, ist die Voraussetzung nicht erfüllt.
* **Rangordnung vor Eigenanspruch vor Höhe (`zustaendigkeit_beispiele`):** Der Unfallversicherungsträger geht dem Pensionsversicherungsträger vor, bei gleichem Rang der Eigenanspruch dem Hinterbliebenenanspruch, danach der höhere Leistungsanspruch; bei vollem Gleichstand bleibt nur der Minister (§ 6 Abs 5).
* **Eine später erworbene Anspruchsberechtigung ändert die Zuständigkeit nicht, außer Z 10 und § 3a (`zustaendigkeit_spaeter_erworben`).**

**Annahmen:**

* Gewöhnlicher Aufenthalt, Unfallkausalität, „voraussichtlich“ abgeschlossener Schulbesuch (Z 2), Gleichstellung nach Staatsverträgen oder Unionsrecht (§ 3a Abs 2 Z 1) und die Zuständigkeit eines anderen Mitgliedstaats nach der Verordnung (EG) Nr. 883/2004 sind Wertungen oder Eingaben des Aufrufers (Voreinstellung offen), keine Rechnung des Modells.
* Die Ziffern des § 3 Abs 1 werden nicht nach den einzelnen Gesetzen (ASVG, GSVG, KOVG und so weiter) aufgelöst; der Aufrufer ordnet den Fall einer Ziffer zu und sagt, ob der Bezug besteht (`Bezug`).
* **Lesart zu § 6 Abs 3 Z 2 (höchster Leistungsanspruch):** Der Wortlaut sagt nicht, woran der Leistungsanspruch gemessen wird. Das Modell vergleicht einen vom Aufrufer gelieferten Betrag in Cent (`Anspruch.hoehe`). Bei gleichem Betrag bleibt der Fall ungeklärt (`Zustaendigkeit.ministerBestimmt`, Abs 5).
* **Lesart zu § 6 Abs 4:** Ein später erworbener zusätzlicher Anspruch wird bei der Bestimmung des Zuständigen nicht berücksichtigt (außer Z 10 und § 3a); der bisherige Zuständige bleibt es, solange sein eigener Anspruch besteht.

## Nicht modelliert

* @nicht-modelliert p1/t1: Zweckbestimmung. Sie wirkt als Auslegungsleitlinie (RS0106237 des OGH: nicht nur programmatische Erklärung), hat aber selbst keine prüfbare Voraussetzung und keine Rechtsfolge.
* @nicht-modelliert p2/t1: Sprachregelung (personenbezogene Bezeichnungen gelten für Frauen und Männer), ohne Rechtsfolge im Modell.
* @nicht-modelliert p3/abs3: Verordnungsermächtigung des Bundesministers, weitere Personengruppen (Versorgungsleistungen nach ÄrzteG, Rechtsanwaltsordnung, Ziviltechnikerkammergesetz) einzubeziehen; die Verordnung ist nicht Gegenstand dieses Pakets, im Modell gibt es keinen Personenkreis kraft Verordnung. Wer nur kraft Verordnung einbezogen werden könnte, aber nicht einbezogen ist, hat nach § 3a Abs 3 Z 1 keinen Anspruch (`Lage3a.ausschlussNachAbs3`).
* @nicht-modelliert p3/abs4: Verordnungsermächtigung für Gruppen außerhalb der gesetzlichen Pensionsversicherung (privatrechtliche Vereinbarung), keine Verordnung im Modell.
* @nicht-modelliert p3/abs5: Voraussetzung für den Erlass einer Verordnung nach Abs 3 oder 4 (vergleichbarer Finanzierungsbeitrag); richtet sich an den Verordnungsgeber, nicht an den Einzelfall.
* @nicht-modelliert p3/abs6: Pflicht des Verordnungsgebers, in der Verordnung den Entscheidungsträger zu bezeichnen; richtet sich an den Verordnungsgeber.

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 56 Mutanten, 53 gültig, 48 getötet, 5 überlebt, 3 ungültig.

* **Überlebende:** Fünf Überlebende, alle gleichwertig: Das Vertauschen der Argumente von `Wertung.und` und `Wertung.oder` (`zugehoerig`, `aufenthaltVoraussetzung`, `anspruch3`, `anspruch3a`, `anspruchGesamt`) ändert nichts, weil die Kleene-Verknüpfungen kommutativ sind.
* **Sätze ohne brechenden Mutanten:** Keine.
* **Definitionen ohne gültigen Mutanten:** Keine.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 3a, 3b, 6 BPGG | `zugehoerig_ohne_bezug`, `zugehoerig_pension_ohne_kausalitaet`, `zugehoerig_vollrente`, `zugehoerig_z2`

namespace AustrianLawLean.BPGG.Anspruchsberechtigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Der Personenkreis nach § 3 -/

/-- Die Personenkreise des § 3 Abs 1; `z1Vollrente` und `z1Pension` sind die beiden Hälften von Z 1 (Vollrente nur, wenn der
Pflegebedarf durch den Arbeits(Dienst)unfall oder die Berufskrankheit verursacht wurde; Pension ohne diese Bedingung).
@key p3/abs1/satz1 -/
inductive Kreis where
  /-- Z 1: Bezieher einer Vollrente (Pflegebedarf durch Arbeitsunfall oder Berufskrankheit verursacht). -/
  | z1Vollrente
  /-- Z 1: Bezieher einer Pension nach ASVG, GSVG, FSVG, BSVG, NVG, B-KUVG, StVG § 80 oder APG (nicht Knappschaftspension). -/
  | z1Pension
  /-- Z 2: teilversicherte Kinder, Schüler und Studenten, Pflegebedarf durch Arbeitsunfall verursacht, in der Zeit nach der Heilbehandlung. -/
  | z2
  /-- Z 3: Personen mit abgefundener Rente, Pflegebedarf durch Arbeitsunfall oder Berufskrankheit verursacht. -/
  | z3
  /-- Z 4: Bezieher eines Ruhe- oder Versorgungsgenusses und ähnlicher Leistungen nach den dort genannten Dienstrechtsgesetzen. -/
  | z4
  /-- Z 5: Bezieher von Renten, Beihilfen oder Ausgleichen nach KOVG, HVG, OFG, Impfschadengesetz. -/
  | z5
  /-- Z 6: Personen, deren Rente nach § 56 KOVG, § 61 HVG oder § 2 OFG umgewandelt wurde. -/
  | z6
  /-- Z 7: Bezieher eines Sonderruhegeldes nach dem Nachtschwerarbeitsgesetz. -/
  | z7
  /-- Z 8: Bezieher einer Hilfeleistung nach dem Verbrechensopfergesetz oder gleichartiger Ausgleiche. -/
  | z8
  /-- Z 9: Bezieher gleichartiger Leistungen nach landesgesetzlichen Bestimmungen. -/
  | z9
  /-- Z 10: Bezieher eines Rehabilitationsgeldes nach § 143a ASVG oder § 84 B-KUVG. -/
  | z10
  deriving DecidableEq, Repr

/-- Wie die Person zur Grundleistung steht. -/
inductive Bezug where
  /-- Bezieher einer Grundleistung (Abs 1). -/
  | bezieher
  /-- Abs 2: Der Anspruch auf eine Grundleistung wurde rechtskräftig zuerkannt, sie ruht aber zur Gänze, ist noch nicht angefallen oder wird auf
  Grund von Anrechnungsbestimmungen zur Gänze nicht ausgezahlt. -/
  | zuerkanntNichtAusgezahlt
  /-- Die Zugehörigkeit beruht nicht auf einem Bezug: Z 2 (teilversichert in der Zeit nach der Heilbehandlung) und Z 3 (Rente abgefunden). -/
  | ohneBezug
  /-- Weder Bezug noch eine der anderen Grundlagen. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen zum Personenkreis. Die Wertungen haben die Voreinstellung `offen`. -/
structure Grundleistungslage where
  /-- Der Personenkreis, dem der Fall zugeordnet wird. -/
  kreis : Kreis
  /-- Der Bezug (Pflichtfeld). -/
  bezug : Bezug
  /-- Wurde der Pflegebedarf durch Arbeits(Dienst)unfall oder Berufskrankheit verursacht? (Z 1 Vollrente, Z 2, Z 3.) -/
  unfallkausal : Wertung := .offen
  /-- Z 2: Liegt der Zeitpunkt in der Zeit vom Tag nach Abschluss der Heilbehandlung bis zu dem Zeitpunkt, in dem der Schulbesuch voraussichtlich
  abgeschlossen gewesen wäre? -/
  zeitfensterZ2 : Wertung := .offen
  deriving DecidableEq, Repr

/-- Verlangt der Personenkreis die Unfallkausalität? Ja bei der Vollrente (Z 1) sowie bei Z 2 und Z 3; nein bei der Pension (Z 1)
und bei den übrigen Ziffern.
@key p3/abs1/z1/satz1
@key p3/abs1/z2
@key p3/abs1/z3 -/
def kausalNoetig : Kreis → Bool
  | .z1Vollrente => true
  | .z2 => true
  | .z3 => true
  | _ => false

/-- Passt die Art des Bezugs zum Personenkreis? Z 2 und Z 3 beruhen nicht auf einem Bezug, alle anderen Ziffern auf einem Bezug (Abs 1)
oder auf der Gleichstellung nach Abs 2. -/
def bezugPasst (k : Kreis) (b : Bezug) : Bool :=
  match k, b with
  | .z2, .ohneBezug => true
  | .z3, .ohneBezug => true
  | .z2, _ => false
  | .z3, _ => false
  | _, .bezieher => true
  | _, .zuerkanntNichtAusgezahlt => true
  | _, _ => false

/-- **§ 3 Abs 1 und 2:** Gehört die Person zu einem Personenkreis? Fehlt der Bezug (oder passt er nicht zur Ziffer), steht „nein“ fest, auch
wenn die Unfallkausalität offen ist. Sonst entscheidet bei Vollrente, Z 2 und Z 3 die Unfallkausalität (bei Z 2 zusammen mit dem Zeitfenster), bei den
übrigen Ziffern ist die Zugehörigkeit „ja“.
@key p3/abs1
@key p3/abs2 -/
def zugehoerig (l : Grundleistungslage) : Wertung :=
  if bezugPasst l.kreis l.bezug = false then .nein
  else if l.kreis = .z2 then Wertung.und l.unfallkausal l.zeitfensterZ2
  else if kausalNoetig l.kreis then l.unfallkausal
  else .ja

/-- **§ 3b und die Voraussetzung des gewöhnlichen Aufenthalts:** Der gewöhnliche Aufenthalt im Inland ist Anspruchsvoraussetzung (§ 3 Abs 1 Satz 1
und § 3a Abs 1); davon ist abzusehen, wenn der Aufenthalt im Ausland im Interesse einer erforderlichen Ausbildung liegt. Kleene-„oder“: Ist der
Aufenthalt im Inland gegeben, steht die Voraussetzung fest; fehlt er und liegt keine erforderliche Ausbildung vor, fehlt sie.
@key p3b/t1 -/
def aufenthaltVoraussetzung (aufenthaltInland ausbildungImAusland : Wertung) : Wertung :=
  Wertung.oder aufenthaltInland ausbildungImAusland

/-- **§ 3 Abs 1 Satz 1:** Anspruch auf Pflegegeld nach § 3 (ohne die übrigen Voraussetzungen des § 4): zugehörig und Aufenthaltsvoraussetzung.
@key p3/abs1/satz1 -/
def anspruch3 (l : Grundleistungslage) (aufenthaltInland ausbildungImAusland : Wertung) : Wertung :=
  Wertung.und (zugehoerig l) (aufenthaltVoraussetzung aufenthaltInland ausbildungImAusland)

/-! ## Österreichische Staatsbürger und Gleichgestellte (§ 3a) -/

/-- Wer gleichgestellt ist (§ 3a Abs 2). Der Aufrufer wählt den Konstruktor, dessen Tatsachen vorliegen.
@key p3a/abs2 -/
inductive Gleichstellung where
  /-- Österreichischer Staatsbürger (Abs 1). -/
  | staatsbuerger
  /-- Z 1: Fremde, soweit sich die Gleichstellung aus Staatsverträgen oder Unionsrecht ergibt (Wertung). -/
  | z1 (staatsvertragOderUnionsrecht : Wertung)
  /-- Z 2: Fremde, denen nach § 3 AsylG 2005 Asyl gewährt wurde. -/
  | z2Asyl
  /-- Z 3: Personen mit unionsrechtlichem Aufenthaltsrecht nach §§ 15a, 15b FPG oder §§ 51 bis 54a, 57 NAG. -/
  | z3Unionsrecht
  /-- Z 4: Personen mit Aufenthaltstitel „Blaue Karte EU“, „Daueraufenthalt-EG“, „Daueraufenthalt-Familienangehöriger“, „Familienangehöriger“
  nach § 47 Abs 2 NAG oder nach § 49 NAG. -/
  | z4Aufenthaltstitel
  /-- Keine dieser Gruppen. -/
  | keine
  deriving DecidableEq, Repr

/-- Ist die Person österreichischen Staatsbürgern gleichgestellt? Staatsbürger, Z 2, Z 3 und Z 4 stehen fest („ja“); Z 1 ist eine Wertung; wer in
keine Gruppe fällt, ist nicht gleichgestellt („nein“).
@key p3a/abs1
@key p3a/abs2 -/
def gleichgestellt : Gleichstellung → Wertung
  | .staatsbuerger => .ja
  | .z1 w => w
  | .z2Asyl => .ja
  | .z3Unionsrecht => .ja
  | .z4Aufenthaltstitel => .ja
  | .keine => .nein

/-- Die Tatsachen zu § 3a. -/
structure Lage3a where
  /-- Staatsbürgerschaft oder Gleichstellung (Pflichtfeld). -/
  status : Gleichstellung
  /-- Ist nach der Verordnung (EG) Nr. 883/2004 ein anderer Mitgliedstaat für Pflegeleistungen zuständig? (Wertung.) -/
  anderenMitgliedstaatZustaendig : Wertung := .offen
  /-- Liegt einer der Ausschlussgründe des Abs 3 vor (Z 1: in den Personenkreis einbeziehbar, aber nicht einbezogen; Z 2: nicht erwerbstätiger
  EWR-Bürger oder Schweizer in den ersten drei Monaten des Aufenthalts; Z 3: visumsfreier oder visumspflichtiger Aufenthalt; Z 4: nur
  vorübergehendes Aufenthaltsrecht nach § 13 Abs 1 AsylG 2005)? Pflichtfeld: eine Tatsache, nicht voreingestellt. -/
  ausschlussNachAbs3 : Bool
  deriving DecidableEq, Repr

/-- **§ 3a Abs 1 und 3:** Anspruch ohne Grundleistung. Ein feststehender Ausschlussgrund nach Abs 3 schlägt jedes offene Merkmal („nein“);
sonst müssen Gleichstellung, Aufenthaltsvoraussetzung (mit § 3b) und die Nichtzuständigkeit eines anderen Mitgliedstaats vorliegen.
@key p3a/abs1
@key p3a/abs3 -/
def anspruch3a (l : Lage3a) (aufenthaltInland ausbildungImAusland : Wertung) : Wertung :=
  if l.ausschlussNachAbs3 = true then .nein
  else
    Wertung.und (gleichgestellt l.status)
      (Wertung.und (aufenthaltVoraussetzung aufenthaltInland ausbildungImAusland)
        (Wertung.nicht l.anderenMitgliedstaatZustaendig))

/-- Anspruch auf Pflegegeld nach § 3 oder nach § 3a („auch ohne Grundleistung“): Kleene-„oder“. -/
def anspruchGesamt (l : Grundleistungslage) (a : Lage3a) (aufenthaltInland ausbildungImAusland : Wertung) : Wertung :=
  Wertung.oder (anspruch3 l aufenthaltInland ausbildungImAusland) (anspruch3a a aufenthaltInland ausbildungImAusland)

/-! ## Mehrere Ansprüche und Zuständigkeit (§ 6) -/

/-- Die Rangordnung des § 6 Abs 2.
@key p6/abs2 -/
inductive Rang where
  /-- Z 1: Träger der Unfallversicherung. -/
  | unfallversicherung
  /-- Z 2: Träger der Pensionsversicherung. -/
  | pensionsversicherung
  /-- Z 3: Entscheidungsträger nach § 22 Abs 1 Z 3 und 4. -/
  | entscheidungstraegerZ3Z4
  /-- Z 4: Entscheidungsträger nach § 22 Abs 1 Z 5. -/
  | entscheidungstraegerZ5
  deriving DecidableEq, Repr

/-- Die Stelle in der Rangordnung (1 ist der höchste Rang). -/
def Rang.nr : Rang → Nat
  | .unfallversicherung => 1
  | .pensionsversicherung => 2
  | .entscheidungstraegerZ3Z4 => 3
  | .entscheidungstraegerZ5 => 4

/-- Ein Anspruch gegen einen Träger. -/
structure Anspruch where
  /-- Kennzahl des Trägers (zur Unterscheidung mehrerer Träger gleichen Rangs). -/
  traeger : Nat
  /-- Rang in der Rangordnung des Abs 2. -/
  rang : Rang
  /-- Eigenanspruch (sonst Hinterbliebenenanspruch). -/
  eigenanspruch : Bool
  /-- Höhe des Leistungsanspruchs in Cent (Annahme: der Aufrufer liefert den Vergleichswert). -/
  hoehe : Nat
  /-- Wurde der Anspruch erst nach der Zuständigkeitsbestimmung erworben (Abs 4)? -/
  spaeterErworben : Bool
  /-- Beruht der Anspruch auf § 3 Abs 1 Z 10 oder auf § 3a? -/
  z10Oder3a : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Zuständigkeitsprüfung. -/
inductive Zustaendigkeit where
  /-- Es besteht kein (zu berücksichtigender) Anspruch. -/
  | keinAnspruch
  /-- Zuständig ist der Träger mit dieser Kennzahl. -/
  | traeger (nr : Nat)
  /-- Gleichrangig und gleich hoch: Der Bundesminister bestimmt den Entscheidungsträger (Abs 5). -/
  | ministerBestimmt
  deriving DecidableEq, Repr

/-- Berücksichtigt wird ein Anspruch, wenn er nicht erst später erworben wurde oder auf Z 10 oder § 3a beruht (Abs 4).
@key p6/abs4 -/
def beruecksichtigt (a : Anspruch) : Bool := !a.spaeterErworben || a.z10Oder3a

/-- Der höchste Rang (kleinste Nummer) unter den Ansprüchen. -/
def hoechsterRang (as : List Anspruch) : Nat :=
  as.foldl (fun m a => min m a.rang.nr) 5

/-- Der höchste Betrag unter den Ansprüchen. -/
def hoechsteHoehe (as : List Anspruch) : Nat :=
  as.foldl (fun m a => max m a.hoehe) 0

/-- **§ 6 Abs 1 bis 5:** Das Pflegegeld wird nur einmal geleistet (Abs 1); zuständig ist der Träger des höchsten Rangs (Abs 2); bei gleichem Rang
der Träger mit Eigenanspruch vor dem mit Hinterbliebenenanspruch, subsidiär der mit dem höchsten Leistungsanspruch (Abs 3); später erworbene
Ansprüche zählen nicht, außer Z 10 und § 3a (Abs 4). Bleibt mehr als ein Träger übrig, bestimmt der Bundesminister (Abs 5).
@key p6/abs1
@key p6/abs2
@key p6/abs3
@key p6/abs5 -/
def zustaendig (alle : List Anspruch) : Zustaendigkeit :=
  let bere := alle.filter beruecksichtigt
  match bere with
  | [] => .keinAnspruch
  | _ =>
    let r := hoechsterRang bere
    let gleichRang := bere.filter (fun a => a.rang.nr = r)
    let eigen := gleichRang.filter (fun a => a.eigenanspruch)
    let kandidaten := if eigen.isEmpty then gleichRang else eigen
    let h := hoechsteHoehe kandidaten
    match kandidaten.filter (fun a => a.hoehe = h) with
    | [a] => .traeger a.traeger
    | _ => .ministerBestimmt

/-! ## Sätze -/

/-- Fehlt der Bezug, steht „nein“ fest, auch bei offener Unfallkausalität. -/
theorem zugehoerig_ohne_bezug (k : Kreis) :
    zugehoerig { kreis := k, bezug := .keiner } = .nein := by
  cases k <;> rfl

/-- Bei einer Pension (Z 1) ist die Unfallkausalität ohne Bedeutung. -/
theorem zugehoerig_pension_ohne_kausalitaet (b : Bezug) (w : Wertung) (hb : b = .bezieher ∨ b = .zuerkanntNichtAusgezahlt) :
    zugehoerig { kreis := .z1Pension, bezug := b, unfallkausal := w } = .ja := by
  rcases hb with rfl | rfl <;> rfl

/-- Bei der Vollrente entscheidet die Unfallkausalität: bei „offen“ ist das Ergebnis offen, bei „nein“ steht es fest. -/
theorem zugehoerig_vollrente (w : Wertung) :
    zugehoerig { kreis := .z1Vollrente, bezug := .bezieher, unfallkausal := w } = w := by
  rfl

/-- Z 2 verlangt Unfallkausalität und Zeitfenster; ein feststehendes „nein“ eines der beiden schlägt ein offenes anderes. -/
theorem zugehoerig_z2 :
    zugehoerig { kreis := .z2, bezug := .ohneBezug, unfallkausal := .nein, zeitfensterZ2 := .offen } = .nein ∧
    zugehoerig { kreis := .z2, bezug := .ohneBezug, unfallkausal := .ja, zeitfensterZ2 := .offen } = .offen ∧
    zugehoerig { kreis := .z2, bezug := .ohneBezug, unfallkausal := .ja, zeitfensterZ2 := .ja } = .ja ∧
    zugehoerig { kreis := .z2, bezug := .zuerkanntNichtAusgezahlt, unfallkausal := .ja, zeitfensterZ2 := .ja } = .nein := by
  decide

/-- Z 3 beruht auf der Abfindung, nicht auf einem Bezug; Z 4 bis Z 10 verlangen einen Bezug oder die Gleichstellung nach Abs 2. -/
theorem zugehoerig_z3_und_z4 :
    zugehoerig { kreis := .z3, bezug := .ohneBezug, unfallkausal := .ja } = .ja ∧
    zugehoerig { kreis := .z3, bezug := .bezieher, unfallkausal := .ja } = .nein ∧
    zugehoerig { kreis := .z4, bezug := .zuerkanntNichtAusgezahlt } = .ja ∧
    zugehoerig { kreis := .z10, bezug := .ohneBezug } = .nein ∧
    zugehoerig { kreis := .z10, bezug := .bezieher } = .ja := by
  decide

/-- § 3b: Mit erforderlicher Ausbildung im Ausland entfällt der Aufenthalt im Inland; ohne sie bleibt er Voraussetzung. -/
theorem aufenthaltVoraussetzung_ausbildung :
    aufenthaltVoraussetzung .nein .ja = .ja ∧
    aufenthaltVoraussetzung .nein .nein = .nein ∧
    aufenthaltVoraussetzung .nein .offen = .offen ∧
    aufenthaltVoraussetzung .ja .nein = .ja ∧
    aufenthaltVoraussetzung .offen .nein = .offen := by
  decide

/-- Ein Bezieher einer Pension mit gewöhnlichem Aufenthalt im Inland hat Anspruch nach § 3; ohne Aufenthalt und ohne Ausbildung nicht. -/
theorem anspruch3_pension_aufenthalt :
    anspruch3 { kreis := .z1Pension, bezug := .bezieher } .ja .nein = .ja ∧
    anspruch3 { kreis := .z1Pension, bezug := .bezieher } .nein .nein = .nein ∧
    anspruch3 { kreis := .z1Pension, bezug := .bezieher } .nein .ja = .ja ∧
    anspruch3 { kreis := .z1Pension, bezug := .keiner } .ja .ja = .nein := by
  decide

/-- Gleichstellung (§ 3a Abs 2): die vier festen Gruppen sind „ja“, Z 1 hängt von der Wertung ab, sonst „nein“. -/
theorem gleichgestellt_beispiele :
    gleichgestellt .staatsbuerger = .ja ∧ gleichgestellt .z2Asyl = .ja ∧ gleichgestellt .z3Unionsrecht = .ja ∧
    gleichgestellt .z4Aufenthaltstitel = .ja ∧ gleichgestellt (.z1 .offen) = .offen ∧ gleichgestellt (.z1 .nein) = .nein ∧
    gleichgestellt (.z1 .ja) = .ja ∧ gleichgestellt .keine = .nein := by
  decide

/-- Ein feststehender Ausschlussgrund nach § 3a Abs 3 schlägt alle offenen Merkmale. -/
theorem anspruch3a_ausschluss_schlaegt_offen (a w : Wertung) :
    anspruch3a { status := .z1 w, anderenMitgliedstaatZustaendig := a, ausschlussNachAbs3 := true } .offen .offen = .nein := by
  rfl

/-- Ohne Ausschlussgrund: Staatsbürger mit Aufenthalt im Inland und ohne Zuständigkeit eines anderen Mitgliedstaats haben Anspruch;
ist ein anderer Mitgliedstaat zuständig, nicht; ist das offen, bleibt es offen. -/
theorem anspruch3a_beispiele :
    anspruch3a { status := .staatsbuerger, anderenMitgliedstaatZustaendig := .nein, ausschlussNachAbs3 := false } .ja .nein = .ja ∧
    anspruch3a { status := .staatsbuerger, anderenMitgliedstaatZustaendig := .ja, ausschlussNachAbs3 := false } .ja .nein = .nein ∧
    anspruch3a { status := .staatsbuerger, anderenMitgliedstaatZustaendig := .offen, ausschlussNachAbs3 := false } .ja .nein = .offen ∧
    anspruch3a { status := .keine, anderenMitgliedstaatZustaendig := .nein, ausschlussNachAbs3 := false } .ja .nein = .nein ∧
    anspruch3a { status := .staatsbuerger, anderenMitgliedstaatZustaendig := .nein, ausschlussNachAbs3 := false } .nein .nein = .nein := by
  decide

/-- Gesamtanspruch: Wer nach § 3 keinen Anspruch hat, aber nach § 3a, hat ihn insgesamt; wer weder noch, nicht. -/
theorem anspruchGesamt_beispiele :
    anspruchGesamt { kreis := .z1Pension, bezug := .keiner }
      { status := .staatsbuerger, anderenMitgliedstaatZustaendig := .nein, ausschlussNachAbs3 := false } .ja .nein = .ja ∧
    anspruchGesamt { kreis := .z1Pension, bezug := .keiner }
      { status := .keine, anderenMitgliedstaatZustaendig := .nein, ausschlussNachAbs3 := false } .ja .nein = .nein := by
  decide

/-- Ein Beispiel-Anspruch (Eigenanspruch, höhe 100 000 Cent) für die Zuständigkeitssätze. -/
def beispielAnspruch (t : Nat) (r : Rang) (eigen : Bool) (h : Nat) : Anspruch :=
  { traeger := t, rang := r, eigenanspruch := eigen, hoehe := h, spaeterErworben := false, z10Oder3a := false }

/-- Rang vor Eigenanspruch vor Höhe; Gleichstand bleibt beim Minister; ohne Anspruch ist keiner zuständig. -/
theorem zustaendigkeit_beispiele :
    zustaendig [] = .keinAnspruch ∧
    zustaendig [beispielAnspruch 1 .pensionsversicherung true 500, beispielAnspruch 2 .unfallversicherung false 100] = .traeger 2 ∧
    zustaendig [beispielAnspruch 1 .pensionsversicherung false 900, beispielAnspruch 2 .pensionsversicherung true 100] = .traeger 2 ∧
    zustaendig [beispielAnspruch 1 .pensionsversicherung true 100, beispielAnspruch 2 .pensionsversicherung true 200] = .traeger 2 ∧
    zustaendig [beispielAnspruch 1 .pensionsversicherung true 200, beispielAnspruch 2 .pensionsversicherung true 200] = .ministerBestimmt ∧
    zustaendig [beispielAnspruch 1 .entscheidungstraegerZ3Z4 true 100, beispielAnspruch 2 .entscheidungstraegerZ5 true 900] = .traeger 1 ∧
    zustaendig [beispielAnspruch 1 .pensionsversicherung false 200, beispielAnspruch 2 .pensionsversicherung false 100] = .traeger 1 := by
  decide

/-- Ein später erworbener Anspruch ändert die Zuständigkeit nicht (Abs 4 Satz 1), auch wenn sein Rang höher wäre; beruht er auf Z 10 oder § 3a, zählt er
(Abs 4 Satz 2). -/
theorem zustaendigkeit_spaeter_erworben :
    zustaendig [beispielAnspruch 1 .pensionsversicherung true 500,
      { beispielAnspruch 2 .unfallversicherung true 100 with spaeterErworben := true }] = .traeger 1 ∧
    zustaendig [beispielAnspruch 1 .pensionsversicherung true 500,
      { beispielAnspruch 2 .unfallversicherung true 100 with spaeterErworben := true, z10Oder3a := true }] = .traeger 2 ∧
    zustaendig [{ beispielAnspruch 1 .pensionsversicherung true 500 with spaeterErworben := true }] = .keinAnspruch := by
  decide

/-- Die Unfallkausalität verlangen die Vollrente (Z 1), Z 2 und Z 3; die Pension (Z 1) und alle übrigen Ziffern nicht. -/
theorem kausalNoetig_alle :
    kausalNoetig .z1Vollrente = true ∧ kausalNoetig .z2 = true ∧ kausalNoetig .z3 = true ∧ kausalNoetig .z1Pension = false ∧
    kausalNoetig .z4 = false ∧ kausalNoetig .z5 = false ∧ kausalNoetig .z6 = false ∧ kausalNoetig .z7 = false ∧
    kausalNoetig .z8 = false ∧ kausalNoetig .z9 = false ∧ kausalNoetig .z10 = false := by
  decide

/-- Die Rangnummern der Rangordnung des § 6 (1 bis 4); ohne Anspruch ist der höchste Rang 5, die höchste Höhe 0. -/
theorem rang_nummern :
    Rang.nr .unfallversicherung = 1 ∧ Rang.nr .pensionsversicherung = 2 ∧ Rang.nr .entscheidungstraegerZ3Z4 = 3 ∧
    Rang.nr .entscheidungstraegerZ5 = 4 ∧ hoechsterRang [] = 5 ∧ hoechsteHoehe [] = 0 := by
  decide

end AustrianLawLean.BPGG.Anspruchsberechtigung
