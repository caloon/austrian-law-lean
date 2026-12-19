import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Staatsanwaltschaft

/-!
# Grundsätze des Verfahrens: Objektivität, Anklage, Verhältnismäßigkeit, Gehör, Verteidigung, Unschuldsvermutung, Beschleunigung, Opfer (§§ 3 bis 10 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 3 (`NOR40050462`), § 4 (`NOR40050463`), § 5 (`NOR40181015`), § 6 (`NOR40050465`), § 7 (`NOR40050466`), § 8 (`NOR40050467`), § 9 (`NOR40050468`), § 10 (`NOR40181016`).

Das Modul rechnet, was an den Grundsätzen der §§ 3 bis 10 eine prüfbare Voraussetzung hat: die Grenze der Entscheidung durch die Anklage (§ 4 Abs 3),
die Voraussetzungen eines Eingriffs und die Wahl des gelindesten Mittels (§ 5), die Tatprovokation (§ 5 Abs 3), die Rechte der Beteiligten
(§§ 6, 7, 10) und die Beschleunigung (§ 9). Zur Frage, wer Opfer ist, gibt es das Modul `StPO.Rechte` (§ 65): Die Sätze `opfer_ohne_beteiligung_ohne_rechte` und `privatbeteiligte_beteiligungsberechtigt`
verbinden beide.

Zitate:
* **§ 3 StPO:**
  * § 3 Abs 1: „Kriminalpolizei, Staatsanwaltschaft und Gericht haben die Wahrheit zu erforschen und alle Tatsachen aufzuklären, die für die Beurteilung der Tat und des Beschuldigten von Bedeutung sind.“
  * § 3 Abs 2 Satz 1: „Alle Richter, Staatsanwälte und kriminalpolizeilichen Organe haben ihr Amt unparteilich und unvoreingenommen auszuüben und jeden Anschein der Befangenheit zu vermeiden.“
  * § 3 Abs 2 Satz 2: „Sie haben die zur Belastung und die zur Verteidigung des Beschuldigten dienenden Umstände mit der gleichen Sorgfalt zu ermitteln.“
* **§ 4 StPO:**
  * § 4 Abs 1 Satz 1: „Die Anklage obliegt der Staatsanwaltschaft, sofern das Gesetz nichts anderes bestimmt.“
  * § 4 Abs 1 Satz 2: „Die Staatsanwaltschaft hat für die zur Entscheidung über das Einbringen der Anklage notwendigen Ermittlungen zu sorgen, die erforderlichen Anordnungen zu treffen und Anträge zu stellen.“
  * § 4 Abs 1 Satz 3: „Gegen ihren Willen darf ein Strafverfahren nicht geführt werden.“
  * § 4 Abs 1 Satz 4: „Die Rechte auf Privatanklage und auf Subsidiaranklage (§§ 71 und 72) bleiben unberührt.“
  * § 4 Abs 2: „Einleitung und Durchführung eines Hauptverfahrens setzen eine rechtswirksame Anklage voraus; in den vom Gesetz vorgesehenen Fällen ist hiefür eine Ermächtigung (§ 92) erforderlich.“
  * § 4 Abs 3 Satz 1: „Die Entscheidung des Gerichts hat die Anklage zu erledigen, darf sie jedoch nicht überschreiten.“
  * § 4 Abs 3 Satz 2: „An eine rechtliche Beurteilung ist das Gericht nicht gebunden.“
* **§ 5 StPO:**
  * § 5 Abs 1 Satz 1: „Kriminalpolizei, Staatsanwaltschaft und Gericht dürfen bei der Ausübung von Befugnissen und bei der Aufnahme von Beweisen nur soweit in Rechte von Personen eingreifen, als dies gesetzlich ausdrücklich vorgesehen und zur Aufgabenerfüllung erforderlich ist.“
  * § 5 Abs 1 Satz 2: „Jede dadurch bewirkte Rechtsgutbeeinträchtigung muss in einem angemessenen Verhältnis zum Gewicht der Straftat, zum Grad des Verdachts und zum angestrebten Erfolg stehen.“
  * § 5 Abs 2 Satz 1: „Unter mehreren zielführenden Ermittlungshandlungen und Zwangsmaßnahmen haben Kriminalpolizei, Staatsanwaltschaft und Gericht jene zu ergreifen, welche die Rechte der Betroffenen am Geringsten beeinträchtigen.“
  * § 5 Abs 2 Satz 2: „Gesetzlich eingeräumte Befugnisse sind in jeder Lage des Verfahrens in einer Art und Weise auszuüben, die unnötiges Aufsehen vermeidet, die Würde der betroffenen Personen achtet und deren Rechte und schutzwürdige Interessen wahrt.“
  * § 5 Abs 3: „Es ist unzulässig, Personen zur Begehung von strafbaren Handlungen in einer dem Grundsatz des fairen Verfahrens (Art. 6 Abs. 1 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958) widerstreitenden Weise zu verleiten, oder durch heimlich bestellte Personen zu einem Geständnis zu verlocken.“
* **§ 6 StPO:**
  * § 6 Abs 1 Satz 1: „Der Beschuldigte hat das Recht, am gesamten Verfahren mitzuwirken und die Pflicht, während der Hauptverhandlung anwesend zu sein.“
  * § 6 Abs 1 Satz 2: „Er ist mit Achtung seiner persönlichen Würde zu behandeln.“
  * § 6 Abs 2 Satz 1: „Jede am Verfahren beteiligte oder von der Ausübung von Zwangsmaßnahmen betroffene Person hat das Recht auf angemessenes rechtliches Gehör und auf Information über Anlass und Zweck der sie betreffenden Verfahrenshandlung sowie über ihre wesentlichen Rechte im Verfahren.“
  * § 6 Abs 2 Satz 2: „Der Beschuldigte hat das Recht, alle gegen ihn vorliegende Verdachtsgründe zu erfahren und vollständige Gelegenheit zu deren Beseitigung und zu seiner Rechtfertigung zu erhalten.“
* **§ 7 StPO:**
  * § 7 Abs 1: „Der Beschuldigte hat das Recht, sich selbst zu verteidigen und in jeder Lage des Verfahrens den Beistand eines Verteidigers in Anspruch zu nehmen.“
  * § 7 Abs 2 Satz 1: „Der Beschuldigte darf nicht gezwungen werden, sich selbst zu belasten.“
  * § 7 Abs 2 Satz 2: „Es steht ihm jederzeit frei, auszusagen oder die Aussage zu verweigern.“
  * § 7 Abs 2 Satz 3: „Er darf nicht durch Zwangsmittel, Drohungen, Versprechungen oder Vorspiegelungen zu Äußerungen genötigt oder bewogen werden.“
* **§ 8 StPO:**
  * § 8: „Jede Person gilt bis zu ihrer rechtskräftigen Verurteilung als unschuldig.“
* **§ 9 StPO:**
  * § 9 Abs 1 Satz 1: „Jeder Beschuldigte hat Anspruch auf Beendigung des Verfahrens innerhalb angemessener Frist.“
  * § 9 Abs 1 Satz 2: „Das Verfahren ist stets zügig und ohne unnötige Verzögerung durchzuführen.“
  * § 9 Abs 2 Satz 1: „Verfahren, in denen ein Beschuldigter in Haft gehalten wird, sind mit besonderer Beschleunigung zu führen.“
  * § 9 Abs 2 Satz 2: „Jeder verhaftete Beschuldigte hat Anspruch auf ehest mögliche Urteilsfällung oder Enthaftung während des Verfahrens.“
  * § 9 Abs 2 Satz 3: „Alle im Strafverfahren tätigen Behörden, Einrichtungen und Personen sind verpflichtet, auf eine möglichst kurze Dauer der Haft hinzuwirken.“
* **§ 10 StPO:**
  * § 10 Abs 1: „Opfer von Straftaten sind nach Maßgabe der Bestimmungen des 4. Hauptstückes berechtigt, sich am Strafverfahren zu beteiligen.“
  * § 10 Abs 2: „Kriminalpolizei, Staatsanwaltschaft und Gericht sind verpflichtet, auf die Rechte, Interessen und besonderen Schutzbedürfnisse der Opfer von Straftaten angemessen Bedacht zu nehmen und alle Opfer über ihre wesentlichen Rechte im Verfahren sowie über die Möglichkeit zu informieren, Entschädigungs- oder Hilfeleistungen zu erhalten.“
  * § 10 Abs 3 Satz 1: „Alle im Strafverfahren tätigen Behörden, Einrichtungen und Personen haben Opfer während des Verfahrens mit Achtung ihrer persönlichen Würde zu behandeln und deren Interesse an der Wahrung ihres höchstpersönlichen Lebensbereiches zu beachten.“
  * § 10 Abs 3 Satz 2: „Dies gilt insbesondere für die Weitergabe von Lichtbildern und die Mitteilung von Angaben zur Person, die zu einem Bekanntwerden der Identität in einem größeren Personenkreis führen kann, ohne dass dies durch Zwecke der Strafrechtspflege geboten ist.“
  * § 10 Abs 3 Satz 3: „Staatsanwaltschaft und Gericht haben bei ihren Entscheidungen über die Beendigung des Verfahrens stets die Wiedergutmachungsinteressen der Opfer zu prüfen und im größtmöglichen Ausmaß zu fördern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 3: 70, § 4: 10, § 5: 42, § 6: 55, § 7: 8, § 8: 9, § 9: 19, § 10: 5 Treffer). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen (anderer Gegenstand: Rechtsmittelbelehrung nach der Geschäftsordnung, Privatbeteiligtenzuspruch, Kosten, Abwesenheitsverfahren, Haftbeschwerde, Zuständigkeit nach altem Recht, Mediengerichtsbarkeit): § 3 RS0059446, RS0096531, RS0096136, RS0096224, RS0059452, RS0132299; § 4 RS0124396 (Rücktritt von der Anklage nach der früheren Fassung), RG0000097, RS0092320, RS0090482, RS0032944, RS0096122, RS0096111, RS0096118; § 5 RS0124168, RS0120790, RS0112232, RS0089187, RS0124162, RS0133225, RS0133323; § 6 RS0106085, RS0123977, RS0132695, RS0096136, RS0111614 (zum früheren § 6 Abs 1: Fristen), RS0111828, RS0096224, RS0059452; § 7 RW0000753, RG0000079, RS0123354, RS0096335, RS0074656, RS0096331; § 8 RS0124922, RS0130530, RS0091387, RKL0000014, RS0071092, RS0096348, RS0091012, RS0096342 (Zuständigkeit nach altem Recht); § 9 RS0132510, RS0124397, RS0132918, RG0000134, RS0125694, RS0091398, RS0123983, RKL0000017, RKL0000015; § 10 alle fünf (RS0091398, RS0060980, RS0053593, RS0086618, RS0096403: sachliche Zuständigkeit nach altem Recht, kein Bezug zur Beteiligung der Opfer); RS0124552 (§ 9 Abs 2: eine Haftverhandlung 14 Tage nach dem Antrag ist ohne Verzug, wenn die Schritte innerhalb von vier Tagen erfolgten und zwei Wochenenden und die Weihnachtsfeiertage dazwischenlagen) ist ein Einzelfall mit Tagen, dessen Fristenrechnung (Wochenenden, Feiertage) nicht als Regel formuliert ist; nicht modelliert.

* **OGH RS0096569** (`ECLI:AT:OGH0002:1994:RS0096569`): »Die Manuduktionspflicht wird gegenüber einem durch einen Verteidiger vertretenen Angeklagten erst dann aktuell, wenn der Verteidiger erkennbar versagt« (§ 3). Das ist `manuduktionspflicht`: bei vertretenem Angeklagten notwendige Bedingung.
* **OGH RS0096533** (`ECLI:AT:OGH0002:1995:RS0096533`): »Nach der Vorschrift des § 3 StPO ist das Gericht verpflichtet, den Beschuldigten auch dort, wo es nicht ausdrücklich vorgeschrieben ist, über seine Rechte zu belehren.« Das ist der Fall des unvertretenen Angeklagten in `manuduktionspflicht`.
* **OGH RS0096346** (`ECLI:AT:OGH0002:1961:RS0096346`): »Die Bestimmung des § 3 StPO macht es dem Gerichte nicht zur Pflicht, aus dem Angeklagten möglicherweise ihn entlastende Umstände und die hiefür etwa vorhandenen Beweise erst herauszuholen.« Der Rechtssatz fährt fort, nur wenn der Angeklagte einen entlastenden Umstand selbst vorbringe und Zeugen dafür erwähne, sei das Gericht verpflichtet, ihn über das Recht zu belehren, die Zeugen namhaft zu machen (`belehrungZeugenbenennung`).
* **OGH RS0098484** (`ECLI:AT:OGH0002:1988:RS0098484`): »Das Gericht ist an die Auffassung des Anklägers nur gebunden, soweit die Straftat in der Anklage individualisiert ist; die Identität der Tat geht auch dann nicht verloren, wenn das Urteil abweichend von der Anklage andere, in den Rahmen des Gesamtverhaltens des Angeklagten fallende Handlungen, aus denen der strafgesetzwidrige Erfolg resultiert, in den Kreis seiner Erwägungen einbezieht und den in der Anklage individualisierten Sachverhalt einer anderen rechtlichen Beurteilung unterzieht.« Das ist die Wertung tatIdentisch in `rahmenDerEntscheidung` (die rechtliche Beurteilung ist dort kein Parameter: Sie ändert den Rahmen nicht).
* **OGH RS0132157** (`ECLI:AT:OGH0002:2018:RS0132157`): »Im einzelrichterlichen Verfahren tritt die Rechtswirksamkeit der Anklage mit dem positiven Abschluss einer amtswegigen Vorprüfung des Strafantrags ein.« (Teil 2 des Rechtssatzes.) Das Modell nimmt die Rechtswirksamkeit als Eingabe (anklageRechtswirksam); die Vorprüfung ist nicht Teil dieses Pakets.
* **OGH RS0130354** (`ECLI:AT:OGH0002:2015:RS0130354`): »Unzulässige Tatprovokation unterscheidet sich von einer legitimen verdeckten Ermittlung dadurch, dass sich die beteiligten Beamten nicht auf eine im Wesentlichen passive Ermittlung strafbarer Aktivitäten beschränken, sondern einen solchen Einfluss auf die Person ausüben, dass diese zur Begehung einer Tat verleitet wird, die sie sonst nicht begangen hätte.« Die Beurteilungskriterien (objektive Verdachtsmomente, Druck) sind die Wertung widerstreitetFairemVerfahren in `verleitenUnzulaessig`.
* **OGH RS0132643** (`ECLI:AT:OGH0002:2019:RS0132643`): »Das Vorliegen des Verfolgungshindernisses der unzulässigen Tatprovokation (§ 5 Abs 3 iVm § 133 Abs 5 StPO) ist - auf Grundlage des Urteilssachverhalts oder unter Geltendmachung eines Feststellungsmangels - aus Z 9 lit b beachtlich« Das Rechtsmittelverfahren dazu ist nicht modelliert.
* **OGH RS0131635** (`ECLI:AT:OGH0002:2017:RS0131635`): »Die Bestimmungen der §§ 5 Abs 3, 152 Abs 1, 166 Abs 1 Z 2 und 164 Abs 1 StPO richten sich ausdrücklich nur an Strafverfolgungsorgane.« Das ist die Eingabe `strafverfolgungsorgan` in `verleitenUnzulaessig` (Privatpersonen sind nicht erfasst).
* **OGH RS0134712** (`ECLI:AT:OGH0002:2024:RS0134712`): »Die betroffene Person hat ein von Art 6 EMRK geschütztes Recht auf persönliche Teilnahme am Verfahren und Präsenz in der Hauptverhandlung.« Das ist das Recht aus Art 6 EMRK neben § 6 Abs 1 Satz 1; das Modell rechnet das Recht auf Mitwirkung (`mitwirkungsrecht`) und die Pflicht des Beschuldigten zur Anwesenheit (`anwesenheitspflicht`).
* **OGH RS0128200** (`ECLI:AT:OGH0002:2012:RS0128200`): »Die Möglichkeit der Beteiligung des Beschuldigten bei einer Verhandlung durch „Zuschaltung“ mittels technischer Einrichtungen zur Wort- und Bildübertragung („Videokonferenz“) sieht die Strafprozessordnung nur für die Durchführung einer Haftverhandlung (§ 176 Abs 3 iVm § 153 Abs 4 StPO), nicht jedoch für die Hauptverhandlung vor.« Nicht modelliert (Haftverhandlung in `StPO.Haft`).
* **OGH RS0120768** (`ECLI:AT:OGH0002:2006:RS0120768`): »Unvereinbar mit dem Recht zu schweigen ist es lediglich, eine Verurteilung ausschließlich oder hauptsächlich auf das Schweigen des Angeklagten oder auf die Weigerung, Fragen zu beantworten oder gegen sich selbst auszusagen, zu stützen. Voraussetzung für die Zulässigkeit von Schlussfolgerungen aus dem Schweigen des Angeklagten ist, dass die belastenden Beweise nach einer Erklärung durch den Angeklagten rufen« Das ist `schluesseAusSchweigen`.
* **OGH RS0132356** (`ECLI:AT:OGH0002:2018:RS0132356`): »Dem Angeklagten darf aus seinem Verteidigungsverhalten im Strafverfahren prinzipiell (auch bei der Sanktionsfindung) kein Nachteil erwachsen.« Das Modell rechnet es nicht gesondert; es steht neben `schluesseAusSchweigen`.
* **OGH RS0132357** (`ECLI:AT:OGH0002:2018:RS0132357`): »Die Unschuldsvermutung (§ 8 StPO; Art 6 Abs 2 MRK) ist verletzt, wenn das Gericht bei der Strafbemessung auf die Begehung einer Straftat als tatsächlichen Anknüpfungspunkt abstellt, die nicht Gegenstand des im angefochtenen Urteil gefällten oder eines sonstigen, rechtskräftigen Schuldspruchs ist.« Das ist `unschuldsvermutungBeiStrafbemessung`.
Zu § 11 (RS0115281 und die übrigen) siehe `StPO.Verhandlungsgrundsaetze`: Dort sind sie als gelesen und nicht übernommen geführt (frühere Fassung); § 11 ist dort nur zitiert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚in einer … widerstreitenden Weise‘ in § 5 Abs 3:** Der Satz verbietet zweierlei: Personen zu verleiten und durch heimlich bestellte Personen zu einem Geständnis zu verlocken. Ob die Wendung ‚in einer dem Grundsatz des fairen Verfahrens widerstreitenden Weise‘ nur das Verleiten oder auch das Verlocken bestimmt, sagt der Text nicht. Das Modell führt die Lesart als Eingabe auchVerlockenQualifiziert (offen); `verlockenUnzulaessig` zeigt, dass beide Lesarten zusammenfallen, wenn der Widerstreit feststeht (`lesarten_verlocken_widerstreit_ja`), und auseinandergehen, wenn nicht (`lesarten_verlocken_unterscheiden`).
* **Kumulativ oder alternativ (§ 5 Abs 1 Satz 2):** Die Rechtsgutbeeinträchtigung muss „in einem angemessenen Verhältnis zum Gewicht der Straftat, zum Grad des Verdachts und zum angestrebten Erfolg“ stehen. Das Modell liest das als Aufzählung, die alle drei Maßstäbe verlangt (`verhaeltnismaessigkeit` mit `Wertung.und`); das ist eine Lesart, der Wortlaut sagt es nicht ausdrücklich.
* **‚Beendigung innerhalb angemessener Frist‘ (§ 9 Abs 1):** Der Text nennt keine Dauer; was angemessen ist, ist eine Wertung (`beschleunigungVerletzt`).

## Befunde

* **Anklage (`rahmen_entscheidung_grenzen`):** Die Entscheidung bleibt im Rahmen der Anklage, solange die Tat dieselbe ist; die rechtliche Beurteilung ist kein Maßstab (§ 4 Abs 3 Satz 2) und deshalb kein Parameter. Wer die Anklage nicht ganz erledigt, unterschreitet sie.
* **Eingriff (`eingriff_notwendig_bedingungen`):** Fehlt eine ausdrückliche gesetzliche Grundlage oder die Erforderlichkeit, ist der Eingriff ausgeschlossen; sind beide gegeben, folgt aus § 5 Abs 1 Satz 1 allein nichts (die Befugnisnorm entscheidet).
* **Gelindestes Mittel (`mittelwahl_gelindestes`, `mittelwahl_nicht_gelindestes`):** Unter den zielführenden Mitteln ist nur das mit dem geringsten Eingriff zu ergreifen.
* **Tatprovokation (`verleiten_beispiele`, `lesarten_verlocken_unterscheiden`):** Verleiten widerstreitend dem fairen Verfahren ist unzulässig, für Privatpersonen sagt § 5 Abs 3 nichts.
* **Gehör und Aussage (`rechte_beteiligte`, `schluesse_aus_schweigen_beispiele`):** Nur wer beteiligt oder von Zwang betroffen ist, hat das Recht auf Gehör; Schlüsse aus dem Schweigen sind begrenzt.
* **Unschuldsvermutung (`unschuld_bis_rechtskraft`):** Bis zur rechtskräftigen Verurteilung gilt die Person als unschuldig; danach sagt § 8 nichts.
* **Opfer (`opfer_ohne_beteiligung_ohne_rechte`, `privatbeteiligte_beteiligungsberechtigt`):** § 10 Abs 1 und `StPO.Rechte` stimmen überein: Wer nicht beteiligungsberechtigt ist, hat keines der Rechte aus §§ 66 und 67; wer Privatbeteiligter ist, ist beteiligungsberechtigt.
* **Verteidigung und Aussage (`beschuldigtenrechte_nur_beschuldigter`, `verteidigerbeistand_wie_rechte`):** Die Rechte aus § 7 Abs 1 und Abs 2 Satz 2 stehen nur dem Beschuldigten zu, in jedem Abschnitt und bei jedem Aussageverhalten; sie stimmen mit § 49 Abs 1 Z 2 und Z 4 und mit § 59 (`StPO.Rechte`) überein, ohne Widerspruch.

**Annahmen:** Der Eingriffsgrad eines Mittels (`Mittel.eingriffsgrad`) ist eine geordnete Zahl (kleiner = gelinder); die Zielführung ist Tatsache. ‚Beschuldigter‘ und ‚Beteiligter‘ sind die Rollen der Eingabe `Beteiligung`.

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01x/`, Stand nach dem Fix vom 19. Dezember 2026): 47 Mutanten, 43 gültig, 42 getötet, 1 überlebt, 4 ungültig. Der Überlebende ist gleichwertig: Klammerung der assoziativen `Wertung.und` in `verhaeltnismaessigkeit`.

Zwölf Definitionen haben keinen gültigen Werkzeug-Mutanten (`verfahrenOhneWillenDerStaatsanwaltschaft`, `anklageObliegt`, `mitwirkungsrecht`, `anwesenheitspflicht`, `rechtAufGehoer`, `rechtAufKenntnisDerVerdachtsgruende`, `verteidigerbeistand`, `aussageFreistellung`, `aeusserungDurchEinwirkung`, `giltAlsUnschuldig`, `unschuldsvermutungBeiStrafbemessung`, `beschleunigungVerletzt`); elf Sätze brechen deshalb im Werkzeuglauf keinen Mutanten (`anklaegerrechte_unberuehrt`, `anklage_wie_befugnis20`, `rechte_beteiligte`, `mitwirkung_recht_und_pflicht`, `beschuldigtenrechte_nur_beschuldigter`, `verteidigerbeistand_wie_rechte`, `einwirkung_ausgeschlossen`, `unschuld_bis_rechtskraft`, `strafbemessung_andere_tat`, `opfer_ohne_beteiligung_ohne_rechte`, `privatbeteiligte_beteiligungsberechtigt`). Dafür zwölf Handmutanten (je ein Zweig der zwölf Definitionen auf ‚nicht geregelt‘, ‚besteht‘, ‚offen‘ oder eine andere Beteiligung oder einen anderen Abschnitt gesetzt), alle gültig und getötet, durch die genannten Sätze. Die Sätze über wirkungslose Parameter (‚beurteilung_aendert_rahmen_nicht‘, ‚verteidigerbeistand_jede_lage‘, ‚aussage_frei‘) gibt es nicht mehr.

## Nicht modelliert

* @nicht-modelliert p3/abs1: Pflicht zur Wahrheitserforschung ohne Zahl, Frist, Ausnahme oder prüfbare Voraussetzung (der Umfang der Aufklärung hängt am Einzelfall und an den Normen der Beweisaufnahme); die Pflicht gegenüber dem Angeklagten rechnet `manuduktionspflicht` nach RS0096533.
* @nicht-modelliert p3/abs2/satz1: Verhaltenspflicht (Unparteilichkeit, Anschein der Befangenheit vermeiden) ohne Zahl, Frist oder Ausnahme; Ausschließung und Ablehnung wegen Befangenheit stehen in den §§ 43 ff (nicht Teil dieses Pakets).
* @nicht-modelliert p3/abs2/satz2: ‚Gleiche Sorgfalt‘ bei Belastung und Verteidigung ist eine Verhaltensanforderung ohne Maß; eine Eingabe ‚Sorgfalt‘ hätte keine Rechenregel (ein Gleichheitssatz über zwei Zahlen wäre eine Identität).
* @nicht-modelliert p4/abs1/satz2: Pflicht der Staatsanwaltschaft zu notwendigen Ermittlungen, Anordnungen und Anträgen: was notwendig ist, ist nach RS0133323 eine Frage der Erheblichkeit im Einzelfall, ohne Zahl oder Frist.
* @nicht-modelliert p5/abs2/satz2: Anforderungen an die Art der Ausübung von Befugnissen (unnötiges Aufsehen vermeiden, Würde achten, Rechte wahren) sind Verhaltenspflichten ohne Zahl, Frist, Ausnahme oder Rechtsfolge im Text.
* @nicht-modelliert p6/abs1/satz2: Pflicht, den Beschuldigten mit Achtung seiner Würde zu behandeln: Verhaltenspflicht ohne Zahl, Frist, Ausnahme oder Rechtsfolge.
* @nicht-modelliert p9/abs2/satz3: Pflicht aller Behörden, auf eine möglichst kurze Haftdauer hinzuwirken: Verhaltenspflicht ohne Zahl oder Frist; die Haftfristen stehen in `StPO.Haft`.
* @nicht-modelliert p10/abs2: Pflicht, auf Rechte, Interessen und Schutzbedürfnisse der Opfer Bedacht zu nehmen und sie zu informieren: Verhaltenspflicht ohne Zahl oder Frist; die Rechte der Opfer rechnet `StPO.Rechte`.
* @nicht-modelliert p10/abs3: Würdevolle Behandlung der Opfer, Schutz des höchstpersönlichen Lebensbereichs und Prüfung der Wiedergutmachungsinteressen bei Entscheidungen über die Beendigung: Verhaltenspflichten ohne Zahl oder Frist; die Beendigung durch Diversion mit Schadensgutmachung rechnet `StPO.Diversion`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 10 StPO, OGH RS0098484, RS0130354, RS0096569, RS0120768, RS0132357 | `rahmen_entscheidung_grenzen`, `eingriff_notwendig_bedingungen`, `mittelwahl_gelindestes`, `lesarten_verlocken_unterscheiden`, `unschuld_bis_rechtskraft`

namespace AustrianLawLean.StPO.Verfahrensgrundsaetze

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Rolle einer Person im Verfahren. -/
inductive Beteiligung where
  | beschuldigter
  | sonstigerBeteiligter
  /-- Eine Person, die nicht beteiligt, aber von einer Zwangsmaßnahme betroffen ist. -/
  | vonZwangBetroffener
  | unbeteiligt
  deriving DecidableEq, Repr

/-! ## § 3: Wahrheitserforschung (Rechtsprechung zur Belehrung) -/

/-- Die Pflicht des Gerichts zur Belehrung über Rechte nach § 3, soweit sie der Rechtsprechung entspricht: Der **unvertretene** Angeklagte ist auch dort zu
    belehren, wo es nicht ausdrücklich vorgeschrieben ist (RS0096533). Beim **vertretenen** Angeklagten wird die Pflicht erst aktuell, wenn der
    Verteidiger erkennbar versagt (RS0096569): Versagt er nicht erkennbar, ist sie ausgeschlossen; ob er versagt, ist eine Wertung.
    * Die Rechtssätze sind Rechtsprechung zu § 3 und gehen über den Wortlaut hinaus; sie stehen im Gesetz so nicht. -/
def manuduktionspflicht (vertreten : Bool) (verteidigerVersagtErkennbar : Wertung) : Ausgang :=
  if vertreten then vonWertungAusloesend verteidigerVersagtErkennbar else .besteht

/-- Ohne Verteidiger besteht die Pflicht, gleich was über einen Verteidiger angenommen wird; mit Verteidiger hängt sie am erkennbaren Versagen
    (notwendig: ohne Versagen ausgeschlossen). -/
theorem manuduktion_beispiele :
    manuduktionspflicht false .nein = .besteht ∧ manuduktionspflicht false .offen = .besteht ∧
    manuduktionspflicht true .ja = .besteht ∧ manuduktionspflicht true .nein = .ausgeschlossen ∧
    manuduktionspflicht true .offen = .offen := by
  decide

/-- RS0096346: Das Gericht muss entlastende Umstände nicht erst herausholen. Nur wenn der Angeklagte selbst einen entlastenden Umstand vorbringt **und**
    Zeugen dafür erwähnt, ist es verpflichtet, ihn über das Recht zu belehren, sie namhaft zu machen und ihre Einvernahme zu beantragen. In allen anderen
    Fällen besteht diese Pflicht nicht (ausgeschlossen). -/
def belehrungZeugenbenennung (bringtEntlastendesVor erwaehntZeugen : Bool) : Ausgang :=
  if bringtEntlastendesVor && erwaehntZeugen then .besteht else .ausgeschlossen

/-- Die Belehrung über die Zeugenbenennung besteht nur, wenn beides vorliegt. -/
theorem belehrung_zeugen_nur_wenn_beides (a b : Bool) :
    belehrungZeugenbenennung a b = .besteht ↔ (a = true ∧ b = true) := by
  cases a <;> cases b <;> simp [belehrungZeugenbenennung]

/-! ## § 4: Anklagegrundsatz -/

/-- Wer Anklage erhebt: die Staatsanwaltschaft (öffentliche Anklage), der Privatankläger oder der Subsidiarankläger (§§ 71, 72). -/
inductive Anklaeger where
  | staatsanwaltschaft
  | privatankaeger
  | subsidiaranklaeger
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 3 und 4: Gegen den Willen der Staatsanwaltschaft darf ein Strafverfahren nicht geführt werden; die Rechte auf Privatanklage und
    Subsidiaranklage bleiben unberührt. Bei der öffentlichen Anklage ohne Willen der Staatsanwaltschaft ist das Verfahren ausgeschlossen; bei Privat- und
    Subsidiaranklage steht Satz 3 nicht entgegen, was dort gilt, regeln die §§ 71 und 72 (nicht geregelt).
    * @key p4/abs1/satz3
    * @key p4/abs1/satz4 -/
def verfahrenOhneWillenDerStaatsanwaltschaft (anklaeger : Anklaeger) : Ausgang :=
  match anklaeger with
  | .staatsanwaltschaft => .ausgeschlossen
  | .privatankaeger => .nichtGeregelt
  | .subsidiaranklaeger => .nichtGeregelt

/-- Satz 3 verbietet nur das Verfahren auf öffentliche Anklage gegen den Willen der Staatsanwaltschaft; Privat- und Subsidiaranklage bleiben unberührt. -/
theorem anklaegerrechte_unberuehrt :
    verfahrenOhneWillenDerStaatsanwaltschaft .staatsanwaltschaft = .ausgeschlossen ∧
    verfahrenOhneWillenDerStaatsanwaltschaft .privatankaeger = .nichtGeregelt ∧
    verfahrenOhneWillenDerStaatsanwaltschaft .subsidiaranklaeger = .nichtGeregelt := by
  decide

/-- § 4 Abs 1 Satz 1: Die Anklage obliegt der Staatsanwaltschaft, sofern das Gesetz nichts anderes bestimmt (das Gesetz: Privat- und Subsidiaranklage).
    Die Staatsanwaltschaft ist es immer; für die beiden anderen Anklagearten sagt Satz 1 nichts (nicht geregelt).
    * @key p4/abs1/satz1 -/
def anklageObliegt (anklaeger : Anklaeger) : Ausgang :=
  match anklaeger with
  | .staatsanwaltschaft => .besteht
  | _ => .nichtGeregelt

/-- Die Anklage der Staatsanwaltschaft stimmt mit der Befugnis nach § 20 (Modul `StPO.Staatsanwaltschaft`) überein, im Ermittlungs- und im Hauptverfahren; im
    Rechtsmittelverfahren wird keine Anklage mehr erhoben, dort sagt § 20 nichts (nicht geregelt), während § 4 Abs 1 Satz 1 keinen Abschnitt nennt. Für Privat- und
    Subsidiaranklage sagt § 4 Abs 1 Satz 1 nichts (nicht geregelt). -/
theorem anklage_wie_befugnis20 (ab : Verfahrensabschnitt) (z : Ausgang) :
    (ab ≠ .rechtsmittelverfahren → anklageObliegt .staatsanwaltschaft = Staatsanwaltschaft.befugnis20 .staatsanwaltschaft ab .anklageErheben z) ∧
    Staatsanwaltschaft.befugnis20 .staatsanwaltschaft .rechtsmittelverfahren .anklageErheben z = .nichtGeregelt ∧
    anklageObliegt .privatankaeger = .nichtGeregelt ∧ anklageObliegt .subsidiaranklaeger = .nichtGeregelt := by
  refine ⟨?_, rfl, rfl, rfl⟩
  intro h
  cases ab <;> first | exact absurd rfl h | rfl

/-- § 4 Abs 2: Die Einleitung und Durchführung eines Hauptverfahrens setzt eine rechtswirksame Anklage voraus, und in den vom Gesetz vorgesehenen Fällen
    eine Ermächtigung (§ 92). Beides sind notwendige Bedingungen: Fehlt eine, ist das Hauptverfahren ausgeschlossen; sind beide erfüllt, folgt daraus allein nichts
    (nicht geregelt).
    * @key p4/abs2 -/
def hauptverfahrenVoraussetzungen (anklageRechtswirksam ermaechtigungErforderlich ermaechtigungLiegtVor : Bool) : Ausgang :=
  if anklageRechtswirksam = false then .ausgeschlossen
  else if ermaechtigungErforderlich && !ermaechtigungLiegtVor then .ausgeschlossen
  else .nichtGeregelt

/-- Ohne rechtswirksame Anklage oder ohne erforderliche Ermächtigung kein Hauptverfahren; sind die Voraussetzungen erfüllt, sagt Abs 2 nichts mehr. -/
theorem hauptverfahren_voraussetzungen_beispiele :
    hauptverfahrenVoraussetzungen false false false = .ausgeschlossen ∧
    hauptverfahrenVoraussetzungen true true false = .ausgeschlossen ∧
    hauptverfahrenVoraussetzungen true true true = .nichtGeregelt ∧
    hauptverfahrenVoraussetzungen true false false = .nichtGeregelt := by
  decide

/-- Das Verhältnis der Entscheidung zur Anklage (§ 4 Abs 3 Satz 1). -/
inductive Rahmen where
  | imRahmen
  /-- Die Entscheidung überschreitet die Anklage (verboten). -/
  | ueberschreitet
  /-- Die Entscheidung erledigt die Anklage nicht (geboten ist die Erledigung). -/
  | unterschreitet
  | offen
  deriving DecidableEq, Repr

/-- `Rahmen` als flacher Ergebnistyp mit dem Offen-Ausgang `Rahmen.offen`. -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Rahmen :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Rahmen.offen

/-- § 4 Abs 3: Die Entscheidung hat die Anklage zu erledigen und darf sie nicht überschreiten (Satz 1); an eine rechtliche Beurteilung ist das Gericht nicht
    gebunden (Satz 2). Maßgeblich ist die Identität der Tat (RS0098484: Wertung `tatIdentisch`); die rechtliche Beurteilung ändert den Rahmen nicht und ist
    deshalb kein Parameter. Feststehend schlägt offen: Überschreitet die Entscheidung die Tat, ist das ausgeschlossen,
    auch wenn anderes offen ist; ist die Anklage nicht ganz erledigt, ist es ein Unterschreiten.
    * @key p4/abs3/satz1
    * @key p4/abs3/satz2 -/
def rahmenDerEntscheidung (anklageGanzErledigt : Bool) (tatIdentisch : Wertung) : Rahmen :=
  match tatIdentisch with
  | .nein => .ueberschreitet
  | .ja => if anklageGanzErledigt then .imRahmen else .unterschreitet
  | .offen => if anklageGanzErledigt then .offen else .unterschreitet

/-- Grenzfälle: dieselbe Tat und erledigt: im Rahmen; andere Tat: Überschreitung; nicht ganz erledigt: Unterschreitung; offene Identität: offen. -/
theorem rahmen_entscheidung_grenzen :
    rahmenDerEntscheidung true .ja = .imRahmen ∧ rahmenDerEntscheidung true .nein = .ueberschreitet ∧
    rahmenDerEntscheidung false .ja = .unterschreitet ∧ rahmenDerEntscheidung true .offen = .offen ∧
    rahmenDerEntscheidung false .nein = .ueberschreitet ∧ rahmenDerEntscheidung false .offen = .unterschreitet := by
  decide

/-! ## § 5: Gesetz- und Verhältnismäßigkeit -/

/-- § 5 Abs 1 Satz 1: Kriminalpolizei, Staatsanwaltschaft und Gericht dürfen nur soweit in Rechte von Personen eingreifen, als dies gesetzlich ausdrücklich
    vorgesehen **und** zur Aufgabenerfüllung erforderlich ist. Beides sind notwendige Bedingungen: Fehlt eine, ist der Eingriff ausgeschlossen; sind beide
    erfüllt, folgt daraus allein nichts (nicht geregelt: die Befugnisnorm entscheidet).
    * @key p5/abs1/satz1 -/
def eingriffZulaessig (ausdruecklichVorgesehen erforderlich : Bool) : Ausgang :=
  if ausdruecklichVorgesehen && erforderlich then .nichtGeregelt else .ausgeschlossen

/-- Ohne ausdrückliche gesetzliche Grundlage oder ohne Erforderlichkeit ist der Eingriff ausgeschlossen; mit beidem sagt Satz 1 allein nichts. -/
theorem eingriff_notwendig_bedingungen :
    eingriffZulaessig false true = .ausgeschlossen ∧ eingriffZulaessig true false = .ausgeschlossen ∧
    eingriffZulaessig true true = .nichtGeregelt := by
  decide

/-- § 5 Abs 1 Satz 2: Jede Rechtsgutbeeinträchtigung muss in einem angemessenen Verhältnis zum Gewicht der Straftat, zum Grad des Verdachts und zum
    angestrebten Erfolg stehen. Lesart: alle drei Maßstäbe müssen erfüllt sein (Kleene-Und; siehe Spannungen). Ein feststehendes ‚nein‘ schlägt ein
    offenes; sonst ist ‚offen‘, wenn ein Maßstab offen ist.
    * @key p5/abs1/satz2 -/
def verhaeltnismaessigkeit (zumGewichtDerStraftat zumGradDesVerdachts zumAngestrebtenErfolg : Wertung) : Wertung :=
  Wertung.und zumGewichtDerStraftat (Wertung.und zumGradDesVerdachts zumAngestrebtenErfolg)

/-- Ein Maßstab, an dem das Verhältnis fehlt, macht die Beeinträchtigung unverhältnismäßig, auch wenn ein anderer offen ist. -/
theorem verhaeltnis_nein_schlaegt_offen (a b : Wertung) :
    verhaeltnismaessigkeit .nein a b = .nein ∧ verhaeltnismaessigkeit a .nein b = .nein ∧ verhaeltnismaessigkeit a b .nein = .nein := by
  cases a <;> cases b <;> decide

/-- Ein Mittel der Ermittlung oder eine Zwangsmaßnahme (§ 5 Abs 2). -/
structure Mittel where
  /-- Führt das Mittel zum Ziel? -/
  zielfuehrend : Bool
  /-- Wie stark beeinträchtigt es die Rechte der Betroffenen (kleiner = gelinder; geordnete Annahme)? -/
  eingriffsgrad : Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Mittelwahl. -/
inductive Mittelwahl where
  /-- Das Mittel ist zielführend und beeinträchtigt unter allen zielführenden am geringsten. -/
  | gelindestes
  /-- Ein anderes zielführendes Mittel beeinträchtigt weniger. -/
  | nichtGelindestes
  /-- Das Mittel ist nicht zielführend; § 5 Abs 2 Satz 1 betrifft nur zielführende Mittel. -/
  | nichtZielfuehrend
  deriving DecidableEq, Repr

/-- § 5 Abs 2 Satz 1: Unter mehreren zielführenden Ermittlungshandlungen und Zwangsmaßnahmen sind jene zu ergreifen, welche die Rechte der Betroffenen am
    geringsten beeinträchtigen. Das gewählte Mittel `m` ist das gelindeste, wenn kein zielführendes Mittel der Liste weniger beeinträchtigt.
    * @key p5/abs2/satz1 -/
def mittelwahl (alle : List Mittel) (m : Mittel) : Mittelwahl :=
  if m.zielfuehrend = false then .nichtZielfuehrend
  else if alle.any (fun x => x.zielfuehrend && decide (x.eingriffsgrad < m.eingriffsgrad)) then .nichtGelindestes
  else .gelindestes

/-- Das Mittel mit dem geringsten Eingriffsgrad unter den zielführenden ist das gelindeste (auch bei Gleichstand). -/
theorem mittelwahl_gelindestes :
    mittelwahl [⟨true, 2⟩, ⟨true, 5⟩, ⟨false, 0⟩] ⟨true, 2⟩ = .gelindestes ∧
    mittelwahl [⟨true, 2⟩, ⟨true, 2⟩] ⟨true, 2⟩ = .gelindestes := by
  decide

/-- Ein zielführendes Mittel mit stärkerem Eingriff ist nicht das gelindeste, ein nicht zielführendes zählt als Vergleich nicht mit. -/
theorem mittelwahl_nicht_gelindestes :
    mittelwahl [⟨true, 2⟩, ⟨true, 5⟩] ⟨true, 5⟩ = .nichtGelindestes ∧
    mittelwahl [⟨false, 0⟩, ⟨true, 5⟩] ⟨true, 5⟩ = .gelindestes ∧
    mittelwahl [⟨false, 0⟩, ⟨true, 5⟩] ⟨false, 0⟩ = .nichtZielfuehrend := by
  decide

/-- § 5 Abs 3 erster Teil: Es ist unzulässig, Personen zur Begehung von strafbaren Handlungen in einer dem Grundsatz des fairen Verfahrens
    (Art 6 Abs 1 EMRK) widerstreitenden Weise zu verleiten. Die Bestimmung richtet sich nur an Strafverfolgungsorgane (RS0131635); für Privatpersonen
    sagt sie nichts. Ob die Weise dem fairen Verfahren widerstreitet, ist eine Wertung (RS0130354); steht ‚nein‘ fest, sagt der Text nichts (nicht geregelt,
    nie ‚erlaubt‘).
    * @key p5/abs3 -/
def verleitenUnzulaessig (strafverfolgungsorgan : Bool) (widerstreitetFairemVerfahren : Wertung) : Ausgang :=
  if strafverfolgungsorgan then
    match widerstreitetFairemVerfahren with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-- § 5 Abs 3 zweiter Teil: durch heimlich bestellte Personen zu einem Geständnis zu verlocken. Ob auch hier der Widerstreit zum fairen Verfahren
    Voraussetzung ist, ist die Lesart `auchVerlockenQualifiziert` (`ja`: die Wendung gilt auch hier; `nein`: das Verlocken ist ohne weiteres unzulässig;
    `offen`: nicht entschieden). Die heimliche Bestellung und die Strafverfolgungsorgan-Eigenschaft sind Voraussetzung.
    * @key p5/abs3 -/
def verlockenUnzulaessig (strafverfolgungsorgan heimlichBestellt : Bool) (auchVerlockenQualifiziert widerstreitet : Wertung) : Ausgang :=
  if strafverfolgungsorgan && heimlichBestellt then
    match auchVerlockenQualifiziert, widerstreitet with
    | .nein, _ => .ausgeschlossen
    | .ja, .ja => .ausgeschlossen
    | .ja, .nein => .nichtGeregelt
    | .ja, .offen => .offen
    | .offen, .ja => .ausgeschlossen
    | .offen, _ => .offen
  else .nichtGeregelt

/-- Verleiten und Privatpersonen: widerstreitendes Verleiten ist unzulässig, bei Privatpersonen sagt § 5 Abs 3 nichts; ein offener Widerstreit bleibt offen. -/
theorem verleiten_beispiele :
    verleitenUnzulaessig true .ja = .ausgeschlossen ∧ verleitenUnzulaessig true .nein = .nichtGeregelt ∧
    verleitenUnzulaessig true .offen = .offen ∧ verleitenUnzulaessig false .ja = .nichtGeregelt := by
  decide

/-- Steht der Widerstreit zum fairen Verfahren fest, fallen beide Lesarten zusammen: Das Verlocken ist unzulässig. -/
theorem lesarten_verlocken_widerstreit_ja (q : Wertung) :
    verlockenUnzulaessig true true q .ja = .ausgeschlossen := by
  cases q <;> rfl

/-- Die Lesarten gehen auseinander, wenn der Widerstreit nicht feststeht: ohne Qualifikation ist das Verlocken unzulässig, mit ihr sagt der Text nichts;
    ist die Lesart nicht entschieden, bleibt es offen. -/
theorem lesarten_verlocken_unterscheiden :
    verlockenUnzulaessig true true .nein .nein = .ausgeschlossen ∧ verlockenUnzulaessig true true .ja .nein = .nichtGeregelt ∧
    verlockenUnzulaessig true true .offen .nein = .offen ∧ verlockenUnzulaessig true false .nein .nein = .nichtGeregelt := by
  decide

/-! ## §§ 6 und 7: Gehör, Verteidigung, Aussagefreiheit -/

/-- § 6 Abs 1 Satz 1, erster Teil: Der Beschuldigte hat das **Recht**, am gesamten Verfahren mitzuwirken. Das gilt in jedem Verfahrensabschnitt; der
    Abschnitt ist deshalb kein Parameter. Für andere Personen als den Beschuldigten sagt Satz 1 nichts (nicht geregelt). Das Recht aus Art 6 EMRK auf persönliche
    Teilnahme (RS0134712) steht daneben.
    * @key p6/abs1/satz1 -/
def mitwirkungsrecht (b : Beteiligung) : Ausgang :=
  match b with
  | .beschuldigter => .besteht
  | _ => .nichtGeregelt

/-- § 6 Abs 1 Satz 1, zweiter Teil: Der Beschuldigte hat die **Pflicht**, während der Hauptverhandlung anwesend zu sein. Die Pflicht besteht nur im
    Hauptverfahren; für Ermittlungs- und Rechtsmittelverfahren nennt Satz 1 sie nicht (nicht geregelt); für andere Personen als den Beschuldigten ebenso.
    * @key p6/abs1/satz1 -/
def anwesenheitspflicht (b : Beteiligung) (ab : Verfahrensabschnitt) : Ausgang :=
  match b, ab with
  | .beschuldigter, .hauptverfahren => .besteht
  | _, _ => .nichtGeregelt

/-- § 6 Abs 2 Satz 1: Jede am Verfahren beteiligte oder von der Ausübung von Zwangsmaßnahmen betroffene Person hat das Recht auf angemessenes
    rechtliches Gehör und auf Information über Anlass, Zweck und ihre wesentlichen Rechte. Wer weder beteiligt noch betroffen ist, den erfasst Satz 1 nicht
    (nicht geregelt). Die Belehrung des Beschuldigten rechnet `StPO.Rechte` (§ 50).
    * @key p6/abs2/satz1 -/
def rechtAufGehoer (b : Beteiligung) : Ausgang :=
  match b with
  | .unbeteiligt => .nichtGeregelt
  | _ => .besteht

/-- § 6 Abs 2 Satz 2: Der Beschuldigte hat das Recht, alle gegen ihn vorliegenden Verdachtsgründe zu erfahren und vollständige Gelegenheit zu deren
    Beseitigung und zu seiner Rechtfertigung zu erhalten; für andere Personen sagt Satz 2 nichts.
    * @key p6/abs2/satz2 -/
def rechtAufKenntnisDerVerdachtsgruende (b : Beteiligung) : Ausgang :=
  match b with
  | .beschuldigter => .besteht
  | _ => .nichtGeregelt

/-- Rechte der Beteiligten: Gehör für Beteiligte und Betroffene, Kenntnis der Verdachtsgründe nur für den Beschuldigten; der Unbeteiligte ist nicht erfasst. -/
theorem rechte_beteiligte :
    rechtAufGehoer .vonZwangBetroffener = .besteht ∧ rechtAufGehoer .unbeteiligt = .nichtGeregelt ∧
    rechtAufKenntnisDerVerdachtsgruende .beschuldigter = .besteht ∧ rechtAufKenntnisDerVerdachtsgruende .sonstigerBeteiligter = .nichtGeregelt ∧
    anwesenheitspflicht .beschuldigter .hauptverfahren = .besteht ∧ anwesenheitspflicht .beschuldigter .ermittlungsverfahren = .nichtGeregelt := by
  decide

/-- Das Recht auf Mitwirkung hat der Beschuldigte, kein anderer (in jedem Abschnitt, kein Abschnitt als Parameter); die Pflicht zur Anwesenheit trifft den
    Beschuldigten nur im Hauptverfahren. -/
theorem mitwirkung_recht_und_pflicht (b : Beteiligung) (ab : Verfahrensabschnitt) :
    (mitwirkungsrecht b = .besteht ↔ b = .beschuldigter) ∧
    (anwesenheitspflicht b ab = .besteht ↔ (b = .beschuldigter ∧ ab = .hauptverfahren)) := by
  cases b <;> cases ab <;> simp [mitwirkungsrecht, anwesenheitspflicht]

/-- § 7 Abs 1: Der Beschuldigte hat das Recht, sich selbst zu verteidigen und in jeder Lage des Verfahrens den Beistand eines Verteidigers in Anspruch zu
    nehmen; für andere Personen sagt Abs 1 nichts. Das Recht besteht „in jeder Lage des Verfahrens“; der Verfahrensabschnitt ist deshalb kein Parameter.
    * @key p7/abs1 -/
def verteidigerbeistand (b : Beteiligung) : Ausgang :=
  match b with
  | .beschuldigter => .besteht
  | _ => .nichtGeregelt

/-- Wodurch jemand zu Äußerungen veranlasst wird. -/
inductive Einwirkung where
  | zwangsmittel
  | drohung
  | versprechung
  | vorspiegelung
  /-- Eine andere Einwirkung (etwa eine Frage); § 7 Abs 2 Satz 3 nennt sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- § 7 Abs 2 Satz 2: Es steht dem Beschuldigten jederzeit frei, auszusagen oder die Aussage zu verweigern; für andere Personen sagt der Satz nichts. Ob er
    aussagt oder schweigt, ändert die Freistellung nicht (beides steht ihm frei); das Aussageverhalten ist deshalb kein Parameter.
    * @key p7/abs2/satz2 -/
def aussageFreistellung (b : Beteiligung) : Ausgang :=
  match b with
  | .beschuldigter => .besteht
  | _ => .nichtGeregelt

/-- § 7 Abs 2 Satz 1 und 3: Der Beschuldigte darf nicht gezwungen werden, sich selbst zu belasten, und nicht durch Zwangsmittel, Drohungen, Versprechungen oder
    Vorspiegelungen zu Äußerungen genötigt oder bewogen werden. Diese vier Einwirkungen sind ausgeschlossen; für andere Einwirkungen sagt Satz 3 nichts
    (nicht geregelt, nie ‚erlaubt‘).
    * @key p7/abs2/satz1
    * @key p7/abs2/satz3 -/
def aeusserungDurchEinwirkung (e : Einwirkung) : Ausgang :=
  match e with
  | .andere => .nichtGeregelt
  | _ => .ausgeschlossen

/-- Verteidigerbeistand und Aussagefreiheit stehen nur dem Beschuldigten zu: Bei jeder anderen Rolle sagen § 7 Abs 1 und Abs 2 Satz 2 nichts (nicht geregelt). -/
theorem beschuldigtenrechte_nur_beschuldigter (b : Beteiligung) :
    (verteidigerbeistand b = .besteht ↔ b = .beschuldigter) ∧ (aussageFreistellung b = .besteht ↔ b = .beschuldigter) ∧
    (b ≠ .beschuldigter → verteidigerbeistand b = .nichtGeregelt ∧ aussageFreistellung b = .nichtGeregelt) := by
  cases b <;> simp [verteidigerbeistand, aussageFreistellung]

/-- Brücke zu `StPO.Rechte`: Das Recht auf einen Verteidiger (§ 7 Abs 1) und die Aussagefreiheit (§ 7 Abs 2 Satz 2) stehen als Ziffern 2 und 4 in § 49 Abs 1
    (`Rechte.Beschuldigtenrecht.verteidigerWaehlen`, `Rechte.Beschuldigtenrecht.aussagefreiheitUndKontakt`) und werden dort in den §§ 58, 59 und 164 ausgeführt.
    Nach der Einlieferung ist die Beiziehung eines Verteidigers nach § 59 zu ermöglichen (`Rechte.verteidigerZuErmoeglichen`); das widerspricht dem Recht aus § 7
    Abs 1 nicht, es führt es aus. Ein Widerspruch zwischen den beiden Modulen besteht nicht; § 49 ist dort nur eine Aufzählung der Rechte mit ihren Verweisen. -/
theorem verteidigerbeistand_wie_rechte (a : AustrianLawLean.StPO.Rechte.Anhaltung)
    (h1 : a.eingeliefert = true) (h2 : a.ohneVerteidiger = true) (h3 : a.festgenommenOderVorgefuehrt = true) :
    verteidigerbeistand .beschuldigter = .besteht ∧ aussageFreistellung .beschuldigter = .besteht ∧
    AustrianLawLean.StPO.Rechte.Beschuldigtenrecht.verteidigerWaehlen ∈ AustrianLawLean.StPO.Rechte.Beschuldigtenrecht.alle ∧
    AustrianLawLean.StPO.Rechte.Beschuldigtenrecht.aussagefreiheitUndKontakt ∈ AustrianLawLean.StPO.Rechte.Beschuldigtenrecht.alle ∧
    AustrianLawLean.StPO.Rechte.Beschuldigtenrecht.verweis .verteidigerWaehlen = [58, 61, 62] ∧
    AustrianLawLean.StPO.Rechte.verteidigerZuErmoeglichen a = true := by
  refine ⟨rfl, rfl, by decide, by decide, rfl, ?_⟩
  exact AustrianLawLean.StPO.Rechte.nach_einlieferung_immer_zu_ermoeglichen a h1 h3 h2

/-- Vier Einwirkungen sind ausgeschlossen, andere nicht ausgeschlossen. -/
theorem einwirkung_ausgeschlossen :
    aeusserungDurchEinwirkung .zwangsmittel = .ausgeschlossen ∧ aeusserungDurchEinwirkung .drohung = .ausgeschlossen ∧
    aeusserungDurchEinwirkung .versprechung = .ausgeschlossen ∧ aeusserungDurchEinwirkung .vorspiegelung = .ausgeschlossen ∧
    aeusserungDurchEinwirkung .andere = .nichtGeregelt := by
  decide

/-- RS0120768: Eine Verurteilung ausschließlich oder hauptsächlich auf das Schweigen zu stützen, ist unvereinbar mit dem Recht zu schweigen
    (ausgeschlossen). Schlussfolgerungen aus dem Schweigen setzen voraus, dass die belastenden Beweise nach einer Erklärung durch den Angeklagten rufen
    (notwendige Bedingung: sonst ausgeschlossen; sind sie erfüllt, folgt daraus allein nichts).
    * Rechtsprechung zu § 7 Abs 2; geht über den Wortlaut hinaus. -/
def schluesseAusSchweigen (stuetztVerurteilungAusschliesslichOderHauptsaechlich : Bool) (beweiseRufenNachErklaerung : Wertung) : Ausgang :=
  if stuetztVerurteilungAusschliesslichOderHauptsaechlich then .ausgeschlossen
  else vonWertungNotwendig beweiseRufenNachErklaerung

/-- Beispiele zu RS0120768. -/
theorem schluesse_aus_schweigen_beispiele :
    schluesseAusSchweigen true .ja = .ausgeschlossen ∧ schluesseAusSchweigen false .nein = .ausgeschlossen ∧
    schluesseAusSchweigen false .ja = .nichtGeregelt ∧ schluesseAusSchweigen false .offen = .offen := by
  decide

/-! ## § 8: Unschuldsvermutung -/

/-- Der Stand der Verurteilung. -/
inductive Verurteilung where
  | keine
  | nichtRechtskraeftig
  | rechtskraeftig
  deriving DecidableEq, Repr

/-- § 8: Jede Person gilt bis zu ihrer rechtskräftigen Verurteilung als unschuldig. Ohne rechtskräftige Verurteilung gilt sie als unschuldig; danach sagt
    § 8 nichts (nicht geregelt, nicht ‚schuldig‘).
    * @key p8/t1 -/
def giltAlsUnschuldig (v : Verurteilung) : Ausgang :=
  match v with
  | .rechtskraeftig => .nichtGeregelt
  | _ => .besteht

/-- Bis zur Rechtskraft besteht die Vermutung, auch bei einem nicht rechtskräftigen Urteil; ab Rechtskraft sagt § 8 nichts. -/
theorem unschuld_bis_rechtskraft :
    giltAlsUnschuldig .keine = .besteht ∧ giltAlsUnschuldig .nichtRechtskraeftig = .besteht ∧
    giltAlsUnschuldig .rechtskraeftig = .nichtGeregelt := by
  decide

/-- Woran die Strafbemessung als Tatsache anknüpft (RS0132357). -/
inductive Anknuepfung where
  | tatDesAngefochtenenUrteils
  | tatEinesRechtskraeftigenSchuldspruchs
  | andereTat
  deriving DecidableEq, Repr

/-- RS0132357: Die Unschuldsvermutung ist verletzt, wenn das Gericht bei der Strafbemessung auf die Begehung einer Straftat als tatsächlichen Anknüpfungspunkt
    abstellt, die nicht Gegenstand des angefochtenen Urteils oder eines sonstigen rechtskräftigen Schuldspruchs ist (ausgeschlossen); bei den beiden anderen
    Anknüpfungen sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 8; geht über den Wortlaut hinaus. -/
def unschuldsvermutungBeiStrafbemessung (a : Anknuepfung) : Ausgang :=
  match a with
  | .andereTat => .ausgeschlossen
  | _ => .nichtGeregelt

/-- Eine andere, nicht abgeurteilte Tat darf bei der Strafbemessung nicht zum Anknüpfungspunkt werden. -/
theorem strafbemessung_andere_tat :
    unschuldsvermutungBeiStrafbemessung .andereTat = .ausgeschlossen ∧
    unschuldsvermutungBeiStrafbemessung .tatEinesRechtskraeftigenSchuldspruchs = .nichtGeregelt := by
  decide

/-! ## § 9: Beschleunigungsgebot -/

/-- Der Maßstab der Beschleunigung. -/
inductive Beschleunigung where
  /-- Beendigung innerhalb angemessener Frist, zügig und ohne unnötige Verzögerung (Abs 1). -/
  | angemessenFristUndZuegig
  /-- Besondere Beschleunigung (Abs 2 Satz 1). -/
  | besondere
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 2 und Abs 2 Satz 1: Das Verfahren ist stets zügig und ohne unnötige Verzögerung durchzuführen; Verfahren, in denen ein Beschuldigter in Haft
    gehalten wird, sind mit besonderer Beschleunigung zu führen.
    * @key p9/abs1/satz2
    * @key p9/abs2/satz1 -/
def beschleunigung (inHaft : Bool) : Beschleunigung :=
  if inHaft then .besondere else .angemessenFristUndZuegig

/-- § 9 Abs 2 Satz 2: Jeder verhaftete Beschuldigte hat Anspruch auf ehest mögliche Urteilsfällung oder Enthaftung während des Verfahrens; wer nicht verhaftet
    ist (oder nicht Beschuldigter), den erfasst Satz 2 nicht (nicht geregelt).
    * @key p9/abs2/satz2 -/
def anspruchUrteilOderEnthaftung (b : Beteiligung) (verhaftet : Bool) : Ausgang :=
  match b, verhaftet with
  | .beschuldigter, true => .besteht
  | _, _ => .nichtGeregelt

/-- § 9 Abs 1 Satz 1: Jeder Beschuldigte hat Anspruch auf Beendigung des Verfahrens innerhalb angemessener Frist. Ob die Dauer angemessen war, ist eine Wertung
    (der Text nennt keine Zahl); ist sie es nicht, ist der Anspruch verletzt. Für andere Personen sagt Satz 1 nichts.
    * @key p9/abs1/satz1 -/
def beschleunigungVerletzt (b : Beteiligung) (dauerAngemessen : Wertung) : Ausgang :=
  match b with
  | .beschuldigter => vonWertungAusloesend (Wertung.nicht dauerAngemessen)
  | _ => .nichtGeregelt

/-- Haft zieht die besondere Beschleunigung nach sich; ein verhafteter Beschuldigter hat Anspruch auf Urteil oder Enthaftung, ein nicht verhafteter nicht (nicht
    geregelt); eine angemessene Dauer verletzt den Anspruch nicht, eine unangemessene ja. -/
theorem beschleunigung_beispiele :
    beschleunigung true = .besondere ∧ beschleunigung false = .angemessenFristUndZuegig ∧
    anspruchUrteilOderEnthaftung .beschuldigter true = .besteht ∧ anspruchUrteilOderEnthaftung .beschuldigter false = .nichtGeregelt ∧
    beschleunigungVerletzt .beschuldigter .nein = .besteht ∧ beschleunigungVerletzt .beschuldigter .ja = .ausgeschlossen ∧
    beschleunigungVerletzt .beschuldigter .offen = .offen := by
  decide

/-! ## § 10: Beteiligung der Opfer -/

/-- § 10 Abs 1: Opfer von Straftaten sind nach Maßgabe des 4. Hauptstückes berechtigt, sich am Strafverfahren zu beteiligen. Wer Opfer ist, rechnet
    `StPO.Rechte.istOpfer` (§ 65 Z 1); ist die Person kein Opfer, sagt Abs 1 nichts (nicht geregelt). Der Umfang der Beteiligung (‚nach Maßgabe‘) steht in
    den §§ 66 und 67 und in `StPO.Rechte`.
    * @key p10/abs1 -/
def opferBeteiligungsberechtigt (b : AustrianLawLean.StPO.Rechte.Betroffener) : Ausgang :=
  if AustrianLawLean.StPO.Rechte.istOpfer b then .besteht else .nichtGeregelt

/-- Entfaltet die Definition (kein eigener Rechtssatz): Die Beteiligungsberechtigung des § 10 Abs 1 besteht genau dann, wenn `StPO.Rechte.istOpfer` die Person
    als Opfer ausweist. -/
theorem opfer_beteiligung_entfaltet (b : AustrianLawLean.StPO.Rechte.Betroffener) :
    opferBeteiligungsberechtigt b = .besteht ↔ AustrianLawLean.StPO.Rechte.istOpfer b = true := by
  unfold opferBeteiligungsberechtigt
  split <;> simp_all

/-- Brücke zu `StPO.Rechte` (§§ 66, 67): Wer nach § 10 Abs 1 nicht beteiligungsberechtigt ist (kein Opfer), hat keines der Rechte aus §§ 66 und 67. -/
theorem opfer_ohne_beteiligung_ohne_rechte (b : AustrianLawLean.StPO.Rechte.Betroffener) (h : opferBeteiligungsberechtigt b ≠ .besteht)
    (r : AustrianLawLean.StPO.Rechte.Recht) : AustrianLawLean.StPO.Rechte.hatRecht b r = false := by
  apply AustrianLawLean.StPO.Rechte.kein_opfer_keine_rechte
  cases hb : AustrianLawLean.StPO.Rechte.istOpfer b
  · rfl
  · exact absurd ((opfer_beteiligung_entfaltet b).2 hb) h

/-- Brücke zu `StPO.Rechte` (§ 65 Z 2, RS0130256): Wer Privatbeteiligter ist, ist nach § 10 Abs 1 beteiligungsberechtigt. -/
theorem privatbeteiligte_beteiligungsberechtigt (b : AustrianLawLean.StPO.Rechte.Betroffener)
    (h : AustrianLawLean.StPO.Rechte.istPrivatbeteiligter b = true) : opferBeteiligungsberechtigt b = .besteht :=
  (opfer_beteiligung_entfaltet b).2 (AustrianLawLean.StPO.Rechte.privatbeteiligt_nur_wenn_opfer b h)

end AustrianLawLean.StPO.Verfahrensgrundsaetze
