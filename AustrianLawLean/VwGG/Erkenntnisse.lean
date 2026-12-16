import AustrianLawLean.VwGG.AufschiebendeWirkung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Erkenntnisse, Wiederaufnahme und Wiedereinsetzung (§§ 42 bis 46 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 42 (`NOR40148077`), § 42a (`NOR40148139`), § 43 (`NOR40228875`), § 44 (`NOR40254655`), § 45 (`NOR40228876`), § 46 (`NOR40235525`).

Zitate:
* **§ 42 VwGG:**
  * § 42 Abs 1 Satz 1: „Der Verwaltungsgerichtshof hat alle Rechtssachen, soweit in diesem Bundesgesetz nicht anderes bestimmt ist, mit Erkenntnis zu erledigen.“
  * § 42 Abs 1 Satz 2: „Mit dem Erkenntnis ist entweder die Revision als unbegründet abzuweisen, das angefochtene Erkenntnis oder der angefochtene Beschluss aufzuheben oder in der Sache selbst zu entscheiden.“
  * § 42 Abs 2 Satz 1: „Das angefochtene Erkenntnis oder der angefochtene Beschluss ist aufzuheben“
  * § 42 Abs 2 Z 1: „wegen Rechtswidrigkeit seines Inhaltes,“
  * § 42 Abs 2 Z 2: „wegen Rechtswidrigkeit infolge Unzuständigkeit des Verwaltungsgerichtes,“
  * § 42 Abs 2 Z 3 Satz 1: „wegen Rechtswidrigkeit infolge Verletzung von Verfahrensvorschriften, und zwar weil“
  * § 42 Abs 2 Z 3 lit a: „der Sachverhalt vom Verwaltungsgericht in einem wesentlichen Punkt aktenwidrig angenommen wurde oder“
  * § 42 Abs 2 Z 3 lit b: „der Sachverhalt in einem wesentlichen Punkt einer Ergänzung bedarf oder“
  * § 42 Abs 2 Z 3 lit c: „das Verwaltungsgericht bei Einhaltung der verletzten Verfahrensvorschriften zu einem anderen Erkenntnis oder Beschluss hätte kommen können.“
  * § 42 Abs 3: „Durch die Aufhebung des angefochtenen Erkenntnisses oder Beschlusses gemäß Abs. 2 tritt die Rechtssache in die Lage zurück, in der sie sich vor Erlassung des angefochtenen Erkenntnisses bzw. Beschlusses befunden hat.“
  * § 42 Abs 4 Satz 1: „Der Verwaltungsgerichtshof kann in der Sache selbst entscheiden, wenn sie entscheidungsreif ist und die Entscheidung in der Sache selbst im Interesse der Einfachheit, Zweckmäßigkeit und Kostenersparnis liegt.“
  * § 42 Abs 4 Satz 2: „In diesem Fall hat er den maßgeblichen Sachverhalt festzustellen und kann zu diesem Zweck auch das Verwaltungsgericht mit der Ergänzung des Ermittlungsverfahrens beauftragen.“
* **§ 42a VwGG:**
  * § 42a: „Ist das Verwaltungsgericht seiner Entscheidungspflicht nicht nachgekommen, so hat ihm der Verwaltungsgerichtshof aufzutragen, das Erkenntnis oder den Beschluss innerhalb einer von ihm festzusetzenden angemessenen Frist nachzuholen.“
* **§ 43 VwGG:**
  * § 43 Abs 1: „Die Erkenntnisse sind im Namen der Republik zu verkünden und auszufertigen.“
  * § 43 Abs 2 Satz 1: „Jedes Erkenntnis ist zu begründen.“
  * § 43 Abs 2 Satz 2: „Soweit die Rechtsfrage durch die bisherige Rechtsprechung klargestellt ist, genügt es, diese anzuführen.“
  * § 43 Abs 3 Satz 1: „Das Erkenntnis ist vom Vorsitzenden/von der Vorsitzenden des Senates und vom Schriftführer/von der Schriftführerin durch ihre Unterschriften zu beurkunden; wurde das Erkenntnis elektronisch erstellt, kann an die Stelle dieser Unterschriften ein Verfahren zum Nachweis der Identität (§ 2 Z 1 E-GovG) des Vorsitzenden/der Vorsitzenden des Senates und des Schriftführers/der Schriftführerin sowie der Authentizität (§ 2 Z 5 E-GovG) des Erkenntnisses treten.“
  * § 43 Abs 3 Satz 2: „Die näheren Regelungen werden in der Geschäftsordnung (§ 19) getroffen.“
  * § 43 Abs 3a Satz 1: „Die schriftlichen Ausfertigungen der Erkenntnisse beglaubigt die Kanzlei unter Wiedergabe des Namens des Vorsitzenden/der Vorsitzenden und des Schriftführers/der Schriftführerin mit dem Vermerk … Für die Richtigkeit der Ausfertigung … .“
  * § 43 Abs 3a Satz 2: „Ausfertigungen in Form von elektronischen Dokumenten müssen mit einer Amtssignatur (§ 19 E-GovG) versehen sein; Ausfertigungen in Form von Ausdrucken von mit einer Amtssignatur versehenen elektronischen Dokumenten oder von Kopien solcher Ausdrucke brauchen keine weiteren Voraussetzungen zu erfüllen.“
  * § 43 Abs 4: „Hat eine Verhandlung stattgefunden, so hat in der Regel der Vorsitzende das Erkenntnis mit den wesentlichen Entscheidungsgründen sogleich zu verkünden.“
  * § 43 Abs 5 Satz 1: „Die Verkündung des Erkenntnisses entfällt, wenn sich die Parteien vorzeitig entfernt haben bzw. wenn sie sich an einer unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchgeführten Verhandlung nicht mehr beteiligen oder wenn die Beratung vertagt werden muss.“
  * § 43 Abs 5 Satz 2: „In diesen Fällen wird das Erkenntnis den Parteien nur in schriftlicher Ausfertigung zugestellt.“
  * § 43 Abs 6: „Eine schriftliche Ausfertigung des Erkenntnisses ist auch den Parteien zuzustellen, denen es verkündet wurde.“
  * § 43 Abs 7: „Schreib- oder Rechenfehler oder andere offenbar auf einem Versehen beruhende Unrichtigkeiten im Erkenntnis können jederzeit von Amts wegen berichtigt werden.“
  * § 43 Abs 8 Satz 1: „Zur Herstellung der für die Kenntnis durch jedermann bestimmten Ausdrucke (Speicherungen auf Datenträgern) sind personenbezogene Daten im Erkenntnis nur so weit unkenntlich zu machen, als es die berechtigten Interessen der Parteien an der Geheimhaltung dieser Daten gebieten (wie etwa Umstände des Privat- und Familienlebens, Steuergeheimnis), ohne hiedurch die Verständlichkeit des Erkenntnisses zu beeinträchtigen.“
  * § 43 Abs 8 Satz 2: „Die Anordnungen hiefür hat der erkennende Senat, in Fällen des § 14 Abs. 2 der Berichter zu beschließen.“
  * § 43 Abs 9: „Die Abs. 2 bis 8 sind auf Beschlüsse sinngemäß anzuwenden.“
* **§ 44 VwGG:**
  * § 44 Abs 1: „Im Fall des § 29 ist eine schriftliche Ausfertigung des Erkenntnisses oder Beschlusses auch dem zuständigen Bundesminister bzw. der Landesregierung zuzustellen.“
  * § 44 Abs 2: „Hat ein Verwaltungsgericht dem Verwaltungsgerichtshof gemäß § 34 Abs. 3 VwGVG die Aussetzung eines Verfahrens mitgeteilt, ist eine Ausfertigung des Erkenntnisses oder Beschlusses in der vom Verwaltungsgericht bezeichneten Rechtssache auch dem Verwaltungsgericht zuzustellen.“
* **§ 45 VwGG:**
  * § 45 Abs 1 Satz 1: „Die Wiederaufnahme eines durch Erkenntnis oder Beschluss abgeschlossenen Verfahrens ist auf Antrag einer Partei zu bewilligen, wenn“
  * § 45 Abs 1 Z 1: „das Erkenntnis oder der Beschluss durch eine gerichtlich strafbare Handlung herbeigeführt oder sonstwie erschlichen worden ist oder“
  * § 45 Abs 1 Z 2: „das Erkenntnis oder der Beschluss auf einer nicht von der Partei verschuldeten irrigen Annahme der Versäumung einer in diesem Bundesgesetz vorgesehenen Frist beruht oder“
  * § 45 Abs 1 Z 3: „nachträglich eine rechtskräftige gerichtliche Entscheidung bekannt wird, die in dem Verfahren vor dem Verwaltungsgerichtshof die Einwendung der entschiedenen Sache begründet hätte, oder“
  * § 45 Abs 1 Z 4: „im Verfahren vor dem Gerichtshof den Vorschriften über das Parteiengehör nicht entsprochen wurde und anzunehmen ist, dass sonst das Erkenntnis oder der Beschluss anders gelautet hätte oder“
  * § 45 Abs 1 Z 5: „das Verfahren vor dem Gerichtshof wegen Klaglosstellung oder wegen einer durch Klaglosstellung veranlassten Zurückziehung der Revision eingestellt wurde und der Grund für die Klaglosstellung nachträglich weggefallen ist.“
  * § 45 Abs 2: „Der Antrag ist beim Verwaltungsgerichtshof binnen zwei Wochen von dem Tag, an dem der Antragsteller von dem Wiederaufnahmegrund Kenntnis erlangt hat, jedoch spätestens binnen drei Jahren nach der Zustellung des Erkenntnisses oder des Beschlusses zu stellen.“
  * § 45 Abs 3: „Über den Antrag ist mit Beschluss zu entscheiden.“
  * § 45 Abs 4: „Wenn der Verwaltungsgerichtshof in der Sache selbst entschieden hatte, gilt für die Wiederaufnahme § 69 AVG sinngemäß.“
  * § 45 Abs 5: „Auf Beschlüsse der Verwaltungsgerichte gemäß den §§ 30a Abs. 1 und 30b Abs. 3 sind die Abs. 1 bis 4 mit der Maßgabe sinngemäß anzuwenden, dass der Antrag beim Verwaltungsgericht zu stellen und über ihn vom Verwaltungsgericht zu entscheiden ist.“
  * § 45 Abs 6: „In Verfahrenshilfesachen (§ 61) ist die Wiederaufnahme des Verfahrens nicht zulässig.“
* **§ 46 VwGG:**
  * § 46 Abs 1 Satz 1: „Wenn eine Partei durch ein unvorhergesehenes oder unabwendbares Ereignis – so dadurch, dass sie von einer Zustellung ohne ihr Verschulden keine Kenntnis erlangt hat – eine Frist versäumt und dadurch einen Rechtsnachteil erleidet, so ist dieser Partei auf Antrag die Wiedereinsetzung in den vorigen Stand zu bewilligen.“
  * § 46 Abs 1 Satz 2: „Dass der Partei ein Verschulden an der Versäumung zur Last liegt, hindert die Bewilligung der Wiedereinsetzung nicht, wenn es sich nur um einen minderen Grad des Versehens handelt.“
  * § 46 Abs 2: „Die Wiedereinsetzung in den vorigen Stand wegen Versäumung der Revisionsfrist und der Frist zur Stellung eines Vorlageantrages ist auch dann zu bewilligen, wenn die Frist versäumt wurde, weil das anzufechtende Erkenntnis, der anzufechtende Beschluss oder die anzufechtende Revisionsvorentscheidung fälschlich einen Rechtsbehelf eingeräumt und die Partei den Rechtsbehelf ergriffen hat oder keine Belehrung zur Erhebung einer Revision oder zur Stellung eines Vorlageantrages, keine Frist zur Erhebung einer Revision oder zur Stellung eines Vorlageantrages oder die Angabe enthält, dass kein Rechtsbehelf zulässig sei.“
  * § 46 Abs 3 Satz 1: „In den Fällen des Abs. 1 ist der Antrag auf Wiedereinsetzung binnen zwei Wochen nach dem Wegfall des Hindernisses zu stellen und zwar bis zur Vorlage der Revision beim Verwaltungsgericht und ab Vorlage der Revision beim Verwaltungsgerichtshof; ein ab Vorlage der Revision vor Zustellung der Mitteilung über deren Vorlage an den Verwaltungsgerichtshof beim Verwaltungsgericht gestellter Antrag gilt als beim Verwaltungsgerichtshof gestellt und ist diesem unverzüglich vorzulegen.“
  * § 46 Abs 3 Satz 2: „In den Fällen des Abs. 2 ist der Antrag binnen zwei Wochen“
  * § 46 Abs 3 Z 1: „nach Zustellung eines Bescheides oder einer gerichtlichen Entscheidung, der bzw. die den Rechtsbehelf als unzulässig zurückgewiesen hat, bzw.“
  * § 46 Abs 3 Z 2: „nach dem Zeitpunkt, in dem die Partei von der Zulässigkeit der Erhebung der Revision bzw. der Stellung eines Antrages auf Vorlage Kenntnis erlangt hat,“
  * § 46 Abs 3 Schlussteil Satz 1: „beim Verwaltungsgericht zu stellen.“
  * § 46 Abs 3 Schlussteil Satz 2: „Die versäumte Handlung ist gleichzeitig nachzuholen.“
  * § 46 Abs 4 Satz 1: „Bis zur Vorlage der Revision hat über den Antrag das Verwaltungsgericht zu entscheiden.“
  * § 46 Abs 4 Satz 2: „Ab Vorlage der Revision hat über den Antrag der Verwaltungsgerichtshof durch Beschluss zu entscheiden.“
  * § 46 Abs 4 Satz 3: „Das Verwaltungsgericht oder der Verwaltungsgerichtshof können dem Antrag auf Wiedereinsetzung die aufschiebende Wirkung zuerkennen.“
  * § 46 Abs 5: „Durch die Bewilligung der Wiedereinsetzung tritt das Verfahren in die Lage zurück, in der es sich vor dem Eintritt der Versäumung befunden hat.“
  * § 46 Abs 6: „Gegen die Versäumung der Frist zur Stellung des Wiedereinsetzungsantrages findet keine Wiedereinsetzung statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 42 (5 Treffer), § 42a (0), § 43 (1), § 44 (0), § 45 (0), § 46 (0); 0 Treffer heißt nur, dass unter der Norm „VwGG §42a“ usw. im RIS (Justiz) nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH (zu § 45 und § 46 gibt es dort umfangreiche Rechtsprechung, die hier fehlt). Rechtssätze im Wortlaut (alle OGH, zu den zivilrechtlichen Folgen):
* § 42, OGH **RS0082023** (`ECLI:AT:OGH0002:1956:RS0082023`, 1Ob337/56; 7Ob370/57; 7Ob406/57; 4Ob516/96; 5Ob231/98a; 2Ob277/08m; 2009-10-15): »Das aufhebende Erkenntnis des VwGH wirkt ex tunc.« Gelesen: Das aufhebende Erkenntnis wirkt ex tunc. Das Modell bildet nur den Wortlaut des Abs 3 ab (Rückversetzung der Rechtssache in die Lage vor dem aufgehobenen Erkenntnis, `lageNachAufhebung`), nicht die zivilrechtlichen Folgen.
* § 42, OGH **RS0102896** (`ECLI:AT:OGH0002:1996:RS0102896`, 4Ob516/96; 5Ob231/98a; 2Ob277/08m; 3Ob219/14y; 1Ob101/21s; 2021-12-14): »Die ex-tunc-Wirkung des VwGH-Erkenntnisses hat zur Folge, dass der Rechtszustand zwischen der Erlassung des Bescheides und seiner Aufhebung durch den Verwaltungsgerichtshof im Nachhinein so zu betrachten ist, als ob der angefochtene Bescheid von Anfang an nicht erlassen worden wäre. Damit ist aber der Titel für die auf Grund des aufgehobenen Enteignungsbescheides vorgenommenen Grundbuchseintragungen weggefallen, auch wenn der Kläger die ihm seinerzeit zuerkannten Entschädigungsbeträge noch nicht zurückgezahlt hat, da für ein Zug-um-Zug-Begehren kein Platz ist. Die (allfällige) Pflicht zur Rückzahlung der Enteignungsentschädigung steht in keinem synallagmatischen Verhältnis zum Löschungsbegehren.« Gelesen: Die ex-tunc-Wirkung lässt den Titel für darauf beruhende Eintragungen wegfallen. Das ist eine Folgerung des Zivilrechts aus Abs 3, hier nicht modelliert.
* § 43, OGH **RS0132058** (`ECLI:AT:OGH0002:2018:RS0132058`, 1Ob22/18v; 14Os103/02; 12Ns29/18p; 8Ob140/05d; 12Ns10/19w; 12Os148/19k; 5Ob158/18y; 11Ns59/22y; 11Ns110/23z; 11Ns12/24i; 2024-02-27): »Bei den Anordnungen über die Anonymisierung von Entscheidungen des Obersten Gerichtshofs nach § 15 Abs 5 OGHG bzw des Verwaltungsgerichtshofs nach § 43 Abs 8 VwGG handelt es sich um Akte der rechtsprechenden Tätigkeit, die vom jeweiligen Senat im Rahmen der Entscheidungsfindung ausgeübt werden und daher nicht losgelöst von der Beschlussfassung in der Sache zu sehen sind, und nicht um eine Aufgabe der Justizverwaltung. Wie aus der Sach­entscheidung eines Höchstgerichts selbst, können daher auch aus den mit deren Anonymisierung zusammenhängenden Fragen im Lichte des § 2 Abs 3 AHG keine Ersatzansprüche abgeleitet werden.« Gelesen: Die Anordnungen zur Anonymisierung nach § 43 Abs 8 sind Akte der rechtsprechenden Tätigkeit des Senats, keine Justizverwaltung, und lösen keine Amtshaftung aus. Zu `anordnendesOrgan` (der erkennende Senat ordnet an): Der Rechtssatz stützt, dass die Anordnung beim Senat liegt; die Amtshaftungsfrage ist nicht modelliert.
Gelesen und nicht übernommen: RS0038796, RS0036853 und RS0038789 (§ 42; Anwendungsfälle der ex-tunc-Wirkung bei Grundverkehr, Betriebsrat und Verwalter, ohne Aussage zum Wortlaut).

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Verletzung von Verfahrensvorschriften (§ 42 Abs 2 Z 3):** Der Satz nennt als Aufhebungsgrund die „Verletzung von Verfahrensvorschriften, und zwar weil“ (lit a bis c, mit „oder“ verbunden). Ob die Verletzung außer lit a bis c noch eigens vorliegen muss, ist offen; das Modell rechnet nur lit a oder lit b oder lit c (`aufhebungsgrund`).
* **Abweisung ist das Gegenstück (§ 42 Abs 1 Satz 2):** „Mit dem Erkenntnis ist entweder die Revision als unbegründet abzuweisen, das angefochtene Erkenntnis oder der angefochtene Beschluss aufzuheben oder in der Sache selbst zu entscheiden.“ Der Text sagt nicht, dass genau dann abzuweisen ist, wenn kein Aufhebungsgrund des Abs 2 vorliegt; das Modell liest es so (`erkenntnisart`), als Annahme.
* **Sachentscheidung nach Ermessen (§ 42 Abs 4):** „Kann“ in der Sache selbst entscheiden, wenn entscheidungsreif und im Interesse von Einfachheit, Zweckmäßigkeit und Kostenersparnis. Das Modell trennt Rechtslage (`sachentscheidungZulaessig`) und Wahl des Gerichts (`erkenntnisart` mit der Wahl des Gerichts als Eingabe).
* **Höheres Verschulden (§ 46 Abs 1 Satz 2):** Der Satz sagt, ein Verschulden hindere die Wiedereinsetzung nicht, wenn es ein minderer Grad des Versehens ist. Ob ein höherer Grad sie hindert, sagt er nicht; das Modell lässt es offen (`verschuldenHindertNicht`).
* **Unkenntlichmachung gegen Verständlichkeit (§ 43 Abs 8 Satz 1):** Geheimhaltungsinteressen gebieten nur so weit, „ohne hiedurch die Verständlichkeit des Erkenntnisses zu beeinträchtigen“; wenn beides zugleich zutrifft, gibt der Text keinen Vorrang (Ausgang `kollision` in `anonymisierung`).
* **Antrag bei der falschen Stelle (§ 46 Abs 3 Satz 1):** Der Satz regelt den Antrag, der ab Vorlage vor Zustellung der Mitteilung beim Verwaltungsgericht gestellt wird (gilt als beim Verwaltungsgerichtshof gestellt); über andere falsch adressierte Anträge sagt er nichts (`none`).

## Befunde

* **Aufhebungsgründe (`aufhebungsgrund_faelle`):** Ein feststehender Grund genügt, auch wenn die anderen offen sind; sind alle verneint, ist nicht aufzuheben.
* **Art des Erkenntnisses (`erkenntnisart_faelle`, `erkenntnisart_monoton`):** Ohne Aufhebungsgrund Abweisung; mit Aufhebungsgrund Aufhebung, oder Entscheidung in der Sache, wenn das Gericht sie wählt und sie zulässig ist (entscheidungsreif und im Interesse der Verfahrensökonomie); wählt es sie ohne die Voraussetzungen, bleibt es bei der Aufhebung (`erkenntnisart_sachentscheidung_regel`).
* **Rückversetzung (`lageNachAufhebung`):** Nur die Aufhebung versetzt die Rechtssache in die Lage vor dem angefochtenen Erkenntnis; für die übrigen Ausgänge sagt Abs 3 nichts.
* **Ausfertigung (`ausfertigungFormgerecht_faelle`):** Im Namen der Republik; schriftlich beglaubigt von der Kanzlei, elektronisch mit Amtssignatur; Ausdrucke signierter Dokumente und Kopien davon brauchen nichts weiter. **Beurkundung (`beurkundung_faelle`):** Unterschriften oder bei elektronischer Erstellung das Nachweisverfahren.
* **Begründung (`begruendungGenuegt_faelle`):** Volle Begründung genügt; die Anführung der Rechtsprechung genügt nur, soweit die Rechtsfrage geklärt ist (Wertung); feststehend fehlende Begründung und fehlende Anführung ergeben „nein“.
* **Verkündung (`bekanntgabe_faelle`):** Nach einer Verhandlung in der Regel Verkündung und Zustellung; entfällt die Verkündung, nur Zustellung; ohne Verhandlung regeln Abs 4 und 5 nichts.
* **Berichtigung (`berichtigung_jederzeit`):** Ohne Frist, nur an die Wertung „offenbares Versehen“ gebunden.
* **Anonymisierung (`anonymisierung_faelle`):** Unkenntlich zu machen, wenn berechtigte Interessen es gebieten und die Verständlichkeit nicht leidet; ohne berechtigtes Interesse nicht; bei beidem Kollision.
* **Zustellung an weitere Stellen (`zustellungAn_faelle`):** Im Fall des § 29 auch an den Bundesminister bzw. die Landesregierung, bei mitgeteilter Aussetzung auch an das Verwaltungsgericht.
* **Wiederaufnahme (`wiederaufnahmegrund_faelle`, `bewilligungspflicht_faelle`, `antragRechtzeitig_grenzen`, `anwendbareRegel_faelle`, `stelleWiederaufnahme_faelle`):** Fünf alternative Gründe; Frist zwei Wochen ab Kenntnis, spätestens drei Jahre nach Zustellung; in Verfahrenshilfesachen unzulässig; hat der Gerichtshof in der Sache selbst entschieden, gilt § 69 AVG sinngemäß (Modul zur Wiederaufnahme im AVG).
* **Wiedereinsetzung (`wiedereinsetzungPflicht_faelle`, `abs2Gebietet_faelle`, `wiedereinsetzungsfristEnde_grenzen`, `gestelltBei_faelle`, `wiedereinsetzungsstelle_faelle`):** Zwei Wochen ab Wegfall des Hindernisses; nach falscher oder fehlender Belehrung auch bei Revisionsfrist und Vorlageantragsfrist; keine Wiedereinsetzung gegen die Versäumung der Antragsfrist selbst (`kennzeichnung_antragsfrist`).

**Annahmen:**
* Alle Tatbestandsmerkmale des § 42 Abs 2, § 45 Abs 1 und § 46 Abs 1 sind Wertungen (Eingaben); das Modell rechnet nur die Verknüpfung.
* Die Frist des § 45 Abs 2 läuft nach den Bausteinen von `AustrianLawLean.AVG.Fristen` (Zwei Wochen, 36 Monate; Verschiebung über freie Tage), weil das AVG nach § 62 Abs 1 VwGG anzuwenden ist, soweit das VwGG nichts anderes bestimmt.
* § 43 Abs 9 (sinngemäße Anwendung der Abs 2 bis 8 auf Beschlüsse) wird nicht als eigene Prüfung gebaut; die Funktionen gelten unverändert für Beschlüsse.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 147 Mutanten, 129 gültig, 124 getötet, 5 überlebt, 18 ungültig (Fehler in einer Definition).
* Überlebt: fünf Vertauschungen von Argumenten bei `Wertung.und` oder `Wertung.oder` (äquivalent, die Verknüpfungen sind kommutativ).
* Sätze ohne brechenden Mutanten: `berichtigung_jederzeit` und `berichtigungMoeglich_faelle` (`berichtigungMoeglich` ist bewusst eine Identität, „jederzeit“; `berichtigungMoeglich` hat keinen gültigen Mutanten, ein handgemachter Mutant mit `Wertung.nicht` bricht beide) und `erkenntnisart_monoton` (eine strukturelle Eigenschaft der Kleene-Rechnung, die kein einzelner Mutant allein bricht).

## Nicht modelliert

* @nicht-modelliert p42/abs1/satz1: Der Satz sagt nur, dass Rechtssachen grundsätzlich mit Erkenntnis erledigt werden; die Ausnahmen („soweit in diesem Bundesgesetz nicht anderes bestimmt ist“) stehen in den §§ 33 bis 35 (Beschluss) und sind dort modelliert
* @nicht-modelliert p42/abs2/satz1: Einleitungssatz der Aufhebungsgründe (durch Z 1 bis Z 3 in `aufhebungsgrund` abgebildet)
* @nicht-modelliert p42/abs2/z3/satz1: Einleitungssatz zu lit a bis c (in `aufhebungsgrund` abgebildet)
* @nicht-modelliert p42/abs4/satz2: Pflicht und Befugnis bei der Entscheidung in der Sache (Feststellung des Sachverhalts, Auftrag an das Verwaltungsgericht zur Ergänzung): Ermessen ohne Zahl und ohne Voraussetzung
* @nicht-modelliert p42a/t1: Der Auftrag, die Entscheidung innerhalb einer „angemessenen“ Frist nachzuholen, hängt an einem einzigen Merkmal (Verletzung der Entscheidungspflicht, das hier das Ergebnis des Verfahrens nach § 38 ist, siehe `AustrianLawLean.VwGG.Fristsetzungsantrag.fristsetzungsantragStellbar`) und an einer unbestimmten Frist; die Höchstdauer (drei Monate, vier Wochen) steht in `AustrianLawLean.VwGG.Fristsetzungsantrag.auftragsfristZulaessig`
* @nicht-modelliert p43/abs3/satz2: Verweis auf die Geschäftsordnung (§ 19, im Text zum ersten Teil des Gesetzes), deren Inhalt hier nicht vorliegt
* @nicht-modelliert p43/abs9: Verweisnorm (Abs 2 bis 8 sinngemäß auf Beschlüsse), siehe Annahmen
* @nicht-modelliert p45/abs3: Form der Entscheidung (Beschluss) ohne Voraussetzung und Frist
* @nicht-modelliert p46/abs3/s1/satz2: Pflicht, die versäumte Handlung gleichzeitig nachzuholen; keine eigene Frist und keine Voraussetzung außer der Antragstellung
* @nicht-modelliert p46/abs4/satz3: Ermessen (die Zuerkennung der aufschiebenden Wirkung für den Antrag auf Wiedereinsetzung „können“ Verwaltungsgericht oder Verwaltungsgerichtshof) ohne Voraussetzung und Zahl; die Voraussetzungen der Zuerkennung im Revisionsverfahren stehen in `AustrianLawLean.VwGG.AufschiebendeWirkung.zuerkennung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 46 VwGG (Erkenntnis, Aufhebung, Verkündung und Ausfertigung, Wiederaufnahme, Wiedereinsetzung), OGH RS0082023, RS0102896, RS0132058 | `aufhebungsgrund_faelle`, `erkenntnisart_faelle`, `erkenntnisart_monoton`, `ausfertigungFormgerecht_faelle`, `antragRechtzeitig_grenzen`, `wiedereinsetzungPflicht_faelle`, `gestelltBei_faelle`

namespace AustrianLawLean.VwGG.Erkenntnisse

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGG.AufschiebendeWirkung (Stelle zustaendig)

/-! ## § 42 VwGG: Inhalt des Erkenntnisses -/

/-- § 42 Abs 2 Z 1 bis Z 3 VwGG: Das angefochtene Erkenntnis oder der angefochtene Beschluss ist aufzuheben wegen Rechtswidrigkeit seines Inhalts (Z 1), wegen Rechtswidrigkeit infolge Unzuständigkeit des Verwaltungsgerichts (Z 2)
    oder wegen Rechtswidrigkeit infolge Verletzung von Verfahrensvorschriften, weil der Sachverhalt in einem wesentlichen Punkt aktenwidrig angenommen wurde (lit a), in einem wesentlichen Punkt einer Ergänzung bedarf (lit b) oder
    das Verwaltungsgericht bei Einhaltung der verletzten Vorschriften zu einem anderen Erkenntnis hätte kommen können (lit c). Alle fünf Merkmale sind Wertungen ohne Voreinstellung. `ja`: aufzuheben; `nein`: Abs 2 verlangt keine Aufhebung.
    @key p42/abs2/z1
    @key p42/abs2/z2
    @key p42/abs2/z3/lita
    @key p42/abs2/z3/litb
    @key p42/abs2/z3/litc -/
def aufhebungsgrund (inhaltRechtswidrig unzustaendig aktenwidrig ergaenzungsbeduerftig anderesErkenntnisMoeglich : Wertung) : Wertung :=
  Wertung.oder inhaltRechtswidrig
    (Wertung.oder unzustaendig (Wertung.oder aktenwidrig (Wertung.oder ergaenzungsbeduerftig anderesErkenntnisMoeglich)))

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Jeder der fünf Gründe genügt, auch wenn die übrigen offen sind; sind alle verneint, ist nicht aufzuheben; sonst offen. -/
theorem aufhebungsgrund_faelle :
    aufhebungsgrund .ja .offen .offen .offen .offen = .ja ∧ aufhebungsgrund .offen .ja .offen .offen .offen = .ja ∧
    aufhebungsgrund .offen .offen .ja .offen .offen = .ja ∧ aufhebungsgrund .offen .offen .offen .ja .offen = .ja ∧
    aufhebungsgrund .offen .offen .offen .offen .ja = .ja ∧ aufhebungsgrund .nein .nein .nein .nein .nein = .nein ∧
    aufhebungsgrund .nein .nein .nein .nein .offen = .offen := by
  decide

/-- Die Art des Erkenntnisses nach § 42 Abs 1 Satz 2. -/
inductive Erkenntnisart where
  /-- Die Revision ist als unbegründet abzuweisen. -/
  | abweisung
  /-- Das angefochtene Erkenntnis oder der Beschluss ist aufzuheben. -/
  | aufhebung
  /-- Es ist in der Sache selbst zu entscheiden. -/
  | sachentscheidung
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- `Erkenntnisart` als flacher Ergebnistyp (`offen` ist der offene Ausgang). -/
instance : Verfeinerbar Erkenntnisart := Verfeinerbar.flach Erkenntnisart.offen

/-- § 42 Abs 4 Satz 1 VwGG: Der Verwaltungsgerichtshof kann in der Sache selbst entscheiden, wenn sie entscheidungsreif ist (Wertung) und die Entscheidung in der Sache selbst im Interesse der Einfachheit,
    Zweckmäßigkeit und Kostenersparnis liegt (Wertung). Das ist die Rechtslage, nicht die Wahl des Gerichts.
    @key p42/abs4/satz1 -/
def sachentscheidungZulaessig (entscheidungsreif imInteresseDerVerfahrensoekonomie : Wertung) : Wertung :=
  Wertung.und entscheidungsreif imInteresseDerVerfahrensoekonomie

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Beide Voraussetzungen; fehlt eine feststehend, ist sie ausgeschlossen, auch wenn die andere offen ist. -/
theorem sachentscheidungZulaessig_faelle :
    sachentscheidungZulaessig .ja .ja = .ja ∧ sachentscheidungZulaessig .nein .offen = .nein ∧
    sachentscheidungZulaessig .offen .nein = .nein ∧ sachentscheidungZulaessig .ja .offen = .offen := by
  decide

/-- § 42 Abs 1 Satz 2 VwGG: Ohne Aufhebungsgrund ist die Revision als unbegründet abzuweisen (Annahme, siehe Spannungen); mit einem Aufhebungsgrund ist aufzuheben oder, wenn das Gericht die Entscheidung
    in der Sache selbst wählt und sie zulässig ist, in der Sache selbst zu entscheiden. `sachentscheidungGewaehlt`: das Gericht will in der Sache selbst entscheiden; das ist eine Tatsache, die Rechtslage steht in
    `sachentscheidungZulaessig`.
    @key p42/abs1/satz2 -/
def erkenntnisart (aufhebungsgrund : Wertung) (sachentscheidungGewaehlt : Bool) (zulaessig : Wertung) : Erkenntnisart :=
  match aufhebungsgrund with
  | .nein => .abweisung
  | .offen => .offen
  | .ja =>
    if !sachentscheidungGewaehlt then .aufhebung
    else match zulaessig with
      | .ja => .sachentscheidung
      | .nein => .aufhebung
      | .offen => .offen

/-- **Satz (alle Ausgänge):** Abweisung, Aufhebung, Sachentscheidung, offen. -/
theorem erkenntnisart_faelle :
    erkenntnisart .nein false .ja = .abweisung ∧ erkenntnisart .ja false .ja = .aufhebung ∧
    erkenntnisart .ja true .ja = .sachentscheidung ∧ erkenntnisart .ja true .nein = .aufhebung ∧
    erkenntnisart .ja true .offen = .offen ∧ erkenntnisart .offen true .ja = .offen := by
  decide

/-- **Satz (Regel „aufheben“, feststehend schlägt offen):** Wählt das Gericht die Sachentscheidung nicht, ist bei Aufhebungsgrund aufzuheben, auch wenn die Zulässigkeit offen ist; wählt es sie ohne die Voraussetzungen,
    bleibt es bei der Aufhebung. -/
theorem erkenntnisart_sachentscheidung_regel (z : Wertung) :
    erkenntnisart .ja false z = .aufhebung ∧ erkenntnisart .ja true .nein = .aufhebung := by
  cases z <;> decide

/-- **Satz (Monotonie im Aufhebungsgrund):** Entscheidet man den Aufhebungsgrund, verfeinert sich die Erkenntnisart. -/
theorem erkenntnisart_monoton (g : Bool) (z : Wertung) : Monoton (fun w : Wertung => erkenntnisart w g z) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show erkenntnisart a g z = .offen ∨ erkenntnisart a g z = erkenntnisart a' g z
  cases g <;> cases z <;> cases a <;> cases a' <;> simp_all [erkenntnisart]

/-- § 42 Abs 3 VwGG: Durch die Aufhebung tritt die Rechtssache in die Lage zurück, in der sie sich vor Erlassung des angefochtenen Erkenntnisses oder Beschlusses befunden hat. `some true`: Rückversetzung;
    `none`: für Abweisung, Sachentscheidung und offene Ausgänge sagt Abs 3 nichts.
    @key p42/abs3 -/
def lageNachAufhebung : Erkenntnisart → Option Bool
  | .aufhebung => some true
  | .abweisung => none
  | .sachentscheidung => none
  | .offen => none

/-- **Satz (alle Ausgänge).** -/
theorem lageNachAufhebung_faelle :
    lageNachAufhebung .aufhebung = some true ∧ lageNachAufhebung .abweisung = none ∧
    lageNachAufhebung .sachentscheidung = none ∧ lageNachAufhebung .offen = none := by
  decide

/-! ## § 43 VwGG: Verkündung und Ausfertigung -/

/-- Die Form der Ausfertigung nach § 43 Abs 3a. -/
inductive Ausfertigungsform where
  /-- Schriftliche Ausfertigung (Satz 1): von der Kanzlei zu beglaubigen. -/
  | schriftlich
  /-- Elektronisches Dokument (Satz 2): mit Amtssignatur zu versehen. -/
  | elektronisch
  /-- Ausdruck eines mit Amtssignatur versehenen elektronischen Dokuments (Satz 2 Halbsatz 2). -/
  | ausdruckSigniert
  /-- Kopie eines solchen Ausdrucks (Satz 2 Halbsatz 2). -/
  | kopieEinesAusdrucks
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und Abs 3a Satz 1 und 2 VwGG: Erkenntnisse sind im Namen der Republik auszufertigen; schriftliche Ausfertigungen beglaubigt die Kanzlei, elektronische tragen eine Amtssignatur; Ausdrucke signierter
    Dokumente und Kopien solcher Ausdrucke brauchen keine weiteren Voraussetzungen. Wahr: Form gewahrt.
    @key p43/abs1
    @key p43/abs3a/satz1
    @key p43/abs3a/satz2 -/
def ausfertigungFormgerecht (imNamenDerRepublik : Bool) (form : Ausfertigungsform) (beglaubigtVonKanzlei amtssigniert : Bool) : Bool :=
  imNamenDerRepublik &&
    (match form with
     | .schriftlich => beglaubigtVonKanzlei
     | .elektronisch => amtssigniert
     | .ausdruckSigniert => true
     | .kopieEinesAusdrucks => true)

/-- **Satz (beidseitig):** Jede Form mit und ohne ihre Voraussetzung; ohne Namen der Republik nie. -/
theorem ausfertigungFormgerecht_faelle :
    ausfertigungFormgerecht true .schriftlich true false = true ∧ ausfertigungFormgerecht true .schriftlich false true = false ∧
    ausfertigungFormgerecht true .elektronisch false true = true ∧ ausfertigungFormgerecht true .elektronisch true false = false ∧
    ausfertigungFormgerecht true .ausdruckSigniert false false = true ∧ ausfertigungFormgerecht true .kopieEinesAusdrucks false false = true ∧
    ausfertigungFormgerecht false .ausdruckSigniert true true = false := by
  decide

/-- § 43 Abs 3 Satz 1 VwGG: Das Erkenntnis ist vom Vorsitzenden und vom Schriftführer durch ihre Unterschriften zu beurkunden; ist es elektronisch erstellt, kann an die Stelle der Unterschriften ein Verfahren zum Nachweis
    der Identität der beiden und der Authentizität des Erkenntnisses treten. Wahr: beurkundet.
    @key p43/abs3/satz1 -/
def beurkundet (elektronischErstellt unterschriftenBeider nachweisverfahren : Bool) : Bool :=
  unterschriftenBeider || (elektronischErstellt && nachweisverfahren)

/-- **Satz (beidseitig):** Unterschriften genügen immer; das Nachweisverfahren nur bei elektronischer Erstellung. -/
theorem beurkundung_faelle :
    beurkundet false true false = true ∧ beurkundet true false true = true ∧ beurkundet false false true = false ∧
    beurkundet true false false = false := by
  decide

/-- § 43 Abs 2 Satz 1 und 2 VwGG: Jedes Erkenntnis ist zu begründen; soweit die Rechtsfrage durch die bisherige Rechtsprechung klargestellt ist (`rechtsfrageGeklaert`, Wertung), genügt es, diese anzuführen.
    `ja`: Begründungspflicht erfüllt; `nein`: nicht erfüllt; `offen`: hängt an der Wertung.
    @key p43/abs2/satz1
    @key p43/abs2/satz2 -/
def begruendungGenuegt (volleBegruendung rechtsprechungAngefuehrt : Bool) (rechtsfrageGeklaert : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool volleBegruendung) (Wertung.und (Wertung.ofBool rechtsprechungAngefuehrt) rechtsfrageGeklaert)

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Volle Begründung genügt auch bei offener Wertung; die bloße Anführung nur bei geklärter Rechtsfrage; ohne beides nein. -/
theorem begruendungGenuegt_faelle :
    begruendungGenuegt true false .offen = .ja ∧ begruendungGenuegt false true .ja = .ja ∧ begruendungGenuegt false true .nein = .nein ∧
    begruendungGenuegt false true .offen = .offen ∧ begruendungGenuegt false false .ja = .nein := by
  decide

/-- Was bei der Bekanntgabe des Erkenntnisses geschieht. -/
inductive Bekanntgabe where
  /-- In der Regel zu verkünden, und die schriftliche Ausfertigung ist auch den Parteien zuzustellen, denen verkündet wurde (Abs 4 und 6). -/
  | verkuendenUndZustellen
  /-- Die Verkündung entfällt; das Erkenntnis wird nur schriftlich zugestellt (Abs 5). -/
  | nurZustellen
  /-- Ohne Verhandlung regeln Abs 4 und 5 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 43 Abs 4 und Abs 5 Satz 1 und 2 VwGG: Hat eine Verhandlung stattgefunden, verkündet in der Regel der Vorsitzende das Erkenntnis sogleich; die Verkündung entfällt, wenn sich die Parteien vorzeitig entfernt haben,
    wenn sie sich an einer technisch übertragenen Verhandlung nicht mehr beteiligen oder wenn die Beratung vertagt werden muss; dann wird nur schriftlich zugestellt.
    @key p43/abs4
    @key p43/abs5/satz1
    @key p43/abs5/satz2
    @key p43/abs6 -/
def bekanntgabe (verhandlungStattgefunden parteienVorzeitigEntfernt technischNichtMehrBeteiligt beratungVertagt : Bool) : Bekanntgabe :=
  if !verhandlungStattgefunden then .nichtGeregelt
  else if parteienVorzeitigEntfernt || technischNichtMehrBeteiligt || beratungVertagt then .nurZustellen
  else .verkuendenUndZustellen

/-- **Satz (alle Ausgänge):** Regel, jeder der drei Entfallsgründe, keine Verhandlung. -/
theorem bekanntgabe_faelle :
    bekanntgabe true false false false = .verkuendenUndZustellen ∧ bekanntgabe true true false false = .nurZustellen ∧
    bekanntgabe true false true false = .nurZustellen ∧ bekanntgabe true false false true = .nurZustellen ∧
    bekanntgabe false false false false = .nichtGeregelt ∧ bekanntgabe false true false false = .nichtGeregelt := by
  decide

/-- § 43 Abs 7 VwGG: Schreib- oder Rechenfehler oder andere offenbar auf einem Versehen beruhende Unrichtigkeiten können jederzeit von Amts wegen berichtigt werden. Eingang: das offenbare Versehen (Wertung) und
    die seit der Erlassung verstrichene Zeit in Tagen, die ohne Einfluss ist.
    Bewusst triviale Abbildung (Identität): „jederzeit“ heißt, dass die verstrichene Zeit ohne Einfluss ist; der Satz nennt keine weitere Voraussetzung, die Funktion hält das fest.
    @key p43/abs7 -/
def berichtigungMoeglich : Wertung → Nat → Wertung
  | w, _ => w

/-- **Satz (jederzeit):** Die verstrichene Zeit ändert das Ergebnis nicht. -/
theorem berichtigung_jederzeit (w : Wertung) (n m : Nat) : berichtigungMoeglich w n = berichtigungMoeglich w m := rfl

/-- **Satz (alle Ausgänge):** Das Ergebnis ist die Wertung des Versehens. -/
theorem berichtigungMoeglich_faelle :
    berichtigungMoeglich .ja 3 = .ja ∧ berichtigungMoeglich .nein 3 = .nein ∧ berichtigungMoeglich .offen 3 = .offen := by
  decide

/-- Ausgang der Unkenntlichmachung nach § 43 Abs 8. -/
inductive Anonymisierung where
  /-- Die Daten sind unkenntlich zu machen. -/
  | unkenntlich
  /-- Kein berechtigtes Interesse: nicht unkenntlich zu machen. -/
  | nichtUnkenntlich
  /-- Berechtigtes Interesse und Beeinträchtigung der Verständlichkeit zugleich: der Text gibt keinen Vorrang. -/
  | kollision
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 8 Satz 1 VwGG: Personenbezogene Daten sind nur so weit unkenntlich zu machen, als es die berechtigten Interessen der Parteien an der Geheimhaltung gebieten (Wertung), ohne die Verständlichkeit des Erkenntnisses
    zu beeinträchtigen (Wertung).
    @key p43/abs8/satz1 -/
def anonymisierung (berechtigtesInteresse verstaendlichkeitBeeintraechtigt : Wertung) : Anonymisierung :=
  match berechtigtesInteresse, verstaendlichkeitBeeintraechtigt with
  | .nein, _ => .nichtUnkenntlich
  | .ja, .nein => .unkenntlich
  | .ja, .ja => .kollision
  | _, _ => .offen

/-- **Satz (alle Ausgänge):** Unkenntlich, nicht, Kollision, offen. -/
theorem anonymisierung_faelle :
    anonymisierung .ja .nein = .unkenntlich ∧ anonymisierung .nein .ja = .nichtUnkenntlich ∧ anonymisierung .nein .offen = .nichtUnkenntlich ∧
    anonymisierung .ja .ja = .kollision ∧ anonymisierung .ja .offen = .offen ∧ anonymisierung .offen .nein = .offen := by
  decide

/-- Das Organ, das die Anordnungen zur Unkenntlichmachung beschließt. -/
inductive Organ where
  /-- Der erkennende Senat. -/
  | senat
  /-- Der Berichter (in Fällen des § 14 Abs 2, im Text zum ersten Teil des Gesetzes). -/
  | berichter
  deriving DecidableEq, Repr

/-- § 43 Abs 8 Satz 2 VwGG: Die Anordnungen hat der erkennende Senat, in Fällen des § 14 Abs 2 der Berichter zu beschließen.
    @key p43/abs8/satz2 -/
def anordnendesOrgan (faelleDesParagraph14Abs2 : Bool) : Organ := if faelleDesParagraph14Abs2 then .berichter else .senat

/-- **Satz (beidseitig).** -/
theorem anordnendesOrgan_faelle : anordnendesOrgan false = .senat ∧ anordnendesOrgan true = .berichter := by decide

/-! ## § 44 VwGG: Zustellung an weitere Stellen -/

/-- Die Empfänger einer Ausfertigung. -/
inductive Empfaenger where
  /-- Die Parteien (§ 43 Abs 5 und 6). -/
  | parteien
  /-- Im Fall des § 29 der zuständige Bundesminister bzw. die Landesregierung (§ 44 Abs 1). -/
  | bundesministerOderLandesregierung
  /-- Das Verwaltungsgericht, das die Aussetzung mitgeteilt hat (§ 44 Abs 2). -/
  | verwaltungsgericht
  deriving DecidableEq, Repr

/-- § 44 Abs 1 und 2 VwGG: Im Fall des § 29 ist eine schriftliche Ausfertigung auch dem zuständigen Bundesminister bzw. der Landesregierung zuzustellen; hat ein Verwaltungsgericht dem Verwaltungsgerichtshof
    nach § 34 Abs 3 VwGVG die Aussetzung eines Verfahrens mitgeteilt, ist eine Ausfertigung in der bezeichneten Rechtssache auch dem Verwaltungsgericht zuzustellen.
    @key p44/abs1
    @key p44/abs2 -/
def zustellungAn (fall29 aussetzungMitgeteilt : Bool) : List Empfaenger :=
  [.parteien] ++ (if fall29 then [.bundesministerOderLandesregierung] else []) ++ (if aussetzungMitgeteilt then [.verwaltungsgericht] else [])

/-- **Satz (alle Ausgänge).** -/
theorem zustellungAn_faelle :
    zustellungAn false false = [.parteien] ∧ zustellungAn true false = [.parteien, .bundesministerOderLandesregierung] ∧
    zustellungAn false true = [.parteien, .verwaltungsgericht] ∧
    zustellungAn true true = [.parteien, .bundesministerOderLandesregierung, .verwaltungsgericht] := by
  decide

/-! ## § 45 VwGG: Wiederaufnahme -/

/-- § 45 Abs 1 Satz 1, Z 1 bis Z 5 VwGG: Die Wiederaufnahme eines durch Erkenntnis oder Beschluss abgeschlossenen Verfahrens ist auf Antrag zu bewilligen, wenn das Erkenntnis erschlichen oder durch eine gerichtlich strafbare Handlung herbeigeführt wurde (Z 1),
    auf einer nicht verschuldeten irrigen Annahme der Versäumung einer Frist beruht (Z 2), nachträglich eine rechtskräftige gerichtliche Entscheidung bekannt wird, die die Einwendung der entschiedenen Sache begründet hätte (Z 3),
    das Parteiengehör verletzt wurde und anzunehmen ist, dass sonst das Erkenntnis anders gelautet hätte (Z 4: `parteiengehoerVerletzt` und `sonstAndersGelautet`, Wertung), oder das Verfahren wegen Klaglosstellung eingestellt wurde und der Grund nachträglich weggefallen ist (Z 5).
    Alle Gründe außer dem Verstoß gegen das Parteiengehör sind Wertungen.
    @key p45/abs1/satz1
    @key p45/abs1/z1
    @key p45/abs1/z2
    @key p45/abs1/z3
    @key p45/abs1/z4
    @key p45/abs1/z5 -/
def wiederaufnahmegrund (erschlichen irrigeFristannahme entschiedeneSache : Wertung) (parteiengehoerVerletzt : Bool) (sonstAndersGelautet klaglosstellungWeggefallen : Wertung) : Wertung :=
  Wertung.oder erschlichen
    (Wertung.oder irrigeFristannahme
      (Wertung.oder entschiedeneSache
        (Wertung.oder (Wertung.und (Wertung.ofBool parteiengehoerVerletzt) sonstAndersGelautet) klaglosstellungWeggefallen)))

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Jeder Grund genügt; Z 4 nur mit der Verletzung des Parteiengehörs; sind alle verneint, ist nicht zu bewilligen. -/
theorem wiederaufnahmegrund_faelle :
    wiederaufnahmegrund .ja .offen .offen true .offen .offen = .ja ∧ wiederaufnahmegrund .offen .ja .offen true .offen .offen = .ja ∧
    wiederaufnahmegrund .offen .offen .ja true .offen .offen = .ja ∧ wiederaufnahmegrund .offen .offen .offen true .ja .offen = .ja ∧
    wiederaufnahmegrund .offen .offen .offen false .ja .offen = .offen ∧ wiederaufnahmegrund .offen .offen .offen true .offen .ja = .ja ∧
    wiederaufnahmegrund .nein .nein .nein false .ja .nein = .nein ∧ wiederaufnahmegrund .nein .nein .nein true .nein .nein = .nein := by
  decide

/-- § 45 Abs 2 VwGG: Der Antrag ist binnen zwei Wochen von dem Tag, an dem der Antragsteller vom Wiederaufnahmegrund Kenntnis erlangt hat, jedoch spätestens binnen drei Jahren nach der Zustellung des Erkenntnisses
    oder Beschlusses zu stellen. Wahr: rechtzeitig (am Tag `antrag`, Übergabe an den Zustelldienst).
    @key p45/abs2 -/
def antragRechtzeitig (k : Kalender) (kenntnis : Tag) (zustellung : Datum) (antrag : Tag) : Bool :=
  decide (antrag ≤ fristEndeWochen k kenntnis 2) && decide (antrag ≤ fristEndeMonate k zustellung 36)

/-- **Satz (Grenzfälle, beidseitig):** Kenntnis Montag, 7. 12. 2026, Zustellung 1. 3. 2024: zwei Wochen enden Montag, 21. 12. 2026; die Dreijahresgrenze (1. 3. 2027) liegt später: am Endtag der
    Zweiwochenfrist rechtzeitig, am Tag danach nicht. Liegt die Zustellung am 15. 12. 2023, endet die Dreijahresfrist am 15. 12. 2026 und schlägt die Zweiwochenfrist: Der 15. 12. 2026 ist noch rechtzeitig, der 16. nicht. -/
theorem antragRechtzeitig_grenzen :
    antragRechtzeitig kalender2026 (tagNr 2026 12 7) ⟨2024, 3, 1⟩ (tagNr 2026 12 21) = true ∧
    antragRechtzeitig kalender2026 (tagNr 2026 12 7) ⟨2024, 3, 1⟩ (tagNr 2026 12 22) = false ∧
    antragRechtzeitig kalender2026 (tagNr 2026 12 7) ⟨2023, 12, 15⟩ (tagNr 2026 12 15) = true ∧
    antragRechtzeitig kalender2026 (tagNr 2026 12 7) ⟨2023, 12, 15⟩ (tagNr 2026 12 16) = false := by
  decide +kernel

/-- § 45 Abs 1 und 6 VwGG: Die Bewilligung ist nur geboten, wenn der Antrag rechtzeitig war (Abs 2) und es sich nicht um eine Verfahrenshilfesache (§ 61) handelt (Abs 6); `nein`: keine Pflicht nach Abs 1.
    @key p45/abs6 -/
def bewilligungspflicht (verfahrenshilfesache antragRechtzeitig : Bool) (grund : Wertung) : Wertung :=
  if verfahrenshilfesache || !antragRechtzeitig then .nein else grund

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Verfahrenshilfesache oder verspäteter Antrag: nein, auch bei gegebenem oder offenem Grund; sonst nach dem Grund. -/
theorem bewilligungspflicht_faelle :
    bewilligungspflicht true true .ja = .nein ∧ bewilligungspflicht false false .offen = .nein ∧
    bewilligungspflicht false true .ja = .ja ∧ bewilligungspflicht false true .nein = .nein ∧
    bewilligungspflicht false true .offen = .offen := by
  decide

/-- Die Regel, nach der die Wiederaufnahme zu beurteilen ist. -/
inductive Wiederaufnahmeregel where
  /-- Die Gründe des § 45 Abs 1. -/
  | paragraph45
  /-- § 69 AVG sinngemäß (Abs 4), wenn der Verwaltungsgerichtshof in der Sache selbst entschieden hat. -/
  | paragraph69Avg
  deriving DecidableEq, Repr

/-- § 45 Abs 4 VwGG: Hatte der Verwaltungsgerichtshof in der Sache selbst entschieden, gilt für die Wiederaufnahme § 69 AVG sinngemäß (siehe `AustrianLawLean.AVG.WiederaufnahmeVerfahrens`).
    @key p45/abs4 -/
def anwendbareRegel (inDerSacheSelbstEntschieden : Bool) : Wiederaufnahmeregel :=
  if inDerSacheSelbstEntschieden then .paragraph69Avg else .paragraph45

/-- **Satz (beidseitig).** -/
theorem anwendbareRegel_faelle : anwendbareRegel true = .paragraph69Avg ∧ anwendbareRegel false = .paragraph45 := by decide

/-- § 45 Abs 5 VwGG: Auf Beschlüsse der Verwaltungsgerichte nach § 30a Abs 1 und § 30b Abs 3 sind Abs 1 bis 4 mit der Maßgabe sinngemäß anzuwenden, dass der Antrag beim Verwaltungsgericht zu stellen ist und das
    Verwaltungsgericht entscheidet.
    @key p45/abs5 -/
def stelleWiederaufnahme (beschlussDesVerwaltungsgerichtsNach30aAbs1Oder30bAbs3 : Bool) : Stelle :=
  if beschlussDesVerwaltungsgerichtsNach30aAbs1Oder30bAbs3 then .verwaltungsgericht else .verwaltungsgerichtshof

/-- **Satz (beidseitig).** -/
theorem stelleWiederaufnahme_faelle :
    stelleWiederaufnahme true = .verwaltungsgericht ∧ stelleWiederaufnahme false = .verwaltungsgerichtshof := by decide

/-! ## § 46 VwGG: Wiedereinsetzung in den vorigen Stand -/

/-- Der Grad des Verschuldens an der Versäumung. -/
inductive Verschulden where
  /-- Kein Verschulden. -/
  | keines
  /-- Ein minderer Grad des Versehens. -/
  | mindererGrad
  /-- Ein höherer Grad. -/
  | hoeher
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 2 VwGG: Ein Verschulden hindert die Bewilligung nicht, wenn es sich nur um einen minderen Grad des Versehens handelt. Bei höherem Grad sagt der Satz nichts (`offen`).
    @key p46/abs1/satz2 -/
def verschuldenHindertNicht : Verschulden → Wertung
  | .keines => .ja
  | .mindererGrad => .ja
  | .hoeher => .offen

/-- § 46 Abs 1 Satz 1 und 2 VwGG: Hat eine Partei durch ein unvorhergesehenes oder unabwendbares Ereignis (Wertung) eine Frist versäumt und dadurch einen Rechtsnachteil erlitten, ist ihr auf Antrag die Wiedereinsetzung zu bewilligen;
    ein Verschulden im minderen Grad hindert nicht. `ja`: Pflicht; `nein`: Abs 1 begründet keine Pflicht.
    @key p46/abs1/satz1 -/
def wiedereinsetzungPflicht (fristVersaeumt rechtsnachteil antrag : Bool) (ereignis : Wertung) (v : Verschulden) : Wertung :=
  Wertung.und (Wertung.ofBool (fristVersaeumt && rechtsnachteil && antrag)) (Wertung.und ereignis (verschuldenHindertNicht v))

/-- **Satz (alle Ausgänge):** Ohne Antrag, ohne Versäumung oder ohne Rechtsnachteil keine Pflicht; mit minderem Verschulden bleibt es bei der Wertung des Ereignisses; bei höherem Verschulden offen. -/
theorem wiedereinsetzungPflicht_faelle :
    wiedereinsetzungPflicht true true true .ja .keines = .ja ∧ wiedereinsetzungPflicht true true true .ja .mindererGrad = .ja ∧
    wiedereinsetzungPflicht true true true .ja .hoeher = .offen ∧ wiedereinsetzungPflicht true true true .nein .keines = .nein ∧
    wiedereinsetzungPflicht true true false .ja .keines = .nein ∧ wiedereinsetzungPflicht false true true .ja .keines = .nein ∧
    wiedereinsetzungPflicht true false true .ja .keines = .nein ∧ wiedereinsetzungPflicht true true true .nein .hoeher = .nein := by
  decide

/-- Ein Fehler in der Rechtsmittelbelehrung nach § 46 Abs 2. -/
inductive Belehrungsfehler where
  /-- Es wurde fälschlich ein Rechtsbehelf eingeräumt und von der Partei ergriffen. -/
  | falscherRechtsbehelf
  /-- Keine Belehrung zur Erhebung einer Revision oder zur Stellung eines Vorlageantrags. -/
  | keineBelehrung
  /-- Keine Frist angegeben. -/
  | keineFrist
  /-- Die Angabe, dass kein Rechtsbehelf zulässig sei. -/
  | keinRechtsbehelfBehauptet
  /-- Kein solcher Fehler. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 46 Abs 2 VwGG: Die Wiedereinsetzung wegen Versäumung der Revisionsfrist oder der Frist zur Stellung eines Vorlageantrags ist auch dann zu bewilligen, wenn die Frist wegen eines der genannten Fehler der
    Belehrung versäumt wurde. Wahr: Abs 2 gebietet die Bewilligung; falsch: Abs 2 begründet sie nicht (Abs 1 bleibt möglich).
    @key p46/abs2 -/
def abs2Gebietet (revisionsOderVorlageantragsfrist : Bool) (fehler : Belehrungsfehler) : Bool :=
  revisionsOderVorlageantragsfrist &&
    (match fehler with
     | .keiner => false
     | _ => true)

/-- **Satz (beidseitig):** Jeder Fehler bei einer der beiden Fristen; ohne Fehler und bei anderen Fristen nicht. -/
theorem abs2Gebietet_faelle :
    abs2Gebietet true .falscherRechtsbehelf = true ∧ abs2Gebietet true .keineBelehrung = true ∧ abs2Gebietet true .keineFrist = true ∧
    abs2Gebietet true .keinRechtsbehelfBehauptet = true ∧ abs2Gebietet true .keiner = false ∧ abs2Gebietet false .keineBelehrung = false := by
  decide

/-- Der Fall des Wiedereinsetzungsantrags für die Frist. -/
inductive Antragsfall where
  /-- Abs 1: Frist beginnt mit dem Wegfall des Hindernisses. -/
  | abs1
  /-- Abs 2 Z 1: Frist beginnt mit der Zustellung des Bescheides oder der gerichtlichen Entscheidung, die den Rechtsbehelf zurückgewiesen hat. -/
  | abs2Zurueckweisung
  /-- Abs 2 Z 2: Frist beginnt mit der Kenntnis von der Zulässigkeit der Revision bzw. des Vorlageantrags. -/
  | abs2Kenntnis
  deriving DecidableEq, Repr

/-- § 46 Abs 3 Satz 1 und 2, Z 1 und Z 2 VwGG: Der Antrag ist binnen zwei Wochen nach dem Wegfall des Hindernisses (Abs 1), nach Zustellung der Zurückweisung des Rechtsbehelfs (Abs 2 Z 1) oder nach der Kenntnis von der Zulässigkeit (Abs 2 Z 2) zu stellen.
    @key p46/abs3/satz1
    @key p46/abs3/satz2
    @key p46/abs3/z1
    @key p46/abs3/z2 -/
def wiedereinsetzungsfristEnde (k : Kalender) (f : Antragsfall) (beginn : Tag) : Tag :=
  match f with
  | .abs1 => fristEndeWochen k beginn 2
  | .abs2Zurueckweisung => fristEndeWochen k beginn 2
  | .abs2Kenntnis => fristEndeWochen k beginn 2

/-- **Satz (Grenzfälle):** Beginn Montag, 7. 12. 2026: Ende Montag, 21. 12. 2026 für jeden Fall; beginnt die Frist am Mittwoch, 9. 12. 2026, endet sie Mittwoch, 23. 12. 2026. -/
theorem wiedereinsetzungsfristEnde_grenzen :
    wiedereinsetzungsfristEnde kalender2026 .abs1 (tagNr 2026 12 7) = tagNr 2026 12 21 ∧
    wiedereinsetzungsfristEnde kalender2026 .abs2Zurueckweisung (tagNr 2026 12 7) = tagNr 2026 12 21 ∧
    wiedereinsetzungsfristEnde kalender2026 .abs2Kenntnis (tagNr 2026 12 9) = tagNr 2026 12 23 := by
  decide +kernel

/-- § 46 Abs 3 Satz 1 und Satz 2 Schlussteil VwGG: Der Antrag ist bis zur Vorlage der Revision beim Verwaltungsgericht, ab Vorlage beim Verwaltungsgerichtshof zu stellen; ein ab Vorlage vor Zustellung der Mitteilung über
    die Vorlage beim Verwaltungsgericht gestellter Antrag gilt als beim Verwaltungsgerichtshof gestellt; in den Fällen des Abs 2 ist er beim Verwaltungsgericht zu stellen. `none`: für andere falsch adressierte Anträge sagt der Text nichts.
    @key p46/abs3/satz1
    @key p46/abs3/s1/satz1 -/
def gestelltBei (f : Antragsfall) (vorgelegt mitteilungZugestellt : Bool) (tatsaechlich : Stelle) : Option Stelle :=
  match f with
  | .abs1 =>
    if vorgelegt then
      (match tatsaechlich with
       | .verwaltungsgerichtshof => some .verwaltungsgerichtshof
       | .verwaltungsgericht => if !mitteilungZugestellt then some .verwaltungsgerichtshof else none)
    else
      (match tatsaechlich with
       | .verwaltungsgericht => some .verwaltungsgericht
       | .verwaltungsgerichtshof => none)
  | .abs2Zurueckweisung => if decide (tatsaechlich = .verwaltungsgericht) then some .verwaltungsgericht else none
  | .abs2Kenntnis => if decide (tatsaechlich = .verwaltungsgericht) then some .verwaltungsgericht else none

/-- **Satz (alle Ausgänge):** Vor der Vorlage beim Verwaltungsgericht richtig; nach der Vorlage beim Verwaltungsgerichtshof richtig; nach der Vorlage vor der Mitteilung beim Verwaltungsgericht gilt es beim Verwaltungsgerichtshof gestellt;
    nach der Mitteilung beim Verwaltungsgericht und vor der Vorlage beim Verwaltungsgerichtshof: nicht geregelt; Abs 2: nur beim Verwaltungsgericht. -/
theorem gestelltBei_faelle :
    gestelltBei .abs1 false false .verwaltungsgericht = some .verwaltungsgericht ∧
    gestelltBei .abs1 true false .verwaltungsgerichtshof = some .verwaltungsgerichtshof ∧
    gestelltBei .abs1 true false .verwaltungsgericht = some .verwaltungsgerichtshof ∧
    gestelltBei .abs1 true true .verwaltungsgericht = none ∧ gestelltBei .abs1 false false .verwaltungsgerichtshof = none ∧
    gestelltBei .abs2Zurueckweisung true true .verwaltungsgericht = some .verwaltungsgericht ∧
    gestelltBei .abs2Kenntnis false false .verwaltungsgerichtshof = none ∧
    gestelltBei .abs2Kenntnis false false .verwaltungsgericht = some .verwaltungsgericht ∧
    gestelltBei .abs2Zurueckweisung false false .verwaltungsgerichtshof = none := by
  decide

/-- § 46 Abs 4 Satz 1 und 2 VwGG: Bis zur Vorlage der Revision entscheidet über den Antrag das Verwaltungsgericht, ab Vorlage der Verwaltungsgerichtshof durch Beschluss.
    @key p46/abs4/satz1
    @key p46/abs4/satz2 -/
def wiedereinsetzungsstelle (vorgelegt : Bool) : Stelle := zustaendig vorgelegt

/-- **Satz (beidseitig).** -/
theorem wiedereinsetzungsstelle_faelle :
    wiedereinsetzungsstelle false = .verwaltungsgericht ∧ wiedereinsetzungsstelle true = .verwaltungsgerichtshof := by decide

/-- § 46 Abs 5 VwGG: Durch die Bewilligung tritt das Verfahren in die Lage zurück, in der es sich vor dem Eintritt der Versäumung befunden hat. `some true`: Rückversetzung; `none`: ohne Bewilligung sagt Abs 5 nichts.
    @key p46/abs5 -/
def lageNachBewilligung (bewilligt : Bool) : Option Bool := if bewilligt then some true else none

/-- **Satz (beidseitig).** -/
theorem lageNachBewilligung_faelle : lageNachBewilligung true = some true ∧ lageNachBewilligung false = none := by decide

/-- § 46 Abs 6 VwGG: Gegen die Versäumung der Frist zur Stellung des Wiedereinsetzungsantrags findet keine Wiedereinsetzung statt. `some false`: nicht möglich; `none`: für andere Fristen sagt Abs 6 nichts.
    @key p46/abs6 -/
def wiedereinsetzungMoeglich (versaeumtIstAntragsfristDerWiedereinsetzung : Bool) : Option Bool :=
  if versaeumtIstAntragsfristDerWiedereinsetzung then some false else none

/-- **Satz (Kennzeichnung):** Gegen die Antragsfrist selbst ist sie ausgeschlossen; für andere Fristen regelt Abs 6 nichts (`none`, nicht „möglich“). -/
theorem kennzeichnung_antragsfrist :
    wiedereinsetzungMoeglich true = some false ∧ wiedereinsetzungMoeglich false = none := by decide

end AustrianLawLean.VwGG.Erkenntnisse
