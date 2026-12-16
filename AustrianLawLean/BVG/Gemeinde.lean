import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Beurteilung

/-!
# Gemeinde: Stellung, Verbände, Organe, Wirkungsbereich, Gemeindewachkörper (Art 115, 116, 116a, 116b, 117, 118, 118a B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 116 (`NOR40211951`), Art. 116a (`NOR40129740`), Art. 116b (`NOR40129742`), Art. 117 (`NOR40222500`), Art. 118 (`NOR40211953`), Art. 118a (`NOR40045825`), Art. 115 (`NOR40197297`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: das Stadtrecht ab 20 000 Einwohnern (Art 116 Abs 3), die Wahl der Handlungsform der
Gemeinde nach der Rechtsprechung (Art 116 Abs 2), die Genehmigung von Gemeindeverbänden und deren Mindestorgane (Art 116a), die
Wahlberechtigung bei der Gemeinderatswahl samt Aufenthaltsklausel (Art 117 Abs 2), den Beschluss des Gemeinderates (Art 117 Abs 3), die
Öffentlichkeit der Sitzungen (Art 117 Abs 4), die Wahl des Bürgermeisters (Art 117 Abs 6), den eigenen Wirkungsbereich samt Bezeichnungspflicht
(Art 118 Abs 2), die ortspolizeilichen Verordnungen (Art 118 Abs 6), die Übertragung auf staatliche Behörden (Art 118 Abs 7) und die Ermächtigung der
Gemeindewachkörper (Art 118a). Der übertragene Wirkungsbereich, die Aufsicht über die Gemeinden (Art 119, 119a) und die Selbstverwaltungskörper
(Art 120a bis 120c) stehen in `BVG.Gemeindeaufsicht`, Wien in `BVG.MittelbareBundesverwaltung`. Die Abgrenzung hoheitlichen und privatrechtlichen
Handelns im Allgemeinen steht in `BVG.Vollziehung` (Art 17).

Zitate:
* **Art. 116 B-VG:**
  * Art 116 Abs 1 Satz 1: „Jedes Land gliedert sich in Gemeinden.“
  * Art 116 Abs 1 Satz 2: „Die Gemeinde ist Gebietskörperschaft mit dem Recht auf Selbstverwaltung und zugleich Verwaltungssprengel.“
  * Art 116 Abs 1 Satz 3: „Jedes Grundstück muss zu einer Gemeinde gehören.“
  * Art 116 Abs 2 Satz 1: „Die Gemeinde ist selbständiger Wirtschaftskörper.“
  * Art 116 Abs 2 Satz 2: „Sie hat das Recht, innerhalb der Schranken der allgemeinen Bundes- und Landesgesetze Vermögen aller Art zu besitzen, zu erwerben und darüber zu verfügen, wirtschaftliche Unternehmungen zu betreiben sowie im Rahmen der Finanzverfassung ihren Haushalt selbständig zu führen und Abgaben auszuschreiben.“
  * Art 116 Abs 3 Satz 1: „Einer Gemeinde mit mindestens 20 000 Einwohnern ist, wenn Landesinteressen hiedurch nicht gefährdet werden, auf ihren Antrag durch Landesgesetz ein eigenes Statut (Stadtrecht) zu verleihen.“
  * Art 116 Abs 3 Satz 2: „Eine Stadt mit eigenem Statut hat neben den Aufgaben der Gemeindeverwaltung auch die der Bezirksverwaltung zu besorgen.“
* **Art. 116a B-VG:**
  * Art 116a Abs 1 Satz 1: „Zur Besorgung ihrer Angelegenheiten können sich Gemeinden durch Vereinbarung zu Gemeindeverbänden zusammenschließen.“
  * Art 116a Abs 1 Satz 2: „Eine solche Vereinbarung bedarf der Genehmigung der Aufsichtsbehörde.“
  * Art 116a Abs 1 Satz 3: „Die Genehmigung ist durch Verordnung zu erteilen, wenn eine dem Gesetz entsprechende Vereinbarung der beteiligten Gemeinden vorliegt und die Bildung des Gemeindeverbandes“
  * Art 116a Abs 1 Z 1: „im Falle der Besorgung von Angelegenheiten der Hoheitsverwaltung die Funktion der beteiligten Gemeinden als Selbstverwaltungskörper nicht gefährdet,“
  * Art 116a Abs 1 Z 2: „im Falle der Besorgung von Angelegenheiten der Gemeinden als Träger von Privatrechten aus Gründen der Zweckmäßigkeit, Wirtschaftlichkeit und Sparsamkeit im Interesse der beteiligten Gemeinden gelegen ist.“
  * Art 116a Abs 2 Satz 1: „Im Interesse der Zweckmäßigkeit kann die zuständige Gesetzgebung (Art. 10 bis 15) zur Besorgung von Angelegenheiten der Wirkungsbereiche der Gemeinde die Bildung von Gemeindeverbänden vorsehen, doch darf dadurch die Funktion der Gemeinden als Selbstverwaltungskörper und Verwaltungssprengel nicht gefährdet werden.“
  * Art 116a Abs 2 Satz 2: „Bei der Bildung von Gemeindeverbänden im Wege der Vollziehung sind die beteiligten Gemeinden vorher zu hören.“
  * Art 116a Abs 3: „Die Organe der Gemeindeverbände, die Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde besorgen sollen, sind nach demokratischen Grundsätzen zu bilden.“
  * Art 116a Abs 4 Satz 1: „Die Landesgesetzgebung hat die Organisation der Gemeindeverbände zu regeln, wobei als deren Organe jedenfalls eine Verbandsversammlung, die aus gewählten Vertretern aller verbandsangehörigen Gemeinden zu bestehen hat, und ein Verbandsobmann vorzusehen sind.“
  * Art 116a Abs 4 Satz 2: „Für Gemeindeverbände, die durch Vereinbarung gebildet worden sind, sind weiters Bestimmungen über den Beitritt und Austritt von Gemeinden sowie über die Auflösung des Gemeindeverbandes zu treffen.“
  * Art 116a Abs 5: „Die Zuständigkeit zur Regelung der von den Gemeindeverbänden zu besorgenden Angelegenheiten bestimmt sich nach den allgemeinen Vorschriften dieses Bundesverfassungsgesetzes.“
  * Art 116a Abs 6: „Ein Zusammenschluss von Gemeinden verschiedener Länder zu Gemeindeverbänden ist nach Maßgabe einer Vereinbarung zwischen den betreffenden Ländern gemäß Art. 15a zulässig, in die insbesondere Regelungen über die Genehmigung der Bildung der Gemeindeverbände und die Wahrnehmung der Aufsicht aufzunehmen sind.“
* **Art. 116b B-VG:**
  * Art 116b Satz 1: „Gemeinden eines Landes können untereinander Vereinbarungen über ihren jeweiligen Wirkungsbereich abschließen, wenn die Landesgesetzgebung dies vorsieht.“
  * Art 116b Satz 2: „Die Landesgesetzgebung hat dabei auch Regelungen über die Kundmachung derartiger Vereinbarungen sowie über die Entscheidung von Meinungsverschiedenheiten zu treffen.“
  * Art 116b Satz 3: „Für Vereinbarungen von Gemeinden verschiedener Länder gilt Art. 116a Abs. 6 sinngemäß.“
* **Art. 117 B-VG:**
  * Art 117 Abs 1 Satz 1: „Als Organe der Gemeinde sind jedenfalls vorzusehen:“
  * Art 117 Abs 1 lit a: „der Gemeinderat, das ist ein von den Wahlberechtigten der Gemeinde zu wählender allgemeiner Vertretungskörper;“
  * Art 117 Abs 1 lit b: „der Gemeindevorstand (Stadtrat), bei Städten mit eigenem Statut der Stadtsenat;“
  * Art 117 Abs 1 lit c: „der Bürgermeister.“
  * Art 117 Abs 2 Satz 1: „Der Gemeinderat wird auf Grund des gleichen, unmittelbaren, persönlichen, freien und geheimen Wahlrechtes der männlichen und weiblichen Staatsbürger, die in der Gemeinde ihren Hauptwohnsitz haben, nach den Grundsätzen der Verhältniswahl gewählt.“
  * Art 117 Abs 2 Satz 2: „Die Wahlordnung kann jedoch vorsehen, dass auch Staatsbürger, die in der Gemeinde einen Wohnsitz, nicht aber den Hauptwohnsitz haben, wahlberechtigt sind.“
  * Art 117 Abs 2 Satz 3: „Die Wahlordnung darf die Bedingungen des Wahlrechtes und der Wählbarkeit nicht enger ziehen als die Landtagswahlordnung; es kann jedoch bestimmt werden, dass Personen, die sich noch nicht ein Jahr in der Gemeinde aufhalten, dann nicht wahlberechtigt und wählbar sind, wenn ihr Aufenthalt in der Gemeinde offensichtlich nur vorübergehend ist.“
  * Art 117 Abs 2 Satz 4: „Unter den in der Wahlordnung festzulegenden Bedingungen sind auch Staatsangehörige anderer Mitgliedstaaten der Europäischen Union wahlberechtigt und wählbar.“
  * Art 117 Abs 2 Satz 5: „Die Wahlordnung kann bestimmen, dass die Wähler ihr Wahlrecht in Wahlkreisen ausüben, von denen jeder ein geschlossenes Gebiet umfassen muss.“
  * Art 117 Abs 2 Satz 6: „Eine Gliederung der Wählerschaft in andere Wahlkörper ist nicht zulässig. Art. 26 Abs. 6 ist sinngemäß anzuwenden.“
  * Art 117 Abs 2 Satz 7: „Für den Fall, dass keine Wahlvorschläge eingebracht werden, kann in der Wahlordnung bestimmt werden, dass Personen als gewählt gelten, deren Namen auf den Stimmzetteln am häufigsten genannt werden.“
  * Art 117 Abs 3: „Zu einem Beschluss des Gemeinderates ist die einfache Mehrheit der in beschlussfähiger Anzahl anwesenden Mitglieder desselben erforderlich; es können jedoch für bestimmte Angelegenheiten andere Beschlusserfordernisse vorgesehen werden.“
  * Art 117 Abs 4 Satz 1: „Die Sitzungen des Gemeinderates sind öffentlich, es können jedoch Ausnahmen vorgesehen werden.“
  * Art 117 Abs 4 Satz 2: „Wenn der Gemeindevoranschlag oder der Gemeinderechnungsabschluss behandelt wird, darf die Öffentlichkeit nicht ausgeschlossen werden.“
  * Art 117 Abs 5: „Im Gemeinderat vertretene Wahlparteien haben nach Maßgabe ihrer Stärke Anspruch auf Vertretung im Gemeindevorstand.“
  * Art 117 Abs 6 Satz 1: „Der Bürgermeister wird vom Gemeinderat gewählt.“
  * Art 117 Abs 6 Satz 2: „In der Landesverfassung kann vorgesehen werden, dass die zur Wahl des Gemeinderates Berechtigten den Bürgermeister wählen.“
  * Art 117 Abs 6 Satz 3: „In diesem Fall ist Art. 26 Abs. 6 sinngemäß anzuwenden.“
  * Art 117 Abs 7 Satz 1: „Die Geschäfte der Gemeinden werden durch das Gemeindeamt (Stadtamt), jene der Städte mit eigenem Statut durch den Magistrat besorgt.“
  * Art 117 Abs 7 Satz 2: „Zum Leiter des inneren Dienstes des Magistrates ist ein rechtskundiger Bediensteter des Magistrates als Magistratsdirektor zu bestellen.“
  * Art 117 Abs 8: „In Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde kann die Landesgesetzgebung die unmittelbare Teilnahme und Mitwirkung der zum Gemeinderat Wahlberechtigten vorsehen.“
* **Art. 118 B-VG:**
  * Art 118 Abs 1: „Der Wirkungsbereich der Gemeinde ist ein eigener und ein vom Bund oder vom Land übertragener.“
  * Art 118 Abs 2 Satz 1: „Der eigene Wirkungsbereich umfasst neben den im Art. 116 Abs. 2 angeführten Angelegenheiten alle Angelegenheiten, die im ausschließlichen oder überwiegenden Interesse der in der Gemeinde verkörperten örtlichen Gemeinschaft gelegen und geeignet sind, durch die Gemeinschaft innerhalb ihrer örtlichen Grenzen besorgt zu werden.“
  * Art 118 Abs 2 Satz 2: „Die Gesetze haben derartige Angelegenheiten ausdrücklich als solche des eigenen Wirkungsbereiches der Gemeinde zu bezeichnen.“
  * Art 118 Abs 3 Satz 1: „Der Gemeinde sind zur Besorgung im eigenen Wirkungsbereich die behördlichen Aufgaben insbesondere in folgenden Angelegenheiten gewährleistet:“
  * Art 118 Abs 3 Z 1: „Bestellung der Gemeindeorgane unbeschadet der Zuständigkeit überörtlicher Wahlbehörden; Regelung der inneren Einrichtungen zur Besorgung der Gemeindeaufgaben;“
  * Art 118 Abs 3 Z 2: „Bestellung der Gemeindebediensteten und Ausübung der Diensthoheit unbeschadet der Zuständigkeit überörtlicher Disziplinar-, Qualifikations- und Prüfungskommissionen;“
  * Art 118 Abs 3 Z 3: „örtliche Sicherheitspolizei (Art. 15 Abs. 2), örtliche Veranstaltungspolizei;“
  * Art 118 Abs 3 Z 4: „Verwaltung der Verkehrsflächen der Gemeinde, örtliche Straßenpolizei;“
  * Art 118 Abs 3 Z 5: „Flurschutzpolizei;“
  * Art 118 Abs 3 Z 6: „örtliche Marktpolizei;“
  * Art 118 Abs 3 Z 7: „örtliche Gesundheitspolizei, insbesondere auch auf dem Gebiet des Hilfs- und Rettungswesens sowie des Leichen- und Bestattungswesens;“
  * Art 118 Abs 3 Z 8: „Sittlichkeitspolizei;“
  * Art 118 Abs 3 Z 9: „örtliche Baupolizei; örtliche Feuerpolizei; örtliche Raumplanung;“
  * Art 118 Abs 3 Z 10: „außergerichtliche Vermittlung von Streitigkeiten in den Angelegenheiten des Zivilrechtswesens und des Strafrechtswesens;“
  * Art 118 Abs 3 Z 11: „freiwillige Feilbietungen beweglicher Sachen.“
  * Art 118 Abs 4 Satz 1: „Die Gemeinde hat die Angelegenheiten des eigenen Wirkungsbereiches im Rahmen der Gesetze und Verordnungen des Bundes und des Landes in eigener Verantwortung frei von Weisungen und unter Ausschluss eines Rechtsmittels an Verwaltungsorgane außerhalb der Gemeinde zu besorgen.“
  * Art 118 Abs 4 Satz 2: „In den Angelegenheiten des eigenen Wirkungsbereiches besteht ein zweistufiger Instanzenzug; dieser kann gesetzlich ausgeschlossen werden.“
  * Art 118 Abs 4 Satz 3: „In den Angelegenheiten des eigenen Wirkungsbereiches kommt dem Bund und dem Land ein Aufsichtsrecht über die Gemeinde (Art. 119a) zu.“
  * Art 118 Abs 5: „Der Bürgermeister, die Mitglieder des Gemeindevorstandes (Stadtrates, Stadtsenates) und allenfalls bestellte andere Organe der Gemeinde sind für die Erfüllung ihrer dem eigenen Wirkungsbereich der Gemeinde zugehörigen Aufgaben dem Gemeinderat verantwortlich.“
  * Art 118 Abs 6 Satz 1: „In den Angelegenheiten des eigenen Wirkungsbereiches hat die Gemeinde das Recht, ortspolizeiliche Verordnungen nach freier Selbstbestimmung zur Abwehr unmittelbar zu erwartender oder zur Beseitigung bestehender, das örtliche Gemeinschaftsleben störender Missstände zu erlassen, sowie deren Nichtbefolgung als Verwaltungsübertretung zu erklären.“
  * Art 118 Abs 6 Satz 2: „Solche Verordnungen dürfen nicht gegen bestehende Gesetze und Verordnungen des Bundes und des Landes verstoßen.“
  * Art 118 Abs 7 Satz 1: „Auf Antrag einer Gemeinde kann die Besorgung einzelner Angelegenheiten des eigenen Wirkungsbereiches nach Maßgabe des Art. 119a Abs. 3 durch Verordnung der Landesregierung beziehungsweise durch Verordnung des Landeshauptmannes auf eine staatliche Behörde übertragen werden.“
  * Art 118 Abs 7 Satz 2: „Soweit durch eine solche Verordnung eine Zuständigkeit auf eine Bundesbehörde übertragen werden soll, bedarf sie der Zustimmung der Bundesregierung.“
  * Art 118 Abs 7 Satz 3: „Soweit durch eine solche Verordnung des Landeshauptmannes eine Zuständigkeit auf eine Landesbehörde übertragen werden soll, bedarf sie der Zustimmung der Landesregierung.“
  * Art 118 Abs 7 Satz 4: „Eine solche Verordnung ist aufzuheben, sobald der Grund für ihre Erlassung weggefallen ist.“
  * Art 118 Abs 7 Satz 5: „Die Übertragung erstreckt sich nicht auf das Verordnungsrecht nach Abs. 6.“
  * Art 118 Abs 8: „Die Errichtung eines Gemeindewachkörpers oder eine Änderung seiner Organisation ist der Bundesregierung anzuzeigen.“
* **Art. 118a B-VG:**
  * Art 118a Abs 1: „Durch Bundes- oder Landesgesetz kann bestimmt werden, dass die Angehörigen eines Gemeindewachkörpers mit Zustimmung der Gemeinde zur Besorgung des Exekutivdienstes für die zuständige Behörde ermächtigt werden können.“
  * Art 118a Abs 2 Satz 1: „Mit Zustimmung der Gemeinde kann die Bezirksverwaltungsbehörde Angehörige eines Gemeindewachkörpers ermächtigen, an der Handhabung des Verwaltungsstrafgesetzes im selben Umfang mitzuwirken wie die übrigen Organe des öffentlichen Sicherheitsdienstes.“
  * Art 118a Abs 2 Satz 2: „Diese Ermächtigung kann nur erteilt werden, soweit die Organe des öffentlichen Sicherheitsdienstes in der den Gegenstand des Verwaltungsstrafverfahrens bildenden Angelegenheit die Einhaltung der Verwaltungsvorschriften zu überwachen haben oder soweit diese Angelegenheit im Wirkungsbereich der Gemeinde zu besorgen ist.“
* **Art. 115 B-VG:**
  * Art 115 Abs 1: „Soweit in den folgenden Artikeln von Gemeinden die Rede ist, sind darunter die Ortsgemeinden zu verstehen.“
  * Art 115 Abs 2 Satz 1: „Soweit nicht ausdrücklich eine Zuständigkeit des Bundes festgesetzt ist, hat die Landesgesetzgebung das Gemeinderecht nach den Grundsätzen der folgenden Artikel dieses Abschnittes zu regeln.“
  * Art 115 Abs 2 Satz 2: „Die Zuständigkeit zur Regelung der gemäß den Art. 118, 118a und 119 von den Gemeinden zu besorgenden Angelegenheiten einschließlich eines allfälligen Ausschlusses des Instanzenzuges bestimmt sich nach den allgemeinen Vorschriften dieses Bundesverfassungsgesetzes.“
  * Art 115 Abs 3: „Der Österreichische Gemeindebund und der Österreichische Städtebund sind berufen, die Interessen der Gemeinden zu vertreten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 116 (22 Treffer), Art. 116a (1 Treffer), Art. 116b (0 Treffer), Art. 117 (2 Treffer), Art. 118 (12 Treffer), Art. 118a (0 Treffer), Art. 115 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Art. 118, OGH **RS0080010** (`ECLI:AT:OGH0002:1995:RS0080010`, 1Ob4/95; 1995-10-17): »Die Bezeichnungspflicht nach Art 118 Abs 2 B-VG trifft den Materiengesetzgeber und ist konstitutiv; sie begründet die Zuständigkeit der Gemeindeorgane im eigenen Wirkungsbereich.«
* Art. 117, OGH **RS0038475** (`ECLI:AT:OGH0002:1991:RS0038475`, 1Ob30/91; 10Ob519/94; 7Ob556/95; 1Ob2302/96b; 2Ob501/95; 2Ob7/99i; 3Ob181/12g; 7Ob125/16g; 2Ob36/17h; 2Ob185/19y; 1Ob57/24z; 2024-11-19): »Es besteht keine generelle Wahlfreiheit zwischen öffentlich - rechtlichen und privatrechtlichen Handlungsformen, jedenfalls dort nicht, wo der Gesetzgeber zu erkennen gibt, dass die hoheitliche Gestaltung zwingend ist. Eine Gemeinde darf daher bei einem durch das stmk KanalabgabenG 1955 vorgeschriebenen hoheitlichen Handeln (Vorschreibung des Kanalisationsbeitrages mittels Bescheid) die Verpflichtung zur Entrichtung der Abgabe nicht in Vertragsform begründen. Die Befugnis der Gemeinde, die Abgabe im Rahmen ihres eigenen Wirkungsbereiches (Art 118 Abs 2 B - VG) mittels Bescheid vorzuschreiben, bezieht sich aber nicht auf Liegenschaften, deren Anschluss an das eigene Kanalnetz der Gemeinde bewilligt wurde, die aber außerhalb des Gemeindegebietes gelegen sind. Soweit die hoheitliche Regelung nicht Platz greift, führt die Gemeinde ihre wirtschaftliche Tätigkeit im Rahmen der Privatwirtschaftsverteilung (Art 116 Abs 2 B - VG) auf der Grundlage der Bestimmungen des Privatrechts durch.«
* Art. 116, OGH **RS0111236** (`ECLI:AT:OGH0002:1998:RS0111236`, 1Ob178/98b; 6Ob163/12g; 2013-06-06): »Ihr freies Beschlussrecht berechtigt die Gemeinde im Rahmen der Art 116 Abs 2 und Art 118 Abs 2 B-VG, § 8 Abs 5 F-VG 1948 - iVm § 1 Abs 1 des Oö InteressentenbeiträgeG 1958, LGBl 1958/28 idFd Novellen LGBl 1968/55 und 1973/57 - zufolge die Kanal-Anschlussgebühr hoheitlich einzuheben oder aber nicht einzuheben oder auch zu beschließen, in Hinkunft die bisher hoheitlich gestalteten Rechtsbeziehungen zu Kanalanschlusswerbern nun privatwirtschaftlich derart zu gestalten, dass von der möglichen Gebührenhoheit nicht (mehr) Gebrauch gemacht wird, sondern ein ausgegliedertes Unternehmen privatrechtlich bestimmte Entgeltvereinbarungen mit Kanalanschlußwerbern abschließt. Insoweit genießt die Gemeinde angesichts der erwähnten Ermächtigung Wahlfreiheit, sodass ihr die nicht hoheitliche Besorgung dieser Verwaltungsaufgabe rechtlich möglich ist.«
* Art. 118, OGH **RS0054031** (`ECLI:AT:OGH0002:1979:RS0054031`, 1Ob7/79; 1979-06-13): »Zum eigenen Wirkungsbereich der Gemeinde gehört unter anderem auch ihr Recht, innerhalb der Schranke der allgemeinen Bundesgesetze und Landesgesetze Vermögen aller Art zu besitzen, zu erwerben und darüber zu verfügen. Daraus folgt aber, daß der Gemeinde auch die Verwaltung des öffentlichen Gutes so weit anvertraut ist, als es in ihrem - objektiv zu beurteilenden (VwSlgNF 7210 A) - Interesse liegt und sie geeignet ist, diese innerhalb ihrer örtlichen Grenze zu besorgen.«
* Art. 116a, OGH **RS0135407** (`ECLI:AT:OGH0002:2025:RS0135407`, 2Ob216/24i; 2025-03-25): »Überträgt eine Gemeinde ihre Pflichten als Straßenerhalter auf einen Gemeindeverband, ist die Gemeinde nicht mehr Wegehalterin im Sinne des § 1319a ABGB. Diese Rechtsstellung kommt vielmehr dem Gemeindeverband an deren Stelle zu.«

Die übrigen abgefragten Rechtssätze (Wettbewerbsrecht der öffentlichen Hand RS0053259, RS0053238, RS0053266, RS0053255; Daseinsvorsorge RS0049943,
RS0016606; Bestattung RS0118713, RS0054026; faktische Amtshandlung RS0038631; Gemeindeamt RS0049256; Zwangsgemeinschaften RS0009182; § 270 AußStrG
RS0004512; Säumnisbeschwerde RS0054037; Statutarstadt RS0049952; Landstreicherei RS0054045) wurden gelesen und als nicht beitragend gestrichen.

## Spannungen

**Wortlautfragen und Abweichungen der Rechtsprechung:**
* Art 118 Abs 2 Satz 1 sagt, der eigene Wirkungsbereich „umfasst“ alle Angelegenheiten im ausschließlichen oder überwiegenden Interesse der örtlichen
  Gemeinschaft; Satz 2 verlangt, dass die Gesetze sie ausdrücklich als solche bezeichnen. OGH RS0080010: Die Bezeichnungspflicht trifft den
  Materiengesetzgeber und ist konstitutiv; sie begründet die Zuständigkeit der Gemeindeorgane im eigenen Wirkungsbereich. Ob eine Angelegenheit, die
  nach Satz 1 passt, aber nicht bezeichnet ist, trotzdem zum eigenen Wirkungsbereich gehört, lässt das Modell offen (`zustaendigkeitEigenerWirkungsbereich`).
* Handlungsformen: OGH RS0038475 sagt, es bestehe keine generelle Wahlfreiheit zwischen öffentlich-rechtlichen und privatrechtlichen Handlungsformen,
  jedenfalls dort nicht, wo der Gesetzgeber zu erkennen gibt, dass die hoheitliche Gestaltung zwingend ist; OGH RS0111236 nimmt bei einer gesetzlichen
  Ermächtigung eine Wahlfreiheit der Gemeinde an. Das Modell unterscheidet die drei Lagen (`handlungsform`); wie ein Gesetz seine Lage zu erkennen gibt, ist
  eine Auslegungsfrage.
* Art 117 Abs 3 sagt „die einfache Mehrheit der in beschlussfähiger Anzahl anwesenden Mitglieder“; die beschlussfähige Anzahl nennt der Text nicht. Das
  Modell nimmt sie als Parameter. Andere Beschlusserfordernisse „für bestimmte Angelegenheiten“ rechnet es nicht.
* Art 117 Abs 3 lässt zwei Lesarten zu: Mehrheit der Anwesenden (Enthaltungen wirken wie Nein, `beschlussGefasst`) oder Mehrheit der abgegebenen Stimmen
  (`beschlussGefasstAbgegeben`). Ohne Enthaltungen stimmen sie überein (`lesarten_ohne_enthaltung`), mit Enthaltungen nicht (`lesarten_mit_enthaltung`);
  das Modell wählt keine.
* Art 117 Abs 2 Satz 4: Die Bedingungen für Unionsbürger legt die Wahlordnung fest; das Modell führt sie als Wertung.
* Art 116a Abs 1 Satz 3: „ist durch Verordnung zu erteilen, wenn …“. Der Satz nennt hinreichende Voraussetzungen; ob die Behörde bei fehlenden
  Voraussetzungen versagen muss oder darf, sagt er nicht. Das Modell führt nur den Anspruch (`ja`, `nein` heißt: kein Anspruch nach diesem Satz, nicht: Versagung).

## Befunde

* **Stadtrecht beidseitig** (`stadtrecht_grenzfaelle`): Bei 19 999 Einwohnern sagt der Absatz nichts, bei 20 000 besteht der Anspruch, sofern Landesinteressen
  nicht gefährdet werden.
* **Ohne Bezeichnung nie ein sicheres Ja** (`ohne_bezeichnung_nie_ja`): Die Bezeichnung im Materiengesetz macht die Zuständigkeit sicher; ohne sie ist das Ergebnis
  höchstens offen.
* **Handlungsform** (`handlungsform_faelle`): Zwingend hoheitlich, Ermächtigung (Wahl), sonst privatrechtlich.
* **Beschluss beidseitig** (`beschluss_grenzfaelle`): Bei zehn Anwesenden genügen sechs Stimmen, fünf nicht (Stimmengleichheit ist kein Beschluss); unter der
  beschlussfähigen Anzahl kein Beschluss.
* **Wahlberechtigung** (`wahlberechtigt_beispiele`) und **Aufenthaltsklausel** (`aufenthalt_grenzfaelle`): Elf Monate Aufenthalt können, zwölf können nicht ausgeschlossen werden.
* **Öffentlichkeit** (`oeffentlichkeit_beispiele`): Beim Voranschlag und beim Rechnungsabschluss darf sie nie ausgeschlossen werden, auch nicht durch Gesetz.
* **Nicht-Leerheit:** `stadtrecht_grenzfaelle`, `genehmigung_beispiele`, `verband_beispiele`, `wahlberechtigt_beispiele`, `oeffentlichkeit_beispiele`,
  `ortspolizei_beispiele`, `uebertragung_beispiele`, `wachkoerper_beispiele` erreichen jeden Ausgang.

**Annahmen:** Die beschlussfähige Anzahl, der Wahlinhalt (Verhältniswahl, Wahlkreise) und die Bedingungen der Unionsbürgerwahl sind Parameter oder Tatsachen des
Aufrufers. Die Katalogliste des Art 118 Abs 3 ist nicht abschließend („insbesondere“); was nicht darin steht, bleibt offen (`none`).

**Mutationstest:** 171 Mutanten, 165 gültig, 165 getötet, 0 überlebt, 6 ungültig; alle Sätze und Definitionen mit Killer (der Katalog des Art 118 Abs 3 durch `katalog_wortlaut`). (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art115/abs1: Begriffsbestimmung („Gemeinden“ sind die Ortsgemeinden) ohne Voraussetzung, Zahl oder Ausnahme.
* @nicht-modelliert art115/abs2/satz1: Auftrag an die Landesgesetzgebung, das Gemeinderecht nach den Grundsätzen der folgenden Artikel zu regeln; die Grundsätze selbst sind in den übrigen Funktionen modelliert.
* @nicht-modelliert art115/abs2/satz2: Verweis auf die allgemeinen Zuständigkeitsvorschriften des B-VG für die in Art 118, 118a und 119 genannten Angelegenheiten; die Kompetenzverteilung steht in `BVG.Kompetenz`.
* @nicht-modelliert art115/abs3: Aufgabenzuweisung an den Gemeindebund und den Städtebund (Interessenvertretung) ohne Voraussetzung.
* @nicht-modelliert art116/abs1/satz1: Gliederungsaussage („Jedes Land gliedert sich in Gemeinden“) ohne Voraussetzung.
* @nicht-modelliert art116/abs1/satz2: Rechtsstellung (Gebietskörperschaft mit Selbstverwaltungsrecht und Verwaltungssprengel) ohne Voraussetzung.
* @nicht-modelliert art116/abs2/satz1: Rechtsstellung (selbständiger Wirtschaftskörper) ohne Voraussetzung.
* @nicht-modelliert art116/abs3/satz3: Anmerkung des RIS (Abs 4 aufgehoben durch BGBl. Nr. 490/1984); keine geltende Regel.
* @nicht-modelliert art116a/abs2/satz1: Ermächtigung an die zuständige Gesetzgebung („kann“) mit der Schranke, die Funktion der Gemeinden nicht zu gefährden (unbestimmter Rechtsbegriff, dieselbe Wertung wie in Z 1); keine Zahl und keine Frist.
* @nicht-modelliert art116a/abs3: Organbildung „nach demokratischen Grundsätzen“: unbestimmter Rechtsbegriff ohne weitere Merkmale; die Rechenregel wäre die Identität der Wertung.
* @nicht-modelliert art116a/abs5: Verweis auf die allgemeinen Zuständigkeitsvorschriften des B-VG für die Angelegenheiten der Gemeindeverbände.
* @nicht-modelliert art117/abs1/satz1: Einleitungssatz der Aufzählung der Organe; die Organe stehen in lit a bis c.
* @nicht-modelliert art117/abs1/lita: Organaufzählung (Gemeinderat als gewählter allgemeiner Vertretungskörper); der Wahlmodus steht in `Waehler.wahlberechtigt`.
* @nicht-modelliert art117/abs1/litb: Organaufzählung (Gemeindevorstand, Stadtrat, Stadtsenat) ohne Voraussetzung.
* @nicht-modelliert art117/abs1/litc: Organaufzählung (Bürgermeister); die Wahl steht in `buergermeisterWahl`.
* @nicht-modelliert art117/abs2/satz7: Ermächtigung der Wahlordnung für den Fall, dass keine Wahlvorschläge eingebracht werden; Inhalt der Wahlordnung nicht Gegenstand dieses Moduls.
* @nicht-modelliert art117/abs5: Anspruch der Wahlparteien auf Vertretung im Gemeindevorstand „nach Maßgabe ihrer Stärke“; der Text nennt keine Verteilungsformel, sie steht in den Landesgesetzen.
* @nicht-modelliert art117/abs6/satz3: Verweis auf Art 26 Abs 6 (sinngemäß anzuwenden); der Artikel liegt in einem anderen Paket.
* @nicht-modelliert art117/abs8: Ermächtigung der Landesgesetzgebung (unmittelbare Teilnahme der Wahlberechtigten) ohne Voraussetzung.
* @nicht-modelliert art118/abs1: Einteilung des Wirkungsbereichs in eigenen und übertragenen; die Voraussetzungen des eigenen stehen in Abs 2, des übertragenen in `BVG.Gemeindeaufsicht`.
* @nicht-modelliert art118/abs4/satz3: Verweis auf das Aufsichtsrecht nach Art 119a; die Aufsicht steht in `BVG.Gemeindeaufsicht`.
* @nicht-modelliert art118/abs7/satz4: Pflicht, die Verordnung aufzuheben, sobald der Grund weggefallen ist; die Rechenregel wäre die Identität („Grund weggefallen“), eine Frist nennt der Text nicht.
* @nicht-modelliert art118/abs8: Anzeigepflicht gegenüber der Bundesregierung ohne Frist und ohne geregelte Rechtsfolge bei Verstoß.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 115, 116, 116a, 116b, 117, 118, 118a B-VG: Stadtrecht ab 20 000 Einwohnern, Handlungsform nach der Rechtsprechung, Genehmigungsanspruch und Mindestorgane von Gemeindeverbänden, Wahlberechtigung und Aufenthaltsklausel (elf gegen zwölf Monate), Gemeinderatsbeschluss (einfache Mehrheit der Anwesenden), Öffentlichkeit der Sitzungen, eigener Wirkungsbereich mit konstitutiver Bezeichnung (OGH RS0080010), Katalog des Abs 3, ortspolizeiliche Verordnungen, Übertragung auf staatliche Behörden, Gemeindewachkörper | `stadtrecht_grenzfaelle`, `genehmigung_beispiele`, `verband_beispiele`, `wahlberechtigt_beispiele`, `aufenthalt_grenzfaelle`, `beschluss_grenzfaelle`, `oeffentlichkeit_beispiele`, `ohne_bezeichnung_nie_ja`, `ortspolizei_beispiele`, `uebertragung_beispiele`

namespace AustrianLawLean.BVG.Gemeinde

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Beurteilung (Beurteilung)

/-! ### Art 116: Stellung der Gemeinde -/

/-- Wie die Gemeinde handelt. -/
inductive Handlungsform where
  /-- Hoheitlich (Bescheid, Verordnung). -/
  | hoheitlich
  /-- Privatrechtlich. -/
  | privatrechtlich
  /-- Die Gemeinde hat die Wahl. -/
  | wahlfrei
  deriving DecidableEq, Repr

/-- Was das Gesetz zur Gestaltung sagt. -/
inductive GesetzlicheLage where
  /-- Der Gesetzgeber gibt zu erkennen, dass die hoheitliche Gestaltung zwingend ist. -/
  | hoheitlichZwingend
  /-- Das Gesetz ermächtigt zur hoheitlichen Gestaltung, ohne sie zu erzwingen. -/
  | ermaechtigung
  /-- Die hoheitliche Regelung greift nicht Platz. -/
  | keineHoheitlicheRegelung
  deriving DecidableEq, Repr

/-- Art 116 Abs 2 Satz 2 mit OGH RS0038475 und RS0111236: Keine generelle Wahlfreiheit; wo der Gesetzgeber die hoheitliche Gestaltung zwingend
    vorsieht, handelt die Gemeinde hoheitlich; bei einer Ermächtigung hat sie die Wahl; soweit die hoheitliche Regelung nicht Platz greift, führt sie
    die wirtschaftliche Tätigkeit privatrechtlich.
    @key art116/abs2/satz2 -/
def handlungsform : GesetzlicheLage → Handlungsform
  | .hoheitlichZwingend => .hoheitlich
  | .ermaechtigung => .wahlfrei
  | .keineHoheitlicheRegelung => .privatrechtlich

/-- Alle drei Lagen. -/
theorem handlungsform_faelle :
    handlungsform .hoheitlichZwingend = .hoheitlich ∧ handlungsform .ermaechtigung = .wahlfrei ∧
    handlungsform .keineHoheitlicheRegelung = .privatrechtlich := by decide

/-- Art 116 Abs 1 Satz 3: Jedes Grundstück muss zu einer Gemeinde gehören; gehört es zu keiner, ist es verletzt.
    @key art116/abs1/satz3 -/
def grundstueckZugeordnet (gemeinden : Nat) : Beurteilung :=
  if gemeinden = 0 then .verletzt else .nichtAusgeschlossen

/-- Grenzfälle: ohne Gemeinde verletzt, mit einer oder mehreren nicht ausgeschlossen. -/
theorem grundstueck_grenzfaelle :
    grundstueckZugeordnet 0 = .verletzt ∧ grundstueckZugeordnet 1 = .nichtAusgeschlossen ∧
    grundstueckZugeordnet 2 = .nichtAusgeschlossen := by decide

/-- Art 116 Abs 3 Satz 1: Einer Gemeinde mit mindestens 20 000 Einwohnern ist auf ihren Antrag durch Landesgesetz ein eigenes Statut (Stadtrecht) zu
    verleihen, wenn Landesinteressen nicht gefährdet werden. `ja`: Anspruch; `nein`: Landesinteressen gefährdet; `offen`: die Gefährdung ist nicht
    entschieden; `none`: unter 20 000 Einwohnern oder ohne Antrag sagt der Absatz nichts.
    @key art116/abs3/satz1 -/
def stadtrechtAnspruch (einwohner : Nat) (antrag : Bool) (landesinteressenGefaehrdet : Wertung) : Option Wertung :=
  if einwohner < 20000 || !antrag then none else some (nicht landesinteressenGefaehrdet)

/-- Grenzfälle beidseitig: 19 999 Einwohner `none`, 20 000 mit Antrag Anspruch; ohne Antrag `none`; Gefährdung `ja` nimmt den Anspruch, `offen` lässt
    ihn offen. -/
theorem stadtrecht_grenzfaelle :
    stadtrechtAnspruch 19999 true nein = none ∧ stadtrechtAnspruch 20000 true nein = some ja ∧
    stadtrechtAnspruch 20000 false nein = none ∧ stadtrechtAnspruch 20000 true ja = some nein ∧
    stadtrechtAnspruch 20000 true offen = some offen := by decide

/-- Die Aufgaben einer Gemeinde. -/
inductive Aufgabe where
  /-- Gemeindeverwaltung. -/
  | gemeindeverwaltung
  /-- Bezirksverwaltung. -/
  | bezirksverwaltung
  deriving DecidableEq, Repr

/-- Art 116 Abs 3 Satz 2: Eine Stadt mit eigenem Statut hat neben den Aufgaben der Gemeindeverwaltung auch die der Bezirksverwaltung zu besorgen.
    @key art116/abs3/satz2 -/
def aufgaben (hatStatut : Bool) : List Aufgabe :=
  if hatStatut then [.gemeindeverwaltung, .bezirksverwaltung] else [.gemeindeverwaltung]

/-- Mit Statut beide Aufgaben, ohne nur die Gemeindeverwaltung. -/
theorem aufgaben_beispiele :
    aufgaben true = [.gemeindeverwaltung, .bezirksverwaltung] ∧ aufgaben false = [.gemeindeverwaltung] := ⟨rfl, rfl⟩

/-! ### Art 116a und 116b: Gemeindeverbände -/

/-- Art 116a Abs 1 Satz 3: Die Genehmigung der Vereinbarung ist durch Verordnung zu erteilen, wenn eine dem Gesetz entsprechende Vereinbarung vorliegt
    und die Bildung des Gemeindeverbandes im Falle der Hoheitsverwaltung die Funktion der Gemeinden als Selbstverwaltungskörper nicht gefährdet
    (Z 1), im Falle der Angelegenheiten der Gemeinden als Träger von Privatrechten aus Gründen der Zweckmäßigkeit, Wirtschaftlichkeit und Sparsamkeit im
    Interesse der beteiligten Gemeinden gelegen ist (Z 2). Bei einem Verband für beide Arten gelten beide Voraussetzungen. `ja`: Anspruch auf Genehmigung;
    `nein`: kein Anspruch nach diesem Satz (nicht: Versagung).
    @key art116a/abs1/satz1, art116a/abs1/satz2, art116a/abs1/satz3, art116a/abs1/z1, art116a/abs1/z2 -/
def genehmigungsanspruch (vereinbarungEntsprichtGesetz hoheitsverwaltung privatrechtlich : Bool)
    (funktionNichtGefaehrdet imInteresseDerGemeinden : Wertung) : Wertung :=
  und (ofBool vereinbarungEntsprichtGesetz)
    (und (if hoheitsverwaltung then funktionNichtGefaehrdet else ja) (if privatrechtlich then imInteresseDerGemeinden else ja))

/-- Alle Ausgänge: beide Arten brauchen beide Wertungen; eine verneinte Voraussetzung ergibt `nein`, auch bei offener anderer; ohne Vereinbarung `nein`. -/
theorem genehmigung_beispiele :
    genehmigungsanspruch true true false ja offen = ja ∧ genehmigungsanspruch true true false offen ja = offen ∧
    genehmigungsanspruch true true false nein ja = nein ∧ genehmigungsanspruch true false true offen ja = ja ∧
    genehmigungsanspruch true false true ja nein = nein ∧ genehmigungsanspruch true true true ja nein = nein ∧
    genehmigungsanspruch false true false ja ja = nein ∧ genehmigungsanspruch true true true offen nein = nein := by decide

/-- Art 116a Abs 2 Satz 2: Bei der Bildung von Gemeindeverbänden im Wege der Vollziehung sind die beteiligten Gemeinden vorher zu hören.
    @key art116a/abs2/satz2 -/
def bildungImWegeDerVollziehung (alleBeteiligtenVorherGehoert : Bool) : Beurteilung :=
  if alleBeteiligtenVorherGehoert then .nichtAusgeschlossen else .verletzt

/-- Die Landesregelung eines Gemeindeverbandes. -/
structure Verbandsregelung where
  /-- Eine Verbandsversammlung ist vorgesehen. -/
  hatVerbandsversammlung : Bool
  /-- Die Verbandsversammlung besteht aus gewählten Vertretern aller verbandsangehörigen Gemeinden. -/
  versammlungAusGewaehltenVertreternAllerGemeinden : Bool
  /-- Ein Verbandsobmann ist vorgesehen. -/
  hatVerbandsobmann : Bool
  /-- Der Verband wurde durch Vereinbarung gebildet. -/
  durchVereinbarungGebildet : Bool
  /-- Beitritt, Austritt und Auflösung sind geregelt. -/
  regeltBeitrittAustrittAufloesung : Bool
  deriving DecidableEq, Repr

/-- Art 116a Abs 4: Die Landesgesetzgebung hat die Organisation zu regeln, wobei jedenfalls eine Verbandsversammlung aus gewählten Vertretern aller
    verbandsangehörigen Gemeinden und ein Verbandsobmann vorzusehen sind (Satz 1); für Verbände durch Vereinbarung auch Beitritt, Austritt und
    Auflösung (Satz 2).
    @key art116a/abs4/satz1, art116a/abs4/satz2 -/
def Verbandsregelung.beurteilung (v : Verbandsregelung) : Beurteilung :=
  if v.hatVerbandsversammlung && v.versammlungAusGewaehltenVertreternAllerGemeinden && v.hatVerbandsobmann &&
      (!v.durchVereinbarungGebildet || v.regeltBeitrittAustrittAufloesung)
  then .nichtAusgeschlossen else .verletzt

/-- Jede Voraussetzung wirkt einzeln; Beitritt, Austritt und Auflösung nur bei Verbänden durch Vereinbarung. -/
theorem verband_beispiele :
    Verbandsregelung.beurteilung ⟨true, true, true, true, true⟩ = .nichtAusgeschlossen ∧
    Verbandsregelung.beurteilung ⟨true, true, true, false, false⟩ = .nichtAusgeschlossen ∧
    Verbandsregelung.beurteilung ⟨true, true, true, true, false⟩ = .verletzt ∧
    Verbandsregelung.beurteilung ⟨false, true, true, false, false⟩ = .verletzt ∧
    Verbandsregelung.beurteilung ⟨true, false, true, false, false⟩ = .verletzt ∧
    Verbandsregelung.beurteilung ⟨true, true, false, false, false⟩ = .verletzt := by decide

/-- Art 116a Abs 6 und Art 116b Satz 3: Ein Zusammenschluss von Gemeinden verschiedener Länder ist nur nach Maßgabe einer Vereinbarung zwischen den
    betreffenden Ländern nach Art 15a zulässig. Innerhalb eines Landes ist der Absatz nicht erfasst.
    @key art116a/abs6, art116b/t1/satz3 -/
def laenderuebergreifend (verschiedeneLaender vereinbarungArt15a : Bool) : Beurteilung :=
  if !verschiedeneLaender then .nichtErfasst else if vereinbarungArt15a then .nichtAusgeschlossen else .verletzt

/-- Art 116b Satz 1 und 2: Gemeinden eines Landes können untereinander Vereinbarungen über ihren Wirkungsbereich abschließen, wenn die
    Landesgesetzgebung dies vorsieht; diese hat auch die Kundmachung und die Entscheidung von Meinungsverschiedenheiten zu regeln.
    @key art116b/t1/satz1, art116b/t1/satz2 -/
def gemeindevereinbarung (landesgesetzSiehtVor regeltKundmachung regeltMeinungsverschiedenheiten : Bool) : Beurteilung :=
  if landesgesetzSiehtVor && regeltKundmachung && regeltMeinungsverschiedenheiten then .nichtAusgeschlossen else .verletzt

/-- Alle Ausgänge beider Funktionen. -/
theorem laender_beispiele :
    laenderuebergreifend false false = .nichtErfasst ∧ laenderuebergreifend true true = .nichtAusgeschlossen ∧
    laenderuebergreifend true false = .verletzt ∧ gemeindevereinbarung true true true = .nichtAusgeschlossen ∧
    gemeindevereinbarung false true true = .verletzt ∧ gemeindevereinbarung true false true = .verletzt ∧
    gemeindevereinbarung true true false = .verletzt ∧ bildungImWegeDerVollziehung true = .nichtAusgeschlossen ∧
    bildungImWegeDerVollziehung false = .verletzt := by decide

/-! ### Art 117: Organe der Gemeinde -/

/-- Eine Person im Hinblick auf die Wahl des Gemeinderates (Art 117 Abs 2). -/
structure Waehler where
  /-- Österreichischer Staatsbürger. -/
  staatsbuerger : Bool
  /-- Staatsangehöriger eines anderen Mitgliedstaates der Europäischen Union. -/
  unionsbuerger : Bool
  /-- Hauptwohnsitz in der Gemeinde. -/
  hauptwohnsitz : Bool
  /-- Wohnsitz, aber nicht Hauptwohnsitz in der Gemeinde. -/
  nurNebenwohnsitz : Bool
  /-- Die Wahlordnung sieht das Wahlrecht auch für den Wohnsitz ohne Hauptwohnsitz vor. -/
  wahlordnungOeffnetFuerNebenwohnsitz : Bool
  /-- Die Bedingungen der Wahlordnung für Unionsbürger sind erfüllt. -/
  bedingungenFuerUnionsbuergerErfuellt : Wertung := .offen

/-- Art 117 Abs 2 Satz 1, 2 und 4: Wahlberechtigt sind Staatsbürger mit Hauptwohnsitz in der Gemeinde; Staatsbürger mit Wohnsitz ohne Hauptwohnsitz nur,
    wenn die Wahlordnung es vorsieht; Staatsangehörige anderer Mitgliedstaaten unter den Bedingungen der Wahlordnung. Für andere Personen sagt der
    Absatz nichts (`none`).
    @key art117/abs2/satz1, art117/abs2/satz2, art117/abs2/satz4 -/
def Waehler.wahlberechtigt (w : Waehler) : Option Wertung :=
  if w.staatsbuerger then
    if w.hauptwohnsitz then some ja
    else if w.nurNebenwohnsitz then some (ofBool w.wahlordnungOeffnetFuerNebenwohnsitz)
    else none
  else if w.unionsbuerger then some w.bedingungenFuerUnionsbuergerErfuellt
  else none

/-- Muster: Staatsbürger mit Hauptwohnsitz. -/
def musterWaehler : Waehler :=
  { staatsbuerger := true, unionsbuerger := false, hauptwohnsitz := true, nurNebenwohnsitz := false, wahlordnungOeffnetFuerNebenwohnsitz := false }

/-- Alle Ausgänge: Hauptwohnsitz `ja`; Nebenwohnsitz je nach Wahlordnung; Unionsbürger nach der Wertung; sonst `none`. -/
theorem wahlberechtigt_beispiele :
    musterWaehler.wahlberechtigt = some ja ∧
    { musterWaehler with hauptwohnsitz := false, nurNebenwohnsitz := true }.wahlberechtigt = some nein ∧
    { musterWaehler with hauptwohnsitz := false, nurNebenwohnsitz := true, wahlordnungOeffnetFuerNebenwohnsitz := true }.wahlberechtigt = some ja ∧
    { musterWaehler with staatsbuerger := false, unionsbuerger := true }.wahlberechtigt = some offen ∧
    { musterWaehler with staatsbuerger := false, unionsbuerger := true, bedingungenFuerUnionsbuergerErfuellt := ja }.wahlberechtigt = some ja ∧
    { musterWaehler with staatsbuerger := false, unionsbuerger := true, bedingungenFuerUnionsbuergerErfuellt := nein }.wahlberechtigt = some nein ∧
    { musterWaehler with hauptwohnsitz := false }.wahlberechtigt = none ∧
    { musterWaehler with staatsbuerger := false }.wahlberechtigt = none := by decide

/-- Art 117 Abs 2 Satz 3: Die Wahlordnung darf die Bedingungen des Wahlrechts und der Wählbarkeit nicht enger ziehen als die Landtagswahlordnung; sie darf
    jedoch bestimmen, dass Personen, die sich noch nicht ein Jahr (zwölf Monate) in der Gemeinde aufhalten, nicht wahlberechtigt und wählbar sind, wenn ihr
    Aufenthalt offensichtlich nur vorübergehend ist. `ja`: Ausschluss zulässig; `offen`: die Vorübergehendheit ist nicht entschieden.
    @key art117/abs2/satz3 -/
def ausschlussWegenAufenthaltZulaessig (aufenthaltMonate : Nat) (offensichtlichVorUebergehend : Wertung) : Wertung :=
  und (ofBool (aufenthaltMonate < 12)) offensichtlichVorUebergehend

/-- Grenzfälle beidseitig: elf Monate können, zwölf Monate nicht ausgeschlossen werden. -/
theorem aufenthalt_grenzfaelle :
    ausschlussWegenAufenthaltZulaessig 11 ja = ja ∧ ausschlussWegenAufenthaltZulaessig 12 ja = nein ∧
    ausschlussWegenAufenthaltZulaessig 11 offen = offen ∧ ausschlussWegenAufenthaltZulaessig 11 nein = nein ∧
    ausschlussWegenAufenthaltZulaessig 12 offen = nein := by decide

/-- Art 117 Abs 2 Satz 5 und 6: Die Wahlordnung kann bestimmen, dass die Wähler ihr Wahlrecht in Wahlkreisen ausüben, von denen jeder ein geschlossenes
    Gebiet umfassen muss; eine Gliederung der Wählerschaft in andere Wahlkörper ist nicht zulässig.
    Gibt es gar keine Gliederung, sind beide Angaben zu bejahen (die Voraussetzung ist dann leer erfüllt).
    @key art117/abs2/satz5, art117/abs2/satz6 -/
def wahlkoerperGliederung (nurWahlkreise jederWahlkreisGeschlossen : Bool) : Beurteilung :=
  if nurWahlkreise && jederWahlkreisGeschlossen then .nichtAusgeschlossen else .verletzt

/-- Alle vier Belegungen: nur Wahlkreise, die alle geschlossen sind, sind nicht ausgeschlossen. -/
theorem wahlkoerper_alle_faelle :
    wahlkoerperGliederung true true = .nichtAusgeschlossen ∧ wahlkoerperGliederung true false = .verletzt ∧
    wahlkoerperGliederung false true = .verletzt ∧ wahlkoerperGliederung false false = .verletzt := by decide

/-- Art 117 Abs 3: Zu einem Beschluss des Gemeinderates ist die einfache Mehrheit der in beschlussfähiger Anzahl anwesenden Mitglieder erforderlich:
    mindestens die beschlussfähige Anzahl anwesend und mehr als die Hälfte der Anwesenden dafür. Andere Beschlusserfordernisse für bestimmte
    Angelegenheiten kann das Gesetz vorsehen; das Modell rechnet sie nicht.
    @key art117/abs3 -/
def beschlussGefasst (beschlussfaehigeAnzahl anwesend dafuer : Nat) : Bool :=
  beschlussfaehigeAnzahl ≤ anwesend && anwesend < 2 * dafuer

/-- Art 117 Abs 3, zweite Lesart: Die Mehrheit der abgegebenen Stimmen (Enthaltungen zählen nicht gegen den Antrag): mindestens die beschlussfähige Anzahl
    anwesend und mehr Stimmen dafür als dagegen. Der Text sagt „einfache Mehrheit der … anwesenden Mitglieder“, was auch die erste Lesart (`beschlussGefasst`,
    Enthaltungen wirken wie Nein) trägt; welche gilt, regelt der Text nicht.
    @key art117/abs3 -/
def beschlussGefasstAbgegeben (beschlussfaehigeAnzahl anwesend dafuer dagegen : Nat) : Bool :=
  beschlussfaehigeAnzahl ≤ anwesend && dagegen < dafuer

/-- Ohne Enthaltungen (jeder Anwesende stimmt) sind die beiden Lesarten gleich. -/
theorem lesarten_ohne_enthaltung (b a d g : Nat) (h : a = d + g) :
    beschlussGefasst b a d = beschlussGefasstAbgegeben b a d g := by
  subst h
  rw [Bool.eq_iff_iff]
  simp [beschlussGefasst, beschlussGefasstAbgegeben]
  omega

/-- Mit Enthaltungen weichen sie ab: Bei zehn Anwesenden, vier dafür, einer dagegen, fünf enthalten, ist der Antrag nach der zweiten Lesart angenommen und
    nach der ersten nicht. -/
theorem lesarten_mit_enthaltung :
    beschlussGefasst 6 10 4 = false ∧ beschlussGefasstAbgegeben 6 10 4 1 = true := by decide

/-- Grenzfälle beidseitig: Bei zehn Anwesenden sechs dafür ja, fünf nicht (Stimmengleichheit); bei beschlussfähiger Anzahl sechs und fünf Anwesenden
    ist nicht beschlussfähig. -/
theorem beschluss_grenzfaelle :
    beschlussGefasst 6 10 6 = true ∧ beschlussGefasst 6 10 5 = false ∧ beschlussGefasst 6 6 4 = true ∧
    beschlussGefasst 6 5 5 = false ∧ beschlussGefasst 6 6 3 = false := by decide

/-- Art 117 Abs 4: Die Sitzungen des Gemeinderates sind öffentlich; Ausnahmen können vorgesehen werden. Wenn der Gemeindevoranschlag oder der
    Gemeinderechnungsabschluss behandelt wird, darf die Öffentlichkeit nicht ausgeschlossen werden.
    @key art117/abs4/satz1, art117/abs4/satz2 -/
def oeffentlichkeit (ausgeschlossen vorgesehenAusnahme voranschlagOderRechnungsabschluss : Bool) : Beurteilung :=
  if !ausgeschlossen then .nichtAusgeschlossen
  else if voranschlagOderRechnungsabschluss then .verletzt
  else if vorgesehenAusnahme then .nichtAusgeschlossen
  else .verletzt

/-- Alle Ausgänge: öffentlich immer in Ordnung; Ausschluss nur mit vorgesehener Ausnahme und nie beim Voranschlag oder Rechnungsabschluss. -/
theorem oeffentlichkeit_beispiele :
    oeffentlichkeit false false false = .nichtAusgeschlossen ∧ oeffentlichkeit false false true = .nichtAusgeschlossen ∧
    oeffentlichkeit true true false = .nichtAusgeschlossen ∧ oeffentlichkeit true false false = .verletzt ∧
    oeffentlichkeit true true true = .verletzt ∧ oeffentlichkeit true false true = .verletzt := by decide

/-- Wer den Bürgermeister wählt. -/
inductive Buergermeisterwahl where
  /-- Der Gemeinderat. -/
  | gemeinderat
  /-- Die zur Wahl des Gemeinderates Berechtigten (Direktwahl). -/
  | wahlberechtigteDirekt
  deriving DecidableEq, Repr

/-- Art 117 Abs 6: Der Bürgermeister wird vom Gemeinderat gewählt; die Landesverfassung kann vorsehen, dass die zur Wahl des Gemeinderates
    Berechtigten ihn wählen (für Wien gilt Satz 2 nicht, Art 112).
    @key art117/abs6/satz1, art117/abs6/satz2 -/
def buergermeisterWahl (landesverfassungSiehtDirektwahlVor : Bool) : Buergermeisterwahl :=
  if landesverfassungSiehtDirektwahlVor then .wahlberechtigteDirekt else .gemeinderat

/-- Art 117 Abs 6 Satz 3: Bei der Direktwahl ist Art 26 Abs 6 sinngemäß anzuwenden (anderes Paket, nur zitiert). -/
theorem buergermeisterwahl_faelle :
    buergermeisterWahl false = .gemeinderat ∧ buergermeisterWahl true = .wahlberechtigteDirekt := ⟨rfl, rfl⟩

/-- Art 117 Abs 7: Die Geschäfte der Gemeinden besorgt das Gemeindeamt (Stadtamt), jene der Städte mit eigenem Statut der Magistrat; zum Leiter des
    inneren Dienstes des Magistrates ist ein rechtskundiger Bediensteter des Magistrates als Magistratsdirektor zu bestellen.
    @key art117/abs7/satz1, art117/abs7/satz2 -/
def magistratsdirektorBestellbar (rechtskundig bediensteterDesMagistrats : Bool) : Beurteilung :=
  if rechtskundig && bediensteterDesMagistrats then .nichtAusgeschlossen else .verletzt

/-- Beide Voraussetzungen sind nötig. -/
theorem magistratsdirektor_beispiele :
    magistratsdirektorBestellbar true true = .nichtAusgeschlossen ∧ magistratsdirektorBestellbar false true = .verletzt ∧
    magistratsdirektorBestellbar true false = .verletzt := by decide

/-! ### Art 118: Wirkungsbereich -/

/-- Art 118 Abs 2: Zuständigkeit der Gemeindeorgane im eigenen Wirkungsbereich. Die in Art 116 Abs 2 angeführten Angelegenheiten gehören dazu (Satz 1);
    ist eine Angelegenheit vom Materiengesetz ausdrücklich bezeichnet (Satz 2), begründet das nach OGH RS0080010 die Zuständigkeit. Ohne Bezeichnung
    passt die Angelegenheit nach Satz 1 nur, wenn sie im überwiegenden Interesse der örtlichen Gemeinschaft liegt und geeignet ist, innerhalb der örtlichen
    Grenzen besorgt zu werden; ob das ohne Bezeichnung genügt, ist offen (Wortlaut „umfasst“ gegen konstitutive Bezeichnung): auch bei zwei bejahten Wertungen
    höchstens `offen`.
    @key art118/abs2/satz1, art118/abs2/satz2 -/
def zustaendigkeitEigenerWirkungsbereich (art116Abs2Angelegenheit bezeichnetImMateriengesetz : Bool)
    (ueberwiegendesOertlichesInteresse geeignetInnerhalbDerGrenzen : Wertung) : Wertung :=
  if art116Abs2Angelegenheit || bezeichnetImMateriengesetz then ja
  else match und ueberwiegendesOertlichesInteresse geeignetInnerhalbDerGrenzen with
    | ja => offen
    | w => w

/-- Ohne Bezeichnung nie `ja`, auch bei zwei bejahten Wertungen. -/
theorem ohne_bezeichnung_nie_ja (a b : Wertung) :
    zustaendigkeitEigenerWirkungsbereich false false a b ≠ ja := by
  cases a <;> cases b <;> decide

/-- Alle Ausgänge. -/
theorem eigener_wirkungsbereich_beispiele :
    zustaendigkeitEigenerWirkungsbereich true false nein nein = ja ∧ zustaendigkeitEigenerWirkungsbereich false true nein nein = ja ∧
    zustaendigkeitEigenerWirkungsbereich false false ja ja = offen ∧ zustaendigkeitEigenerWirkungsbereich false false nein ja = nein ∧
    zustaendigkeitEigenerWirkungsbereich false false ja offen = offen := by decide

/-- Der Katalog des Art 118 Abs 3, je Angelegenheit mit ihrer Ziffer (wörtlich; nicht abschließend, „insbesondere“). Wo eine Ziffer mehrere Angelegenheiten
    nennt (Z 1, 3, 4, 7, 9), steht jede einzeln darin; Z 7 steht auch mit dem ganzen Wortlaut.
    @key art118/abs3/satz1, art118/abs3/z1, art118/abs3/z2, art118/abs3/z3, art118/abs3/z4, art118/abs3/z5, art118/abs3/z6, art118/abs3/z7, art118/abs3/z8, art118/abs3/z9, art118/abs3/z10, art118/abs3/z11 -/
def gewaehrleistetBehoerdlich : List (Nat × String) :=
  [ (1, "Bestellung der Gemeindeorgane unbeschadet der Zuständigkeit überörtlicher Wahlbehörden"),
    (1, "Regelung der inneren Einrichtungen zur Besorgung der Gemeindeaufgaben"),
    (2, "Bestellung der Gemeindebediensteten und Ausübung der Diensthoheit unbeschadet der Zuständigkeit überörtlicher Disziplinar-, Qualifikations- und Prüfungskommissionen"),
    (3, "örtliche Sicherheitspolizei (Art. 15 Abs. 2)"),
    (3, "örtliche Veranstaltungspolizei"),
    (4, "Verwaltung der Verkehrsflächen der Gemeinde"),
    (4, "örtliche Straßenpolizei"),
    (5, "Flurschutzpolizei"),
    (6, "örtliche Marktpolizei"),
    (7, "örtliche Gesundheitspolizei"),
    (7, "örtliche Gesundheitspolizei, insbesondere auch auf dem Gebiet des Hilfs- und Rettungswesens sowie des Leichen- und Bestattungswesens"),
    (8, "Sittlichkeitspolizei"),
    (9, "örtliche Baupolizei"),
    (9, "örtliche Feuerpolizei"),
    (9, "örtliche Raumplanung"),
    (10, "außergerichtliche Vermittlung von Streitigkeiten in den Angelegenheiten des Zivilrechtswesens und des Strafrechtswesens"),
    (11, "freiwillige Feilbietungen beweglicher Sachen") ]

/-- Art 118 Abs 3: Eine im Katalog genannte Angelegenheit ist der Gemeinde zur Besorgung im eigenen Wirkungsbereich gewährleistet; da der Katalog nicht
    abschließend ist, sagt der Text über andere Angelegenheiten nichts (`none`).
    @key art118/abs3/satz1 -/
def gewaehrleistet (angelegenheit : String) : Option Bool :=
  if gewaehrleistetBehoerdlich.any (fun p => p.2 == angelegenheit) then some true else none

/-- Die Ziffern des Katalogs laufen lückenlos von 1 bis 11; mehrere Angelegenheiten einer Ziffer stehen hintereinander. -/
theorem katalog_ziffern :
    gewaehrleistetBehoerdlich.map (·.1) = [1, 1, 2, 3, 3, 4, 4, 5, 6, 7, 7, 8, 9, 9, 9, 10, 11] := by decide

/-- Der ganze Katalog, Eintrag für Eintrag aus dem Text (Ziffer und Angelegenheit): jede Verschreibung, Auslassung oder falsche Ziffer in
    `gewaehrleistetBehoerdlich` bricht diesen Satz. -/
theorem katalog_wortlaut : gewaehrleistetBehoerdlich =
    [ (1, "Bestellung der Gemeindeorgane unbeschadet der Zuständigkeit überörtlicher Wahlbehörden"),
    (1, "Regelung der inneren Einrichtungen zur Besorgung der Gemeindeaufgaben"),
    (2, "Bestellung der Gemeindebediensteten und Ausübung der Diensthoheit unbeschadet der Zuständigkeit überörtlicher Disziplinar-, Qualifikations- und Prüfungskommissionen"),
    (3, "örtliche Sicherheitspolizei (Art. 15 Abs. 2)"),
    (3, "örtliche Veranstaltungspolizei"),
    (4, "Verwaltung der Verkehrsflächen der Gemeinde"),
    (4, "örtliche Straßenpolizei"),
    (5, "Flurschutzpolizei"),
    (6, "örtliche Marktpolizei"),
    (7, "örtliche Gesundheitspolizei"),
    (7, "örtliche Gesundheitspolizei, insbesondere auch auf dem Gebiet des Hilfs- und Rettungswesens sowie des Leichen- und Bestattungswesens"),
    (8, "Sittlichkeitspolizei"),
    (9, "örtliche Baupolizei"),
    (9, "örtliche Feuerpolizei"),
    (9, "örtliche Raumplanung"),
    (10, "außergerichtliche Vermittlung von Streitigkeiten in den Angelegenheiten des Zivilrechtswesens und des Strafrechtswesens"),
    (11, "freiwillige Feilbietungen beweglicher Sachen") ] := by decide

/-- Der Katalog hat elf Ziffern; genannte Angelegenheiten sind gewährleistet, andere offen. -/
theorem katalog_beispiele :
    gewaehrleistetBehoerdlich.length = 17 ∧ gewaehrleistet "Flurschutzpolizei" = some true ∧ gewaehrleistet "örtliche Straßenpolizei" = some true ∧
    gewaehrleistet "örtliche Veranstaltungspolizei" = some true ∧ gewaehrleistet "örtliche Raumplanung" = some true ∧
    gewaehrleistet "freiwillige Feilbietungen beweglicher Sachen" = some true ∧ gewaehrleistet "Schulerhaltung" = none := by decide

/-- Die Instanzenzug-Lage im eigenen Wirkungsbereich. -/
inductive Instanzenzug where
  /-- Zweistufiger Instanzenzug. -/
  | zweistufig
  /-- Gesetzlich ausgeschlossen. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Art 118 Abs 4 Satz 2: In den Angelegenheiten des eigenen Wirkungsbereiches besteht ein zweistufiger Instanzenzug; dieser kann gesetzlich
    ausgeschlossen werden.
    @key art118/abs4/satz2 -/
def instanzenzug (gesetzlichAusgeschlossen : Bool) : Instanzenzug :=
  if gesetzlichAusgeschlossen then .ausgeschlossen else .zweistufig

/-- Beide Seiten. -/
theorem instanzenzug_beispiele :
    instanzenzug false = .zweistufig ∧ instanzenzug true = .ausgeschlossen := ⟨rfl, rfl⟩

/-- Art 118 Abs 4 Satz 1: Die Gemeinde besorgt die Angelegenheiten des eigenen Wirkungsbereiches in eigener Verantwortung, frei von Weisungen und unter
    Ausschluss eines Rechtsmittels an Verwaltungsorgane außerhalb der Gemeinde; eine Weisung oder ein Rechtsmittel an ein außerhalb liegendes
    Verwaltungsorgan ist verletzt.
    @key art118/abs4/satz1 -/
def eigenerWirkungsbereichFrei (weisungVonAusserhalb rechtsmittelAnVerwaltungsorganAusserhalb : Bool) : Beurteilung :=
  if weisungVonAusserhalb || rechtsmittelAnVerwaltungsorganAusserhalb then .verletzt else .nichtAusgeschlossen

/-- Jede der beiden Verletzungen wirkt einzeln. -/
theorem frei_beispiele :
    eigenerWirkungsbereichFrei false false = .nichtAusgeschlossen ∧ eigenerWirkungsbereichFrei true false = .verletzt ∧
    eigenerWirkungsbereichFrei false true = .verletzt := by decide

/-- Wer im eigenen Wirkungsbereich dem Gemeinderat verantwortlich ist (Art 118 Abs 5). -/
inductive Gemeindeorgan where
  /-- Der Bürgermeister. -/
  | buergermeister
  /-- Ein Mitglied des Gemeindevorstandes (Stadtrates, Stadtsenates). -/
  | vorstandsmitglied
  /-- Ein anderes bestelltes Organ der Gemeinde. -/
  | anderesBestelltesOrgan
  /-- Ein Mitglied des Gemeinderates. -/
  | gemeinderatsmitglied
  deriving DecidableEq, Repr

/-- Art 118 Abs 5: Der Bürgermeister, die Mitglieder des Gemeindevorstandes und allenfalls bestellte andere Organe sind für die Erfüllung ihrer
    Aufgaben des eigenen Wirkungsbereiches dem Gemeinderat verantwortlich. Für die Mitglieder des Gemeinderates sagt der Absatz nichts (`none`).
    @key art118/abs5 -/
def verantwortlichGegenDemGemeinderat : Gemeindeorgan → Option Bool
  | .buergermeister => some true
  | .vorstandsmitglied => some true
  | .anderesBestelltesOrgan => some true
  | .gemeinderatsmitglied => none

/-- Die drei genannten Organe `some true`, das Gemeinderatsmitglied `none`. -/
theorem verantwortung_beispiele :
    verantwortlichGegenDemGemeinderat .buergermeister = some true ∧ verantwortlichGegenDemGemeinderat .vorstandsmitglied = some true ∧
    verantwortlichGegenDemGemeinderat .anderesBestelltesOrgan = some true ∧ verantwortlichGegenDemGemeinderat .gemeinderatsmitglied = none := by decide

/-- Art 118 Abs 6: Im eigenen Wirkungsbereich darf die Gemeinde ortspolizeiliche Verordnungen nach freier Selbstbestimmung zur Abwehr unmittelbar zu
    erwartender oder zur Beseitigung bestehender, das örtliche Gemeinschaftsleben störender Missstände erlassen (Wertung „Missstand“) und deren
    Nichtbefolgung als Verwaltungsübertretung erklären, sofern sie nicht gegen bestehende Gesetze und Verordnungen des Bundes und des Landes
    verstoßen (Satz 2). Ein feststehender Verstoß oder ein Handeln außerhalb des eigenen Wirkungsbereiches ist `nein`, auch bei offenem Missstand.
    @key art118/abs6/satz1, art118/abs6/satz2 -/
def ortspolizeilicheVerordnungZulaessig (imEigenenWirkungsbereich verstoestGegenGesetzOderVerordnung : Bool) (oertlicherMissstand : Wertung) : Wertung :=
  und (ofBool (imEigenenWirkungsbereich && !verstoestGegenGesetzOderVerordnung)) oertlicherMissstand

/-- Alle Ausgänge: Ein Verstoß oder ein Handeln außerhalb des eigenen Wirkungsbereiches macht es `nein` auch bei offenem Missstand; sonst entscheidet die
    Wertung. -/
theorem ortspolizei_beispiele :
    ortspolizeilicheVerordnungZulaessig true false ja = ja ∧ ortspolizeilicheVerordnungZulaessig true false offen = offen ∧
    ortspolizeilicheVerordnungZulaessig true false nein = nein ∧ ortspolizeilicheVerordnungZulaessig true true offen = nein ∧
    ortspolizeilicheVerordnungZulaessig false false offen = nein := by decide

/-- Wer die Verordnung erlässt. -/
inductive Verordnungsgeber where
  /-- Die Landesregierung. -/
  | landesregierung
  /-- Der Landeshauptmann. -/
  | landeshauptmann
  deriving DecidableEq, Repr

/-- Auf wen die Zuständigkeit übertragen wird. -/
inductive Zielbehoerde where
  /-- Eine Bundesbehörde. -/
  | bundesbehoerde
  /-- Eine Landesbehörde. -/
  | landesbehoerde
  deriving DecidableEq, Repr

/-- Was übertragen wird. -/
inductive Gegenstand where
  /-- Die Besorgung einzelner Angelegenheiten. -/
  | einzelneAngelegenheit
  /-- Das ortspolizeiliche Verordnungsrecht nach Abs 6. -/
  | ortspolizeilichesVerordnungsrecht
  deriving DecidableEq, Repr

/-- Art 118 Abs 7 Satz 1, 2, 3 und 5: Auf Antrag der Gemeinde kann die Besorgung einzelner Angelegenheiten des eigenen Wirkungsbereiches durch Verordnung
    der Landesregierung bzw. des Landeshauptmannes auf eine staatliche Behörde übertragen werden; soll eine Bundesbehörde zuständig werden, braucht es die
    Zustimmung der Bundesregierung, soll durch eine Verordnung des Landeshauptmannes eine Landesbehörde zuständig werden, die der Landesregierung; das
    Verordnungsrecht nach Abs 6 wird nie übertragen.
    @key art118/abs7/satz1, art118/abs7/satz2, art118/abs7/satz3, art118/abs7/satz5 -/
def uebertragungAufStaatsbehoerde (gegenstand : Gegenstand) (antragDerGemeinde : Bool) (geber : Verordnungsgeber) (ziel : Zielbehoerde)
    (zustimmungBundesregierung zustimmungLandesregierung : Bool) : Beurteilung :=
  if gegenstand == .ortspolizeilichesVerordnungsrecht then .verletzt
  else if !antragDerGemeinde then .verletzt
  else if ziel == .bundesbehoerde && !zustimmungBundesregierung then .verletzt
  else if ziel == .landesbehoerde && geber == .landeshauptmann && !zustimmungLandesregierung then .verletzt
  else .nichtAusgeschlossen

/-- Jede Voraussetzung wirkt einzeln; die Zustimmung der Landesregierung nur bei Landesbehörde und Verordnung des Landeshauptmannes. -/
theorem uebertragung_beispiele :
    uebertragungAufStaatsbehoerde .einzelneAngelegenheit true .landesregierung .landesbehoerde false false = .nichtAusgeschlossen ∧
    uebertragungAufStaatsbehoerde .einzelneAngelegenheit true .landesregierung .bundesbehoerde true false = .nichtAusgeschlossen ∧
    uebertragungAufStaatsbehoerde .einzelneAngelegenheit true .landesregierung .bundesbehoerde false true = .verletzt ∧
    uebertragungAufStaatsbehoerde .einzelneAngelegenheit true .landeshauptmann .landesbehoerde false true = .nichtAusgeschlossen ∧
    uebertragungAufStaatsbehoerde .einzelneAngelegenheit true .landeshauptmann .landesbehoerde false false = .verletzt ∧
    uebertragungAufStaatsbehoerde .einzelneAngelegenheit false .landesregierung .landesbehoerde true true = .verletzt ∧
    uebertragungAufStaatsbehoerde .ortspolizeilichesVerordnungsrecht true .landesregierung .landesbehoerde true true = .verletzt := by decide

/-! ### Art 118a: Gemeindewachkörper -/

/-- Art 118a Abs 1: Durch Bundes- oder Landesgesetz kann bestimmt werden, dass die Angehörigen eines Gemeindewachkörpers mit Zustimmung der Gemeinde zur
    Besorgung des Exekutivdienstes für die zuständige Behörde ermächtigt werden können; ohne Gesetz oder Zustimmung ist es verletzt.
    @key art118a/abs1 -/
def ermaechtigungExekutivdienst (gesetzlichVorgesehen zustimmungGemeinde : Bool) : Beurteilung :=
  if gesetzlichVorgesehen && zustimmungGemeinde then .nichtAusgeschlossen else .verletzt

/-- Art 118a Abs 2: Mit Zustimmung der Gemeinde kann die Bezirksverwaltungsbehörde Angehörige eines Gemeindewachkörpers ermächtigen, an der
    Handhabung des Verwaltungsstrafgesetzes im selben Umfang mitzuwirken wie die übrigen Organe des öffentlichen Sicherheitsdienstes; die
    Ermächtigung kann nur erteilt werden, soweit diese Organe die Einhaltung der Verwaltungsvorschriften zu überwachen haben oder die Angelegenheit im
    Wirkungsbereich der Gemeinde zu besorgen ist.
    @key art118a/abs2/satz1, art118a/abs2/satz2 -/
def ermaechtigungVerwaltungsstrafgesetz (zustimmungGemeinde sicherheitsdienstUeberwacht angelegenheitImWirkungsbereichDerGemeinde : Bool) : Beurteilung :=
  if zustimmungGemeinde && (sicherheitsdienstUeberwacht || angelegenheitImWirkungsbereichDerGemeinde) then .nichtAusgeschlossen else .verletzt

/-- Alle Ausgänge beider Funktionen. -/
theorem wachkoerper_beispiele :
    ermaechtigungExekutivdienst true true = .nichtAusgeschlossen ∧ ermaechtigungExekutivdienst false true = .verletzt ∧
    ermaechtigungExekutivdienst true false = .verletzt ∧
    ermaechtigungVerwaltungsstrafgesetz true true false = .nichtAusgeschlossen ∧ ermaechtigungVerwaltungsstrafgesetz true false true = .nichtAusgeschlossen ∧
    ermaechtigungVerwaltungsstrafgesetz true false false = .verletzt ∧ ermaechtigungVerwaltungsstrafgesetz false true true = .verletzt := by decide

end AustrianLawLean.BVG.Gemeinde
