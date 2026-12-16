import AustrianLawLean.BVG.Kompetenz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vollziehung: Privatwirtschaft, oberste Organe, Dienstrecht, Amtshilfe, Amtshaftung (Art 17, 19, 21, 22, 23 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 17 (`NOR40045744`), Art. 19 (`NOR40045746`), Art. 21 (`NOR40197293`), Art. 22 (`NOR40139663`), Art. 23 (`NOR40045748`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Abgrenzung des hoheitlichen vom privatrechtlichen Handeln (Art 17) nach der
Rechtsprechung, die obersten Organe (Art 19), die Verteilung der Zuständigkeit für das Dienstrecht, die Personalvertretung und den
Arbeitnehmerschutz der Landes- und Gemeindebediensteten samt Diensthoheit und Ernennungsregeln (Art 21), die Voraussetzungen der Amtshilfe
(Art 22) und die Voraussetzungen der Amtshaftung und des Rückgriffs (Art 23). Die Ausgestaltung der Amtshaftung steht im Amtshaftungsgesetz
(Modul `AHG.Haftung`), die Kompetenzverteilung im Allgemeinen in `BVG.Kompetenz`.

Zitate:
* **Art. 17 B-VG:**
  * Art 17: „Durch die Bestimmungen der Art. 10 bis 15 über die Zuständigkeit in Gesetzgebung und Vollziehung wird die Stellung des Bundes und der Länder als Träger von Privatrechten in keiner Weise berührt.“
* **Art. 19 B-VG:**
  * Art 19 Abs 1: „Die obersten Organe der Vollziehung sind der Bundespräsident, die Bundesminister und Staatssekretäre sowie die Mitglieder der Landesregierungen.“
  * Art 19 Abs 2: „Durch Bundesgesetz kann die Zulässigkeit der Betätigung der im Abs. 1 bezeichneten Organe und von sonstigen öffentlichen Funktionären in der Privatwirtschaft beschränkt werden.“
* **Art. 21 B-VG:**
  * Art 21 Abs 1 Satz 1: „Den Ländern obliegt die Gesetzgebung und Vollziehung in den Angelegenheiten des Dienstrechtes einschließlich des Dienstvertragsrechtes und des Personalvertretungsrechtes der Bediensteten der Länder, der Gemeinden und der Gemeindeverbände, soweit für alle diese Angelegenheiten in Abs. 2, in Art. 14 Abs. 2, Abs. 3 lit. c und Abs. 5 lit. c und in Art. 14a Abs. 2 lit. e und Abs. 3 lit. b nicht anderes bestimmt ist.“
  * Art 21 Abs 1 Satz 2: „Über Streitigkeiten aus vertraglichen Dienstverhältnissen entscheiden die ordentlichen Gerichte.“
  * Art 21 Abs 2 Satz 1: „Den Ländern obliegt die Gesetzgebung und Vollziehung in den Angelegenheiten des Arbeitnehmerschutzes der Bediensteten (Abs. 1) und der Personalvertretung der Bediensteten der Länder, soweit die Bediensteten nicht in Betrieben tätig sind.“
  * Art 21 Abs 2 Satz 2: „Soweit nach dem ersten Satz nicht die Zuständigkeit der Länder gegeben ist, fallen die genannten Angelegenheiten in die Zuständigkeit des Bundes.“
  * Art 21 Abs 3 Satz 1: „Soweit in diesem Gesetz nicht anderes bestimmt ist, wird die Diensthoheit gegenüber den Bediensteten des Bundes von den obersten Organen des Bundes ausgeübt.“
  * Art 21 Abs 3 Satz 2: „Die Diensthoheit gegenüber den Bediensteten der Länder wird von den obersten Organen der Länder ausgeübt; soweit dieses Gesetz entsprechende Ausnahmen hinsichtlich der Bediensteten des Bundes vorsieht, kann durch Landesverfassungsgesetz bestimmt werden, dass die Diensthoheit gegenüber den Bediensteten des Landes von gleichartigen Organen ausgeübt wird.“
  * Art 21 Abs 4 Satz 1: „Die Möglichkeit des Wechsels zwischen dem Dienst beim Bund, bei den Ländern, bei den Gemeinden und bei den Gemeindeverbänden bleibt den öffentlich Bediensteten jederzeit gewahrt.“
  * Art 21 Abs 4 Satz 2: „Gesetzliche Bestimmungen, wonach die Anrechnung von Dienstzeiten davon abhängig unterschiedlich erfolgt, ob sie beim Bund, bei einem Land, bei einer Gemeinde oder bei einem Gemeindeverband zurückgelegt worden sind, sind unzulässig.“
  * Art 21 Abs 4 Satz 3: „Um eine gleichwertige Entwicklung des Dienstrechtes, des Personalvertretungsrechtes und des Arbeitnehmerschutzes bei Bund, Ländern und Gemeinden zu ermöglichen, haben Bund und Länder einander über Vorhaben in diesen Angelegenheiten zu informieren.“
  * Art 21 Abs 5 Satz 1: „Durch Gesetz kann vorgesehen werden, dass“
  * Art 21 Abs 5 Z 1: „Beamte zur Ausübung bestimmter Leitungsfunktionen oder in den Fällen, in denen dies auf Grund der Natur des Dienstes erforderlich ist, befristet ernannt werden;“
  * Art 21 Abs 5 Z 2: „nach Ablauf der Befristung oder bei Änderung der Organisation der Behörden oder der dienstrechtlichen Gliederungen durch Gesetz keine Ernennung erforderlich ist;“
  * Art 21 Abs 5 Z 3: „es, soweit die Zuständigkeit zur Ernennung gemäß Art. 66 Abs. 1 übertragen ist, in den Fällen einer Versetzung oder einer Änderung der Verwendung keiner Ernennung bedarf.“
  * Art 21 Abs 6: „In den Fällen des Abs. 5 besteht kein Anspruch auf eine gleichwertige Verwendung.“
* **Art. 22 B-VG:**
  * Art 22: „Alle Organe des Bundes, der Länder, der Gemeinden und der Gemeindeverbände sowie der sonstigen Selbstverwaltungskörper sind im Rahmen ihres gesetzmäßigen Wirkungsbereiches zur wechselseitigen Hilfeleistung verpflichtet.“
* **Art. 23 B-VG:**
  * Art 23 Abs 1: „Der Bund, die Länder, die Gemeinden und die sonstigen Körperschaften und Anstalten des öffentlichen Rechts haften für den Schaden, den die als ihre Organe handelnden Personen in Vollziehung der Gesetze durch ein rechtswidriges Verhalten wem immer schuldhaft zugefügt haben.“
  * Art 23 Abs 2: „Personen, die als Organe eines im Abs. 1 bezeichneten Rechtsträgers handeln, sind ihm, soweit ihnen Vorsatz oder grobe Fahrlässigkeit zur Last fällt, für den Schaden haftbar, für den der Rechtsträger dem Geschädigten Ersatz geleistet hat.“
  * Art 23 Abs 3: „Personen, die als Organe eines im Abs. 1 bezeichneten Rechtsträgers handeln, haften für den Schaden, den sie in Vollziehung der Gesetze dem Rechtsträger durch ein rechtswidriges Verhalten unmittelbar zugefügt haben.“
  * Art 23 Abs 4: „Die näheren Bestimmungen zu den Abs. 1 bis 3 werden durch Bundesgesetz getroffen.“
  * Art 23 Abs 5: „Ein Bundesgesetz kann auch bestimmen, inwieweit auf dem Gebiet des Post- und Fernmeldewesens von den in den Abs. 1 bis 3 festgelegten Grundsätzen abweichende Sonderbestimmungen gelten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Artikel: Art. 17 (25 Treffer, mehr als zehn: nur die ersten zehn gelesen), Art. 19 (1 Treffer), Art. 21 (25 Treffer, mehr als zehn: nur die ersten zehn gelesen), Art. 22 (5 Treffer), Art. 23 (31 Treffer, mehr als zehn: nur die ersten zehn gelesen). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0053259, RS0053238, RS0053266 und RS0053255 (Art. 17; Lauterkeitsrecht der öffentlichen Hand, nicht Art 17 selbst), RS0049943 und RS0016606 (Art. 17; wirtschaftliche Betätigung der Gemeinde und Kontrahierungszwang, Grundrechte und Daseinsvorsorge), RS0101817 (Art. 21; Tiroler Gemeindebedienstete, Landesrecht), RS0053210 (Art. 21; Vorrang gleichartiger Landesregelungen vor dem Angestelltengesetz, Landesrecht), RS0053594 (Art. 21; Personalvertretungsrecht der Länder darf wesentlich abweichen), RS0121025 (Art. 21; ausgegliederte Bereiche; siehe die Einordnung bei RS0113369), RS0053605 (Art. 22; Missbrauch der Amtsgewalt durch Unterlassen der Amtshilfe, Strafrecht), RS0040422 (Art. 22; die Übersendung öffentlicher Urkunden unterliegt der Amtshilfepflicht, ein Anwendungsfall), RS0077508 (Art. 23; Befreiung des OGH von der Amtshaftung, § 2 Abs 3 AHG), RS0114710, RS0110405 und RS0049908 (Art. 23; Sonderansprüche und andere Haftungsgründe schließen die Amtshaftung nicht aus: der Rechtssatz sagt es für B-GBG, nö FLG und EKHG), RS0034345 (Art. 23; Ansprüche einer Wassergenossenschaft gegen ihren Obmann, nicht nach dem AHG), RS0038115 (Art. 23; vor dem OrgHG). Rechtssätze im Wortlaut:
* **Art. 17, OGH RS0045438** (`ECLI:AT:OGH0002:1975:RS0045438`, 4Ob552/75; 3Ob624/77; 7Ob693/80; 2Ob205/82; 6Ob663/83; 6Ob765/83; 7Ob693/86; 1Ob689/86; 1Ob643/88; 1Ob34/88; 1Ob36/88; 1Ob35/88; 1Ob561/89; 4Ob505/91; 7Ob518/92; 7Ob502/93; 1Ob44/92; 1Ob41/93; 1Ob40/94; 1Ob640/95; 6Ob334/99g; 7Ob17/00a; 2Ob215/01h; 2Ob8/02v; 3Ob28/02t; 2Ob255/02t; 7Ob35/03b; 4Ob188/03f; 4Ob223/04d; 3Ob19/05y; 9ObA109/05b; 3Ob190/05w; 2Ob80/06p; 3Ob229/07h; 9Ob11/08w; 7Ob110/08i; 9ObA68/10f; 1Ob30/11k; 2Ob68/11f; 2Ob92/11k; 5Ob127/12f; 9ObA121/12b; 8Ob28/13w; 4Ob122/14s; 3Ob185/14y; 7Ob192/14g; 1Ob246/14d; 3Ob227/15a; 1Ob116/16i; 6Ob171/16i; 1Ob98/16t; 9Ob19/18m; 9ObA88/18h; 3Ob1/19x; 5Ob46/20f; 9ObA82/20d; 4Ob50/21p; 9Ob49/21b; 3Ob199/21t; 9Ob101/24d; 6Ob174/25v; 7Ob14/26y; 2026-04-22): »1. Privatrechtliche Ansprüche sind dadurch gekennzeichnet, dass sich gleichberechtigte Rechtssubjekte gegenüberstehen, während im öffentlichen Recht ein übergeordnetes Rechtssubjekt einseitige Gestaltungsakte setzen kann, denen das untergeordnete Rechtssubjekt unterworfen ist. Zum öffentlichen Recht gehören aber auch Ansprüche, denen zwar das Charakteristikum der einseitigen Rechtsunterworfenheit fehlt, die aber mit typisch öffentlich-rechtlichen Ansprüchen in so untrennbarem Zusammenhang stehen, dass auch sie dem öffentlichen Recht zugewiesen werden müssen. 2. Im Einzelfall wird die Zuweisung zum Bereich des Privatrechtes oder des öffentlichen Rechtes in der Regel durch gesetzliche Bestimmungen getroffen, die entweder das betreffende Rechtsgebiet ausdrücklich als öffentliches Recht bezeichnen oder eine Zuweisung an die Verwaltungsbehörden oder die Gerichte zum Ausdruck bringen (Fasching ZP I 48, 61 f, SZ 45/134 ua).« Das Modell: `Vollziehung.zuordnung` (gesetzliche Zuweisung; Gleichberechtigung; untrennbarer Zusammenhang).
* **Art. 17, OGH RS0053270** (`ECLI:AT:OGH0002:1986:RS0053270`, 6Ob614/85; 1Ob132/19x; 5Ob183/25k; 2026-03-12): »Die Verfassung stellt es dem einfachen Gesetzgeber frei, eine Angelegenheit, zB die staatliche Förderung, entweder dem Bereich hoheitlicher oder dem der privatwirtschaftlichen Vollziehung zuzuweisen.« Das Modell: `Vollziehung.gesetz_weist_frei_zu`.
* **Art. 17, OGH RS0053250** (`ECLI:AT:OGH0002:1986:RS0053250`, 1Ob22/86; 1Ob9/89; 1Ob12/90; 1Ob36/92; 1Ob72/97p; 1Ob56/98m; 1Ob3/00y; 3Ob174/99f; 1Ob7/02i; 1Ob299/03g; 2004-02-10): »Die Behörde kann bei Maßnahmen nach § 31 Abs 3 WRG den gesetzmäßigen Zustand durch eigene Organe herstellen oder sich dazu eines Dritten bedienen. Bedient sich die Behörde eines Dritten und nimmt sie diesen nicht hoheitlich in die Pflicht, so kommt zwischen dem öffentlichen Rechtsträger und dem Dritten ein zivilrechtliches Vertragsverhältnis zustande.« Das Modell: `Vollziehung.beziehungZuDrittem`.
* **Art. 17, OGH RS0053239** (`ECLI:AT:OGH0002:1975:RS0053239`, 8Ob254/74 (8Ob255/74); 1Ob16/82; 1Ob531/84; 1Ob15/84; 2Ob22/02b; 2003-04-24): »Im Bereich der Privatwirtschaftsverwaltung gelten im rechtsgeschäftlichen Verkehr die Bestimmungen des bürgerlichen Rechtes für den Bund ebenso wie für jedes andere daran beteiligte Rechtssubjekt (SZ 41/123).« Das Modell: `Vollziehung.buergerlichesRechtGilt`.
* **Art. 19, OGH RS0053373** (`ECLI:AT:OGH0002:1984:RS0053373`, 1Ob35/84; 8ObA71/19b; 2020-04-24): »Verwaltungsrechtlich versteht man unter Einvernehmen, daß Entscheidungen nur im Einverständnis mit einem anderen Entscheidungsträger, dh nur mit dessen Zustimmung oder Genehmigung getroffen werden dürfen; zum Unterschied von der kollegialen Willensbildung und dem Vertragsabschluß wird die Maßnahme nach außen hin jedoch nur durch einen Entscheidungsträger gesetzt; es besteht also nur eine Bindung im Innenverhältnis unter den Entscheidungsträgern. Eine solche ist nur unter den obersten Organen der Vollziehung zulässig.« Das Modell: `Vollziehung.einvernehmenZulaessig`.
* **Art. 21, OGH RS0117183** (`ECLI:AT:OGH0002:2002:RS0117183`, 8ObA202/02t; 9ObA24/20z; 8ObA47/24f; 2025-02-27): »Ein Landeskrankenhaus ist ein Betrieb im Sinne des § 33 Abs 1 ArbVG, auf den die Betriebsverfassung anzuwenden ist.« Das Modell: `Vollziehung.istBetrieb`.
* **Art. 21, OGH RS0113369** (`ECLI:AT:OGH0002:2000:RS0113369`, 9ObA215/99d; 8ObA202/02t; 9ObA46/09v; 8ObA57/23z; 8ObA47/24f; 2025-02-27): »In Angelegenheiten des Arbeitnehmerschutzes der Bediensteten der Länder obliegt die Gesetzgebung und Vollziehung den Ländern nur, soweit die Bediensteten nicht in Betrieben tätig sind. Soweit sie in Betrieben tätig sind, wird der Arbeitnehmerschutz dem Bund schlechthin zugewiesen, wobei zu den Betrieben auch die von einem Land geführten Krankenanstalten gehören. Zum Arbeitnehmerschutzrecht gehören nicht nur die Regeln über den Feiertagsruheanspruch als solchen (§ 7 ARG), sondern auch die Regeln über das Entgelt, das der Arbeitnehmer zu bekommen hat, wenn er trotz und während der Feiertagsruhe beschäftigt wird (§ 9 Abs 5, § 27 Abs 1 ARG).« Das Modell: `Vollziehung.zustaendig` für den Arbeitnehmerschutz in Betrieben; auch ausgegliederte Bereiche mit betrieblicher Struktur fallen darunter (RS0121025).
* **Art. 21, OGH RS0113370** (`ECLI:AT:OGH0002:2000:RS0113370`, 9ObA215/99d; 9ObA46/09v; 2010-06-30): »Bei der Regelung des Entgelts für Arbeiten während der Feiertagsruhe handelt es sich um eine Angelegenheit des Arbeitnehmerschutzes von Bediensteten der Länder, die in Betrieben tätig sind (hier: Sekundarärzte, Assistenten und Oberärzte, die in einem Beschäftigungsverhältnis zum Land Niederösterreich stehen und in einer Krankenanstalt tätig sind), sodass eine Bundeskompetenz vorliegt, während den Ländern insoweit die Kompetenz für Gesetzgebung und Vollziehung fehlt.« Ein Anwendungsfall des Arbeitnehmerschutzes in Betrieben; im Modell derselbe Fall.
* **Art. 21, OGH RS0116210** (`ECLI:AT:OGH0002:2002:RS0116210`, 9ObA225/01f; 2002-02-20): »Die Beseitigung des Homogenitätsprinzips im Dienstrecht mit der Novelle zum B-VG, BGBl I Nr 8/1999 hat zur Konsequenz, dass eine Bindung des landesgesetzlich geregelten Dienstrechtes an "Strukturprinzipien" des Dienstrechtes des Bundes nicht mehr besteht. Die Landesgesetzgebung ist daher (von hier nicht weiter relevanten Beschränkungen des Art 21 B-VG abgesehen) in der Gestaltung des Dienstrechtes der Bediensteten der Länder (Gemeinden und Gemeindeverbände) nur noch an solche Prinzipien gebunden, die auch für den einfachen Bundesgesetzgeber gelten, wie insbesondere die Schranken der Grundrechte. Das Verbot der "wesentlichen Behinderung" des Dienstwechsels wurde beseitigt.« Dieser Rechtssatz betrifft die B-VG-Novelle BGBl. I Nr. 8/1999. Er gibt Abs 4 Satz 2 nicht wieder; das Verbot der wesentlichen Behinderung des Dienstwechsels besteht nach ihm nicht mehr. Das Modell prüft nur Satz 2 (`Vollziehung.anrechnungOhneUnterschied`).
* **Art. 21, OGH RS0053597** (`ECLI:AT:OGH0002:1992:RS0053597`, 9ObA152/92; 8ObA134/97g; 9ObA232/98b; 9ObA240/01m; 2001-11-14): »Wohl gebietet Art 21 Abs 1 zweiter Satz B-VG nicht, daß der Landesgesetzgeber im Bereich des Dienstrechtes (soweit ihm in diesem Bereich gemäß Art 21 Abs 2 die Kompetenz zukommt) in allen Details den Regelungen des Bundesrechtes zu folgen und diese praktisch nachzuvollziehen hätte. Grundsätze des Bundesrechtes sind jedoch mit dem im Art 21 Abs 1 zweiter Satz festgelegten Ziel zu beachten. Bei der dem § 32 VBG zugrundeliegenden Bindung der Dienstgeberkündigung an wichtige Gründe schon nach relativ kurzer Dauer des Dienstverhältnisses handelt es sich um eine wesentliche Bestimmung der Regelungen über die Rechtsverhältnisse der Vertragsbediensteten.« Der Rechtssatz nennt Art 21 Abs 1 zweiter Satz in einer Fassung, die nach RS0116210 beseitigt wurde (Bindung an Grundsätze des Bundesrechts). Das Modell bildet ihn nicht ab.
* **Art. 21, OGH RS0053586** (`ECLI:AT:OGH0002:1992:RS0053586`, 9ObA152/92; 9ObA317/92; 9ObA232/98b; 9ObA240/01m; 2001-11-14): »Der (besondere) Bestandschutz ist ein wesentlicher Teil des Dienstverhältnisses, dem für den einzelnen Bediensteten zumeist eine ausschlaggebende Bedeutung zukommt. Regelungen in Landesgesetzen, die den Bediensteten in diesem Bereich erheblich schlechterstellen als das Dienstrecht des Bundes, sind geeignet, den Wechsel vom Bundesdienst in den Landesdienst erheblich zu behindern.« Auch dieser Rechtssatz betrifft die frühere Bindung an das Bundesrecht beim Dienstwechsel (Bestandschutz); nicht abgebildet.
* **Art. 22, OGH RS0053607** (`ECLI:AT:OGH0002:1991:RS0053607`, 15Os125/91 (15Os126/91; 15Os127/91); 1991-12-05): »Der Stenographendienst ist ein parlamentarischer Hilfsdienst (Art 30 Abs 3 B-VG) der Organe der Gesetzgebung des Bundes. In den gesetzmäßigen Wirkungsbereich der Gesetzgebung des Bundes, die im zweiten Hauptstück des B-VG umschrieben ist, fällt - mit den in den Art 50 bis 55 B-VG bezeichneten Ausnahmen - nicht die Mitwirkung an der Vollziehung des Bundes und somit an der Gerichtsbarkeit. Demgemäß ist die Parlamentsdirektion zur Aushilfe gemäß Art 22 B-VG nicht verhalten, weil nach dieser Gesetzesstelle die Organe des Bundes, der Länder und der Gemeinden (nur) im Rahmen ihres gesetzmäßigen Wirkungsbereiches zur wechselseitigen Hilfeleistung verpflichtet sind.« Das Modell: `Vollziehung.hilfeleistungspflicht` mit `nein` bei der ersuchten Stelle außerhalb des Wirkungsbereiches.
* **Art. 22, OGH RS0053612** (`ECLI:AT:OGH0002:1981:RS0053612`, 9Os126/81; 9Os153/83; 1983-12-06): »Die Verpflichtung der Gerichte zur Leistung von Rechtshilfe an Verwaltungsbehörden ergibt sich unmittelbar aus Art 22 B-VG. Art 22 B-VG geht vom gesetzmäßigen Wirkungskreis der ersuchenden und der ersuchten Behörde aus. Es ist daher die ersuchte Behörde (das Gericht) verpflichtet zu prüfen, ob die begehrte Rechtshilfehandlung in ihren (seinen) gesetzlichen Wirkungskreis fällt und von der ersuchenden Behörde im Rahmen ihrer Zuständigkeit gestellt werden kann. Der gemäß § 29 Abs 1 DSt bestellte Untersuchungskommissär kann gemäß § 29 Abs 2 DSt Erhebungen gegen unbekannte Rechtsanwälte und Rechtsanwaltsanwärter, die auf Grund einer gegen eine bestimmte, namentlich jedoch nicht bezeichnete Person erhobenen Anschuldigung der Begehung eines Disziplinarvergehens verdächtig sind, nur dann durch die Gerichte führen, wenn sich die Anschuldigung auf eine der Ansicht (§ 1 Abs 1 DSt) und der Disziplinargewalt (§§ 2 und 3 DSt) der betreffenden Kammer bzw deren Disziplinarrat unterworfenen Person bezieht. Die nach § 29 Abs 2 DSt bestehende Verpflichtung des Gerichtes, zu Vernehmungen (auch) den Beschuldigten (und allenfalls dessen Verteidiger) zu laden, schließt die Gewährung von Rechtshilfe im Disziplinarverfahren gegen einen unbekannten Rechtsanwalt (Rechtsanwaltsanwärter) nicht aus, weil § 29 Abs 2 DSt eine dem § 162 Abs 3 StPO ähnliche Beschränkung des Beteiligungsrechtes der Parteien enthält.« Das Modell: Beide Seiten müssen im Wirkungsbereich handeln (`Vollziehung.hilfeleistungspflicht`).
* **Art. 22, OGH RS0110276** (`ECLI:AT:OGH0002:1998:RS0110276`, 15Os40/98 (15Os41/98, 15Os42/98, 15Os43/98, 15Os44/98, 15Os45/98, 15Os46/98, 15Os47/98, 15Os48/98, 15Os49/98, 15Os50/98, 15Os51/98, 15Os52/98, 15Os53/98, 15Os54/98, 15Os55/98); 1998-06-18): »Sowohl die Post- und Telegraphenverwaltung (während der Geltung des Fernmeldegesetzes 1993) als auch die Post und Telekom Austria AG (PTA) und andere private Betreiber eines Telekommunikationsdienstes (unter der nunmehrigen Geltung des Poststrukturgesetzes) erbrachten/erbringen bei ihrer Mitwirkung bei einer gerichtlich angeordneten Überwachung eines Fernmeldeverkehrs eine privatwirtschaftliche Tätigkeit und keinen Akt der Amtshilfe; für diese Mitwirkung steht ihnen daher ein angemessener Kostenersatz zu.« Das Modell: `Vollziehung.hilfeleistungspflicht` mit `Ersuchter.privater` gibt `nein`.
* **Art. 23, OGH RS0038400** (`ECLI:AT:OGH0002:1953:RS0038400`, 1Ob565/52; 1Ob698/55; 1Ob55/58; 1Ob222/62; 1Ob274/62; 1Ob56/70 (1Ob63/70); 1Ob9/77; 1Ob30/77; 1Ob8/78; 1Ob4/79; 1Ob3/80; 1Ob33/80; 1Ob41/81; 1Ob52/82 (1Ob53/82); 1Ob10/90; 1Ob44/89; 1Ob46/91; 1Ob4/95; 1Ob49/95 (1Ob54/95); 1Ob6/95; 1Ob3/96; 1Ob56/98m; 1Ob8/02m; 1Ob125/18s; 1Ob115/22a; 2022-07-14): »Für gesetzwidrige Handlungen von Landesorganen oder Gemeindeorganen im Rahmen der mittelbaren Bundesverwaltung haftet der Bund für gesetzwidrige Handlungen der Gemeindeorgane in Ausübung des vom Lande übertragenen Wirkungskreises haftet das Land. Die Wendung "die als ihre Organe handelnden Personen" sind im Sinne der Organtheorie (und nicht der Funktionstheorie) auszulegen. Organ im Sinne des § 1 Abs 2 AHG ist immer nur eine physische Person. Die Gemeinde an sich kann daher nie Organ sein. Der Bund haftet nicht für die Amtsverletzung der dem Landeshauptmann untergeordneten Beamten, wobei kein Unterschied zu machen ist, ob ein Landesbeamter oder ein Gemeindefunktionär als Organ der mittelbaren Bundesverwaltung tätig wird.« Das Modell übernimmt nur, dass Organ eine physische Person ist (`Vollziehung.haftungDesRechtstraegers`). Die Aussagen über den haftenden Rechtsträger in der mittelbaren Bundesverwaltung sind nicht abgebildet; der Rechtssatz sagt, der Bund hafte für Handlungen von Landes- oder Gemeindeorganen im Rahmen der mittelbaren Bundesverwaltung, und später, der Bund hafte nicht für die Amtsverletzung der dem Landeshauptmann untergeordneten Beamten (siehe Spannungen).
* **Art. 23, OGH RS0119329** (`ECLI:AT:OGH0002:2004:RS0119329`, 1Ob231/03g; 1Ob36/07m; 4Ob115/14m; 2014-09-17): »Außerhalb europäischen Gemeinschaftsrechts besteht ein unmittelbarer Schadenersatzanspruch gegen den Staat wegen legistischen Unrechts nicht.« Das Modell: `Vollziehung.inVollziehungDerGesetze` mit `nein` für die Gesetzgebung; die Haftung nach Unionsrecht ist nicht geprüft.
* **Art. 23, OGH RS0119330** (`ECLI:AT:OGH0002:2004:RS0119330`, 1Ob231/03g; 1Ob228/07x; 2008-01-29): »Auch die vorbereitende legistische Tätigkeit durch Verwaltungsorgane ist der Gesetzgebung zuzurechnen, sodass weder für Unterlassungen noch für das Verfassen von Gesetzesvorlagen, selbst wenn diese unverändert in ein in der Folge als verfassungswidrig aufgehobenes Gesetz übernommen wurden, nach dem AHG gehaftet wird (Abgehen von 1 Ob 116/97h).« Das Modell: vorbereitende Legistik zählt als Gesetzgebung (`Vollziehung.legistik_keine_haftung`).
* **Art. 23, OGH RS0113716** (`ECLI:AT:OGH0002:2000:RS0113716`, 1Ob46/00x; 1Ob173/03b; 1Ob113/06h; 1Ob154/08s; 1Ob121/09i; 1Ob56/13m; 2013-05-21): »Aus der Qualifikation der Auskunftserteilung gemäß Art 20 Abs 4 B-VG als Akt, der "in Vollziehung der Gesetze" erfolgt, ergibt sich, dass bei unrichtiger oder auch unvollständiger Auskunftserteilung ein Anspruch nach Art 23 B-VG und dem dazu ergangenen AHG besteht, soweit die sonstigen Voraussetzungen für einen solchen Anspruch, insbesondere ein Verschulden, vorliegen.« Das Modell: `Vollziehung.Akt.auskunft` zählt als Vollziehung.

## Spannungen

**Rechtssatz in sich nicht eindeutig** (nicht als Spannung zwischen Wortlaut und Rechtsprechung geführt): RS0038400 sagt zur mittelbaren Bundesverwaltung zugleich, der Bund hafte für gesetzwidrige Handlungen von Landes- oder Gemeindeorganen, und der Bund hafte nicht für die Amtsverletzung der dem Landeshauptmann untergeordneten Beamten, ob Landesbeamter oder Gemeindefunktionär. Wie beides zusammengeht, sagt der Rechtssatz nicht; das Modell bestimmt den haftenden Rechtsträger deshalb nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 21 Abs 2 Satz 1 nennt neben dem Arbeitnehmerschutz der Bediensteten (Abs 1) nur die Personalvertretung „der Bediensteten der Länder“; für die Personalvertretung der Gemeinde- und Gemeindeverbandsbediensteten in Betrieben sagt der Text nicht ausdrücklich, ob Abs 1 (Länder) oder Abs 2 Satz 2 (Bund) gilt. Das Modell folgt Abs 1.
* Art 23 Abs 3 nennt kein Verschulden des Organs; ob es verlangt ist, sagt der Text nicht. Das Modell rechnet beide Lesarten (`Vollziehung.lesarten_organhaftung`).
* Art 21 Abs 5 spricht von „Beamten“ in Z 1 und allgemein von Ernennung in Z 2 und 3; der Kreis der Betroffenen ist im Modell nicht abgegrenzt.
* Art 19 Abs 2 nennt für die Beschränkung der Betätigung nur das Bundesgesetz; ob ein Landesgesetz für die Mitglieder der Landesregierungen dasselbe kann, sagt der Text nicht (`offen`).

## Befunde

* **Hoheitlich oder privatrechtlich (`kompetenzverteilungBindet`, `buergerlichesRechtGilt`, `zuordnung`, `gesetz_weist_frei_zu`, `zuordnung_faelle`, `beziehungZuDrittem`):** Die Kompetenzverteilung bindet nur das hoheitliche Handeln. Die Zuordnung folgt der gesetzlichen Zuweisung, sonst der Gleichberechtigung und dem untrennbaren Zusammenhang; die offenen Fälle bleiben offen.
* **Oberste Organe (`Organ.istOberstes`, `oberste_organe_genau_vier`, `beschraenkungDerBetaetigung`, `beschraenkung_nur_bundesgesetz`, `einvernehmenZulaessig`, `einvernehmen_faelle`):** Vier Arten; das Einvernehmen gibt es nur unter ihnen.
* **Zuständigkeit für Dienstrecht und Arbeitnehmerschutz (`zustaendig`, `dienstrecht_land`, `arbeitnehmerschutz_faelle`, `personalvertretung_faelle`, `bundesbedienstete_nicht_erfasst`, `istBetrieb`, `landeskrankenhaus_betrieb`):** Dienstrecht: Länder; Arbeitnehmerschutz und Personalvertretung: Länder, in Betrieben der Bund; Bundesbedienstete werden nicht erfasst.
* **Rechtsweg und Diensthoheit (`rechtsweg`, `rechtsweg_faelle`, `diensthoheit`, `diensthoheit_faelle`):** Vertragliche Dienstverhältnisse gehören zu den ordentlichen Gerichten; die Diensthoheit liegt bei den obersten Organen, mit der Ausnahme durch Landesverfassungsgesetz.
* **Anrechnung von Dienstzeiten (`anrechnungOhneUnterschied`, `volle_anrechnung_zulaessig`, `unterschiedliche_anrechnung_unzulaessig`):** Keine Unterscheidung nach dem Dienstgeber.
* **Ernennung (`befristeteErnennungMoeglich`, `befristung_faelle`, `keineErnennungNachAblauf`, `keineErnennungBeiVersetzung`, `keine_ernennung_faelle`, `anspruchGleichwertigeVerwendung`, `kein_anspruch_im_fall_abs5`):** Die drei Fälle des Abs 5 und die Folge des Abs 6.
* **Amtshilfe (`hilfeleistungspflicht`, `amtshilfe_faelle`):** Beide Seiten im Wirkungsbereich; Private nicht.
* **Amtshaftung (`haftungDesRechtstraegers`, `inVollziehungDerGesetze`, `legistik_keine_haftung`, `haftung_faelle`, `rueckgriff`, `rueckgriff_faelle`, `organHaftungGegenueberRechtstraeger`, `lesarten_organhaftung`):** Haftung nur für Vollziehung, nicht für Gesetzgebung und vorbereitende Legistik; Rückgriff nur nach Ersatz und bei Vorsatz oder grober Fahrlässigkeit; die Haftung des Organs gegenüber dem Rechtsträger hängt von der Lesart ab.

**Annahmen:** (1) Ob ein Verhalten rechtswidrig oder schuldhaft ist, ob Vorsatz oder grobe Fahrlässigkeit vorliegt, ob ein Betrieb vorliegt und ob die Stelle im Wirkungsbereich handelt, sind Wertungen ohne Voreinstellung. (2) Dass eine Person Organ im Sinn der Organtheorie ist, ist Eingabe. (3) Die Sonderregeln der Art 14 und 14a für das Dienstrecht sind ein Parameter (`sonderregel`); wie sie lauten, steht in `BVG.SchulwesenLandForst` für das land- und forstwirtschaftliche Schulwesen und sonst im Art 14. (4) Haftung nach Unionsrecht ist nicht geprüft.

**Mutationstest:** `bundesbedienstete_nicht_erfasst` (Konstante `none` für den Bund) und `volle_anrechnung_zulaessig` (Prop-Definition, kein mutierbarer Ausdruck) haben keinen brechenden Mutanten; `unterschiedliche_anrechnung_unzulaessig` deckt die andere Seite der Prop ab.

## Nicht modelliert

* @nicht-modelliert art21/abs4/satz1: Gewährleistung der Möglichkeit des Wechsels zwischen den Dienstgebern ohne Voraussetzung und ohne Rechtsfolge; geprüft wird nur die Anrechnung nach Satz 2.
* @nicht-modelliert art21/abs4/satz3: Pflicht von Bund und Ländern zur gegenseitigen Information über Vorhaben, ohne Frist, ohne Rechtsfolge bei Unterlassung.
* @nicht-modelliert art23/abs4: Gesetzesvorbehalt: Die näheren Bestimmungen trifft ein Bundesgesetz (Amtshaftungsgesetz, Organhaftpflichtgesetz); zum Amtshaftungsgesetz siehe `AHG.Haftung`.
* @nicht-modelliert art23/abs5: Ermächtigung des Bundesgesetzgebers zu Sonderbestimmungen im Post- und Fernmeldewesen ohne eigenen Inhalt.
* Die Verjährung und der Rechtsweg der Amtshaftung (siehe `AHG.Haftung`), die Haftung nach Unionsrecht, die wirtschaftliche Betätigung der Gemeinde (Art 116 Abs 2), die mittelbare Bundesverwaltung (Art 102) und das Dienstrecht der Bundesbediensteten (Art 10).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 17, 19, 21, 22, 23 B-VG: Privatwirtschaftsverwaltung (RS0045438), oberste Organe, Dienstrecht der Länder und Gemeinden, Amtshilfe, Amtshaftung und Rückgriff (RS0038400 als widersprüchlich dokumentiert) | `zuordnung`, `einvernehmenZulaessig`, `zustaendig`, `diensthoheit`, `hilfeleistungspflicht`, `haftungDesRechtstraegers`, `rueckgriff`

namespace AustrianLawLean.BVG.Vollziehung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BVG.Kompetenz (Gebietskoerperschaft)

/-! ### Art 17: Träger von Privatrechten -/

/-- Wie ein Rechtsträger der öffentlichen Hand handelt. -/
inductive Handeln where
  /-- Hoheitlich (öffentliches Recht). -/
  | hoheitlich
  /-- Als Träger von Privatrechten (Privatwirtschaftsverwaltung). -/
  | privatrechtlich
  deriving DecidableEq, Repr

/-- Art 17: Die Zuständigkeitsverteilung der Art 10 bis 15 berührt die Stellung des Bundes und der Länder als Träger von Privatrechten in
    keiner Weise. Sie bindet daher das hoheitliche Handeln, nicht das privatrechtliche.
    @key art17/t1 -/
def kompetenzverteilungBindet : Handeln → Bool
  | .hoheitlich => true
  | .privatrechtlich => false

/-- Im Bereich der Privatwirtschaftsverwaltung gelten die Bestimmungen des bürgerlichen Rechts für den Bund ebenso wie für jedes andere
    beteiligte Rechtssubjekt (OGH RS0053239: `some true`); zum hoheitlichen Handeln sagt der Rechtssatz nichts (`none`).
    @key art17/t1 -/
def buergerlichesRechtGilt : Handeln → Option Bool
  | .privatrechtlich => some true
  | .hoheitlich => none

/-- Zuordnung einer Angelegenheit zum öffentlichen Recht oder zum Privatrecht (OGH RS0045438): Eine gesetzliche Zuweisung entscheidet. Sonst
    gehören Ansprüche, die mit typisch öffentlich-rechtlichen in untrennbarem Zusammenhang stehen, und Ansprüche zwischen nicht gleichberechtigten
    Rechtssubjekten (einseitige Gestaltungsakte eines übergeordneten Rechtssubjekts) zum öffentlichen Recht; Ansprüche zwischen
    gleichberechtigten Rechtssubjekten ohne diesen Zusammenhang sind privatrechtlich; sonst ist die Zuordnung offen (`none`).
    @key art17/t1 -/
def zuordnung (gesetzlicheZuweisung : Option Handeln) (gleichberechtigt untrennbarMitOeffentlichRechtlichem : Wertung) :
    Option Handeln :=
  match gesetzlicheZuweisung with
  | some h => some h
  | none =>
    match untrennbarMitOeffentlichRechtlichem, gleichberechtigt with
    | ja, _ => some .hoheitlich
    | _, nein => some .hoheitlich
    | nein, ja => some .privatrechtlich
    | _, _ => none

/-- Der einfache Gesetzgeber ist frei, eine Angelegenheit dem hoheitlichen oder dem privatwirtschaftlichen Bereich zuzuweisen (OGH
    RS0053270); die Zuweisung geht jedem anderen Merkmal vor. -/
theorem gesetz_weist_frei_zu (h : Handeln) (g u : Wertung) : zuordnung (some h) g u = some h := rfl

/-- Gleichberechtigt ohne Zusammenhang: privatrechtlich; nicht gleichberechtigt: hoheitlich; untrennbarer Zusammenhang: hoheitlich, auch
    bei Gleichberechtigung; sonst offen. -/
theorem zuordnung_faelle :
    zuordnung none ja nein = some .privatrechtlich ∧ zuordnung none nein nein = some .hoheitlich ∧
    zuordnung none ja ja = some .hoheitlich ∧ zuordnung none offen ja = some .hoheitlich ∧
    zuordnung none ja offen = none ∧ zuordnung none offen nein = none ∧ zuordnung none offen offen = none ∧
    zuordnung none nein offen = some .hoheitlich := by decide

/-- Bedient sich die Behörde eines Dritten und nimmt sie ihn nicht hoheitlich in die Pflicht, kommt ein zivilrechtliches Vertragsverhältnis
    zustande (OGH RS0053250). Wird er hoheitlich in die Pflicht genommen, sagt der Rechtssatz nichts (`none`).
    @key art17/t1 -/
def beziehungZuDrittem (hoheitlichInDiePflichtGenommen : Bool) : Option Handeln :=
  if hoheitlichInDiePflichtGenommen then none else some .privatrechtlich

/-- Beide Seiten der Bedingung. -/
theorem dritter_beziehung :
    beziehungZuDrittem false = some .privatrechtlich ∧ beziehungZuDrittem true = none := ⟨rfl, rfl⟩

/-- Die Kompetenzverteilung bindet das hoheitliche Handeln und das privatrechtliche nicht; für das Privatrecht gilt das bürgerliche Recht. -/
theorem privatrecht_ohne_kompetenzbindung :
    kompetenzverteilungBindet .hoheitlich = true ∧ kompetenzverteilungBindet .privatrechtlich = false ∧
    buergerlichesRechtGilt .privatrechtlich = some true ∧ buergerlichesRechtGilt .hoheitlich = none := ⟨rfl, rfl, rfl, rfl⟩

/-! ### Art 19: oberste Organe -/

/-- Organe und Funktionäre, die Art 19 unterscheidet. -/
inductive Organ where
  /-- Der Bundespräsident. -/
  | bundespraesident
  /-- Ein Bundesminister. -/
  | bundesminister
  /-- Ein Staatssekretär. -/
  | staatssekretaer
  /-- Ein Mitglied einer Landesregierung. -/
  | landesregierungsmitglied
  /-- Ein sonstiger öffentlicher Funktionär. -/
  | sonstigerFunktionaer
  /-- Ein anderes Organ der Vollziehung. -/
  | sonstigesOrgan
  deriving DecidableEq, Repr

/-- Art 19 Abs 1: Die obersten Organe der Vollziehung sind der Bundespräsident, die Bundesminister und Staatssekretäre sowie die Mitglieder der
    Landesregierungen.
    @key art19/abs1 -/
def Organ.istOberstes : Organ → Bool
  | .bundespraesident | .bundesminister | .staatssekretaer | .landesregierungsmitglied => true
  | .sonstigerFunktionaer | .sonstigesOrgan => false

/-- Wer die Gesetzgebung hat. -/
inductive Gesetzgeber where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  deriving DecidableEq, Repr

/-- Art 19 Abs 2: Durch Bundesgesetz kann die Betätigung der obersten Organe und sonstiger öffentlicher Funktionäre in der Privatwirtschaft
    beschränkt werden. Ein Landesgesetz oder ein anderes Organ nennt der Text nicht (`offen`).
    @key art19/abs2 -/
def beschraenkungDerBetaetigung (o : Organ) (g : Gesetzgeber) : Wertung :=
  match o, g with
  | .sonstigesOrgan, _ => offen
  | _, .bund => ja
  | _, .land => offen

/-- Bundesgesetz: für alle Organe außer dem sonstigen Organ `ja`; Landesgesetz: nie `ja` (der Text nennt nur das Bundesgesetz). -/
theorem beschraenkung_nur_bundesgesetz (o : Organ) :
    (o ≠ .sonstigesOrgan → beschraenkungDerBetaetigung o .bund = ja) ∧ beschraenkungDerBetaetigung o .land = offen := by
  cases o <;> simp [beschraenkungDerBetaetigung]

/-- Ein Einvernehmen als Bindung im Innenverhältnis ist nur unter den obersten Organen der Vollziehung zulässig (OGH RS0053373): Ist eines
    der beiden kein oberstes Organ, ist es unzulässig (`some false`); sonst sagt der Rechtssatz nichts weiter (`none`).
    @key art19/abs1 -/
def einvernehmenZulaessig (a b : Organ) : Option Bool :=
  if a.istOberstes && b.istOberstes then none else some false

/-- Unter obersten Organen steht das Einvernehmen nicht im Widerspruch zum Rechtssatz; mit einem Funktionär oder einem sonstigen Organ ist
    es unzulässig. -/
theorem einvernehmen_faelle :
    einvernehmenZulaessig .bundesminister .landesregierungsmitglied = none ∧
    einvernehmenZulaessig .bundesminister .sonstigesOrgan = some false ∧
    einvernehmenZulaessig .sonstigerFunktionaer .bundespraesident = some false := by decide

/-- Die vier obersten Organe sind genau die, die Abs 1 nennt. -/
theorem oberste_organe_genau_vier :
    Organ.istOberstes .bundespraesident = true ∧ Organ.istOberstes .bundesminister = true ∧
    Organ.istOberstes .staatssekretaer = true ∧ Organ.istOberstes .landesregierungsmitglied = true ∧
    Organ.istOberstes .sonstigerFunktionaer = false ∧ Organ.istOberstes .sonstigesOrgan = false := by decide

/-! ### Art 21: Dienstrecht der Länder und Gemeinden -/

/-- Der Dienstgeber der Bediensteten. -/
inductive Dienstgeber where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  /-- Eine Gemeinde. -/
  | gemeinde
  /-- Ein Gemeindeverband. -/
  | gemeindeverband
  deriving DecidableEq, Repr

/-- Die Angelegenheiten des Art 21 Abs 1 und 2. -/
inductive Angelegenheit where
  /-- Dienstrecht einschließlich des Dienstvertragsrechtes. -/
  | dienstrecht
  /-- Personalvertretungsrecht. -/
  | personalvertretung
  /-- Arbeitnehmerschutz. -/
  | arbeitnehmerschutz
  deriving DecidableEq, Repr

/-- Ein Landeskrankenhaus ist ein Betrieb im Sinn des § 33 Abs 1 ArbVG (OGH RS0117183); sonst entscheidet die Wertung.
    @key art21/abs2/satz1 -/
def istBetrieb (landeskrankenhaus : Bool) (sonst : Wertung) : Wertung := if landeskrankenhaus then ja else sonst

/-- Art 21 Abs 1 Satz 1 und Abs 2: Wer für Gesetzgebung und Vollziehung zuständig ist. Dienstrecht der Bediensteten der Länder, Gemeinden und
    Gemeindeverbände: die Länder, soweit nicht eine Sonderregel des Art 14 oder 14a anderes bestimmt (`sonderregel`). Arbeitnehmerschutz der
    Bediensteten und Personalvertretung der Bediensteten der Länder: die Länder, soweit die Bediensteten nicht in Betrieben tätig sind; in
    Betrieben der Bund (Satz 2, OGH RS0113369, RS0113370). Ist offen, ob ein Betrieb vorliegt, bleibt die Zuständigkeit offen (`none`).
    Für Bundesbedienstete sagt Art 21 Abs 1 und 2 nichts (`none`). Die Personalvertretung der Gemeinde- und Gemeindeverbandsbediensteten
    regelt Abs 1 (die Länder); Abs 2 nennt nur die Bediensteten der Länder.
    @key art21/abs1/satz1, art21/abs2 -/
def zustaendig (d : Dienstgeber) (a : Angelegenheit) (inBetrieb : Wertung) (sonderregel : Option Gebietskoerperschaft) :
    Option Gebietskoerperschaft :=
  match d, a with
  | .bund, _ => none
  | _, .dienstrecht => some (sonderregel.getD .land)
  | .land, .personalvertretung =>
      match sonderregel with
      | some s => some s
      | none => match inBetrieb with | ja => some .bund | nein => some .land | offen => none
  | _, .personalvertretung => some (sonderregel.getD .land)
  | _, .arbeitnehmerschutz =>
      match inBetrieb with | ja => some .bund | nein => some .land | offen => none

/-- Dienstrecht: die Länder, außer einer Sonderregel. -/
theorem dienstrecht_land (d : Dienstgeber) (hd : d ≠ .bund) (b : Wertung) :
    zustaendig d .dienstrecht b none = some .land ∧ zustaendig d .dienstrecht b (some .bund) = some .bund := by
  cases d <;> simp_all [zustaendig]

/-- Arbeitnehmerschutz: in Betrieben der Bund (Satz 2), sonst die Länder (Satz 1), offen bleibt offen; alle drei Fälle für das Land. -/
theorem arbeitnehmerschutz_faelle :
    zustaendig .land .arbeitnehmerschutz ja none = some .bund ∧ zustaendig .land .arbeitnehmerschutz nein none = some .land ∧
    zustaendig .land .arbeitnehmerschutz offen none = none ∧
    zustaendig .gemeinde .arbeitnehmerschutz ja none = some .bund ∧ zustaendig .gemeinde .arbeitnehmerschutz nein none = some .land := by decide

/-- Personalvertretung der Landesbediensteten: wie der Arbeitnehmerschutz; bei Gemeindebediensteten Abs 1 (die Länder), auch in Betrieben. -/
theorem personalvertretung_faelle :
    zustaendig .land .personalvertretung ja none = some .bund ∧ zustaendig .land .personalvertretung nein none = some .land ∧
    zustaendig .land .personalvertretung offen none = none ∧ zustaendig .gemeinde .personalvertretung ja none = some .land ∧
    zustaendig .gemeindeverband .personalvertretung nein none = some .land := by decide

/-- Bundesbedienstete werden von Art 21 Abs 1 und 2 nicht erfasst. -/
theorem bundesbedienstete_nicht_erfasst (a : Angelegenheit) (b : Wertung) (s : Option Gebietskoerperschaft) :
    zustaendig .bund a b s = none := by
  cases a <;> rfl

/-- Ein Landeskrankenhaus ist Betrieb, gleich was die Wertung sagt; sonst entscheidet sie. -/
theorem landeskrankenhaus_betrieb (w : Wertung) : istBetrieb true w = ja ∧ istBetrieb false w = w := ⟨rfl, rfl⟩

/-- Wer über Streitigkeiten entscheidet. -/
inductive Rechtsweg where
  /-- Die ordentlichen Gerichte. -/
  | ordentlicheGerichte
  deriving DecidableEq, Repr

/-- Art 21 Abs 1 Satz 2: Über Streitigkeiten aus vertraglichen Dienstverhältnissen entscheiden die ordentlichen Gerichte; für andere Dienstverhältnisse
    sagt der Satz nichts (`none`).
    @key art21/abs1/satz2 -/
def rechtsweg (vertraglichesDienstverhaeltnis : Bool) : Option Rechtsweg :=
  if vertraglichesDienstverhaeltnis then some .ordentlicheGerichte else none

/-- Vertragsbedienstete: ordentliche Gerichte; Beamte: der Satz sagt nichts. -/
theorem rechtsweg_faelle : rechtsweg true = some .ordentlicheGerichte ∧ rechtsweg false = none := ⟨rfl, rfl⟩

/-- Die Organe, die die Diensthoheit ausüben. -/
inductive Organe where
  /-- Die obersten Organe des Bundes. -/
  | obersteOrganeBund
  /-- Die obersten Organe der Länder. -/
  | obersteOrganeLand
  /-- Gleichartige Organe wie beim Bund (Landesverfassungsgesetz). -/
  | gleichartigeOrganeLand
  deriving DecidableEq, Repr

/-- Art 21 Abs 3: Die Diensthoheit gegenüber den Bediensteten des Bundes üben die obersten Organe des Bundes aus, soweit das B-VG nicht anderes
    bestimmt (Satz 1); die gegenüber den Bediensteten der Länder die obersten Organe der Länder; sieht das B-VG Ausnahmen für die
    Bundesbediensteten vor, kann ein Landesverfassungsgesetz bestimmen, dass gleichartige Organe sie ausüben (Satz 2). Für Gemeinden und
    Gemeindeverbände sagt Abs 3 nichts (`none`).
    @key art21/abs3 -/
def diensthoheit (d : Dienstgeber) (ausnahmeFuerBundVorgesehen landesverfassungsgesetzGleichartig : Bool) : Option Organe :=
  match d with
  | .bund => if ausnahmeFuerBundVorgesehen then none else some .obersteOrganeBund
  | .land =>
      if ausnahmeFuerBundVorgesehen && landesverfassungsgesetzGleichartig then some .gleichartigeOrganeLand
      else some .obersteOrganeLand
  | .gemeinde => none
  | .gemeindeverband => none

/-- Die Diensthoheit: alle Fälle des Bundes und des Landes, mit und ohne Ausnahme und Landesverfassungsgesetz. -/
theorem diensthoheit_faelle :
    diensthoheit .bund false false = some .obersteOrganeBund ∧ diensthoheit .bund true false = none ∧
    diensthoheit .land false true = some .obersteOrganeLand ∧ diensthoheit .land true false = some .obersteOrganeLand ∧
    diensthoheit .land true true = some .gleichartigeOrganeLand ∧ diensthoheit .gemeinde true true = none := by decide

/-- Art 21 Abs 4 Satz 2: Gesetzliche Bestimmungen, wonach die Anrechnung von Dienstzeiten davon abhängig unterschiedlich erfolgt, ob sie beim Bund,
    bei einem Land, einer Gemeinde oder einem Gemeindeverband zurückgelegt worden sind, sind unzulässig. Eine Anrechnungsregel (Dienstgeber und
    Dauer auf angerechnete Dauer) ist zulässig, wenn sie nicht vom Dienstgeber abhängt.
    @key art21/abs4/satz2 -/
def anrechnungOhneUnterschied (regel : Dienstgeber → Nat → Nat) : Prop := ∀ d d' n, regel d n = regel d' n

/-- Volle Anrechnung bei jedem Dienstgeber ist zulässig. -/
theorem volle_anrechnung_zulaessig : anrechnungOhneUnterschied (fun _ n => n) := fun _ _ _ => rfl

/-- Eine Regel, die Zeiten beim Bund voll, bei den Ländern nur zur Hälfte anrechnet, ist unzulässig. -/
theorem unterschiedliche_anrechnung_unzulaessig :
    ¬ anrechnungOhneUnterschied (fun d n => if d = .bund then n else n / 2) := by
  intro h
  have := h .bund .land 4
  simp at this

/-- Art 21 Abs 5 Z 1: Durch Gesetz kann vorgesehen werden, dass Beamte zur Ausübung bestimmter Leitungsfunktionen oder in den Fällen, in denen
    dies auf Grund der Natur des Dienstes erforderlich ist, befristet ernannt werden. Zwei Wertungen, die eine genügt (Kleene-Oder).
    @key art21/abs5/satz1, art21/abs5/z1 -/
def befristeteErnennungMoeglich (leitungsfunktion naturDesDienstes : Wertung) : Wertung := oder leitungsfunktion naturDesDienstes

/-- Art 21 Abs 5 Z 2: Nach Ablauf der Befristung oder bei Änderung der Organisation der Behörden oder der dienstrechtlichen Gliederungen kann durch
    Gesetz vorgesehen werden, dass keine Ernennung erforderlich ist.
    `some true`: das Gesetz kann das vorsehen. Sonst sagt Z 2 nichts (`none`); das ist kein Verbot.
    @key art21/abs5/z2 -/
def keineErnennungNachAblauf (befristungAbgelaufen organisationGeaendert : Bool) : Option Bool :=
  if befristungAbgelaufen || organisationGeaendert then some true else none

/-- Art 21 Abs 5 Z 3: Ist die Zuständigkeit zur Ernennung nach Art 66 Abs 1 übertragen, kann durch Gesetz vorgesehen werden, dass eine Versetzung oder
    Änderung der Verwendung keiner Ernennung bedarf.
    `some true`: das Gesetz kann das vorsehen. Sonst sagt Z 3 nichts (`none`); das ist kein Verbot.
    @key art21/abs5/z3 -/
def keineErnennungBeiVersetzung (zustaendigkeitNachArt66Abs1Uebertragen versetzungOderVerwendungsaenderung : Bool) : Option Bool :=
  if zustaendigkeitNachArt66Abs1Uebertragen && versetzungOderVerwendungsaenderung then some true else none

/-- Art 21 Abs 6: In den Fällen des Abs 5 besteht kein Anspruch auf eine gleichwertige Verwendung (`some false`); sonst sagt Abs 6 nichts (`none`).
    @key art21/abs6 -/
def anspruchGleichwertigeVerwendung (fallDesAbsatzes5 : Bool) : Option Bool :=
  if fallDesAbsatzes5 then some false else none

/-- Befristete Ernennung: eine Leitungsfunktion oder die Natur des Dienstes genügt; nur wenn beides verneint ist, geht es nicht. -/
theorem befristung_faelle :
    befristeteErnennungMoeglich ja nein = ja ∧ befristeteErnennungMoeglich nein ja = ja ∧
    befristeteErnennungMoeglich nein nein = nein ∧ befristeteErnennungMoeglich offen nein = offen ∧
    befristeteErnennungMoeglich offen ja = ja := by decide

/-- Keine Ernennung nach Ablauf oder bei Organisationsänderung (alle Fälle), bei Versetzung nur mit übertragener Zuständigkeit (alle Fälle). -/
theorem keine_ernennung_faelle :
    keineErnennungNachAblauf true false = some true ∧ keineErnennungNachAblauf false true = some true ∧
    keineErnennungNachAblauf false false = none ∧
    keineErnennungBeiVersetzung true true = some true ∧ keineErnennungBeiVersetzung true false = none ∧
    keineErnennungBeiVersetzung false true = none := by decide

/-- Kein Anspruch auf gleichwertige Verwendung in den Fällen des Abs 5; sonst keine Aussage. -/
theorem kein_anspruch_im_fall_abs5 :
    anspruchGleichwertigeVerwendung true = some false ∧ anspruchGleichwertigeVerwendung false = none := ⟨rfl, rfl⟩

/-! ### Art 22: Amtshilfe -/

/-- Wer um Hilfe ersucht wird. -/
inductive Ersuchter where
  /-- Ein Organ des Bundes, eines Landes, einer Gemeinde, eines Gemeindeverbandes oder eines sonstigen Selbstverwaltungskörpers. -/
  | organ
  /-- Ein privater Betreiber (zum Beispiel eines Telekommunikationsdienstes). -/
  | privater
  deriving DecidableEq, Repr

/-- Art 22: Alle Organe sind im Rahmen ihres gesetzmäßigen Wirkungsbereiches zur wechselseitigen Hilfeleistung verpflichtet. Beide Seiten müssen
    im Rahmen ihres Wirkungsbereiches handeln (die ersuchte Stelle prüft, ob die Handlung in ihren Wirkungskreis fällt und von der ersuchenden
    im Rahmen ihrer Zuständigkeit verlangt werden kann, OGH RS0053612; die Parlamentsdirektion ist für die Gerichtsbarkeit nicht verpflichtet,
    RS0053607). Ein privater Betreiber leistet keine Amtshilfe (OGH RS0110276).
    @key art22/t1 -/
def hilfeleistungspflicht (e : Ersuchter) (ersuchendeStelleImWirkungsbereich ersuchteStelleImWirkungsbereich : Wertung) : Wertung :=
  match e with
  | .organ => und ersuchendeStelleImWirkungsbereich ersuchteStelleImWirkungsbereich
  | .privater => nein

/-- Die Pflicht besteht nur, wenn beide Seiten im Wirkungsbereich handeln; fehlt eine feststehend, ist es `nein`, auch wenn die andere offen ist. -/
theorem amtshilfe_faelle :
    hilfeleistungspflicht .organ ja ja = ja ∧ hilfeleistungspflicht .organ ja nein = nein ∧
    hilfeleistungspflicht .organ nein offen = nein ∧ hilfeleistungspflicht .organ ja offen = offen ∧
    hilfeleistungspflicht .privater ja ja = nein := by decide

/-! ### Art 23: Amtshaftung -/

/-- Die Art der Handlung, für die Haftung nach Art 23 in Betracht kommt. -/
inductive Akt where
  /-- Handeln in Vollziehung der Gesetze. -/
  | vollziehung
  /-- Eine Auskunft nach Art 20 Abs 4 (OGH RS0113716: ein Akt in Vollziehung der Gesetze). -/
  | auskunft
  /-- Gesetzgebung (legistisches Unrecht, OGH RS0119329). -/
  | gesetzgebung
  /-- Vorbereitende legistische Tätigkeit durch Verwaltungsorgane (OGH RS0119330: der Gesetzgebung zuzurechnen). -/
  | vorbereitendeLegistik
  deriving DecidableEq, Repr

/-- Ob der Akt „in Vollziehung der Gesetze“ geschieht. Nach der Rechtsprechung besteht ein unmittelbarer Anspruch wegen legistischen Unrechts nicht
    (außerhalb des Unionsrechts, das hier nicht geprüft wird), und die vorbereitende legistische Tätigkeit zählt zur Gesetzgebung.
    @key art23/abs1 -/
def inVollziehungDerGesetze : Akt → Wertung
  | .vollziehung => ja
  | .auskunft => ja
  | .gesetzgebung => nein
  | .vorbereitendeLegistik => nein

/-- Art 23 Abs 1: Die Haftung des Rechtsträgers für den Schaden, den die als seine Organe handelnden Personen in Vollziehung der Gesetze durch ein
    rechtswidriges Verhalten schuldhaft zugefügt haben. Organ ist nur eine physische Person (OGH RS0038400, Organtheorie). Ein feststehendes
    Fehlen einer Voraussetzung (kein Schaden, keine physische Person) schlägt offene Wertungen. Die Einzelheiten (Rechtsträger, Verjährung,
    Rückersatz) regelt das Amtshaftungsgesetz (Modul `AHG.Haftung`).
    @key art23/abs1 -/
def haftungDesRechtstraegers (physischePerson schaden : Bool) (akt : Akt) (rechtswidrig schuldhaft : Wertung) : Wertung :=
  if physischePerson = false ∨ schaden = false then nein
  else und (und (inVollziehungDerGesetze akt) rechtswidrig) schuldhaft

/-- Art 23 Abs 2: Das Organ ist dem Rechtsträger, soweit ihm Vorsatz oder grobe Fahrlässigkeit zur Last fällt, für den Schaden haftbar, für den
    der Rechtsträger dem Geschädigten Ersatz geleistet hat (Rückgriff). Ohne Ersatzleistung gibt es keinen Rückgriff.
    @key art23/abs2 -/
def rueckgriff (ersatzGeleistet : Bool) (vorsatz groberFahrlaessigkeit : Wertung) : Wertung :=
  if ersatzGeleistet = false then nein else oder vorsatz groberFahrlaessigkeit

/-- Lesarten zum Verschulden in Art 23 Abs 3. -/
inductive Lesart where
  /-- Nach dem Wortlaut: „durch ein rechtswidriges Verhalten unmittelbar zugefügt“, ohne Verschulden. -/
  | wortlaut
  /-- Mit Verschulden wie in Abs 1. -/
  | mitVerschulden
  deriving DecidableEq, Repr

/-- Art 23 Abs 3: Das Organ haftet dem Rechtsträger für den Schaden, den es in Vollziehung der Gesetze durch ein rechtswidriges Verhalten unmittelbar
    zugefügt hat. Ob Verschulden zusätzlich verlangt ist, nennt der Wortlaut nicht; die Lesart ist Parameter.
    @key art23/abs3 -/
def organHaftungGegenueberRechtstraeger (l : Lesart) (akt : Akt) (rechtswidrig unmittelbarerSchaden schuldhaft : Wertung) : Wertung :=
  und (und (inVollziehungDerGesetze akt) rechtswidrig)
    (und unmittelbarerSchaden (match l with | .wortlaut => ja | .mitVerschulden => schuldhaft))

/-- Gesetzgebung und vorbereitende Legistik: kein Anspruch nach Art 23, gleich wie die übrigen Wertungen ausfallen. -/
theorem legistik_keine_haftung (p s : Bool) (r v : Wertung) :
    haftungDesRechtstraegers p s .gesetzgebung r v ≠ ja ∧ haftungDesRechtstraegers p s .vorbereitendeLegistik r v ≠ ja := by
  constructor <;> (simp only [haftungDesRechtstraegers, inVollziehungDerGesetze]; split <;> simp [und])

/-- Alle Voraussetzungen des Abs 1: ja nur, wenn alle ja sind; ein feststehendes Fehlen schlägt `offen`. -/
theorem haftung_faelle :
    haftungDesRechtstraegers true true .vollziehung ja ja = ja ∧
    haftungDesRechtstraegers true true .auskunft ja ja = ja ∧
    haftungDesRechtstraegers true true .vollziehung ja offen = offen ∧
    haftungDesRechtstraegers true true .vollziehung nein offen = nein ∧
    haftungDesRechtstraegers false true .vollziehung ja ja = nein ∧
    haftungDesRechtstraegers true false .vollziehung ja ja = nein ∧
    haftungDesRechtstraegers true true .vollziehung ja nein = nein := by decide

/-- Rückgriff: nur bei geleistetem Ersatz und Vorsatz oder grober Fahrlässigkeit (alle Fälle). -/
theorem rueckgriff_faelle :
    rueckgriff true ja nein = ja ∧ rueckgriff true nein ja = ja ∧ rueckgriff true nein nein = nein ∧
    rueckgriff true offen nein = offen ∧ rueckgriff true offen ja = ja ∧ rueckgriff false ja ja = nein := by decide

/-- Ohne Verschulden nach der Wortlautlesart haftet das Organ bei rechtswidrigem unmittelbarem Schaden, nach der anderen Lesart nur mit
    Verschulden: Die Lesarten gehen genau beim fehlenden Verschulden auseinander. -/
theorem lesarten_organhaftung :
    organHaftungGegenueberRechtstraeger .wortlaut .vollziehung ja ja nein = ja ∧
    organHaftungGegenueberRechtstraeger .mitVerschulden .vollziehung ja ja nein = nein ∧
    organHaftungGegenueberRechtstraeger .wortlaut .vollziehung ja ja ja = ja ∧
    organHaftungGegenueberRechtstraeger .mitVerschulden .vollziehung ja ja ja = ja ∧
    organHaftungGegenueberRechtstraeger .wortlaut .gesetzgebung ja ja ja = nein := by decide

/-- Eine Sonderregel für die Personalvertretung geht der Aufteilung nach Betrieben vor (in beide Richtungen). -/
theorem sonderregel_personalvertretung :
    zustaendig .land .personalvertretung ja (some .land) = some .land ∧
    zustaendig .land .personalvertretung nein (some .bund) = some .bund := by decide

end AustrianLawLean.BVG.Vollziehung
