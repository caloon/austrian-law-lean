import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz
import AustrianLawLean.VwGG.Eingabengebuehr

/-!
# Parteien, Vertretung, Schriftsätze, Akteneinsicht und Revision: allgemeine Bestimmungen (§§ 21 bis 25a VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 21 (`NOR40148120`), § 22 (`NOR40148057`), § 23 (`NOR40148121`), § 24 (`NOR40235322`), § 25 (`NOR40148133`), § 25a (`NOR40254651`).

Das Modul erfasst, was an §§ 21 bis 25a VwGG eine Rechenregel hat: wer im Revisions- und im Fristsetzungsverfahren Partei ist
(§ 21), wann der Bundesminister oder die Landesregierung eintreten kann (§ 22), wer vertreten kann (§ 23), wo Schriftsätze
einzubringen sind, wann Anwaltspflicht besteht und wie viele Ausfertigungen beizubringen sind (§ 24), was von der Akteneinsicht
ausgenommen ist (§ 25) sowie die Grenzen der Revision: Ausspruch des Verwaltungsgerichtes, Beschlüsse, geringe Geldstrafen, Verzicht
(§ 25a). Wer eine Revision erheben kann und wann sie zulässig ist, regelt Art 133 B-VG (`AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz`,
vollständig); die Eingabengebühr nach § 24a steht in `AustrianLawLean.VwGG.Eingabengebuehr` (dort auch die Antragsarten, die § 24 Abs 2
wieder verwendet). Die Revisionsfrist und der Inhalt der Revision folgen in `AustrianLawLean.VwGG.Revisionsfrist`. Das Verfahren der
Verwaltungsgerichte regelt das VwGVG (`AustrianLawLean.VwGVG.Beschwerde`), das Verwaltungsverfahren das AVG; hier wird nur darauf
verwiesen.

Zitate:
* **§ 21 VwGG:**
  * § 21 Abs 1 Satz 1: „Parteien im Verfahren über eine Revision gegen das Erkenntnis oder den Beschluss eines Verwaltungsgerichtes wegen Rechtswidrigkeit gemäß Art. 133 Abs. 1 Z 1 bzw. Abs. 9 B-VG (Revision) sind“
  * § 21 Abs 1 Z 1: „der Revisionswerber;“
  * § 21 Abs 1 Z 2: „die belangte Behörde des Verfahrens vor dem Verwaltungsgericht, wenn gegen dessen Erkenntnis oder Beschluss nicht von ihr selbst Revision erhoben wird;“
  * § 21 Abs 1 Z 3: „in den Fällen des § 22 zweiter Satz auch der zuständige Bundesminister oder die Landesregierung;“
  * § 21 Abs 1 Z 4: „die Personen, die durch eine Aufhebung des angefochtenen Erkenntnisses oder Beschlusses oder einer Entscheidung in der Sache selbst in ihren rechtlichen Interessen berührt werden (Mitbeteiligte).“
  * § 21 Abs 2: „Auch wenn in der Revision Mitbeteiligte nicht bezeichnet sind, ist von Amts wegen darauf Bedacht zu nehmen, dass alle Mitbeteiligten gehört werden und Gelegenheit zur Wahrung ihrer Rechte erhalten.“
  * § 21 Abs 3: „Partei im Verfahren über einen Antrag auf Fristsetzung wegen Verletzung der Entscheidungspflicht durch ein Verwaltungsgericht gemäß Art. 133 Abs. 1 Z 2 B-VG (Fristsetzungsantrag) ist der Antragsteller.“
* **§ 22 VwGG:**
  * § 22 Satz 1: „Wird die Revision von einem staatlichen Organ erhoben oder ist eine andere Behörde Partei im Sinne des § 21 Abs. 1 Z 2, so kann in einer Rechtssache in den Angelegenheiten der Bundesverwaltung der zuständige Bundesminister und in den Angelegenheiten der Landesverwaltung die Landesregierung an Stelle dieses Organs bzw. dieser Behörde jederzeit in das Verfahren eintreten.“
  * § 22 Satz 2: „Dies gilt nicht, wenn“
  * § 22 Z 1: „in einer Angelegenheit des eigenen Wirkungsbereiches der Gemeinde oder eines sonstigen Selbstverwaltungskörpers ein Organ des Selbstverwaltungskörpers oder“
  * § 22 Z 2: „ein weisungsfrei gestelltes Organ“
  * § 22 Schlussteil: „Partei im Sinne des § 21 Abs. 1 Z 2 ist.“
* **§ 23 VwGG:**
  * § 23 Abs 1 Satz 1: „Die Parteien können, soweit dieses Bundesgesetz nicht anderes bestimmt, ihre Rechtssache vor dem Verwaltungsgerichtshof selbst führen oder sich durch einen Rechtsanwalt vertreten lassen.“
  * § 23 Abs 1 Satz 2: „In Abgaben- und Abgabenstrafsachen können sie sich auch durch einen Steuerberater oder Wirtschaftsprüfer vertreten lassen.“
  * § 23 Abs 2: „Der Bund, die Länder, die Gemeinden und die Gemeindeverbände, die Stiftungen, Fonds und Anstalten, die von Organen dieser Körperschaften oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von diesen Körperschaften bestellt sind, und die sonstigen Selbstverwaltungskörperschaften sowie deren Behörden werden durch ihre vertretungsbefugten oder bevollmächtigten Organe vertreten.“
  * § 23 Abs 3 Satz 1: „Mit der Vertretung des Bundes, der Länder und der Stiftungen, Fonds und Anstalten, die von Organen des Bundes oder der Länder oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von Organen dieser Körperschaften bestellt sind, sowie deren Behörden kann auch die Finanzprokuratur, mit der Vertretung der Länder, der Gemeinden und Gemeindeverbände und der Stiftungen, Fonds und Anstalten, die von Organen dieser Körperschaften oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von Organen dieser Körperschaften bestellt sind, sowie deren Behörden können auch Organe der sachlich in Betracht kommenden Bundesministerien betraut werden.“
  * § 23 Abs 3 Satz 2: „Die Finanzprokuratur und die Organe der Bundesministerien dürfen jedoch die Vertretung eines anderen Rechtsträgers als des Bundes nur übernehmen, wenn weder eine Bundesbehörde noch der Bund selbst am Verfahren beteiligt ist und bei der Vertretung von Behörden der sachlich in Betracht kommende Bundesminister, sonst der Bundesminister für Finanzen zustimmt.“
  * § 23 Abs 4: „Die Vertretung durch einen Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) oder durch die Finanzprokuratur schließt nicht aus, dass auch die Parteien selbst erscheinen und im eigenen Namen Erklärungen abgeben.“
  * § 23 Abs 5: „Die einem Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) für das Verfahren vor dem Verwaltungsgerichtshof erteilte Vollmacht ermächtigt ihn, wenn die Partei während des Verfahrens stirbt, deren Rechtsnachfolger zu vertreten.“
* **§ 24 VwGG:**
  * § 24 Abs 1 Satz 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sind die Schriftsätze beim Verwaltungsgericht einzubringen.“
  * § 24 Abs 1 Satz 2: „Unmittelbar beim Verwaltungsgerichtshof sind insbesondere einzubringen:“
  * § 24 Abs 1 Z 1: „Schriftsätze im Revisionsverfahren ab Vorlage der Revision an den Verwaltungsgerichtshof;“
  * § 24 Abs 1 Z 2: „Anträge auf Bewilligung der Verfahrenshilfe zur Abfassung und Einbringung einer Revision gegen ein Erkenntnis oder einen Beschluss des Verwaltungsgerichtes, in dem es ausgesprochen hat, dass die Revision nicht gemäß Art. 133 Abs. 4 B-VG zulässig ist;“
  * § 24 Abs 1 Z 3: „Schriftsätze im Verfahren über einen Fristsetzungsantrag, die an den Verwaltungsgerichtshof gerichtet sind.“
  * § 24 Abs 2 Satz 1: „Die Revisionen, Fristsetzungsanträge und Anträge auf Wiederaufnahme des Verfahrens und auf Wiedereinsetzung in den vorigen Stand sind durch einen bevollmächtigten Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) abzufassen und einzubringen (Anwaltspflicht).“
  * § 24 Abs 2 Satz 2: „Dies gilt nicht für“
  * § 24 Abs 2 Z 1: „Revisionen und Anträge, die vom Bund, von einem Land, von einer Stadt mit eigenem Statut oder von einer Stiftung, einem Fonds oder einer Anstalt, die von Organen dieser Gebietskörperschaften oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von Organen dieser Gebietskörperschaften bestellt sind, oder von deren Behörden oder Organen eingebracht werden;“
  * § 24 Abs 2 Z 2: „Revisionen und Anträge in Dienstrechtssachen von dem Dienst- oder Ruhestand angehörenden rechtskundigen Bediensteten des Bundes, eines Landes, einer Gemeinde oder eines Gemeindeverbandes.“
  * § 24 Abs 3 Satz 1: „Von jedem Schriftsatz samt Beilagen sind so viele gleichlautende Ausfertigungen beizubringen, dass jeder vom Verwaltungsgericht oder vom Verwaltungsgerichtshof zu verständigenden Partei oder Behörde eine Ausfertigung zugestellt und überdies eine für die Akten des Verwaltungsgerichtshofes zurückbehalten werden kann.“
  * § 24 Abs 3 Satz 2: „Sind die Beilagen sehr umfangreich, kann die Beigabe von Ausfertigungen unterbleiben.“
  * § 24 Abs 3 Satz 3: „Beilagen gemäß § 28 Abs. 4 und 5 sind nur in einfacher Ausfertigung beizubringen.“
  * § 24 Abs 3 Satz 4: „Gleichschriften bedürfen keiner Unterschrift.“
  * § 24 Abs 4 Satz 1: „Für Schriftsätze, die elektronisch eingebracht werden, genügt eine einfache Einbringung.“
  * § 24 Abs 4 Satz 2: „Soweit mehrere Ausfertigungen von im elektronischen Rechtsverkehr eingebrachten Schriftsätzen benötigt werden, hat der Verwaltungsgerichtshof die entsprechenden Ausdrucke herzustellen.“
  * § 24 Abs 4 Satz 3: „In Fällen, in denen Ausfertigungen von im elektronischen Rechtsverkehr eingebrachten Schriftsätzen mit außergewöhnlichem Umfang oder in außergewöhnlicher Anzahl benötigt werden, kann der Berichter der Partei unter Setzung einer angemessenen Frist die Beibringung der Ausfertigungen auftragen.“
* **§ 25 VwGG:**
  * § 25 Abs 1 Satz 1: „Die Parteien können beim Verwaltungsgerichtshof in die ihre Rechtssache betreffenden Akten Einsicht nehmen und sich von Akten oder Aktenbestandteilen an Ort und Stelle Abschriften selbst anfertigen oder auf ihre Kosten Kopien oder Ausdrucke erstellen lassen.“
  * § 25 Abs 1 Satz 2: „Soweit der Verwaltungsgerichtshof die die Rechtssache betreffenden Akten elektronisch führt, kann der Partei auf Verlangen die Akteneinsicht in jeder technisch möglichen Form gewährt werden.“
  * § 25 Abs 1 Satz 3: „Entwürfe von Erkenntnissen und Beschlüssen des Verwaltungsgerichtshofes und Niederschriften über seine Beratungen und Abstimmungen sind von der Akteneinsicht ausgenommen.“
  * § 25 Abs 2 Satz 1: „Soweit sie dies nicht bereits bei Vorlage von Akten an das Verwaltungsgericht getan haben, können die Behörden anlässlich der Vorlage von Akten durch das Verwaltungsgericht an den Verwaltungsgerichtshof verlangen, dass bestimmte Akten oder Aktenbestandteile im öffentlichen Interesse von der Akteneinsicht ausgenommen werden.“
  * § 25 Abs 2 Satz 2: „Hält der Berichter das Verlangen für zu weitgehend, hat er die Behörde über seine Bedenken zu hören und allenfalls einen Beschluss des Senates einzuholen.“
  * § 25 Abs 2 Satz 3: „In Aktenbestandteile, die im Verwaltungsverfahren von der Akteneinsicht ausgenommen waren, darf Akteneinsicht jedoch nicht gewährt werden.“
  * § 25 Abs 2 Satz 4: „Die Behörde hat die in Betracht kommenden Aktenbestandteile anlässlich der Vorlage der Akten zu bezeichnen.“
* **§ 25a VwGG:**
  * § 25a Abs 1 Satz 1: „Das Verwaltungsgericht hat im Spruch seines Erkenntnisses oder Beschlusses auszusprechen, ob die Revision gemäß Art. 133 Abs. 4 B-VG zulässig ist.“
  * § 25a Abs 1 Satz 2: „Der Ausspruch ist kurz zu begründen.“
  * § 25a Abs 2 Satz 1: „Eine Revision ist nicht zulässig gegen:“
  * § 25a Abs 2 Z 1: „Beschlüsse gemäß § 30a Abs. 1, 3, 8 und 9;“
  * § 25a Abs 2 Z 2: „Beschlüsse gemäß § 30b Abs. 3;“
  * § 25a Abs 2 Z 3: „Beschlüsse gemäß § 61 Abs. 2.“
  * § 25a Abs 3 Satz 1: „Gegen verfahrensleitende Beschlüsse ist eine abgesonderte Revision nicht zulässig.“
  * § 25a Abs 3 Satz 2: „Sie können erst in der Revision gegen das die Rechtssache erledigende Erkenntnis angefochten werden.“
  * § 25a Abs 4 Satz 1: „Wenn in einer Verwaltungsstrafsache oder in einer Finanzstrafsache“
  * § 25a Abs 4 Z 1: „eine Geldstrafe von bis zu 750 Euro und keine Freiheitsstrafe verhängt werden durfte und“
  * § 25a Abs 4 Z 2: „im Erkenntnis eine Geldstrafe von bis zu 400 Euro verhängt wurde,“
  * § 25a Abs 4 Schlussteil: „ist eine Revision wegen Verletzung in Rechten (Art. 133 Abs. 6 Z 1 B-VG) nicht zulässig.“
  * § 25a Abs 4a Satz 1: „Die Revision ist nicht mehr zulässig, wenn nach Verkündung oder Zustellung des Erkenntnisses oder Beschlusses ausdrücklich auf die Revision verzichtet wurde.“
  * § 25a Abs 4a Satz 2: „Der Verzicht ist dem Verwaltungsgericht schriftlich bekanntzugeben oder zu Protokoll zu erklären.“
  * § 25a Abs 4a Satz 3: „Wurde der Verzicht nicht von einem berufsmäßigen Parteienvertreter oder im Beisein eines solchen abgegeben, so kann er binnen drei Tagen schriftlich oder zur Niederschrift widerrufen werden.“
  * § 25a Abs 4a Satz 4: „Ein Verzicht ist nur zulässig, wenn die Partei zuvor über die Folgen des Verzichts belehrt wurde.“
  * § 25a Abs 4a Satz 5: „Wurde das Erkenntnis des Verwaltungsgerichts mündlich verkündet (§ 29 Abs. 2 des Verwaltungsgerichtsverfahrensgesetzes – VwGVG, BGBl. I Nr. 33/2013), ist eine Revision nur nach einem Antrag auf Ausfertigung des Erkenntnisses gemäß § 29 Abs. 4 VwGVG durch mindestens einen der hiezu Berechtigten zulässig.“
  * § 25a Abs 5: „Die Revision ist beim Verwaltungsgericht einzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 21, 22, 23, 24 und 25
VwGG ohne Treffer; § 25a VwGG ein Treffer. VwGH und VfGH: nicht abgefragt (für die Eingabengebühr siehe
`AustrianLawLean.VwGG.Eingabengebuehr`). Das Ergebnis „0 Treffer“ heißt nur, dass unter der Norm „VwGG §n“ im RIS (Justiz) nichts
verzeichnet ist.
* OGH **RS0130585** (`ECLI:AT:OGH0002:2015:RS0130585`, 1Ob127/15f; 2015-11-24; zu § 25a): »Die außerordentliche Revision an den Verwaltungsgerichtshof nach der Verwaltungsgerichtsbarkeits-Novelle 2012 ist kein den Eintritt der Rechtskraft hemmendes Rechtsmittel, sodass von einer Bindung der Zivilgerichte an ein verwaltungsgerichtliches Erkenntnis auszugehen ist, auch wenn dagegen eine außerordentliche Revision erhoben wurde.« Der Rechtssatz betrifft die Bindungswirkung eines verwaltungsgerichtlichen Erkenntnisses für die Zivilgerichte, nicht die Zulässigkeit der Revision; er stützt keine Rechenregel dieses Moduls und ist hier nur festgehalten (er steht auch bei Art 133 B-VG in `AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz`).

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Abgefragt wurde nur das RIS Justiz; die Rechtsprechung des Verwaltungsgerichtshofes
(Vwgh) zu den §§ 21 bis 25a wurde **nicht abgefragt**. Der einzige gefundene Rechtssatz (RS0130585, OGH) betrifft eine andere
Frage als der Wortlaut des § 25a. Ob die Rechtsprechung des Verwaltungsgerichtshofes vom Wortlaut abweicht, ist offen.

## Befunde

* **Wer Partei ist, hängt von der Art des Verfahrens und einer Wertung ab (`partei`):** Im Revisionsverfahren sind
  Revisionswerber, belangte Behörde, eingetretener Bundesminister oder eingetretene Landesregierung sicher Partei; die Mitbeteiligten
  nur, wenn sie „in ihren rechtlichen Interessen berührt werden“ (Wertung); im Fristsetzungsverfahren nennt § 21 Abs 3 nur den
  Antragsteller, über andere Personen schweigt er (`offen`).
* **Der Eintritt scheitert an zwei Ausnahmen (`eintritt`):** Ist die Partei nach § 21 Abs 1 Z 2 ein Organ eines Selbstverwaltungskörpers
  in dessen eigenem Wirkungsbereich oder ein weisungsfreies Organ, kann der Bundesminister oder die Landesregierung nicht an ihre
  Stelle treten; sonst kann es in Angelegenheiten der Bundesverwaltung der Bundesminister, in denen der Landesverwaltung die
  Landesregierung.
* **Eigenführung nur ohne Anwaltspflicht (`vertretung`):** § 23 Abs 1 lässt die Eigenführung zu, soweit das VwGG nichts anderes
  bestimmt; für Revision, Fristsetzungsantrag, Wiederaufnahme und Wiedereinsetzung bestimmt § 24 Abs 2 die Anwaltspflicht
  (`anwaltspflicht_schliesst_eigenfuehrung_aus`).
* **Die Ausnahmen von der Anwaltspflicht sind eng (`anwaltspflicht`):** Bund, Land, Stadt mit eigenem Statut, deren Stiftungen,
  Fonds und Anstalten sowie deren Behörden und Organe sind ausgenommen; eine Gemeinde ohne eigenes Statut ist in Z 1 nicht genannt
  (Wortlautbefund; ihre Behörden und Organe sind nur in § 23 Abs 2 für die Vertretung genannt). Dem Dienst- oder Ruhestand angehörende
  rechtskundige Bedienstete sind nur in Dienstrechtssachen ausgenommen (Z 2).
* **Die Einbringung ist zweigeteilt (`einbringungsort`):** Beim Verwaltungsgericht, solange nichts anderes bestimmt ist; unmittelbar beim
  Verwaltungsgerichtshof Revisionsschriftsätze ab der Vorlage, die Verfahrenshilfeanträge für außerordentliche Revisionen und die
  Schriftsätze im Fristsetzungsverfahren; die Revision selbst beim Verwaltungsgericht (§ 25a Abs 5).
* **Zwei Grenzen der Revision bei geringen Geldstrafen (`revisionNachAbs4`):** Die Strafdrohung darf höchstens 750 Euro betragen und keine
  Freiheitsstrafe zulassen, die verhängte Strafe höchstens 400 Euro; beides zugleich, sonst bleibt die Revision wegen
  Verletzung in Rechten zulässig. Das ist das Bundesgesetz, das Art 133 Abs 4 Satz 2 B-VG vorsieht
  (`abs4_schliesst_revision_art133_aus`).
* **Der Verzicht wirkt nur, wenn alle vier Voraussetzungen vorliegen (`verzichtWirksam`):** ausdrücklich, nach Verkündung oder
  Zustellung, dem Verwaltungsgericht bekanntgegeben, nach Belehrung; wer ohne Parteienvertreter verzichtet hat, kann binnen drei Tagen
  widerrufen (`verzicht_widerruf_grenzen`).
* **Nach mündlicher Verkündung braucht die Revision einen Antrag auf Ausfertigung (`ausfertigungsantragErfuellt`).**
* **Beschlüsse sind nur zum Teil revisionsfähig (`revisionGegenBeschluss`):** gegen die Beschlüsse nach § 30a Abs 1, 3, 8, 9, § 30b Abs 3
  und § 61 Abs 2 nicht; verfahrensleitende Beschlüsse sind nur mit dem erledigenden Erkenntnis anfechtbar; für andere Beschlüsse sagt
  § 25a nichts.
* **Nicht-Leerheit:** Jeder Ausgang von `partei`, `eintritt`, `einbringungsort`, `revisionNachAbs4` und `verzichtWirksam` kommt in einem
  Beispiel vor.

**Annahmen:**

* **Lesart zu § 25a Abs 4a Satz 3:** Die Frist von drei Tagen rechnet vom Tag der Abgabe des Verzichts; ihr rechnerisches Ende
  ist der dritte Tag danach (der Tag der Abgabe zählt nicht mit, § 32 Abs 1 AVG). Fällt das Ende auf einen Samstag, Sonntag oder
  Feiertag, endet die Frist am nächsten Werktag (§ 33 Abs 2 AVG; für das Verfahren vor dem Verwaltungsgerichtshof gilt das AVG nach
  § 62 Abs 1 VwGG). Das Modell rechnet das mit `fristEndeTage` aus `AVG.Fristen`, also mit derselben Verschiebung wie
  `Revisionsfrist.fristende` (dort über `fristEndeWochen`); der Kalender ist Eingabe (`widerruf_montag_nach_wochenende`). Der frühere Verweis auf „§ 33 VwGG“ war falsch: § 33 VwGG
  regelt die Einstellung wegen Gegenstandslosigkeit, nicht die Fristberechnung.
* **Lesart zu § 25a Abs 4a Satz 2:** Das Modell behandelt die schriftliche Bekanntgabe oder Erklärung zu Protokoll als Voraussetzung
  der Wirkung; der Wortlaut nennt für ihr Fehlen keine ausdrückliche Folge.
* **Lesart zu § 25 Abs 2:** Ob das Verlangen der Behörde im öffentlichen Interesse anerkannt wird, ist eine Wertung (der Berichter
  oder der Senat entscheidet); Aktenbestandteile, die im Verwaltungsverfahren ausgenommen waren, bleiben es in jedem Fall.
* **Lesart zu § 24 Abs 4 Satz 1:** Bei elektronischer Einbringung ist nur eine Ausfertigung beizubringen; die Ausdrucke stellt der
  Verwaltungsgerichtshof her.
* **Lesart zu § 21 Abs 1 Z 3:** Der Wortlaut verweist auf „§ 22 zweiter Satz“. Im Text des § 22 steht im zweiten Satz aber die
  Ausnahme (beginnend mit „Dies gilt nicht“); der Eintritt des Bundesministers oder der Landesregierung steht im ersten Satz. Das Modell
  liest die Verweisung als „Eintritt nach § 22“ (`Beteiligter.eingetreten`, berechnet von `eintritt`) und nimmt einen Redaktionsfehler
  des Gesetzes an; der Eintritt ist Tatsache der Eingabe.
* **Annahme zu § 24 Abs 3 Satz 1 und Abs 4 Satz 1:** `ausfertigungenSchriftsatz` nennt die Regelzahl; die Ausnahmen des Abs 3 Satz 2
  (sehr umfangreiche Beilagen) und des Abs 4 Satz 3 (Auftrag des Berichters) stehen daneben als Wertungen in `beigabeKannUnterbleiben`
  und `berichterKannAuftragen`.

## Mutationstest

Werkzeug `tools/mutiere.py` (am 16. Dezember 2026): 139 Mutanten, 129 gültig, 128 getötet, **1 überlebt**, 10 ungültig (Fehler in der Definition).
* Überlebender: `widerrufsfristEnde` mit vertauschten Argumenten von `fristEndeTage` (Tag der Abgabe und drei): äquivalent, weil
  `fristEndeTage` das Ereignis und die Zahl der Tage addiert und die Addition kommutativ ist.
* `beigabeKannUnterbleiben` hat keinen gültigen Mutanten: Die Funktion ist die Identität auf der Eingabewertung (die Ausnahme ist nur
  Eingabe, siehe „Annahmen“); `ausfertigungen_ausnahmen` rechnet alle drei Werte.

## Nicht modelliert

* @nicht-modelliert p21/abs2: Amtspflicht, Mitbeteiligte zu hören und ihnen Gelegenheit zur Wahrung ihrer Rechte zu geben: Verfahrenshandlung ohne Frist; die Eigenschaft der Mitbeteiligten ist in `partei` erfasst.
* @nicht-modelliert p22/t1/satz2: Einleitung der beiden Ausnahmen (Z 1 und Z 2), die in `eintritt` als Parameter `ParteiOrgan` stehen.
* @nicht-modelliert p23/abs2: Die Vertretung der Gebietskörperschaften und sonstigen Selbstverwaltungskörper durch ihre vertretungsbefugten oder bevollmächtigten Organe verweist auf das Organisationsrecht dieser Körperschaften, das nicht Teil dieses Pakets ist.
* @nicht-modelliert p23/abs4: Klarstellung, dass die Parteien auch selbst erscheinen und Erklärungen abgeben können: Erlaubnis ohne Bedingung.
* @nicht-modelliert p24/abs3/satz4: Gleichschriften bedürfen keiner Unterschrift: Formvorschrift ohne Eingabe, an der sie sich zeigt.
* @nicht-modelliert p24/abs4/satz2: Pflicht des Gerichtshofes, die Ausdrucke elektronisch eingebrachter Schriftsätze herzustellen: Organisationspflicht des Gerichts ohne Frist.
* @nicht-modelliert p25/abs1/satz2: Akteneinsicht „in jeder technisch möglichen Form“ bei elektronischer Aktenführung auf Verlangen: Ausgestaltung ohne messbare Voraussetzung.
* @nicht-modelliert p25/abs2/satz2: Verfahrensschritt des Berichters (Behörde hören, Senatsbeschluss einholen); sein Ergebnis ist die Wertung `ausnahmeAnerkannt` in `akteneinsicht`.
* @nicht-modelliert p25/abs2/satz4: Pflicht der Behörde, die Aktenbestandteile bei der Vorlage zu bezeichnen: Verfahrenspflicht ohne Frist.
* @nicht-modelliert p25a/abs1/satz2: Pflicht zur kurzen Begründung des Ausspruchs: der Maßstab „kurz“ ist nicht prüfbar.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 25a VwGG (Parteien, Eintritt, Vertretung, Einbringung und Anwaltspflicht, Ausfertigungen, Akteneinsicht, Revision: Beschlüsse, geringe Geldstrafen, Verzicht), OGH RS0130585 | `partei_beispiele`, `anwaltspflicht_beispiele`, `revisionNachAbs4_grenzen`, `abs4_schliesst_revision_art133_aus`, `verzicht_widerruf_grenzen`

namespace AustrianLawLean.VwGG.AllgemeineBestimmungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag Kalender fristEndeTage kalender2026 tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VwGG.Eingabengebuehr (Antrag)
open AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz (Rechtsfrage revisionZulaessig)

/-! ## Parteien (§ 21) und Eintritt (§ 22) -/

/-- Die Art des Verfahrens vor dem Verwaltungsgerichtshof, für die § 21 die Parteien bestimmt. -/
inductive Verfahren where
  /-- Verfahren über eine Revision (Abs 1). -/
  | revision
  /-- Verfahren über einen Antrag auf Fristsetzung (Abs 3). -/
  | fristsetzung
  deriving DecidableEq, Repr

/-- Eine Person oder Stelle und ihre Merkmale für § 21. -/
structure Beteiligter where
  /-- Revisionswerber, im Fristsetzungsverfahren Antragsteller. -/
  verfahrensfuehrer : Bool
  /-- Belangte Behörde des Verfahrens vor dem Verwaltungsgericht. -/
  belangteBehoerde : Bool
  /-- Der zuständige Bundesminister oder die Landesregierung ist nach § 22 eingetreten. -/
  eingetreten : Bool
  /-- Wird durch eine Aufhebung des angefochtenen Erkenntnisses oder Beschlusses oder eine Entscheidung in der Sache selbst in den
  rechtlichen Interessen berührt (Wertung; Z 4). -/
  inRechtlichenInteressenBeruehrt : Wertung := .offen
  deriving DecidableEq, Repr

/-- **§ 21 Abs 1 und 3:** Parteien im Revisionsverfahren sind der Revisionswerber (Z 1), die belangte Behörde, wenn nicht von ihr
selbst Revision erhoben wird (Z 2), in den Fällen des § 22 zweiter Satz auch der Bundesminister oder die Landesregierung (Z 3) und die
Mitbeteiligten, die in ihren rechtlichen Interessen berührt werden (Z 4: Wertung); im Fristsetzungsverfahren ist der Antragsteller
Partei (Abs 3), über andere Personen sagt der Absatz nichts (`offen`). Feststehende Gründe schlagen die offene Mitbeteiligung.
@key p21/abs1/satz1
@key p21/abs1/z1
@key p21/abs1/z2
@key p21/abs1/z3
@key p21/abs1/z4
@key p21/abs3 -/
def partei (v : Verfahren) (b : Beteiligter) : Wertung :=
  match v with
  | .revision =>
    if b.verfahrensfuehrer || b.belangteBehoerde || b.eingetreten then .ja else b.inRechtlichenInteressenBeruehrt
  | .fristsetzung => if b.verfahrensfuehrer then .ja else .offen

/-- Das Gebiet der Verwaltung (§ 22 Satz 1). -/
inductive Verwaltungsbereich where
  /-- Angelegenheiten der Bundesverwaltung. -/
  | bund
  /-- Angelegenheiten der Landesverwaltung. -/
  | land
  deriving DecidableEq, Repr

/-- Die Art der Partei nach § 21 Abs 1 Z 2 für die Ausnahmen des § 22 Satz 2. -/
inductive ParteiOrgan where
  /-- Jedes andere Organ oder jede andere Behörde. -/
  | sonstiges
  /-- Ein Organ eines Selbstverwaltungskörpers in einer Angelegenheit seines eigenen Wirkungsbereiches (Z 1). -/
  | selbstverwaltungEigenerWirkungsbereich
  /-- Ein weisungsfrei gestelltes Organ (Z 2). -/
  | weisungsfrei
  deriving DecidableEq, Repr

/-- Wer eintreten kann. -/
inductive Eintritt where
  /-- Der zuständige Bundesminister kann jederzeit eintreten. -/
  | bundesminister
  /-- Die Landesregierung kann jederzeit eintreten. -/
  | landesregierung
  /-- Der Eintritt ist durch Satz 2 ausgeschlossen. -/
  | ausgeschlossen
  /-- Satz 1 greift nicht: weder erhebt ein staatliches Organ die Revision noch ist eine andere Behörde Partei nach § 21 Abs 1 Z 2. -/
  | nichtVorgesehen
  deriving DecidableEq, Repr

/-- **§ 22:** Wird die Revision von einem staatlichen Organ erhoben oder ist eine andere Behörde Partei im Sinn des § 21 Abs 1 Z 2,
kann in Angelegenheiten der Bundesverwaltung der zuständige Bundesminister und in denen der Landesverwaltung die Landesregierung
anstelle dieses Organs jederzeit eintreten, es sei denn, die Partei nach § 21 Abs 1 Z 2 ist ein Organ eines Selbstverwaltungskörpers
im eigenen Wirkungsbereich (Z 1) oder ein weisungsfrei gestelltes Organ (Z 2).
@key p22/t1/satz1
@key p22/z1
@key p22/z2
@key p22/s1 -/
def eintritt (bereich : Verwaltungsbereich) (organ : ParteiOrgan) (staatlichesOrganOderBehoerdePartei : Bool) : Eintritt :=
  if !staatlichesOrganOderBehoerdePartei then .nichtVorgesehen
  else
    match organ with
    | .selbstverwaltungEigenerWirkungsbereich => .ausgeschlossen
    | .weisungsfrei => .ausgeschlossen
    | .sonstiges =>
      match bereich with
      | .bund => .bundesminister
      | .land => .landesregierung

/-! ## Vertretung (§ 23) -/

/-- Wer eine Partei im Verfahren vertritt (§ 23 Abs 1). -/
inductive Vertreter where
  /-- Die Partei selbst. -/
  | parteiSelbst
  /-- Ein Rechtsanwalt. -/
  | rechtsanwalt
  /-- Ein Steuerberater. -/
  | steuerberater
  /-- Ein Wirtschaftsprüfer. -/
  | wirtschaftspruefer
  deriving DecidableEq, Repr

/-- **§ 23 Abs 1:** Die Parteien können, soweit das VwGG nichts anderes bestimmt (Anwaltspflicht nach § 24 Abs 2), ihre Rechtssache
selbst führen oder sich durch einen Rechtsanwalt vertreten lassen; in Abgaben- und Abgabenstrafsachen auch durch einen
Steuerberater oder Wirtschaftsprüfer. Außerhalb von Abgabensachen sagt der Absatz zu Steuerberater und Wirtschaftsprüfer nichts
(`offen`, nicht `nein`).
@key p23/abs1/satz1
@key p23/abs1/satz2 -/
def vertretung (v : Vertreter) (abgabenOderAbgabenstrafsache anwaltspflicht : Bool) : Wertung :=
  match v with
  | .parteiSelbst => if anwaltspflicht then .nein else .ja
  | .rechtsanwalt => .ja
  | .steuerberater => if abgabenOderAbgabenstrafsache then .ja else .offen
  | .wirtschaftspruefer => if abgabenOderAbgabenstrafsache then .ja else .offen

/-- Die Rechtsträger des § 23 Abs 3 Satz 1. -/
inductive Traeger where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  /-- Eine Gemeinde oder ein Gemeindeverband. -/
  | gemeindeOderVerband
  /-- Eine vom Bund verwaltete Stiftung, ein Fonds oder eine Anstalt. -/
  | stiftungDesBundes
  /-- Eine vom Land verwaltete Stiftung, ein Fonds oder eine Anstalt. -/
  | stiftungDesLandes
  /-- Eine von Gemeindeorganen verwaltete Stiftung, ein Fonds oder eine Anstalt. -/
  | stiftungDerGemeinde
  deriving DecidableEq, Repr

/-- Wer mit der Vertretung betraut werden kann (§ 23 Abs 3 Satz 1). -/
inductive Betrauter where
  /-- Die Finanzprokuratur. -/
  | finanzprokuratur
  /-- Organe der sachlich in Betracht kommenden Bundesministerien. -/
  | bundesministerium
  deriving DecidableEq, Repr

/-- **§ 23 Abs 3 Satz 1:** Mit der Vertretung des Bundes, der Länder und der vom Bund oder Land verwalteten Stiftungen kann auch die
Finanzprokuratur, mit der der Länder, der Gemeinden und Gemeindeverbände und der von Land und Gemeinden verwalteten Stiftungen
können auch Organe der Bundesministerien betraut werden (`some true`); für die übrigen Paarungen sagt der Satz nichts (`none`).
@key p23/abs3/satz1 -/
def kannBetrautWerden (t : Traeger) (b : Betrauter) : Option Bool :=
  match b, t with
  | .finanzprokuratur, .bund => some true
  | .finanzprokuratur, .land => some true
  | .finanzprokuratur, .stiftungDesBundes => some true
  | .finanzprokuratur, .stiftungDesLandes => some true
  | .bundesministerium, .land => some true
  | .bundesministerium, .gemeindeOderVerband => some true
  | .bundesministerium, .stiftungDesLandes => some true
  | .bundesministerium, .stiftungDerGemeinde => some true
  | _, _ => none

/-- Die Stelle, deren Zustimmung nach § 23 Abs 3 Satz 2 nötig ist. -/
inductive Zustimmung where
  /-- Der sachlich in Betracht kommende Bundesminister (bei der Vertretung von Behörden). -/
  | sachlicherMinister
  /-- Der Bundesminister für Finanzen (sonst). -/
  | finanzminister
  deriving DecidableEq, Repr

/-- **§ 23 Abs 3 Satz 2:** Finanzprokuratur und Organe der Bundesministerien dürfen die Vertretung eines anderen Rechtsträgers als
des Bundes nur übernehmen, wenn weder eine Bundesbehörde noch der Bund selbst am Verfahren beteiligt ist und der sachlich in
Betracht kommende Bundesminister (bei Behörden), sonst der Bundesminister für Finanzen zustimmt. Ergebnis: ob Satz 2 der
Übernahme nicht entgegensteht (für die Vertretung des Bundes beschränkt Satz 2 nicht).
@key p23/abs3/satz2 -/
def uebernahmeNichtGesperrt (vertretenerIstBund bundOderBundesbehoerdeBeteiligt zustimmung : Bool) : Bool :=
  vertretenerIstBund || (!bundOderBundesbehoerdeBeteiligt && zustimmung)

/-- Wer zustimmen muss: der sachlich zuständige Minister bei der Vertretung von Behörden, sonst der Finanzminister. -/
def zustimmendeStelle (vertretenIstBehoerde : Bool) : Zustimmung :=
  if vertretenIstBehoerde then .sachlicherMinister else .finanzminister

/-- **§ 23 Abs 5:** Die einem Rechtsanwalt (Steuerberater, Wirtschaftsprüfer) erteilte Vollmacht ermächtigt ihn, wenn die Partei
während des Verfahrens stirbt, deren Rechtsnachfolger zu vertreten. Ist die Partei nicht gestorben, sagt der Absatz nichts
(`none`).
@key p23/abs5 -/
def vollmachtErfasstRechtsnachfolger (parteiGestorben : Bool) : Option Bool :=
  if parteiGestorben then some true else none

/-! ## Schriftsätze (§ 24) -/

/-- Wo ein Schriftsatz einzubringen ist. -/
inductive Einbringungsort where
  /-- Beim Verwaltungsgericht. -/
  | verwaltungsgericht
  /-- Unmittelbar beim Verwaltungsgerichtshof. -/
  | verwaltungsgerichtshof
  /-- Beim Verwaltungsgericht, sofern das Gesetz nichts anderes bestimmt (Satz 1, Auffangregel). -/
  | verwaltungsgerichtVorbehaltlichAnderem
  deriving DecidableEq, Repr

/-- Die Art des Schriftsatzes für die Einbringung. -/
inductive Schriftsatz where
  /-- Die Revision selbst (vor der Vorlage an den Verwaltungsgerichtshof; § 25a Abs 5). -/
  | revision
  /-- Ein Schriftsatz im Revisionsverfahren ab der Vorlage der Revision (Z 1). -/
  | revisionsverfahrenAbVorlage
  /-- Ein Antrag auf Verfahrenshilfe zur Abfassung und Einbringung einer außerordentlichen Revision (Z 2). -/
  | verfahrenshilfeAusserordentlicheRevision
  /-- Ein an den Verwaltungsgerichtshof gerichteter Schriftsatz im Fristsetzungsverfahren (Z 3). -/
  | fristsetzungsverfahrenAnVwGH
  /-- Jeder andere Schriftsatz. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1 und § 25a Abs 5:** Schriftsätze sind, soweit das VwGG nichts anderes bestimmt, beim Verwaltungsgericht einzubringen;
unmittelbar beim Verwaltungsgerichtshof insbesondere die Schriftsätze im Revisionsverfahren ab Vorlage, die Anträge auf Verfahrenshilfe
für außerordentliche Revisionen und die Schriftsätze im Fristsetzungsverfahren, die an ihn gerichtet sind. Die Revision ist beim
Verwaltungsgericht einzubringen. Andere Schriftsätze: Verwaltungsgericht, vorbehaltlich anderer Bestimmungen.
@key p24/abs1/satz1
@key p24/abs1/satz2
@key p24/abs1/z1
@key p24/abs1/z2
@key p24/abs1/z3
@key p25a/abs5 -/
def einbringungsort : Schriftsatz → Einbringungsort
  | .revision => .verwaltungsgericht
  | .revisionsverfahrenAbVorlage => .verwaltungsgerichtshof
  | .verfahrenshilfeAusserordentlicheRevision => .verwaltungsgerichtshof
  | .fristsetzungsverfahrenAnVwGH => .verwaltungsgerichtshof
  | .sonstiger => .verwaltungsgerichtVorbehaltlichAnderem

/-- Wer einen Antrag einbringt (§ 24 Abs 2 Satz 2). -/
inductive Einbringer where
  /-- Eine Privatperson, Gemeinde ohne eigenes Statut oder jede Stelle, die nicht in Satz 2 genannt ist. -/
  | sonstiger
  /-- Der Bund, ein Land, eine Stadt mit eigenem Statut, eine von diesen verwaltete Stiftung, ein Fonds oder eine Anstalt, oder deren
  Behörden oder Organe (Z 1). -/
  | gebietskoerperschaftOderBehoerde
  /-- Ein dem Dienst- oder Ruhestand angehörender rechtskundiger Bediensteter des Bundes, eines Landes, einer Gemeinde oder eines
  Gemeindeverbandes; `inDienstrechtssache` ist wahr in einer Dienstrechtssache (Z 2). -/
  | rechtskundigerBediensteter (inDienstrechtssache : Bool)
  deriving DecidableEq, Repr

/-- **§ 24 Abs 2:** Revisionen, Fristsetzungsanträge und Anträge auf Wiederaufnahme und Wiedereinsetzung sind durch einen
bevollmächtigten Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) abzufassen und einzubringen (Anwaltspflicht), außer bei den
Einbringern der Z 1 und Z 2. Für andere Eingaben sagt § 24 Abs 2 nichts (`none`).
@key p24/abs2/satz1
@key p24/abs2/satz2
@key p24/abs2/z1
@key p24/abs2/z2 -/
def anwaltspflicht (a : Antrag) (e : Einbringer) : Option Bool :=
  match a with
  | .sonstige => none
  | _ =>
    match e with
    | .gebietskoerperschaftOderBehoerde => some false
    | .rechtskundigerBediensteter true => some false
    | .rechtskundigerBediensteter false => some true
    | .sonstiger => some true

/-- **§ 24 Abs 3 Satz 1 und Abs 4 Satz 1:** Zahl der beizubringenden Ausfertigungen eines Schriftsatzes: so viele, dass jeder zu
verständigenden Partei oder Behörde eine zugestellt und eine für die Akten zurückbehalten werden kann; bei elektronischer
Einbringung genügt eine einfache Einbringung.
@key p24/abs3/satz1
@key p24/abs4/satz1 -/
def ausfertigungenSchriftsatz (zuVerstaendigen : Nat) (elektronisch : Bool) : Nat :=
  if elektronisch then 1 else zuVerstaendigen + 1

/-- **§ 24 Abs 3 Satz 2:** Sind die Beilagen „sehr umfangreich“, kann die Beigabe von Ausfertigungen unterbleiben. Ob die Beilagen sehr
umfangreich sind, hat im Gesetz keinen Maßstab und ist Eingabe (Wertung); ein feststehendes „nein“ schließt die Ausnahme aus, sonst
bleibt es bei `offen`. Die Regelzahl steht in `ausfertigungenSchriftsatz` und `ausfertigungenBeilage`.
@key p24/abs3/satz2 -/
def beigabeKannUnterbleiben (sehrUmfangreich : Wertung) : Wertung := sehrUmfangreich

/-- **§ 24 Abs 4 Satz 3:** Werden bei elektronischer Einbringung Ausfertigungen in außergewöhnlichem Umfang oder in außergewöhnlicher
Anzahl benötigt, kann der Berichter der Partei unter Setzung einer angemessenen Frist die Beibringung auftragen. Nur bei
elektronischer Einbringung (sonst `nein`); ob der Umfang oder die Anzahl außergewöhnlich ist, ist Eingabe (Wertung). Die angemessene
Frist ist nicht gerechnet.
@key p24/abs4/satz3 -/
def berichterKannAuftragen (elektronisch : Bool) (aussergewoehnlich : Wertung) : Wertung :=
  if elektronisch then aussergewoehnlich else .nein

/-- **§ 24 Abs 3 Satz 3:** Beilagen nach § 28 Abs 4 und 5 sind nur in einfacher Ausfertigung beizubringen; andere Beilagen wie der
Schriftsatz.
@key p24/abs3/satz3 -/
def ausfertigungenBeilage (zuVerstaendigen : Nat) (elektronisch beilageNachP28Abs4Oder5 : Bool) : Nat :=
  if beilageNachP28Abs4Oder5 then 1 else ausfertigungenSchriftsatz zuVerstaendigen elektronisch

/-! ## Akteneinsicht (§ 25) -/

/-- Der Aktenbestandteil, in den Einsicht begehrt wird. -/
inductive Aktenbestandteil where
  /-- Ein Entwurf eines Erkenntnisses oder Beschlusses des Verwaltungsgerichtshofes. -/
  | entwurf
  /-- Eine Niederschrift über Beratungen und Abstimmungen des Verwaltungsgerichtshofes. -/
  | niederschriftBeratung
  /-- Ein sonstiger Aktenbestandteil; `imVerwaltungsverfahrenAusgenommen`: schon im Verwaltungsverfahren von der Akteneinsicht
  ausgenommen; `behoerdeVerlangtAusnahme`: die Behörde verlangt bei der Vorlage die Ausnahme im öffentlichen Interesse;
  `ausnahmeAnerkannt`: Wertung, ob das Verlangen anerkannt wird. -/
  | sonstiger (imVerwaltungsverfahrenAusgenommen behoerdeVerlangtAusnahme : Bool) (ausnahmeAnerkannt : Wertung)
  deriving DecidableEq, Repr

/-- **§ 25 Abs 1 und 2:** Die Parteien können in die Akten ihrer Rechtssache Einsicht nehmen; ausgenommen sind Entwürfe von
Erkenntnissen und Beschlüssen und Niederschriften über Beratungen und Abstimmungen (Abs 1 Satz 3), Aktenbestandteile, die im
Verwaltungsverfahren ausgenommen waren (Abs 2 Satz 3), und solche, deren Ausnahme die Behörde im öffentlichen Interesse verlangt
und die anerkannt wird (Abs 2 Satz 1; Wertung).
@key p25/abs1/satz1
@key p25/abs1/satz3
@key p25/abs2/satz1
@key p25/abs2/satz3 -/
def akteneinsicht : Aktenbestandteil → Wertung
  | .entwurf => .nein
  | .niederschriftBeratung => .nein
  | .sonstiger ausgenommen verlangt anerkannt =>
    if ausgenommen then .nein
    else if verlangt then Wertung.nicht anerkannt
    else .ja

/-! ## Revision (§ 25a) -/

/-- Der Ausspruch des Verwaltungsgerichtes über die Zulässigkeit der Revision (§ 25a Abs 1 Satz 1).
@key p25a/abs1/satz1 -/
inductive Ausspruch where
  /-- Das Verwaltungsgericht hat die Revision für zulässig erklärt (ordentliche Revision). -/
  | zulaessig
  /-- Das Verwaltungsgericht hat ausgesprochen, dass die Revision nicht zulässig ist. -/
  | nichtZulaessig
  /-- Der Ausspruch fehlt im Spruch. -/
  | fehlt
  deriving DecidableEq, Repr

/-- Die Beschlüsse, bei denen § 25a Abs 2 und 3 über die Revision entscheidet. -/
inductive Beschluss where
  /-- Beschluss nach § 30a Abs 1. -/
  | nach30aAbs1
  /-- Beschluss nach § 30a Abs 3. -/
  | nach30aAbs3
  /-- Beschluss nach § 30a Abs 8. -/
  | nach30aAbs8
  /-- Beschluss nach § 30a Abs 9. -/
  | nach30aAbs9
  /-- Beschluss nach § 30b Abs 3. -/
  | nach30bAbs3
  /-- Beschluss nach § 61 Abs 2. -/
  | nach61Abs2
  /-- Ein verfahrensleitender Beschluss. -/
  | verfahrensleitend
  /-- Jeder andere Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Weg, einen Beschluss anzufechten. -/
inductive Anfechtung where
  /-- Eine Revision ist nicht zulässig. -/
  | ausgeschlossen
  /-- Nicht abgesondert; erst in der Revision gegen das die Rechtssache erledigende Erkenntnis. -/
  | mitErledigendemErkenntnis
  /-- § 25a regelt es nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 25a Abs 2 und 3:** Eine Revision ist gegen die Beschlüsse nach § 30a Abs 1, 3, 8 und 9, § 30b Abs 3 und § 61 Abs 2 nicht
zulässig; gegen verfahrensleitende Beschlüsse ist eine abgesonderte Revision nicht zulässig, sie können erst in der Revision gegen
das erledigende Erkenntnis angefochten werden. Für andere Beschlüsse sagt § 25a nichts.
@key p25a/abs2/satz1
@key p25a/abs2/z1
@key p25a/abs2/z2
@key p25a/abs2/z3
@key p25a/abs3/satz1
@key p25a/abs3/satz2 -/
def revisionGegenBeschluss : Beschluss → Anfechtung
  | .nach30aAbs1 => .ausgeschlossen
  | .nach30aAbs3 => .ausgeschlossen
  | .nach30aAbs8 => .ausgeschlossen
  | .nach30aAbs9 => .ausgeschlossen
  | .nach30bAbs3 => .ausgeschlossen
  | .nach61Abs2 => .ausgeschlossen
  | .verfahrensleitend => .mitErledigendemErkenntnis
  | .sonstiger => .nichtGeregelt

/-- Der Ausgang von § 25a Abs 4. -/
inductive Abs4 where
  /-- Die Revision wegen Verletzung in Rechten ist nicht zulässig. -/
  | revisionAusgeschlossen
  /-- Abs 4 greift nicht: Die Revision bleibt von Abs 4 unberührt. -/
  | greiftNicht
  deriving DecidableEq, Repr

/-- **§ 25a Abs 4:** Wenn in einer Verwaltungsstrafsache oder Finanzstrafsache eine Geldstrafe bis zu 750 Euro und keine
Freiheitsstrafe verhängt werden durfte (`drohungCent` höchstens 75 000 Cent, `freiheitsstrafeMoeglich` falsch) und im Erkenntnis
eine Geldstrafe bis zu 400 Euro verhängt wurde (`verhaengtCent` höchstens 40 000 Cent), ist die Revision wegen Verletzung in
Rechten (Art 133 Abs 6 Z 1 B-VG) nicht zulässig. Ohne eine der Voraussetzungen greift Abs 4 nicht.
@key p25a/abs4/satz1
@key p25a/abs4/z1
@key p25a/abs4/z2
@key p25a/abs4/s1 -/
def revisionNachAbs4 (verwaltungsOderFinanzstrafsache wegenRechtsverletzung : Bool) (drohungCent : Nat)
    (freiheitsstrafeMoeglich : Bool) (verhaengtCent : Nat) : Abs4 :=
  if verwaltungsOderFinanzstrafsache && wegenRechtsverletzung && decide (drohungCent ≤ 75000) && !freiheitsstrafeMoeglich &&
      decide (verhaengtCent ≤ 40000)
  then .revisionAusgeschlossen else .greiftNicht

/-- Die Geringfügigkeit der Geldstrafe für Art 133 Abs 4 Satz 2 B-VG: `ja`, wenn Abs 4 die Revision ausschließt; sonst `offen`
(Art 133 Abs 4 Satz 2 nennt die Grenze nicht, Abs 4 greift nur in den dort genannten Fällen). -/
def geringeGeldstrafe : Abs4 → Wertung
  | .revisionAusgeschlossen => .ja
  | .greiftNicht => .offen

/-- Die Angaben zu einem Verzicht auf die Revision (§ 25a Abs 4a). -/
structure Verzicht where
  /-- Ausdrücklich erklärt (Satz 1). -/
  ausdruecklich : Bool
  /-- Nach Verkündung oder Zustellung des Erkenntnisses oder Beschlusses erklärt (Satz 1). -/
  nachVerkuendungOderZustellung : Bool
  /-- Dem Verwaltungsgericht schriftlich bekanntgegeben oder zu Protokoll erklärt (Satz 2). -/
  bekanntgegeben : Bool
  /-- Vorher über die Folgen belehrt (Satz 4). -/
  belehrt : Bool
  /-- Von einem berufsmäßigen Parteienvertreter oder in seinem Beisein abgegeben (Satz 3). -/
  mitParteienvertreter : Bool
  /-- Der Tag der Abgabe. -/
  abgegebenAm : Datum
  /-- Der Tag des Widerrufs, falls widerrufen wurde. -/
  widerrufenAm : Option Datum
  deriving DecidableEq, Repr

/-- Das Ende der Widerrufsfrist: drei Tage nach der Abgabe (§ 32 Abs 1 AVG), fällt es auf einen Samstag, Sonntag oder Feiertag,
der nächste Werktag (§ 33 Abs 2 AVG); dieselbe Berechnung wie `Revisionsfrist.fristende` (Lesart siehe „Annahmen“). -/
def widerrufsfristEnde (k : Kalender) (v : Verzicht) : Tag :=
  fristEndeTage k (AustrianLawLean.Grundlagen.Datum.toTag v.abgegebenAm) 3

/-- **§ 25a Abs 4a Satz 3:** Wurde der Verzicht nicht von einem berufsmäßigen Parteienvertreter oder in dessen Beisein abgegeben,
kann er binnen drei Tagen schriftlich oder zur Niederschrift widerrufen werden: Der Widerruf ist wirksam, wenn kein
Parteienvertreter beteiligt war, er nicht vor der Abgabe und spätestens am Ende der Frist erfolgt.
@key p25a/abs4a/satz3 -/
def widerrufWirksam (k : Kalender) (v : Verzicht) : Bool :=
  match v.widerrufenAm with
  | none => false
  | some w =>
    !v.mitParteienvertreter && Datum.le v.abgegebenAm w &&
      decide (AustrianLawLean.Grundlagen.Datum.toTag w ≤ widerrufsfristEnde k v)

/-- **§ 25a Abs 4a Satz 1, 2, 4:** Die Revision ist nicht mehr zulässig, wenn nach Verkündung oder Zustellung ausdrücklich auf sie
verzichtet wurde; der Verzicht ist dem Verwaltungsgericht bekanntzugeben (Lesart), und er ist nur zulässig, wenn die Partei zuvor
belehrt wurde; ein wirksam widerrufener Verzicht wirkt nicht (Satz 3).
@key p25a/abs4a/satz1
@key p25a/abs4a/satz2
@key p25a/abs4a/satz4 -/
def verzichtWirksam (k : Kalender) (v : Verzicht) : Bool :=
  v.ausdruecklich && v.nachVerkuendungOderZustellung && v.bekanntgegeben && v.belehrt && !widerrufWirksam k v

/-- **§ 25a Abs 4a Satz 5:** Wurde das Erkenntnis mündlich verkündet, ist die Revision nur nach einem Antrag auf Ausfertigung
(§ 29 Abs 4 VwGVG) durch mindestens einen der Berechtigten zulässig. Ergebnis: ob diese Voraussetzung erfüllt ist (bei nicht
mündlicher Verkündung entfällt sie).
@key p25a/abs4a/satz5 -/
def ausfertigungsantragErfuellt (muendlichVerkuendet antragVonBerechtigtem : Bool) : Bool :=
  !muendlichVerkuendet || antragVonBerechtigtem

/-! ## Beispiele und Sätze -/

/-- Ein Beteiligter für Beispiele (Revisionswerber/Antragsteller, belangte Behörde, eingetreten, Wertung der Berührung). -/
def beispielBeteiligter (verfahrensfuehrer belangteBehoerde eingetreten : Bool) (beruehrt : Wertung := .offen) : Beteiligter :=
  { verfahrensfuehrer := verfahrensfuehrer, belangteBehoerde := belangteBehoerde, eingetreten := eingetreten,
    inRechtlichenInteressenBeruehrt := beruehrt }

/-- Parteien im Revisionsverfahren: alle Ausgänge (Revisionswerber, belangte Behörde, Eingetretene sicher; Mitbeteiligte nach der
Wertung; feststehend schlägt offen); im Fristsetzungsverfahren nur der Antragsteller. -/
theorem partei_beispiele :
    partei .revision (beispielBeteiligter true false false) = .ja ∧
    partei .revision (beispielBeteiligter false true false) = .ja ∧
    partei .revision (beispielBeteiligter false false true) = .ja ∧
    partei .revision (beispielBeteiligter false false false .ja) = .ja ∧
    partei .revision (beispielBeteiligter false false false .nein) = .nein ∧
    partei .revision (beispielBeteiligter false false false) = .offen ∧
    partei .revision (beispielBeteiligter true false false .nein) = .ja ∧
    partei .fristsetzung (beispielBeteiligter true true true) = .ja ∧
    partei .fristsetzung (beispielBeteiligter false true false) = .offen := by
  decide

/-- Eintritt: alle Ausgänge und beide Ausnahmen. -/
theorem eintritt_beispiele :
    eintritt .bund .sonstiges true = .bundesminister ∧ eintritt .land .sonstiges true = .landesregierung ∧
    eintritt .bund .selbstverwaltungEigenerWirkungsbereich true = .ausgeschlossen ∧
    eintritt .land .weisungsfrei true = .ausgeschlossen ∧ eintritt .bund .sonstiges false = .nichtVorgesehen ∧
    eintritt .bund .weisungsfrei false = .nichtVorgesehen := by
  decide

/-- Vertretung: Eigenführung ohne Anwaltspflicht, Anwalt immer, Steuerberater und Wirtschaftsprüfer in Abgabensachen. Außerhalb
von Abgabensachen bleibt es für sie offen. -/
theorem vertretung_beispiele :
    vertretung .parteiSelbst false false = .ja ∧ vertretung .parteiSelbst false true = .nein ∧
    vertretung .rechtsanwalt false true = .ja ∧ vertretung .steuerberater true true = .ja ∧
    vertretung .wirtschaftspruefer true false = .ja ∧ vertretung .steuerberater false false = .offen ∧
    vertretung .wirtschaftspruefer false false = .offen := by
  decide

/-- Besteht Anwaltspflicht, ist die Eigenführung ausgeschlossen. -/
theorem anwaltspflicht_schliesst_eigenfuehrung_aus (abgaben : Bool) :
    vertretung .parteiSelbst abgaben true = .nein := by
  cases abgaben <;> rfl

/-- Betrauung: Finanzprokuratur und Bundesministerien mit ihren Trägern; andere Paarungen nicht bestimmt. -/
theorem betrauung_beispiele :
    kannBetrautWerden .bund .finanzprokuratur = some true ∧ kannBetrautWerden .land .finanzprokuratur = some true ∧
    kannBetrautWerden .land .bundesministerium = some true ∧ kannBetrautWerden .gemeindeOderVerband .bundesministerium = some true ∧
    kannBetrautWerden .bund .bundesministerium = none ∧ kannBetrautWerden .gemeindeOderVerband .finanzprokuratur = none ∧
    kannBetrautWerden .stiftungDerGemeinde .finanzprokuratur = none ∧
    kannBetrautWerden .stiftungDesBundes .finanzprokuratur = some true ∧ kannBetrautWerden .stiftungDesLandes .finanzprokuratur = some true ∧
    kannBetrautWerden .stiftungDesLandes .bundesministerium = some true ∧ kannBetrautWerden .stiftungDerGemeinde .bundesministerium = some true ∧
    kannBetrautWerden .stiftungDesBundes .bundesministerium = none := by
  decide

/-- Übernahme: Für den Bund ohne Einschränkung; für andere Rechtsträger nur ohne Beteiligung von Bund oder Bundesbehörde und mit
Zustimmung; die zustimmende Stelle richtet sich nach Behörde oder nicht. -/
theorem uebernahme_beispiele :
    uebernahmeNichtGesperrt true true false = true ∧ uebernahmeNichtGesperrt false false true = true ∧
    uebernahmeNichtGesperrt false true true = false ∧ uebernahmeNichtGesperrt false false false = false ∧
    zustimmendeStelle true = .sachlicherMinister ∧ zustimmendeStelle false = .finanzminister := by
  decide

/-- Vollmacht: nur bei Tod der Partei bestimmt der Absatz etwas. -/
theorem vollmacht_beispiele :
    vollmachtErfasstRechtsnachfolger true = some true ∧ vollmachtErfasstRechtsnachfolger false = none := by
  decide

/-- Einbringung: Revision beim Verwaltungsgericht, die drei Fälle des Abs 1 Z 1 bis 3 beim Verwaltungsgerichtshof, sonst
vorbehaltlich anderer Bestimmungen beim Verwaltungsgericht. -/
theorem einbringungsort_beispiele :
    einbringungsort .revision = .verwaltungsgericht ∧ einbringungsort .revisionsverfahrenAbVorlage = .verwaltungsgerichtshof ∧
    einbringungsort .verfahrenshilfeAusserordentlicheRevision = .verwaltungsgerichtshof ∧
    einbringungsort .fristsetzungsverfahrenAnVwGH = .verwaltungsgerichtshof ∧
    einbringungsort .sonstiger = .verwaltungsgerichtVorbehaltlichAnderem := by
  decide

/-- Anwaltspflicht: für die vier Antragsarten, Ausnahmen der Z 1 und Z 2 (nur in Dienstrechtssachen), Gemeinde ohne Statut nicht
ausgenommen; für sonstige Eingaben unbestimmt. -/
theorem anwaltspflicht_beispiele :
    anwaltspflicht .revision .sonstiger = some true ∧ anwaltspflicht .fristsetzungsantrag .sonstiger = some true ∧
    anwaltspflicht .wiederaufnahme .sonstiger = some true ∧ anwaltspflicht .wiedereinsetzung .sonstiger = some true ∧
    anwaltspflicht .revision .gebietskoerperschaftOderBehoerde = some false ∧
    anwaltspflicht .revision (.rechtskundigerBediensteter true) = some false ∧
    anwaltspflicht .revision (.rechtskundigerBediensteter false) = some true ∧
    anwaltspflicht .sonstige .sonstiger = none ∧ anwaltspflicht .sonstige .gebietskoerperschaftOderBehoerde = none := by
  decide

/-- Ausfertigungen: je zu verständigende Stelle eine, dazu eine für die Akten; elektronisch eine; Beilagen nach § 28 Abs 4 und 5
nur einfach. -/
theorem ausfertigungen_beispiele :
    ausfertigungenSchriftsatz 2 false = 3 ∧ ausfertigungenSchriftsatz 0 false = 1 ∧ ausfertigungenSchriftsatz 5 true = 1 ∧
    ausfertigungenBeilage 2 false false = 3 ∧ ausfertigungenBeilage 2 false true = 1 ∧ ausfertigungenBeilage 2 true false = 1 := by
  decide

/-- Die Ausnahmen des § 24 Abs 3 Satz 2 und Abs 4 Satz 3: sie folgen der Eingabe, bei elektronischer Einbringung gibt es keinen Auftrag
des Berichters ohne außergewöhnlichen Umfang, und ohne elektronische Einbringung nie. -/
theorem ausfertigungen_ausnahmen :
    beigabeKannUnterbleiben .ja = .ja ∧ beigabeKannUnterbleiben .nein = .nein ∧ beigabeKannUnterbleiben .offen = .offen ∧
    berichterKannAuftragen true .ja = .ja ∧ berichterKannAuftragen true .nein = .nein ∧ berichterKannAuftragen true .offen = .offen ∧
    berichterKannAuftragen false .ja = .nein := by
  decide

/-- Ein Verzicht, abgegeben am Donnerstag, 7. 5. 2026, widerrufen am angegebenen Tag (für `widerruf_montag_nach_wochenende`). -/
def beispielDonnerstag (widerruf : Datum) : Verzicht :=
  { ausdruecklich := true, nachVerkuendungOderZustellung := true, bekanntgegeben := true, belehrt := true,
    mitParteienvertreter := false, abgegebenAm := ⟨2026, 5, 7⟩, widerrufenAm := some widerruf }

/-- Widerruf am Montag nach einem Wochenende: Verzicht am Donnerstag, 7. 5. 2026; das rechnerische Ende ist Sonntag, 10. 5.; der Widerruf
am Montag, 11. 5. ist rechtzeitig (der Verzicht wirkt dann nicht), am Dienstag, 12. 5. nicht mehr. -/
theorem widerruf_montag_nach_wochenende :
    widerrufsfristEnde kalender2026 (beispielDonnerstag ⟨2026, 5, 11⟩) = tagNr 2026 5 11 ∧
    verzichtWirksam kalender2026 (beispielDonnerstag ⟨2026, 5, 11⟩) = false ∧
    verzichtWirksam kalender2026 (beispielDonnerstag ⟨2026, 5, 12⟩) = true := by
  decide +kernel

/-- Akteneinsicht: Entwurf und Niederschrift nie; sonst nur, wenn weder im Verwaltungsverfahren ausgenommen noch das Verlangen der
Behörde anerkannt wird; bei offener Anerkennung offen; ein feststehender Ausschluss im Verwaltungsverfahren schlägt die offene
Wertung. -/
theorem akteneinsicht_beispiele :
    akteneinsicht .entwurf = .nein ∧ akteneinsicht .niederschriftBeratung = .nein ∧
    akteneinsicht (.sonstiger false false .offen) = .ja ∧ akteneinsicht (.sonstiger true false .nein) = .nein ∧
    akteneinsicht (.sonstiger true true .nein) = .nein ∧ akteneinsicht (.sonstiger false true .ja) = .nein ∧
    akteneinsicht (.sonstiger false true .nein) = .ja ∧ akteneinsicht (.sonstiger false true .offen) = .offen ∧
    akteneinsicht (.sonstiger true true .offen) = .nein := by
  decide

/-- Beschlüsse: alle Ausgänge. -/
theorem revisionGegenBeschluss_beispiele :
    revisionGegenBeschluss .nach30aAbs1 = .ausgeschlossen ∧ revisionGegenBeschluss .nach30aAbs3 = .ausgeschlossen ∧
    revisionGegenBeschluss .nach30aAbs8 = .ausgeschlossen ∧ revisionGegenBeschluss .nach30aAbs9 = .ausgeschlossen ∧
    revisionGegenBeschluss .nach30bAbs3 = .ausgeschlossen ∧ revisionGegenBeschluss .nach61Abs2 = .ausgeschlossen ∧
    revisionGegenBeschluss .verfahrensleitend = .mitErledigendemErkenntnis ∧ revisionGegenBeschluss .sonstiger = .nichtGeregelt := by
  decide

/-- Geringe Geldstrafen (Cent): Drohung 750 Euro und verhängt 400 Euro schließen die Revision aus; je ein Cent mehr nicht; mit
Freiheitsstrafe, ohne Rechtsverletzung oder außerhalb von Verwaltungs- und Finanzstrafsachen greift Abs 4 nicht. -/
theorem revisionNachAbs4_grenzen :
    revisionNachAbs4 true true 75000 false 40000 = .revisionAusgeschlossen ∧
    revisionNachAbs4 true true 75001 false 40000 = .greiftNicht ∧
    revisionNachAbs4 true true 75000 false 40001 = .greiftNicht ∧
    revisionNachAbs4 true true 75000 true 40000 = .greiftNicht ∧
    revisionNachAbs4 true false 75000 false 40000 = .greiftNicht ∧
    revisionNachAbs4 false true 75000 false 40000 = .greiftNicht ∧
    revisionNachAbs4 true true 0 false 0 = .revisionAusgeschlossen := by
  decide

/-- Schließt Abs 4 die Revision aus, ist sie nach Art 133 Abs 4 B-VG unzulässig, auch wenn die Voraussetzungen des Art 133 Abs 4
Satz 1 vorliegen: Abs 4 ist das Bundesgesetz, das Art 133 Abs 4 Satz 2 B-VG vorsieht. -/
theorem abs4_schliesst_revision_art133_aus (r : Rechtsfrage) (a b : Bool) (d v : Nat) (f : Bool)
    (h : revisionNachAbs4 a b d f v = .revisionAusgeschlossen) :
    revisionZulaessig r (geringeGeldstrafe (revisionNachAbs4 a b d f v)) true = .nein := by
  rw [h]
  unfold revisionZulaessig geringeGeldstrafe
  generalize Wertung.und r.abhaengtVonRechtsfrage (AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz.grundsaetzlicheBedeutung r) = x
  cases x <;> rfl

/-- Die Geringfügigkeit für Art 133 Abs 4 Satz 2 B-VG: `ja`, wenn Abs 4 die Revision ausschließt, sonst `offen` (nie `nein`). -/
theorem geringeGeldstrafe_beispiele :
    geringeGeldstrafe .revisionAusgeschlossen = .ja ∧ geringeGeldstrafe .greiftNicht = .offen := by
  decide

/-- Ein wirksamer Verzicht für Beispiele (am 4. 5. 2026, ohne Parteienvertreter, nicht widerrufen). -/
def beispielVerzicht : Verzicht :=
  { ausdruecklich := true, nachVerkuendungOderZustellung := true, bekanntgegeben := true, belehrt := true,
    mitParteienvertreter := false, abgegebenAm := ⟨2026, 5, 4⟩, widerrufenAm := none }

/-- Verzicht: Mit allen Voraussetzungen wirksam; fehlt eine, nicht; wirksamer Widerruf am dritten Tag, nicht am vierten, nicht vor
der Abgabe und nicht bei Mitwirkung eines Parteienvertreters. -/
theorem verzicht_widerruf_grenzen :
    verzichtWirksam kalender2026 beispielVerzicht = true ∧
    verzichtWirksam kalender2026 { beispielVerzicht with ausdruecklich := false } = false ∧
    verzichtWirksam kalender2026 { beispielVerzicht with nachVerkuendungOderZustellung := false } = false ∧
    verzichtWirksam kalender2026 { beispielVerzicht with bekanntgegeben := false } = false ∧
    verzichtWirksam kalender2026 { beispielVerzicht with belehrt := false } = false ∧
    verzichtWirksam kalender2026 { beispielVerzicht with widerrufenAm := some ⟨2026, 5, 7⟩ } = false ∧
    verzichtWirksam kalender2026 { beispielVerzicht with widerrufenAm := some ⟨2026, 5, 8⟩ } = true ∧
    verzichtWirksam kalender2026 { beispielVerzicht with widerrufenAm := some ⟨2026, 5, 3⟩ } = true ∧
    verzichtWirksam kalender2026 { beispielVerzicht with mitParteienvertreter := true, widerrufenAm := some ⟨2026, 5, 5⟩ } = true ∧
    verzichtWirksam kalender2026 { beispielVerzicht with widerrufenAm := some ⟨2026, 5, 4⟩ } = false := by
  decide +kernel

/-- Ausfertigungsantrag: nach mündlicher Verkündung nötig, sonst entfällt das Erfordernis. -/
theorem ausfertigungsantrag_beispiele :
    ausfertigungsantragErfuellt true true = true ∧ ausfertigungsantragErfuellt true false = false ∧
    ausfertigungsantragErfuellt false false = true ∧ ausfertigungsantragErfuellt false true = true := by
  decide

/-- Jeder verzichtete Fall ist nicht widerrufbar, wenn der Parteienvertreter beteiligt war. -/
theorem widerruf_nie_mit_parteienvertreter (k : Kalender) (v : Verzicht) (h : v.mitParteienvertreter = true) : widerrufWirksam k v = false := by
  unfold widerrufWirksam
  cases hw : v.widerrufenAm <;> simp [h]

end AustrianLawLean.VwGG.AllgemeineBestimmungen
