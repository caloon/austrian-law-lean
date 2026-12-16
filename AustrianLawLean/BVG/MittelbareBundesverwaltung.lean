import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Beurteilung

/-!
# Mittelbare Bundesverwaltung, Landeshauptmann und Landesregierung (Art 102, 103, 104, 105, 106, 109, 112 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 102 (`NOR40211949`), Art. 103 (`NOR40139683`), Art. 104 (`NOR40045814`), Art. 105 (`NOR40045816`), Art. 106 (`NOR40211950`), Art. 109 (`NOR40139684`), Art. 112 (`NOR40197296`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Zuständigkeit für die Vollziehung des Bundes in den Ländern (Art 102 Abs 1 bis 4:
Katalog der Angelegenheiten, die unmittelbar von Bundesbehörden besorgt werden können, und die Zustimmung der Länder für alle anderen), die
Notkompetenz des Landeshauptmannes (Art 102 Abs 5), die Weitergabe von Weisungen und die Übertragung von Angelegenheiten an Mitglieder der
Landesregierung (Art 103), die Privatwirtschaftsverwaltung des Bundes und ihre Übertragung an den Landeshauptmann (Art 104), die Vertretung des
Landeshauptmannes, die Verantwortlichkeit und die Immunität (Art 105), die Bestellung des Landesamtsdirektors (Art 106) sowie die Sonderstellung
Wiens (Art 109, 112). Die Länder und Gemeinden im Einzelnen (Art 115 ff) stehen in `BVG.Gemeinde` und `BVG.Gemeindeaufsicht`, die Zustimmung der
Bundesregierung zu Landesgesetzen in `BVG.Landesgesetz`. Das Weisungsrecht nach Art 20 und die Verantwortlichkeit nach Art 142 stehen in anderen Paketen und sind
nur im Text genannt.

Zitate:
* **Art. 102 B-VG:**
  * Art 102 Abs 1 Satz 1: „Im Bereich der Länder üben die Vollziehung des Bundes, soweit nicht eigene Bundesbehörden bestehen (unmittelbare Bundesverwaltung), der Landeshauptmann und die ihm unterstellten Landesbehörden aus (mittelbare Bundesverwaltung).“
  * Art 102 Abs 1 Satz 2: „Soweit in Angelegenheiten, die in mittelbarer Bundesverwaltung besorgt werden, Bundesbehörden mit der Vollziehung betraut sind, unterstehen diese Bundesbehörden in den betreffenden Angelegenheiten dem Landeshauptmann und sind an dessen Weisungen (Art. 20 Abs. 1) gebunden; ob und inwieweit solche Bundesbehörden mit Akten der Vollziehung betraut werden, bestimmen die Bundesgesetze; sie dürfen, soweit es sich nicht um die Betrauung mit der Vollziehung von im Abs. 2 angeführten Angelegenheiten handelt, nur mit Zustimmung der beteiligten Länder kundgemacht werden.“
  * Art 102 Abs 2: „Folgende Angelegenheiten können im Rahmen des verfassungsmäßig festgestellten Wirkungsbereiches unmittelbar von Bundesbehörden besorgt werden: Grenzvermarkung; Waren- und Viehverkehr mit dem Ausland; Zollwesen; Regelung und Überwachung des Eintrittes in das Bundesgebiet und des Austrittes aus ihm; Aufenthaltsrecht aus berücksichtigungswürdigen Gründen; Passwesen; Aufenthaltsverbot, Ausweisung und Abschiebung; Asyl; Auslieferung; Bundesfinanzen; Monopolwesen; Geld-, Kredit-, Börse- und Bankwesen; Maß- und Gewichts-, Normen- und Punzierungswesen; Justizwesen; Pressewesen; Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit einschließlich der ersten allgemeinen Hilfeleistung, jedoch mit Ausnahme der örtlichen Sicherheitspolizei; Vereins- und Versammlungsrecht; Fremdenpolizei und Meldewesen; Waffen-, Munitions- und Sprengmittelwesen, Schießwesen; Kartellrecht; Patentwesen sowie Schutz von Mustern, Marken und anderen Warenbezeichnungen; Verkehrswesen; Strom- und Schifffahrtspolizei; Post- und Fernmeldewesen; Bergwesen; Regulierung und Instandhaltung der Donau; Wildbachverbauung; Bau und Instandhaltung von Wasserstraßen; Vermessungswesen; Arbeitsrecht; Sozial- und Vertragsversicherungswesen; Pflegegeldwesen; Sozialentschädigungsrecht; geschäftlicher Verkehr mit Saat- und Pflanzgut, Futter-, Dünge- und Pflanzenschutzmitteln sowie mit Pflanzenschutzgeräten, einschließlich der Zulassung und bei Saat- und Pflanzgut auch der Anerkennung; Denkmalschutz; allgemeine Angelegenheiten des Schutzes personenbezogener Daten; Organisation und Führung der Bundespolizei; militärische Angelegenheiten; Angelegenheiten des Zivildienstes; Bevölkerungspolitik; land- und forstwirtschaftliches Schul- und Erziehungswesen in den Angelegenheiten des Art. 14a Abs. 2 sowie Zentrallehranstalten; Universitäts- und Hochschulwesen sowie das Erziehungswesen betreffend Studentenheime in diesen Angelegenheiten; Ausbildungspflicht für Jugendliche; öffentliches Auftragswesen.“
  * Art 102 Abs 3: „Dem Bund bleibt es vorbehalten, auch in den im Abs. 2 aufgezählten Angelegenheiten den Landeshauptmann mit der Vollziehung des Bundes zu beauftragen.“
  * Art 102 Abs 4: „Die Errichtung von eigenen Bundesbehörden für andere als die im Abs. 2 bezeichneten Angelegenheiten kann nur mit Zustimmung der beteiligten Länder erfolgen.“
  * Art 102 Abs 5: „Wenn in einem Land in Angelegenheiten der unmittelbaren Bundesverwaltung die sofortige Erlassung von Maßnahmen zur Abwehr eines offenkundigen, nicht wieder gutzumachenden Schadens für die Allgemeinheit zu einer Zeit notwendig wird, zu der die obersten Organe der Verwaltung des Bundes wegen höherer Gewalt dazu nicht in der Lage sind, hat der Landeshauptmann an deren Stelle die Maßnahmen zu treffen.“
* **Art. 103 B-VG:**
  * Art 103 Abs 1: „In den Angelegenheiten der mittelbaren Bundesverwaltung ist der Landeshauptmann an die Weisungen der Bundesregierung sowie der einzelnen Bundesminister gebunden (Art. 20) und verpflichtet, um die Durchführung solcher Weisungen zu bewirken, auch die ihm in seiner Eigenschaft als Organ des selbständigen Wirkungsbereiches des Landes zu Gebote stehenden Mittel anzuwenden.“
  * Art 103 Abs 2 Satz 1: „Die Landesregierung kann bei Aufstellung ihrer Geschäftsordnung beschließen, dass einzelne Gruppen von Angelegenheiten der mittelbaren Bundesverwaltung wegen ihres sachlichen Zusammenhanges mit Angelegenheiten des selbständigen Wirkungsbereiches des Landes im Namen des Landeshauptmannes von Mitgliedern der Landesregierung zu führen sind.“
  * Art 103 Abs 2 Satz 2: „In diesen Angelegenheiten sind die betreffenden Mitglieder der Landesregierung an die Weisungen des Landeshauptmannes ebenso gebunden (Art. 20) wie dieser an die Weisungen der Bundesregierung oder der einzelnen Bundesminister.“
  * Art 103 Abs 3 Satz 1: „Nach Abs. 1 ergehende Weisungen der Bundesregierung oder der einzelnen Bundesminister sind auch in Fällen des Abs. 2 an den Landeshauptmann zu richten.“
  * Art 103 Abs 3 Satz 2: „Dieser ist, wenn er die bezügliche Angelegenheit der mittelbaren Bundesverwaltung nicht selbst führt, unter seiner Verantwortlichkeit (Art. 142 Abs. 2 lit. e) verpflichtet, die Weisung an das in Betracht kommende Mitglied der Landesregierung unverzüglich und unverändert auf schriftlichem Wege weiterzugeben und ihre Durchführung zu überwachen.“
  * Art 103 Abs 3 Satz 3: „Wird die Weisung nicht befolgt, trotzdem der Landeshauptmann die erforderlichen Vorkehrungen getroffen hat, so ist auch das betreffende Mitglied der Landesregierung gemäß Art. 142 der Bundesregierung verantwortlich.“
* **Art. 104 B-VG:**
  * Art 104 Abs 1: „Die Bestimmungen des Art. 102 sind auf Einrichtungen zur Besorgung der im Art. 17 bezeichneten Geschäfte des Bundes nicht anzuwenden.“
  * Art 104 Abs 2 Satz 1: „Die mit der Verwaltung des Bundesvermögens betrauten Bundesminister können jedoch die Besorgung solcher Geschäfte dem Landeshauptmann und den ihm unterstellten Behörden im Land übertragen.“
  * Art 104 Abs 2 Satz 2: „Eine solche Übertragung kann jederzeit ganz oder teilweise widerrufen werden.“
  * Art 104 Abs 2 Satz 3: „Inwieweit in besonderen Ausnahmefällen für die bei Besorgung solcher Geschäfte aufgelaufenen Kosten vom Bund ein Ersatz geleistet wird, wird durch Bundesgesetz bestimmt. Art. 103 Abs. 2 und 3 gilt sinngemäß.“
* **Art. 105 B-VG:**
  * Art 105 Abs 1 Satz 1: „Der Landeshauptmann vertritt das Land.“
  * Art 105 Abs 1 Satz 2: „Er trägt in den Angelegenheiten der mittelbaren Bundesverwaltung die Verantwortung gegenüber der Bundesregierung gemäß Art. 142.“
  * Art 105 Abs 1 Satz 3: „Der Landeshauptmann wird durch das von der Landesregierung bestimmte Mitglied der Landesregierung (Landeshauptmann-Stellvertreter) vertreten.“
  * Art 105 Abs 1 Satz 4: „Diese Bestellung ist dem Bundeskanzler zur Kenntnis zu bringen.“
  * Art 105 Abs 1 Satz 5: „Tritt der Fall der Vertretung ein, so ist das zur Vertretung bestellte Mitglied der Landesregierung bezüglich der Angelegenheiten der mittelbaren Bundesverwaltung gleichfalls der Bundesregierung gemäß Art. 142 verantwortlich.“
  * Art 105 Abs 1 Satz 6: „Der Geltendmachung einer solchen Verantwortung des Landeshauptmannes oder des ihn vertretenden Mitgliedes der Landesregierung steht die Immunität nicht im Weg.“
  * Art 105 Abs 1 Satz 7: „Ebenso steht die Immunität auch nicht der Geltendmachung der Verantwortung eines Mitgliedes der Landesregierung im Falle des Art. 103 Abs. 3 im Weg.“
  * Art 105 Abs 2: „Die Mitglieder der Landesregierung sind dem Landtag gemäß Art. 142 verantwortlich.“
  * Art 105 Abs 3: „Zu einem Beschluss, mit dem eine Anklage im Sinne des Art. 142 erhoben wird, bedarf es der Anwesenheit der Hälfte der Mitglieder.“
* **Art. 106 B-VG:**
  * Art 106 Satz 1: „Zur Leitung des inneren Dienstes des Amtes der Landesregierung wird ein rechtskundiger Bediensteter des Amtes der Landesregierung als Landesamtsdirektor bestellt.“
  * Art 106 Satz 2: „Er ist auch in den Angelegenheiten der mittelbaren Bundesverwaltung das Hilfsorgan des Landeshauptmannes.“
* **Art. 109 B-VG:**
  * Art 109: „Art. 102 Abs. 1 gilt für die Bundeshauptstadt Wien mit der Maßgabe, dass die Vollziehung des Bundes, soweit nicht eigene Bundesbehörden bestehen (unmittelbare Bundesverwaltung), der Bürgermeister als Landeshauptmann und der ihm unterstellte Magistrat als Bezirksverwaltungsbehörde ausüben (mittelbare Bundesverwaltung).“
* **Art. 112 B-VG:**
  * Art 112: „Nach Maßgabe der Art. 108 und 109 gelten für die Bundeshauptstadt Wien im Übrigen die Bestimmungen des Abschnittes A des sechsten Hauptstückes mit Ausnahme des Art. 117 Abs. 6 zweiter Satz, des Art. 119 Abs. 4 und des Art. 119a. Art. 142 Abs. 2 lit. e findet auch auf die Führung des vom Bund der Bundeshauptstadt Wien übertragenen Wirkungsbereiches Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 102 (6 Treffer), Art. 103 (1 Treffer), Art. 104 (11 Treffer), Art. 105 (1 Treffer), Art. 106 (0 Treffer), Art. 109 (0 Treffer), Art. 112 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Art. 103, OGH **RS0104226** (`ECLI:AT:OGH0002:1996:RS0104226`, 1Ob3/96; 1996-06-04): »Auch Fragen der Organisation der Vollziehung der mittelbaren Bundesverwaltung sind als solche der mittelbaren Bundesverwaltung zu betrachten.«
* Art. 104, OGH **RS0038164** (`ECLI:AT:OGH0002:1968:RS0038164`, 1Ob218/68; 5Ob237/73; 8Ob254/74 (8Ob255/74); 4Ob23/75; 4Ob92/77; 6Ob694/78; 1Ob8/02m; 2Ob22/02b; 5Ob204/03s; 5Ob24/13k; 2013-07-16): »Der Landeshauptmann oder ein Landesbeamter können in Angelegenheiten der Privatwirtschaftsverwaltung nur so weit für den Bund tätig werden, als ihnen die Besorgung einer dem Bereich der Privatwirtschaftsverwaltung zugehörigen Aufgabe durch besonderen Übertragungsakt gemäß Art 104 Abs 2 B - VG überantwortet wurde. Nur in einem solchen Fall sind sie auch bevollmächtigt, rechtsgeschäftliche Erklärungen für den zur Vertretung der Republik Österreich berufenen zuständigen Bundesminister abzugeben.«
* Art. 104, OGH **RS0038210** (`ECLI:AT:OGH0002:1975:RS0038210`, 8Ob254/74 (8Ob255/74); 4Ob92/77; 1Ob624/77; 2Ob209/82 (2Ob210/82); 1Ob15/84; 1Ob3/96; 1996-06-04): »Im Bereich der Privatwirtschaftsverwaltung, die grundsätzlich in unmittelbarer Bundesverwaltung geführt wird (Art 104 Abs 1 B - VG), wird der Bund ausschließlich durch die hiefür zuständigen obersten Verwaltungsorgane vertreten. Die mit der Verwaltung des Bundesvermögens nach den einschlägigen Vorschriften betrauten Bundesminister können jedoch die Besorgung solcher Geschäfte dem Landeshauptmann und den ihm unterstellten Behörden im Lande übertragen (Art 104 Abs 2 B - VG).«
* Art. 104, OGH **RS0054002** (`ECLI:AT:OGH0002:1978:RS0054002`, 6Ob694/78; 1Ob20/80; 2Ob209/82 (2Ob210/82); 1983-03-08): »Im Falle einer Übertragung der Verwaltung von Bundesvermögen an den Landeshauptmann und die ihm unterstellten Behörden im Land gemäß Art 104 Abs 2 B-VG werden der Landeshauptmann und die ihm unterstellten Beamten bei Besorgung dieser Verwaltungsgeschäfte funktionell als Organe des Bundes tätig, wobei diese Privatwirtschaftsverwaltung des Bundes nach denselben Grundsätzen wie die mittelbare Hoheitsverwaltung des Bundes geführt wird, der Landeshauptmann also an die Weisungen des zuständigen Bundesministers und die dem Landeshauptmann unterstellten Beamten an dessen Weisung gebunden sind (Reichsbrückeneinsturz).«
* Art. 102, OGH **RS0053958** (`ECLI:AT:OGH0002:1984:RS0053958`, 4Ob357/84; 1984-09-11): »Nach ständiger Rechtsprechung des VfGH (Slg 2072, 2500, 2978 ua) bestehen gegen die Übertragung staatlicher Aufgaben an die Kammern der gewerblichen Wirtschaft keine Bedenken; der Gesetzgeber kann vielmehr durch einfaches Gesetz Selbstverwaltungskörpern, wie es insbesondere auch die Handelskammern sind, staatliche Aufgaben im übertragenen Wirkungsbereich (mittelbare Bundesverwaltung nach Art 102 B-VG) zuweisen.«

Die übrigen abgefragten Rechtssätze (Gendarmerie ohne Behördencharakter RS0053962, Fernmeldewesen RS0053627, Behördenbegriff § 295 EO RS0003866,
Antragstellung des Landeshauptmannes RS0006781, Vertrag eines Bezirksbauamtes RS0025289, Haltergemeinschaft RS0053993 und RS0053987, Vertretung des
Bundes RS0053988, RS0053995, RS0009106, Straßenmeisterei RS0117795, Instanzenzug RS0010241) wurden gelesen und als nicht beitragend gestrichen.

## Spannungen

**Wortlautfragen:**
* Art 102 Abs 2 nennt Angelegenheiten, die unmittelbar von Bundesbehörden besorgt werden „können“. Das Modell prüft nur die Zugehörigkeit nach dem Wortlaut
  des Katalogs (`imKatalog`), nicht den „verfassungsmäßig festgestellten Wirkungsbereich“, innerhalb dessen sie besorgt werden; der Umfang der einzelnen
  Begriffe (etwa „Justizwesen“) ist nicht entschieden.
* Art 103 Abs 3 Satz 3: „so ist auch das betreffende Mitglied der Landesregierung gemäß Art. 142 der Bundesregierung verantwortlich“. Ob „auch“ meint,
  dass der Landeshauptmann daneben verantwortlich bleibt, sagt der Text nicht; das Modell lässt den Landeshauptmann in diesem Fall offen (`none`).
* Art 104 Abs 2 Satz 2: Der Widerruf kann „ganz oder teilweise“ erfolgen. Bei einem teilweisen Widerruf hängt es vom Umfang ab, ob der Landeshauptmann
  noch eine Aufgabe besorgt; das Modell lässt es offen (`none`).
* Art 105 Abs 3: „bedarf es der Anwesenheit der Hälfte der Mitglieder“. Der Text nennt kein Organ; nach dem Zusammenhang mit Abs 2 ist es der Landtag
  (Annahme des Modells). „Der Hälfte“ rechnet das Modell als „mindestens die Hälfte“.
* OGH RS0038210 und RS0038164 sagen, dass der Bund in der Privatwirtschaftsverwaltung ausschließlich durch die zuständigen obersten Verwaltungsorgane
  vertreten wird und der Landeshauptmann nur auf Grund eines besonderen Übertragungsaktes nach Art 104 Abs 2 für ihn tätig wird. Das ist die
  Auslegung von Art 104 Abs 1 und 2 durch den OGH, nicht der Wortlaut.

## Befunde

* **Katalog** (`katalog_anzahl`, `katalog_wortlaut`, `katalog_beispiele`): Der Katalog des Art 102 Abs 2 hat 44 Einträge, Wort für Wort gleich dem Text. Ob eine
  Angelegenheit darunter fällt, ist eine Wertung: wörtlich genannt ist `ja`; eine andere Schreibweise oder Teilangelegenheit folgt der Zuordnung des Aufrufers
  (keine Voreinstellung), nie ein stilles „nicht im Katalog“.
* **Zustimmung der Länder** (`unmittelbar_beispiele`): Im Katalog ohne Zustimmung, sonst nur mit Zustimmung der beteiligten Länder; nicht zugeordnet bleibt offen.
* **Schweigen bei Weitergabe und Art 104** (`weitergabe_faelle`, `art102_anwendbarkeit`): Führt der Landeshauptmann die Angelegenheit selbst, sagt Art 103 Abs 3 Satz 2
  nichts (`none`); für andere als Privatwirtschaftsverwaltungs-Einrichtungen sagt Art 104 Abs 1 nichts (`none`).
* **Notkompetenz, feststehend schlägt offen** (`notkompetenz_faelle`): Ohne unmittelbare Bundesverwaltung nie, auch bei offenen Wertungen.
* **Hälfte beidseitig** (`anklage_quorum_grenzfaelle`): Bei neun Mitgliedern genügen fünf Anwesende, vier nicht; bei acht genügen vier.
* **Immunität** (`verantwortung_beispiele`): In den drei genannten Fällen steht sie der Verantwortung nicht im Weg; in anderen Fällen sagt der Text nichts.
* **Wien** (`wien_beispiele`): Bürgermeister als Landeshauptmann, Magistrat als Bezirksverwaltungsbehörde; drei Ausnahmen von den Gemeindebestimmungen.
* **Nicht-Leerheit:** `unmittelbar_beispiele`, `notkompetenz_faelle`, `verantwortung_beispiele`, `weitergabe_faelle`, `uebertragung_faelle`,
  `landesamtsdirektor_beispiele` erreichen jeden Ausgang.

**Annahmen:** Der Katalog des Art 102 Abs 2 wird als Liste der wörtlichen Bezeichnungen geführt; die Zugehörigkeit einer Angelegenheit ist eine
Tatsache, die der Aufrufer festlegt. Wertungen wie „offenkundig“, „unverzüglich“ und „sachlicher Zusammenhang“ sind `Wertung`-Parameter.

**Mutationstest:** 94 Mutanten, 90 gültig, 90 getötet, 0 überlebt, 4 ungültig. Für `unmittelbarKatalog` erzeugt das Werkzeug keinen gültigen Mutanten (daher `katalog_anzahl` und `katalog_wortlaut` ohne brechenden Mutanten); von Hand gebaute Mutanten (umbenannter Eintrag „Zollwesen“, Verschreibung „Kartellrecht“ zu „Kartellwesen“) brechen `katalog_wortlaut` (Übersetzungsfehler). (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art102/abs1/satz2: Organisationsaussage (Bundesbehörden unterstehen dem Landeshauptmann und sind an Weisungen nach Art 20 Abs 1 gebunden) ohne Zahl oder Frist; die Zustimmung der Länder zur Kundmachung steht in `zustimmungDerLaenderNoetig`, die Betrauung nur zitiert.
* @nicht-modelliert art102/abs3: Vorbehalt des Bundes, den Landeshauptmann auch in den Angelegenheiten des Abs 2 zu beauftragen; das Ergebnis hängt von keiner Eingabe ab (immer möglich), ein Parameter wäre wirkungslos.
* @nicht-modelliert art103/abs1: Weisungsbindung des Landeshauptmannes (Art 20) und Pflicht, auch Landesmittel einzusetzen; Rechtsfolge ohne Alternative, keine Zahl oder Frist.
* @nicht-modelliert art103/abs2/satz2: Weisungsbindung der Mitglieder an den Landeshauptmann (Art 20) ohne Zahl oder Frist.
* @nicht-modelliert art103/abs3/satz1: Adressierung der Weisungen der Bundesregierung oder eines Bundesministers an den Landeshauptmann, auch in den Fällen des Abs 2; Zuständigkeitsaussage ohne Zahl, Frist oder Ausnahme (die Weitergabe steht in Satz 2).
* @nicht-modelliert art103/abs3/satz4: Anmerkung des RIS (Abs 4 aufgehoben durch BGBl. I Nr. 51/2012); keine geltende Regel.
* @nicht-modelliert art104/abs2/satz3: Verweis auf ein Bundesgesetz über den Kostenersatz in besonderen Ausnahmefällen und auf Art 103 Abs 2 und 3 (sinngemäß); das Bundesgesetz ist nicht Gegenstand dieses Pakets.
* @nicht-modelliert art105/abs1/satz1: Vertretungsaussage („Der Landeshauptmann vertritt das Land“) ohne Voraussetzung.
* @nicht-modelliert art105/abs1/satz4: Pflicht, die Bestellung des Stellvertreters dem Bundeskanzler zur Kenntnis zu bringen, ohne Frist und ohne geregelte Rechtsfolge bei Verstoß.
* @nicht-modelliert art106/t1/satz2: Zuständigkeitsaussage (Hilfsorgan des Landeshauptmannes auch in der mittelbaren Bundesverwaltung) ohne Fallunterscheidung; sie gilt in beiden Bereichen gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 102, 103, 104, 105, 106, 109, 112 B-VG: Katalog der 44 unmittelbar zu besorgenden Angelegenheiten und Zustimmung der Länder für alle anderen, Notkompetenz des Landeshauptmannes, Weitergabe von Weisungen, Privatwirtschaftsverwaltung und Übertragung an den Landeshauptmann (Widerruf), Verantwortlichkeit und Immunität, Quorum für die Anklage (Hälfte), Landesamtsdirektor, Wien (Bürgermeister als Landeshauptmann, drei Ausnahmen von den Gemeindebestimmungen) | `katalog_anzahl`, `unmittelbar_beispiele`, `notkompetenz_faelle`, `weitergabe_faelle`, `besorgung_faelle`, `verantwortung_beispiele`, `anklage_quorum_grenzfaelle`, `wien_beispiele`

namespace AustrianLawLean.BVG.MittelbareBundesverwaltung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Beurteilung (Beurteilung)

/-! ### Art 102: Vollziehung des Bundes in den Ländern -/

/-- Der Katalog der Angelegenheiten, die nach Art 102 Abs 2 unmittelbar von Bundesbehörden besorgt werden können (wörtlich, in der Reihenfolge des Textes).
    @key art102/abs2 -/
def unmittelbarKatalog : List String :=
  [
    "Grenzvermarkung",
    "Waren- und Viehverkehr mit dem Ausland",
    "Zollwesen",
    "Regelung und Überwachung des Eintrittes in das Bundesgebiet und des Austrittes aus ihm",
    "Aufenthaltsrecht aus berücksichtigungswürdigen Gründen",
    "Passwesen",
    "Aufenthaltsverbot, Ausweisung und Abschiebung",
    "Asyl",
    "Auslieferung",
    "Bundesfinanzen",
    "Monopolwesen",
    "Geld-, Kredit-, Börse- und Bankwesen",
    "Maß- und Gewichts-, Normen- und Punzierungswesen",
    "Justizwesen",
    "Pressewesen",
    "Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit einschließlich der ersten allgemeinen Hilfeleistung, jedoch mit Ausnahme der örtlichen Sicherheitspolizei",
    "Vereins- und Versammlungsrecht",
    "Fremdenpolizei und Meldewesen",
    "Waffen-, Munitions- und Sprengmittelwesen, Schießwesen",
    "Kartellrecht",
    "Patentwesen sowie Schutz von Mustern, Marken und anderen Warenbezeichnungen",
    "Verkehrswesen",
    "Strom- und Schifffahrtspolizei",
    "Post- und Fernmeldewesen",
    "Bergwesen",
    "Regulierung und Instandhaltung der Donau",
    "Wildbachverbauung",
    "Bau und Instandhaltung von Wasserstraßen",
    "Vermessungswesen",
    "Arbeitsrecht",
    "Sozial- und Vertragsversicherungswesen",
    "Pflegegeldwesen",
    "Sozialentschädigungsrecht",
    "geschäftlicher Verkehr mit Saat- und Pflanzgut, Futter-, Dünge- und Pflanzenschutzmitteln sowie mit Pflanzenschutzgeräten, einschließlich der Zulassung und bei Saat- und Pflanzgut auch der Anerkennung",
    "Denkmalschutz",
    "allgemeine Angelegenheiten des Schutzes personenbezogener Daten",
    "Organisation und Führung der Bundespolizei",
    "militärische Angelegenheiten",
    "Angelegenheiten des Zivildienstes",
    "Bevölkerungspolitik",
    "land- und forstwirtschaftliches Schul- und Erziehungswesen in den Angelegenheiten des Art. 14a Abs. 2 sowie Zentrallehranstalten",
    "Universitäts- und Hochschulwesen sowie das Erziehungswesen betreffend Studentenheime in diesen Angelegenheiten",
    "Ausbildungspflicht für Jugendliche",
    "öffentliches Auftragswesen"
  ]

/-- Der Katalog hat 44 Einträge. -/
theorem katalog_anzahl : unmittelbarKatalog.length = 44 := by decide

/-- Eine Angelegenheit steht im Katalog des Art 102 Abs 2. Die Zugehörigkeit hängt an der genauen Bezeichnung des Textes; was nicht wörtlich dort steht,
    kann trotzdem unter einen Katalogpunkt fallen (eine Teilangelegenheit oder eine andere Schreibweise). Das ordnet der Aufrufer zu
    (`zuordnung`: `ja` fällt unter den Katalog, `nein` fällt nicht darunter, `offen` nicht entschieden); eine wörtlich genannte Angelegenheit ist immer
    `ja`. So wird eine abweichende Schreibweise nie als „nicht im Katalog“ gelesen.
    @key art102/abs2 -/
def imKatalog (angelegenheit : String) (zuordnung : Wertung) : Wertung :=
  if unmittelbarKatalog.contains angelegenheit then ja else zuordnung

/-- Der ganze Katalog, Wort für Wort aus dem Text des Art 102 Abs 2 (durch „;“ getrennt): jede Verschreibung, Verkürzung, Umstellung oder Auslassung
    in `unmittelbarKatalog` bricht diesen Satz. -/
theorem katalog_wortlaut : unmittelbarKatalog =
    [ "Grenzvermarkung",
    "Waren- und Viehverkehr mit dem Ausland",
    "Zollwesen",
    "Regelung und Überwachung des Eintrittes in das Bundesgebiet und des Austrittes aus ihm",
    "Aufenthaltsrecht aus berücksichtigungswürdigen Gründen",
    "Passwesen",
    "Aufenthaltsverbot, Ausweisung und Abschiebung",
    "Asyl",
    "Auslieferung",
    "Bundesfinanzen",
    "Monopolwesen",
    "Geld-, Kredit-, Börse- und Bankwesen",
    "Maß- und Gewichts-, Normen- und Punzierungswesen",
    "Justizwesen",
    "Pressewesen",
    "Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit einschließlich der ersten allgemeinen Hilfeleistung, jedoch mit Ausnahme der örtlichen Sicherheitspolizei",
    "Vereins- und Versammlungsrecht",
    "Fremdenpolizei und Meldewesen",
    "Waffen-, Munitions- und Sprengmittelwesen, Schießwesen",
    "Kartellrecht",
    "Patentwesen sowie Schutz von Mustern, Marken und anderen Warenbezeichnungen",
    "Verkehrswesen",
    "Strom- und Schifffahrtspolizei",
    "Post- und Fernmeldewesen",
    "Bergwesen",
    "Regulierung und Instandhaltung der Donau",
    "Wildbachverbauung",
    "Bau und Instandhaltung von Wasserstraßen",
    "Vermessungswesen",
    "Arbeitsrecht",
    "Sozial- und Vertragsversicherungswesen",
    "Pflegegeldwesen",
    "Sozialentschädigungsrecht",
    "geschäftlicher Verkehr mit Saat- und Pflanzgut, Futter-, Dünge- und Pflanzenschutzmitteln sowie mit Pflanzenschutzgeräten, einschließlich der Zulassung und bei Saat- und Pflanzgut auch der Anerkennung",
    "Denkmalschutz",
    "allgemeine Angelegenheiten des Schutzes personenbezogener Daten",
    "Organisation und Führung der Bundespolizei",
    "militärische Angelegenheiten",
    "Angelegenheiten des Zivildienstes",
    "Bevölkerungspolitik",
    "land- und forstwirtschaftliches Schul- und Erziehungswesen in den Angelegenheiten des Art. 14a Abs. 2 sowie Zentrallehranstalten",
    "Universitäts- und Hochschulwesen sowie das Erziehungswesen betreffend Studentenheime in diesen Angelegenheiten",
    "Ausbildungspflicht für Jugendliche",
    "öffentliches Auftragswesen" ] := by decide

/-- Zugehörigkeit, alle Ausgänge: wörtlich genannt ist immer `ja`; eine andere Schreibweise folgt der Zuordnung des Aufrufers und ist nie `nein` ohne
    sein Zutun. -/
theorem katalog_beispiele :
    imKatalog "Zollwesen" nein = ja ∧ imKatalog "öffentliches Auftragswesen" offen = ja ∧ imKatalog "Arbeitsrecht" offen = ja ∧
    imKatalog "Straßenpolizei" nein = nein ∧ imKatalog "Straßenpolizei" offen = offen ∧ imKatalog "Waffenwesen" offen = offen ∧
    imKatalog "Waffenwesen" ja = ja ∧ imKatalog "" offen = offen := by decide

/-- Wer in einem Land die Vollziehung des Bundes ausübt. -/
inductive Vollziehungsart where
  /-- Eigene Bundesbehörden (unmittelbare Bundesverwaltung). -/
  | unmittelbar
  /-- Der Landeshauptmann und die ihm unterstellten Landesbehörden (mittelbare Bundesverwaltung). -/
  | mittelbar
  deriving DecidableEq, Repr

/-- Art 102 Abs 1 Satz 1: Soweit nicht eigene Bundesbehörden bestehen, üben der Landeshauptmann und die ihm unterstellten Landesbehörden die
    Vollziehung des Bundes aus (mittelbare Bundesverwaltung).
    @key art102/abs1/satz1 -/
def vollziehungsart (eigeneBundesbehoerdeBesteht : Bool) : Vollziehungsart :=
  if eigeneBundesbehoerdeBesteht then .unmittelbar else .mittelbar

/-- Beide Seiten. -/
theorem vollziehungsart_faelle :
    vollziehungsart true = .unmittelbar ∧ vollziehungsart false = .mittelbar := ⟨rfl, rfl⟩

/-- Art 102 Abs 4: Die Errichtung eigener Bundesbehörden für andere als die im Katalog bezeichneten Angelegenheiten kann nur mit Zustimmung der
    beteiligten Länder erfolgen. Dasselbe gilt für die Kundmachung eines Bundesgesetzes, das Bundesbehörden in mittelbarer Bundesverwaltung mit
    Akten der Vollziehung betraut, außer bei Angelegenheiten des Katalogs (Abs 1 Satz 2). Das Ergebnis sagt, ob die Zustimmung nötig ist (`ja`: nötig,
    `nein`: im Katalog, `offen`: Zuordnung zum Katalog nicht entschieden; `zuordnung` wie bei `imKatalog`).
    @key art102/abs4 -/
def zustimmungDerLaenderNoetig (angelegenheit : String) (zuordnung : Wertung) : Wertung := nicht (imKatalog angelegenheit zuordnung)

/-- Art 102 Abs 2 und 4: Eigene Bundesbehörden können eine Angelegenheit besorgen, wenn sie im Katalog steht (ohne Zustimmung) oder wenn die
    beteiligten Länder zugestimmt haben.
    @key art102/abs2, art102/abs4 -/
def unmittelbarMoeglich (angelegenheit : String) (zuordnung : Wertung) (zustimmungDerLaender : Bool) : Wertung :=
  oder (imKatalog angelegenheit zuordnung) (ofBool zustimmungDerLaender)

/-- Alle Ausgänge: Katalog ohne Zustimmung möglich; andere nur mit Zustimmung; eine nicht entschiedene Zuordnung bleibt offen. -/
theorem unmittelbar_beispiele :
    unmittelbarMoeglich "Zollwesen" nein false = ja ∧ unmittelbarMoeglich "Straßenpolizei" nein false = nein ∧
    unmittelbarMoeglich "Straßenpolizei" nein true = ja ∧ unmittelbarMoeglich "Straßenpolizei" offen false = offen ∧
    unmittelbarMoeglich "Straßenpolizei" offen true = ja ∧ zustimmungDerLaenderNoetig "Zollwesen" nein = nein ∧
    zustimmungDerLaenderNoetig "Straßenpolizei" nein = ja ∧ zustimmungDerLaenderNoetig "Straßenpolizei" offen = offen := by decide

/-- Art 102 Abs 5: Wird in einem Land in Angelegenheiten der unmittelbaren Bundesverwaltung die sofortige Erlassung von Maßnahmen zur Abwehr eines
    offenkundigen, nicht wieder gutzumachenden Schadens für die Allgemeinheit nötig, und sind die obersten Organe des Bundes wegen höherer Gewalt dazu
    nicht in der Lage, hat der Landeshauptmann die Maßnahmen zu treffen. Die beiden Wertungen führt der Aufrufer; feststehend schlägt offen.
    @key art102/abs5 -/
def notkompetenz (unmittelbareBundesverwaltung : Bool) (schadenAbzuwehren obersteOrganeNichtInDerLage : Wertung) : Wertung :=
  und (ofBool unmittelbareBundesverwaltung) (und schadenAbzuwehren obersteOrganeNichtInDerLage)

/-- Jeder Ausgang: beide Wertungen `ja` ergibt `ja`; offen bleibt offen; ohne unmittelbare Bundesverwaltung `nein`, auch bei offenen Wertungen;
    eine verneinte Wertung ergibt `nein`. -/
theorem notkompetenz_faelle :
    notkompetenz true ja ja = ja ∧ notkompetenz true ja offen = offen ∧ notkompetenz true offen offen = offen ∧
    notkompetenz false offen offen = nein ∧ notkompetenz false ja ja = nein ∧ notkompetenz true nein offen = nein ∧
    notkompetenz true offen nein = nein := by decide

/-! ### Art 103: Mittelbare Bundesverwaltung -/

/-- Art 103 Abs 2 Satz 1: Die Landesregierung kann in ihrer Geschäftsordnung beschließen, dass einzelne Gruppen von Angelegenheiten der mittelbaren
    Bundesverwaltung wegen ihres sachlichen Zusammenhanges mit Angelegenheiten des selbständigen Wirkungsbereiches des Landes im Namen des
    Landeshauptmannes von Mitgliedern der Landesregierung zu führen sind. Der sachliche Zusammenhang ist eine Wertung.
    @key art103/abs2/satz1 -/
def uebertragungAnMitglieder (beschlussInGeschaeftsordnung : Bool) (sachlicherZusammenhang : Wertung) : Wertung :=
  und (ofBool beschlussInGeschaeftsordnung) sachlicherZusammenhang

/-- Alle Ausgänge. -/
theorem uebertragung_faelle :
    uebertragungAnMitglieder true ja = ja ∧ uebertragungAnMitglieder true nein = nein ∧ uebertragungAnMitglieder true offen = offen ∧
    uebertragungAnMitglieder false offen = nein := by decide

/-- Art 103 Abs 3 Satz 2: Führt der Landeshauptmann die Angelegenheit nicht selbst, ist er verpflichtet, die Weisung weiterzugeben und ihre
    Durchführung zu überwachen. Führt er sie selbst, sagt der Satz nichts (`none`; ob dann keine Pflicht besteht, steht nicht im Text).
    @key art103/abs3/satz2 -/
def weitergabepflicht (landeshauptmannFuehrtSelbst : Bool) : Option Bool :=
  if landeshauptmannFuehrtSelbst then none else some true

/-- Art 103 Abs 3 Satz 2: Die Weitergabe muss unverzüglich, unverändert und auf schriftlichem Wege geschehen. „Unverzüglich“ ist eine Wertung.
    @key art103/abs3/satz2 -/
def weitergabeEntspricht (schriftlich unveraendert : Bool) (unverzueglich : Wertung) : Wertung :=
  und (ofBool (schriftlich && unveraendert)) unverzueglich

/-- Alle Ausgänge der Weitergabe und der Pflicht. -/
theorem weitergabe_faelle :
    weitergabepflicht false = some true ∧ weitergabepflicht true = none ∧
    weitergabeEntspricht true true ja = ja ∧ weitergabeEntspricht true true offen = offen ∧
    weitergabeEntspricht false true ja = nein ∧ weitergabeEntspricht true false offen = nein ∧
    weitergabeEntspricht true true nein = nein := by decide

/-- Art 103 Abs 3 Satz 3: Wird die Weisung nicht befolgt, obwohl der Landeshauptmann die erforderlichen Vorkehrungen getroffen hat, ist auch das
    betreffende Mitglied der Landesregierung der Bundesregierung verantwortlich (Art 142). In anderen Fällen sagt der Satz nichts (`none`).
    @key art103/abs3/satz3 -/
def mitgliedVerantwortlich (weisungNichtBefolgt landeshauptmannHatVorkehrungenGetroffen : Bool) : Option Bool :=
  if weisungNichtBefolgt && landeshauptmannHatVorkehrungenGetroffen then some true else none

/-- Der Satz sagt nur etwas, wenn beide Bedingungen zutreffen. -/
theorem mitglied_faelle :
    mitgliedVerantwortlich true true = some true ∧ mitgliedVerantwortlich true false = none ∧
    mitgliedVerantwortlich false true = none ∧ mitgliedVerantwortlich false false = none := by decide

/-! ### Art 104: Privatwirtschaftsverwaltung des Bundes -/

/-- Art 104 Abs 1: Die Bestimmungen des Art 102 gelten nicht für Einrichtungen zur Besorgung der Geschäfte des Bundes als Träger von Privatrechten
    (Art 17).
    @key art104/abs1 -/
def art102Anwendbar (einrichtungFuerPrivatwirtschaftsverwaltung : Bool) : Option Bool :=
  if einrichtungFuerPrivatwirtschaftsverwaltung then some false else none

/-- Art 102 gilt für die Privatwirtschaftsverwaltung nicht (`some false`); für andere Einrichtungen sagt Art 104 Abs 1 nichts (`none`, nicht `true`). -/
theorem art102_anwendbarkeit : art102Anwendbar true = some false ∧ art102Anwendbar false = none := ⟨rfl, rfl⟩

/-- Wie weit ein Widerruf reicht. -/
inductive Widerruf where
  /-- Kein Widerruf. -/
  | keiner
  /-- Teilweiser Widerruf. -/
  | teilweise
  /-- Ganzer Widerruf. -/
  | ganz
  deriving DecidableEq, Repr

/-- Art 104 Abs 2 Satz 1 und 2: Die mit der Verwaltung des Bundesvermögens betrauten Bundesminister können die Besorgung der Geschäfte dem
    Landeshauptmann und den ihm unterstellten Behörden übertragen; die Übertragung kann jederzeit ganz oder teilweise widerrufen werden. Ohne
    Übertragung besorgt der Landeshauptmann nichts (OGH RS0038164); ganz widerrufen: nichts; bei teilweisem Widerruf hängt es vom Umfang ab (`none`).
    @key art104/abs2/satz1, art104/abs2/satz2 -/
def landeshauptmannBesorgt (uebertragen : Bool) (widerruf : Widerruf) : Option Bool :=
  if !uebertragen then some false
  else match widerruf with
    | .keiner => some true
    | .ganz => some false
    | .teilweise => none

/-- Alle Ausgänge. -/
theorem besorgung_faelle :
    landeshauptmannBesorgt true .keiner = some true ∧ landeshauptmannBesorgt true .ganz = some false ∧
    landeshauptmannBesorgt true .teilweise = none ∧ landeshauptmannBesorgt false .keiner = some false ∧
    landeshauptmannBesorgt false .teilweise = some false := by decide

/-! ### Art 105: Landeshauptmann, Verantwortlichkeit, Immunität -/

/-- Wer vor wem verantwortlich ist. -/
inductive Verantwortungsfall where
  /-- Der Landeshauptmann in den Angelegenheiten der mittelbaren Bundesverwaltung (Abs 1 Satz 2). -/
  | landeshauptmannMittelbar
  /-- Das zur Vertretung bestellte Mitglied, wenn der Vertretungsfall eintritt (Abs 1 Satz 5). -/
  | vertretendesMitglied
  /-- Ein Mitglied nach Art 103 Abs 3 (Abs 1 Satz 7). -/
  | mitgliedNachArt103
  /-- Ein Mitglied der Landesregierung gegenüber dem Landtag (Abs 2). -/
  | mitgliedGegenLandtag
  /-- Jeder andere Fall. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Gegenüber wem die Verantwortung besteht. -/
inductive Adressat where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Der Landtag. -/
  | landtag
  deriving DecidableEq, Repr

/-- Art 105 Abs 1 Satz 2, 5 und 7, Abs 2: Verantwortlich gegenüber der Bundesregierung (Art 142) sind der Landeshauptmann in der mittelbaren
    Bundesverwaltung, das zur Vertretung bestellte Mitglied im Vertretungsfall und ein Mitglied im Fall des Art 103 Abs 3; die Mitglieder der
    Landesregierung sind dem Landtag verantwortlich. Für andere Fälle sagt der Artikel nichts (`none`).
    @key art105/abs1/satz2, art105/abs1/satz5, art105/abs2 -/
def verantwortlichGegenueber : Verantwortungsfall → Option Adressat
  | .landeshauptmannMittelbar => some .bundesregierung
  | .vertretendesMitglied => some .bundesregierung
  | .mitgliedNachArt103 => some .bundesregierung
  | .mitgliedGegenLandtag => some .landtag
  | .sonstiger => none

/-- Art 105 Abs 1 Satz 6 und 7: Der Geltendmachung der Verantwortung des Landeshauptmannes, des ihn vertretenden Mitgliedes und eines Mitgliedes im Fall
    des Art 103 Abs 3 steht die Immunität nicht im Weg. Für die Verantwortung vor dem Landtag und für andere Fälle sagt der Text nichts (`none`).
    @key art105/abs1/satz6, art105/abs1/satz7 -/
def immunitaetHindert : Verantwortungsfall → Option Bool
  | .landeshauptmannMittelbar => some false
  | .vertretendesMitglied => some false
  | .mitgliedNachArt103 => some false
  | .mitgliedGegenLandtag => none
  | .sonstiger => none

/-- Alle fünf Fälle beider Funktionen. -/
theorem verantwortung_beispiele :
    verantwortlichGegenueber .landeshauptmannMittelbar = some .bundesregierung ∧ verantwortlichGegenueber .vertretendesMitglied = some .bundesregierung ∧
    verantwortlichGegenueber .mitgliedNachArt103 = some .bundesregierung ∧ verantwortlichGegenueber .mitgliedGegenLandtag = some .landtag ∧
    verantwortlichGegenueber .sonstiger = none ∧
    immunitaetHindert .landeshauptmannMittelbar = some false ∧ immunitaetHindert .vertretendesMitglied = some false ∧
    immunitaetHindert .mitgliedNachArt103 = some false ∧ immunitaetHindert .mitgliedGegenLandtag = none ∧ immunitaetHindert .sonstiger = none := by decide

/-- Art 105 Abs 1 Satz 3: Der Landeshauptmann wird durch das von der Landesregierung bestimmte Mitglied der Landesregierung vertreten. Wer nicht von der
    Landesregierung bestimmt wurde oder kein Mitglied ist, vertritt nicht (`verletzt`).
    @key art105/abs1/satz3 -/
def vertretungBestellt (bestimmtDurchLandesregierung istMitglied : Bool) : Beurteilung :=
  if bestimmtDurchLandesregierung && istMitglied then .nichtAusgeschlossen else .verletzt

/-- Beide Voraussetzungen sind nötig. -/
theorem vertretung_beispiele :
    vertretungBestellt true true = .nichtAusgeschlossen ∧ vertretungBestellt false true = .verletzt ∧ vertretungBestellt true false = .verletzt := by decide

/-- Art 105 Abs 3: Zu einem Beschluss, mit dem eine Anklage im Sinne des Art 142 erhoben wird, bedarf es der Anwesenheit der Hälfte der Mitglieder
    (mindestens die Hälfte; das beschließende Organ nennt der Text nicht, nach dem Zusammenhang der Landtag).
    @key art105/abs3 -/
def anklageBeschlussfaehig (anwesend mitglieder : Nat) : Bool := mitglieder ≤ 2 * anwesend

/-- Grenzfälle beidseitig: neun Mitglieder, fünf Anwesende genügen, vier nicht; acht Mitglieder, vier genügen, drei nicht. -/
theorem anklage_quorum_grenzfaelle :
    anklageBeschlussfaehig 5 9 = true ∧ anklageBeschlussfaehig 4 9 = false ∧
    anklageBeschlussfaehig 4 8 = true ∧ anklageBeschlussfaehig 3 8 = false := by decide

/-! ### Art 106: Landesamtsdirektor -/

/-- Art 106 Satz 1: Zum Landesamtsdirektor wird ein rechtskundiger Bediensteter des Amtes der Landesregierung bestellt; fehlt die Rechtskunde oder
    ist er kein Bediensteter des Amtes, ist es verletzt.
    @key art106/t1/satz1 -/
def landesamtsdirektorBestellbar (rechtskundig bediensteterDesAmtes : Bool) : Beurteilung :=
  if rechtskundig && bediensteterDesAmtes then .nichtAusgeschlossen else .verletzt

/-- Beide Voraussetzungen sind nötig. -/
theorem landesamtsdirektor_beispiele :
    landesamtsdirektorBestellbar true true = .nichtAusgeschlossen ∧ landesamtsdirektorBestellbar false true = .verletzt ∧
    landesamtsdirektorBestellbar true false = .verletzt := by decide

/-! ### Art 109 und 112: Wien -/

/-- Die Organe der mittelbaren Bundesverwaltung. -/
inductive Vollzugsorgan where
  /-- Der Landeshauptmann. -/
  | landeshauptmann
  /-- Der Bürgermeister als Landeshauptmann (Wien). -/
  | buergermeisterAlsLandeshauptmann
  deriving DecidableEq, Repr

/-- Die dem Landeshauptmann unterstellten Behörden. -/
inductive UnterstellteBehoerde where
  /-- Die Landesbehörden. -/
  | landesbehoerden
  /-- Der Magistrat als Bezirksverwaltungsbehörde (Wien). -/
  | magistratAlsBezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- Art 109 mit Art 102 Abs 1: In Wien übt der Bürgermeister als Landeshauptmann die mittelbare Bundesverwaltung aus, in den anderen Ländern der
    Landeshauptmann.
    @key art109/t1 -/
def vollzugsorgan (l : Bundesland) : Vollzugsorgan :=
  match l with
  | .wien => .buergermeisterAlsLandeshauptmann
  | _ => .landeshauptmann

/-- Art 109 mit Art 102 Abs 1: In Wien ist der unterstellte Magistrat Bezirksverwaltungsbehörde, sonst sind es die Landesbehörden.
    @key art109/t1 -/
def unterstelltBehoerde (l : Bundesland) : UnterstellteBehoerde :=
  match l with
  | .wien => .magistratAlsBezirksverwaltungsbehoerde
  | _ => .landesbehoerden

/-- Die Bestimmungen, die für Wien nach Art 112 nicht gelten. -/
inductive WienAusnahme where
  /-- Art 117 Abs 6 zweiter Satz (Direktwahl des Bürgermeisters). -/
  | art117Abs6Satz2
  /-- Art 119 Abs 4. -/
  | art119Abs4
  /-- Art 119a. -/
  | art119a
  /-- Jede andere Bestimmung. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 112: Nach Maßgabe der Art 108 und 109 gelten für Wien im Übrigen die Bestimmungen des Abschnittes A des sechsten Hauptstückes mit Ausnahme von
    Art 117 Abs 6 zweiter Satz, Art 119 Abs 4 und Art 119a: Für diese drei `some false`. Ob eine andere Bestimmung zu diesem Abschnitt gehört und
    nach Art 108 und 109 gilt, sagt der Satz nicht (`none`).
    @key art112/t1 -/
def gemeindebestimmungGiltFuerWien : WienAusnahme → Option Bool
  | .art117Abs6Satz2 => some false
  | .art119Abs4 => some false
  | .art119a => some false
  | .andere => none

/-- Wien: Bürgermeister und Magistrat, die anderen Länder: Landeshauptmann und Landesbehörden; die drei Ausnahmen und der offene Rest. -/
theorem wien_beispiele :
    vollzugsorgan .wien = .buergermeisterAlsLandeshauptmann ∧ vollzugsorgan .tirol = .landeshauptmann ∧
    unterstelltBehoerde .wien = .magistratAlsBezirksverwaltungsbehoerde ∧ unterstelltBehoerde .salzburg = .landesbehoerden ∧
    gemeindebestimmungGiltFuerWien .art117Abs6Satz2 = some false ∧ gemeindebestimmungGiltFuerWien .art119Abs4 = some false ∧
    gemeindebestimmungGiltFuerWien .art119a = some false ∧ gemeindebestimmungGiltFuerWien .andere = none := by decide

end AustrianLawLean.BVG.MittelbareBundesverwaltung
