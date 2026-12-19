import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.GmbHG.Generalversammlung34
import AustrianLawLean.FlexKapGG.Anteile

/-!
# Ordentliche Herabsetzung des Stammkapitals (§§ 54 bis 58 GmbHG)

Das Modul erfasst die ordentliche Herabsetzung des Stammkapitals: was als Herabsetzung gilt, Beschluss und Aufgebotsverfahren als notwendige Bedingungen, die Mindestbeträge von Stammkapital und Stammeinlagen mit der Ausnahme der zugleich beschlossenen Erhöhung und der sinngemäßen Anwendung des § 181 Abs 2 AktG (§ 54), die Anmeldung der beabsichtigten Herabsetzung, die Veröffentlichung und den Gläubigeraufruf mit der Meldefrist von drei Monaten (§ 55), die Sperrfrist für die Anmeldung der Abänderung, ihre Beilagen und die Haftung der Geschäftsführer für falsche Nachweise (§ 56), den Zeitpunkt, ab dem Zahlungen an die Gesellschafter zulässig sind und die Befreiung wirksam wird (§ 57), und die im Gesellschaftsvertrag vorbehaltene Zurückzahlung bei aufzehrender Vermögenssubstanz (§ 58). Fristen rechnen über `Grundlagen.Fristende` mit offenem Rahmen; die Mindestbeträge über `GmbHG.Gesellschaftsvertrag4` und `FlexKapGG.Anteile`; die Haftung zur ungeteilten Hand über `Anmeldung9.restschuld10`. Die vereinfachte Herabsetzung (§§ 59, 60) steht in `GmbHG.VereinfachteHerabsetzung59`, das dieses Modul importiert und die Fristbausteine wiederverwendet.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 54 (`NOR40258371`), § 55 (`NOR12023054`), § 56 (`NOR40078414`), § 57 (`NOR12023056`), § 58 (`NOR12040504`).

Zitate:
* **§ 54 GmbHG:**
  * § 54 Abs 1 Satz 1: „Die Herabsetzung des Stammkapitals kann nur auf Grund eines Beschlusses auf Abänderung des Gesellschaftsvertrages und nach Durchführung des in diesem Gesetze bestimmten Aufgebotsverfahrens erfolgen.“
  * § 54 Abs 1 Satz 2: „Der Beschluß muß den Umfang und den Zweck der Herabsetzung des Stammkapitals bestimmt bezeichnen und die Art der Durchführung festsetzen.“
  * § 54 Abs 2: „Als Herabsetzung des Stammkapitals gilt jede Verminderung der im Gesellschaftsvertrage bestimmten Höhe des Stammkapitals, mag diese durch eine Rückzahlung von Stammeinlagen an die Gesellschafter, durch eine Herabsetzung des Nennbetrages der Stammeinlagen oder durch die gänzliche oder teilweise Befreiung der Gesellschafter und ihrer haftungspflichtigen Vormänner von der Verpflichtung zur Volleinzahlung der Stammeinlagen erfolgen.“
  * § 54 Abs 3 Satz 1: „Eine Herabsetzung des Stammkapitals unter 10 000 Euro ist unzulässig.“
  * § 54 Abs 3 Satz 2: „Erfolgt die Herabsetzung durch Zurückzahlung von Stammeinlagen oder durch Befreiung von der Volleinzahlung, so darf der verbleibende Betrag jeder Stammeinlage nicht unter 70 Euro herabgesetzt werden.“
  * § 54 Abs 4 Satz 1: „Das Stammkapital kann jedoch unter den nach § 6 Abs. 1 zulässigen Mindestnennbetrag herabgesetzt werden, wenn dieser durch eine zugleich mit der Herabsetzung des Stammkapitals beschlossene Erhöhung des Stammkapitals, bei der Sacheinlagen nicht bedungen sind, wieder erreicht wird.“
  * § 54 Abs 4 Satz 2: „§ 181 Abs. 2 AktG gilt sinngemäß.“
* **§ 55 GmbHG:**
  * § 55 Abs 1 Satz 1: „Die beabsichtigte Herabsetzung des Stammkapitals ist von sämtlichen Geschäftsführern zum Firmenbuch anzumelden.“
  * § 55 Abs 1 Satz 2: „Das Handelsgericht hat unter sinngemäßer Anwendung des § 11, Absatz 1, über die Eintragung zu beschließen.“
  * § 55 Abs 2 Satz 1: „Die Geschäftsführer haben unverzüglich, nachdem sie von der Eintragung benachrichtigt worden sind, die beabsichtigte Herabsetzung des Stammkapitals in den Bekanntmachungsblättern zu veröffentlichen.“
  * § 55 Abs 2 Satz 2: „Hiebei ist bekanntzugeben, daß die Gesellschaft allen Gläubigern, deren Forderungen am Tage der letzten Veröffentlichung dieser Mitteilung bestehen, auf Verlangen Befriedigung oder Sicherstellung zu leisten bereit sei, und daß Gläubiger, die sich nicht binnen drei Monaten von dem bezeichneten Tag an bei der Gesellschaft melden, als der beabsichtigten Herabsetzung des Stammkapitals zustimmend erachtet würden.“
  * § 55 Abs 2 Satz 3: „Bekannten Gläubigern ist diese Mitteilung unmittelbar zu machen.“
* **§ 56 GmbHG:**
  * § 56 Abs 1: „Die durch Herabsetzung des Stammkapitals bewirkte Abänderung des Gesellschaftsvertrages kann erst nach Ablauf der für die Anmeldung der Gläubiger bestimmten Frist zum Firmenbuch angemeldet werden.“
  * § 56 Abs 2 Satz 1: „Der Anmeldung sind beizuschließen:“
  * § 56 Abs 2 Z 1: „der Nachweis, daß die in § 55, Absatz 2, vorgeschrieben Veröffentlichung erfolgt ist;“
  * § 56 Abs 2 Z 2: „der Nachweis, daß die Gläubiger, die sich gemeldet haben, befriedigt oder sichergestellt sind;“
  * § 56 Abs 2 Z 3: „die Erklärung, daß sämtlichen bekannten Gläubigern die Mitteilung im Sinne des § 55, Absatz 2 gemacht worden ist und daß sich andere als die befriedigten oder sichergestellten Gläubiger innerhalb der Frist nicht gemeldet haben.“
  * § 56 Abs 3: „Ist der Nachweis der Befriedigung oder Sicherstellung von Gläubigern oder die Erklärung über das Ergebnis des Aufgebotsverfahrens falsch, so haften sämtliche Geschäftsführer den Gläubigern, betreffs deren eine falsche Angabe gemacht wurde, für den ihnen dadurch verursachten Schaden zur ungeteilten Hand bis zu dem Betrage, für den aus dem Gesellschaftsvermögen Befriedigung nicht erlangt werden konnte.“
  * § 56 Abs 4: „Den Geschäftsführer, der beweist, daß er die Unrichtigkeit des Nachweises oder der Erklärung ungeachtet der Anwendung der Sorgfalt eines ordentlichen Geschäftsmannes nicht gekannt habe, trifft diese Haftung nicht.“
* **§ 57 GmbHG:**
  * § 57 Abs 1: „Zahlungen an die Gesellschafter auf Grund der Herabsetzung des Stammkapitals sind erst nach Eintragung der betreffenden Abänderung des Gesellschaftsvertrages in das Firmenbuch zulässig.“
  * § 57 Abs 2: „In dem gleichen Zeitpunkte erlangt auch eine durch die Herabsetzung bezweckte Befreiung von der Verpflichtung zur Leistung der Einzahlungen auf nicht voll eingezahlte Stammeinlagen Wirksamkeit.“
* **§ 58 GmbHG:**
  * § 58 Satz 1: „Bei Gesellschaften, bei denen die Vermögenssubstanz durch den Geschäftsbetrieb naturgemäß ganz oder größtenteils aufgezehrt werden muß, oder bei denen das Vermögen aus zeitlich beschränkten Rechten besteht, kann die Zurückzahlung von Stammeinlagen im ganzen oder in Teilbeträgen ohne Durchführung des Aufgebotsverfahrens und ohne Rücksicht auf die Höhe des übrig bleibenden Stammkapitals im Gesellschaftsvertrage vorbehalten werden, wenn diese Zurückzahlung nach vollständiger Einzahlung der Stammeinlage und nur aus dem im jeweiligen Bilanzjahre erzielten oder den in den Vorjahren reservierten Reinerträgnissen erfolgt.“
  * § 58 Satz 2: „Ein den zurückgezahlten Stammeinlagen gleichkommender Betrag muß in der Bilanz als Passivpost aufgeführt werden.“
  * § 58 Satz 3: „Art und Voraussetzungen der Zurückzahlung müssen im Gesellschaftsvertrage genau bestimmt werden.“
  * § 58 Satz 4: „Im Fall einer teilweisen Zurückzahlung darf eine Stammeinlage nicht unter 70 Euro herabgesetzt werden.“
* **Verweisziel des § 54 Abs 4 Satz 2 (AktG, Gesetzesnummer `10002070`, `NOR40109302`):**
  * § 181 Abs 2 Satz 1 AktG: „Die Beschlüsse sind nichtig, wenn sie und die Durchführung der Erhöhung nicht binnen sechs Monaten nach der Beschlußfassung in das Firmenbuch eingetragen worden sind; der Lauf der Frist ist gehemmt, solange eine Anfechtungs- oder Nichtigkeitsklage anhängig ist oder eine zur Kapitalherabsetzung oder Kapitalerhöhung beantragte behördliche Genehmigung noch nicht erteilt ist.“
  * § 181 Abs 2 Satz 2 AktG: „Die Beschlüsse und die Durchführung der Erhöhung des Grundkapitals sind gemeinsam in das Firmenbuch einzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 54 (10 Treffer), § 55 (1 Treffer), § 56 (1 Treffer), § 57 (1 Treffer), § 58 (0 Treffer). Alle Treffer sind gelesen; der einzige Treffer zu §§ 55 bis 57 ist derselbe Rechtssatz eines Oberlandesgerichts und steht nur einmal. Bei § 58 heißen 0 Treffer nur, dass unter „GmbHG §58“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 54, OGH **RS0060575** (`ECLI:AT:OGH0002:1990:RS0060575`, 1Ob563/90; 1990-06-20): »Die Gläubigerschutzbestimmungen des § 54 Abs 2 GmbHG stellen auf vertragliche (Verzicht, Stundung) Minderungen des Haftkapitals zwischen Gesellschaft und Gesellschaftern ab.« Einordnung: Nennt neben dem Verzicht die Stundung als vertragliche Minderung des Haftkapitals; der Wortlaut des Abs 2 nennt die Stundung nicht (siehe Spannungen, `giltAlsHerabsetzung54`).
* § 54, OGH **RS0112750** (`ECLI:AT:OGH0002:1999:RS0112750`, 6Ob4/99b; 1999-11-11): »Die Gläubiger müssen bei einer ordentlichen Kapitalherabsetzung ihr Sicherstellungsinteresse, also die Gefährdung der Erfüllung ihrer Forderungen nicht bescheinigen.« Einordnung: Der Anspruch auf Befriedigung oder Sicherstellung nach § 55 Abs 2 hängt nicht von einer bescheinigten Gefährdung ab; das geht über den Wortlaut hinaus (der Text schweigt dazu) und ist im Modell ein Satz über die Unerheblichkeit (`gefaehrdung_unerheblich55`). Der übrige Rechtssatz betrifft die Verschmelzung (nicht modelliert).
* § 54, OGH **RS0112795** (`ECLI:AT:OGH0002:1999:RS0112795`, 6Ob240/99h; 1999-11-11): »Die §§ 12 und 13 1. Euro-JuBeG derogieren nicht die zwingenden, zum Zwecke des Gläubigerschutzes getroffenen Regelungen der §§ 54 ff GmbHG. Eine über den Ausgleich einer bloßen "Rundungsdifferenz" hinausgehende Kapitalherabsetzung bedarf der Durchführung des Aufgebotsverfahrens.« Einordnung: Bestätigt das Aufgebotsverfahren als notwendige Bedingung (`herabsetzungMoeglich54`); die Rundung bei der Umstellung auf Euro nach dem 1. Euro-JuBeG ist nicht modelliert.
* § 54, OGH **RS0112744** (`ECLI:AT:OGH0002:1999:RS0112744`, 6Ob4/99b; 6Ob288/99t; 4Ob252/02s; 6Ob235/07p; 6Ob236/07k; 6Ob267/08w; 6Ob226/09t; 6Ob203/20a; 2020-11-25): »Die Verschmelzung darf im Firmenbuch nur eingetragen werden, wenn vor der Verschmelzung bei der übertragenden Gesellschaft eine ordentliche Kapitalherabsetzung auf das Ausstattungsniveau der Tochtergesellschaft durchgeführt wurde oder dem Firmenbuchgericht die Befriedigung oder Sicherstellung der Gläubiger in sinngemäßer Anwendung der §§ 54 ff GmbHG nachgewiesen wird.« Einordnung: Sinngemäße Anwendung der §§ 54 ff auf die Verschmelzung mit kapitalherabsetzendem Effekt; Verschmelzungsrecht, nicht modelliert.
* § 54, OGH **RS0112786** (`ECLI:AT:OGH0002:1999:RS0112786`, 6Ob163/99k; 1999-11-25): »Ist die übernehmende Gesellschaft die (alleinige) Gesellschafterin der von ihr übernommenen Gesellschaft mbH, setzt die Verschmelzung wie in 6 Ob 4/99b ausgeführt, voraus, dass der übernehmenden (Tochter-)Gesellschaft im Wege der Gesamtrechtsnachfolge ein positiver Verkehrswert zukommt« Einordnung: Verschmelzung, positiver Verkehrswert; nicht modelliert.
* § 54, OGH **RS0112751** (`ECLI:AT:OGH0002:1999:RS0112751`, 6Ob4/99b; 1999-11-11): »Die beabsichtigte Verschmelzung, deren wirtschaftliche Folge aus Gläubigersicht eine Herabsetzung des Stammkapitals ist, weil die übernehmende Gesellschaft geringer ausgestattet ist als die übertragende, kann Anlass für eine ordentliche Kapitalherabsetzung sein« Einordnung: Verschmelzung als Anlass einer ordentlichen Herabsetzung; nicht modelliert.
* § 54, OGH **RS0112752** (`ECLI:AT:OGH0002:1999:RS0112752`, 6Ob4/99b; 1999-11-11): »Die Kapitalherabsetzung zur Rücklagenbildung für die Befriedigung oder Sicherstellung der Gläubiger ist dann als Zulässigkeitsvoraussetzung einer Verschmelzung zu fordern, wenn nicht auf andere Weise die Sicherstellung der Gläubiger der übertragenden Gesellschaft unter dem Gesichtspunkt der Kapitalerhaltung gewährleistet und dem Firmenbuchgericht nachgewiesen wird.« Einordnung: Verschmelzung; nicht modelliert.
* § 54, OGH **RS0130284** (`ECLI:AT:OGH0002:2015:RS0130284`, 6Ob147/15h; 6Ob74/16z; 6Ob65/17b; 2017-04-19): »Der Oberste Gerichtshof stellt gemäß Art 89 Abs 2 B‑VG (Art 140 B‑VG) an den Verfassungsgerichtshof den Antrag« Einordnung: Antrag an den VfGH zur früheren Fassung des § 54 Abs 3 Satz 1 nach dem AbgÄG 2014 (35 000 Euro); frühere Fassung, Quelle, kein Rechtsprechungssatz zum geltenden Betrag von 10 000 Euro.
* § 54, OGH **RS0129708** (`ECLI:AT:OGH0002:2014:RS0129708`, 6Ob111/14p; 2014-10-09): »An Stelle der unter a) und b) genannten Beträge mögen wieder die davor geltenden Beträge laut der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2013 (GesRÄG 2013, BGBl I 2013/109), nämlich in § 6 Abs 1 und § 54 Abs 3 GmbHG „10.000“ und in § 10 Abs 1 GmbHG „5.000“ in Geltung gesetzt werden.« Einordnung: Antrag an den VfGH zur früheren Fassung (35 000 Euro); frühere Fassung, Quelle. Der geltende Text nennt wieder 10 000 Euro (`zehntausendEuro54`).
* § 54, LG **RSP0000011** (`ECLI:AT:LG00199:2000:RSP0000011`, 36R189/00p (36R193/00a); 2000-09-01): »Auch der vom Firmenbuchgericht bestellte Notgeschäftsführer hat für seine Tätigkeit im Zivilprozess Anspruch auf Kostenersatz gegenüber der Gegenpartei analog § 10 ZPO« Einordnung: Rechtssatz eines Landesgerichts (zweite Instanz) zum Kostenersatz des Notgeschäftsführers; betrifft nicht den Gegenstand des § 54, nicht modelliert.
* §§ 55 bis 57, OLG **RI0100230** (`ECLI:AT:OLG0819:2024:RI0100230`, 3R96/24b; 2024-09-05): »Eine Herabsetzung des Stammkapitals durch bloße Änderung des Gesellschaftsvertrags ohne Einhaltung der Kapitalherabsetzungsvorschriften ist auch bei der Hinaus-Umwandlung einer Kapitalgesellschaft unzulässig.« Einordnung: Rechtssatz eines Oberlandesgerichts (zweite Instanz); bestätigt, dass ohne Aufgebotsverfahren keine Herabsetzung möglich ist (`herabsetzungMoeglich54`); die Anwendung auf die grenzüberschreitende Umwandlung ist nicht modelliert.

## Spannungen

### Auch die Stundung ist eine vertragliche Minderung des Haftkapitals
**Art:** Ergänzung

**Wortlaut:** § 54 Abs 2 GmbHG: „Als Herabsetzung des Stammkapitals gilt jede Verminderung der im Gesellschaftsvertrage bestimmten Höhe des Stammkapitals, mag diese durch eine Rückzahlung von Stammeinlagen an die Gesellschafter, durch eine Herabsetzung des Nennbetrages der Stammeinlagen oder durch die gänzliche oder teilweise Befreiung der Gesellschafter und ihrer haftungspflichtigen Vormänner von der Verpflichtung zur Volleinzahlung der Stammeinlagen erfolgen.“ (`NOR40258371`)

**Rechtsprechung:** OGH RS0060575, Entscheidung von 1990: »Die Gläubigerschutzbestimmungen des § 54 Abs 2 GmbHG stellen auf vertragliche (Verzicht, Stundung) Minderungen des Haftkapitals zwischen Gesellschaft und Gesellschaftern ab.«

**Modell:** `giltAlsHerabsetzung54` rechnet beide Sichten: Nach dem Wortlaut ist die Stundung keiner der genannten Wege und vermindert die im Vertrag bestimmte Höhe nicht (‚nicht geregelt‘), nach dem Rechtssatz fällt sie unter die Gläubigerschutzbestimmungen (`besteht`); `stundung54_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rahmen der Meldefrist (§ 55 Abs 2 Satz 2) und der Sperrfrist (§ 56 Abs 1):** Ob ein Fristende am Samstag bleibt (§ 903 Satz 3 ABGB) oder auf den Montag rückt (Art 5 EuFrÜb), sagt der Text nicht; `meldefristEnde55` rechnet beide Rahmen und gibt dazwischen `offen` (`meldefrist55_samstag`). Sonntage und Feiertage verschieben beide (`meldefrist55_feiertag`).
* **Rahmen der Eintragungsfrist (§ 54 Abs 4 Satz 2 mit § 181 Abs 2 AktG):** Die Eintragung nimmt das Gericht vor; ob ein Ende an einem freien Tag überhaupt verschoben wird, sagt der Text nicht. `eintragungsfristEnde54` rechnet zwischen keiner Verschiebung (`Regel.keine`) und Art 5 EuFrÜb (`Regel.art5`), dazwischen `offen` (`nichtig54_feiertag`). Die Hemmung (‚solange eine Anfechtungs- oder Nichtigkeitsklage anhängig ist‘, sinngemäß die Klage nach § 41) ist als Zahl der gehemmten Tage Eingabe.
* **‚§ 11, Absatz 1‘ (§ 55 Abs 1 Satz 2):** § 11 hat heute keine Absätze mehr (Satz 1 bis 4); das Modell liest den Verweis als Verweis auf § 11 (wie § 59 Abs 1 Satz 5) und rechnet nur, dass das Gericht nach der Anmeldung über die Eintragung zu beschließen hat (`beschlussUeberEintragung55`). Welche Angaben des § 11 sinngemäß einzutragen sind, sagt der Text nicht.
* **Nennbetragsherabsetzung und 70 Euro (§ 54 Abs 3 Satz 2):** Der Satz nennt nur die Zurückzahlung und die Befreiung, nicht die Herabsetzung des Nennbetrags; für sie regelt er nichts (`mindesteinlage54`). Für jede Stammeinlage gilt aber § 6 Abs 1 (`Gesellschaftsvertrag4.maengel6` meldet sie, `nennbetrag54_und_6`).
* **§ 58 und § 54 Abs 1:** § 58 befreit vom Aufgebotsverfahren und von der Mindesthöhe; ob es daneben eines eigenen Beschlusses auf Abänderung bedarf, wenn der Vertrag die Zurückzahlung schon vorbehält, sagt der Text nicht. Das Modell lässt § 54 Abs 1 beim Vorbehalt zurücktreten (`herabsetzungMoeglich54` mit `Herabsetzungsweg54.vorbehalt58`: ‚nicht geregelt‘) und rechnet die Zurückzahlung nach `zurueckzahlung58`.
* **§ 58 Satz 3:** Ob ein nicht genau bestimmter Vorbehalt unwirksam ist, sagt der Text nicht; `vorbehaltGenauBestimmt58` ist eine eigene Wertung und schließt nichts aus.
* **‚nach Eintragung‘ (§ 57):** Am Tag der Eintragung selbst hängt es an der Uhrzeit; das Modell gibt dort `offen` (`eintragung57_grenze`).

## Befunde

Das Modul `Kapitalherabsetzung54` bildet §§ 54 bis 58 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Mindestbeträge (`mindestkapital54_grenze`, `mindesteinlage54_grenze`, `betraege54_wie_6`):** Herabsetzung auf 9 999,99 Euro ist ausgeschlossen, auf 10 000 Euro nicht; ein verbleibender Betrag einer Stammeinlage von 69,99 Euro ist bei Zurückzahlung und Befreiung ausgeschlossen, 70 Euro nicht. Die Beträge des § 54 Abs 3 sind dieselben wie die des § 6 Abs 1 in `GmbHG.Gesellschaftsvertrag4` und `GmbHG.Gruendung` und wie `Anmeldung9.siebzigEuro10`.
* **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (`mindestkapital54_wie_maengel6`, `nennbetrag54_und_6`):** Für alle Beträge ist die Herabsetzung (ohne Erhöhung) genau dann ausgeschlossen, wenn `Gesellschaftsvertrag4.maengel6` am neuen Stammkapital den Mangel ‚unter dem Mindestbetrag‘ meldet. Abweichung: Bei der Herabsetzung des Nennbetrags auf 50 Euro regelt § 54 Abs 3 Satz 2 nichts, § 6 Abs 1 meldet den Mangel.
* **Ausnahme der zugleich beschlossenen Erhöhung (`abs4_54_beispiele`):** Herabsetzung auf null mit Bareinlage von 10 000 Euro: Befugnis; mit Sacheinlagen oder einem Cent zu wenig: ausgeschlossen.
* **Abgleich mit `FlexKapGG.Anteile` (`flexkapg54_58_abweichung`):** Nach § 3 FlexKapGG weicht die FlexKapG von § 54 Abs 3 und § 58 ab: Ein verbleibender Betrag von 50 Euro ist bei der GmbH ausgeschlossen, bei der FlexKapG nicht; 99 Cent sind auch dort ausgeschlossen. Die Mindestbeträge stimmen mit `Gruendung.stammeinlagenOk` überein (`mindesteinlage54_wie_gruendung`).
* **Anmeldung durch sämtliche Geschäftsführer (`anmeldung55_wie_9`):** Für alle Zahlen sind die Anmeldenden des § 55 Abs 1 Satz 1 genau dann nicht ‚sämtliche‘, wenn `Anmeldung9.eintragungAufGrundDerAnmeldung9` die Eintragung ausschließt; anders als § 9 Abs 1 (‚nur‘) nennt § 55 Abs 1 keine Folge, das Modell schließt daher nichts aus.
* **Gläubigeraufruf und Sperrfrist (`meldefrist55_feiertag`, `meldefrist55_samstag`, `forderung55_grenze`, `gefaehrdung_unerheblich55`, `aufgebot56_beispiele`):** Letzte Veröffentlichung am 8. 9. 2026: Die drei Monate enden am Feiertag 8. 12. 2026 und rücken auf den 9. 12.; die Abänderung kann erst am 10. 12. angemeldet werden. Bei einem Ende am Samstag ist die Meldung am Montag und die Anmeldung am Sonntag und Montag `offen`. Eine Forderung, die am Tag der letzten Veröffentlichung entsteht, ist erfasst, eine am nächsten Tag nicht.
* **Haftung für falsche Nachweise (`haftung56_beispiele`, `hoechstbetrag56_grenze`):** Nur der Nachweis der Befriedigung oder Sicherstellung und die Erklärung über das Aufgebot führen zur Haftung, nicht der Nachweis der Veröffentlichung; der Entlastungsbeweis schließt sie aus; die Haftung ist durch den Ausfall aus dem Gesellschaftsvermögen gedeckelt.
* **Zeitpunkt der Eintragung (`eintragung57_grenze`, `zahlung57_wie_befreiung57`):** Für alle Tage sind Zahlungen genau dann ausgeschlossen, wenn die Befreiung noch nicht wirksam ist.
* **Vorbehaltene Zurückzahlung (`zurueckzahlung58_beispiele`, `vorbehalt58_ohne_mindestkapital`):** Mit Vorbehalt ist die Zurückzahlung bei voll eingezahlter Stammeinlage aus Reinerträgnissen befugt, über die Reinerträgnisse hinaus ausgeschlossen; die Höhe des übrig bleibenden Stammkapitals spielt keine Rolle.
* **Eintragungsfrist bei Herabsetzung unter den Mindestnennbetrag (`nichtig54_feiertag`, `nichtig54_gemeinsam`):** Beschluss am 8. 6. 2026: Die sechs Monate enden am Feiertag 8. 12. 2026; die Eintragung am 9. 12. ist `offen` (keine Verschiebung oder Art 5 EuFrÜb), am 10. 12. tritt die Nichtigkeit ein.
* **Beschluss nach § 54 und § 35 (`beschluss54_und_35`):** `Generalversammlung34.beschlusserfordernis35` nennt die Herabsetzung nicht (‚nicht geregelt‘: ein ‚an anderer Stelle bezeichneter Gegenstand‘); § 54 Abs 1 macht den Beschluss zur notwendigen Bedingung. Kein Widerspruch.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Rechtsfolge gegeben = `besteht`, ausdrücklich ausgeschlossen (‚unzulässig‘, ‚nur‘, ‚erst‘ nicht erfüllt) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. ‚nur‘ und ‚erst nach‘ sind notwendige Bedingungen (`notwendigeBedingung`). Ordnungsvorschriften ohne genannte Folge (§ 54 Abs 1 Satz 2, § 55 Abs 2 Satz 2 zum Inhalt der Bekanntmachung, § 56 Abs 2, § 58 Satz 2 und 3) sind Tatfragen und schließen nichts aus.
* Beträge stehen in Cent, Tage als Tagnummer. Die drei Monate des § 55 Abs 2 rechnen mit `Datum.plusMonate` ab dem Tag der letzten Veröffentlichung (Klemmregel am Monatsende), der Rahmen offen zwischen `Regel.abgb903` und `Regel.art5`; die sechs Monate des § 181 Abs 2 AktG ab der Beschlussfassung, um die gehemmten Tage verlängert, der Rahmen offen zwischen `Regel.keine` und `Regel.art5`. Eine Meldung oder Eintragung vor dem Beginn ihrer Frist ist eine unmögliche bzw. nicht geregelte Eingabe (`none`); eine am Tag des Beginns ist rechtzeitig.
* ‚Durchführung des Aufgebotsverfahrens‘ (§ 54 Abs 1) liest das Modell als: Veröffentlichung mit dem Inhalt des § 55 Abs 2 Satz 2, Mitteilung an alle bekannten Gläubiger, Ablauf der Meldefrist und Befriedigung oder Sicherstellung aller Gläubiger, die sich gemeldet haben (`aufgebotDurchgefuehrt56`).
* Bei § 58 gelten der Reinertrag des Bilanzjahres und die reservierten Reinerträgnisse als die für diese Zurückzahlung verfügbaren Beträge; mehrere Zurückzahlungen im selben Jahr sind nicht gegeneinander gerechnet.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterFall35Herabsetzung54`, Verzeichnis `~/scratch/mut/gmbhg/Kapitalherabsetzung54`): 147 Mutanten, 116 gültig, 112 getötet, 4 überlebt, 31 ungültig (Fehler in einer Definition). Ein erster Lauf ließ zwei weitere Mutanten überleben (`eintragungsfristEndeNach54` mit abgezogenen statt hinzugezählten gehemmten Tagen, `zurueckzahlung58` mit einem Rest von 1 Cent); sie werden jetzt von `hemmung54_beispiele` und `zurueckzahlung58_beispiele` getötet.

* **Überlebende (4), alle gleichwertig:** In `herabsetzungMoeglich54`, `beschlussinhaltEntspricht54` und `vorbehaltGenauBestimmt58` sind die Argumente von `Wertung.und` vertauscht, in `zurueckzahlung58` die von `Wertung.oder`; beide sind kommutativ und assoziativ (`Grundlagen.Wertung`).
* **Sätze ohne brechenden Mutanten (1 von 31):** `gefaehrdung_unerheblich55` (Allsatz über einen Parameter, den `anspruch55` nicht liest; jeder Mutant erhält ihn).
* **Definitionen ohne gültigen Werkzeug-Mutanten:** sechs Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-Kapitalherabsetzung54/hand`), alle getötet: `gemeinsamEingetragen54` (`≤` statt `=`), `anmeldungDerAbaenderung56` (ohne `Wertung.nicht`), `restschuld56` (Leistungen nicht abgezogen), `zahlungZulaessig57` (`folgeWenn` statt `notwendigeBedingung`), `passivpost58` (Zahl der Zurückzahlungen statt Summe), `passivpostEntspricht58` (`≤` statt `=`).
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind die Verschmelzung und die Umwandlung mit kapitalherabsetzender Wirkung (RS0112744, RS0112786, RS0112751, RS0112752, RI0100230), die Euro-Umstellung (RS0112795), der Kostenersatz des Notgeschäftsführers (RSP0000011), die Unternehmenswert-Anteile der FlexKapG (§ 9 Abs 2 FlexKapGG) und der Inhalt der Eintragung nach § 11.

Alle Stellen der §§ 54 bis 58 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54 bis 58 GmbHG, OGH RS0060575, RS0112750 | `mindestkapital54_wie_maengel6`, `flexkapg54_58_abweichung`, `anmeldung55_wie_9`, `meldefrist55_feiertag`, `meldefrist55_samstag`, `gefaehrdung_unerheblich55`, `zahlung57_wie_befreiung57`, `nichtig54_feiertag`

namespace AustrianLawLean.GmbHG.Kapitalherabsetzung54

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)

/-! ## Bausteine: Fristen mit offenem Rahmen -/

/-- **Ein Fristende, offener Rahmen:** `Ende.aus` des frühesten und des spätesten Endes zweier Regeln der Verschiebung am rechnerischen Ende `t`, `offen` dazwischen.
    * Keine Stelle des Gesetzes; Baustein für § 55 Abs 2, § 56 Abs 1, § 54 Abs 4 Satz 2 und die Fristen der §§ 59, 60. -/
def rahmenOffen54 (r1 r2 : Regel) (k : Fristkalender) (t : Tag) : Ende :=
  let a := r1.ende k t
  let z := r2.ende k t
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **Eintragungsfrist, ein Rahmen:** `monate` Monate nach dem Tag der Beschlussfassung (`Datum.plusMonate`, Klemmregel am Monatsende), verlängert um die Tage, an denen der Lauf gehemmt war; ein Ende an einem freien Tag verschiebt der Rahmen `r`.
    * Keine Stelle des Gesetzes; Baustein für § 54 Abs 4 Satz 2 mit § 181 Abs 2 AktG, § 59 mit § 188 Abs 3 AktG und § 60 Abs 2. -/
def eintragungsfristEndeNach54 (r : Regel) (k : Fristkalender) (monate : Nat) (beschluss : Datum) (hemmungstage : Nat) : Ende :=
  r.ende k ((Datum.plusMonate beschluss monate).toTag + hemmungstage)

/-- **Eintragungsfrist, offener Rahmen:** Die Eintragung nimmt das Gericht vor; ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht. Zwischen keiner Verschiebung (`Regel.keine`) und Art 5 EuFrÜb (`Regel.art5`), `offen` dazwischen (`rahmenOffen54`).
    * Keine Stelle des Gesetzes; Baustein wie `eintragungsfristEndeNach54`. -/
def eintragungsfristEnde54 (k : Fristkalender) (monate : Nat) (beschluss : Datum) (hemmungstage : Nat) : Ende :=
  rahmenOffen54 .keine .art5 k ((Datum.plusMonate beschluss monate).toTag + hemmungstage)

/-- **Liegt ein Tag nach der Eintragung?** Ohne Eintragung `nein`; vor dem Tag der Eintragung `nein`, danach `ja`; am Tag der Eintragung hängt es an der Uhrzeit: `offen`.
    * Keine Stelle des Gesetzes; Baustein für § 57 und § 191 AktG (sinngemäß nach § 60 Abs 3). -/
def nachEintragung57 (eintragung : Option Datum) (tag : Datum) : Wertung :=
  match eintragung with
  | none => .nein
  | some e => if tag.toTag < e.toTag then .nein else if e.toTag < tag.toTag then .ja else .offen

/-! ## Was als Herabsetzung gilt (§ 54 Abs 2) -/

/-- Der Weg, auf dem das Stammkapital vermindert wird (§ 54 Abs 2), und die Stundung (OGH RS0060575). -/
inductive Art54 where
  | rueckzahlungVonStammeinlagen
  | herabsetzungDesNennbetrages
  | befreiungVonDerVolleinzahlung
  /-- Stundung der Einlagepflicht; der Wortlaut nennt sie nicht. -/
  | stundung
  deriving DecidableEq, Repr

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht54 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 54 Abs 2:** Gilt der Vorgang als Herabsetzung des Stammkapitals? Jede Verminderung der im Gesellschaftsvertrag bestimmten Höhe des Stammkapitals, gleich ob durch Rückzahlung, Herabsetzung des Nennbetrags oder Befreiung von der Volleinzahlung: `besteht`, wenn die Höhe danach kleiner ist; sonst ‚nicht geregelt‘. Die Stundung nennt der Wortlaut nicht (‚nicht geregelt‘); nach OGH RS0060575 stellen die Gläubigerschutzbestimmungen des Abs 2 auch auf sie ab (Sicht der Rechtsprechung: `besteht`, siehe Spannungen).
    * @key 10001720/p54/abs2 -/
def giltAlsHerabsetzung54 (s : Sicht54) (art : Art54) (stammkapitalVorher stammkapitalNachher : Nat) : Ausgang :=
  match art with
  | .stundung => if s = .rechtsprechung then .besteht else .nichtGeregelt
  | _ => if stammkapitalNachher < stammkapitalVorher then .besteht else .nichtGeregelt

/-! ## Beschluss und Aufgebotsverfahren (§ 54 Abs 1, § 58) -/

/-- Der Weg der Herabsetzung: ordentlich (§§ 54 bis 57) oder auf Grund eines Vorbehalts im Gesellschaftsvertrag (§ 58). -/
inductive Herabsetzungsweg54 where
  | ordentlich
  | vorbehalt58
  deriving DecidableEq, Repr

/-- **§ 54 Abs 1 Satz 1:** Die Herabsetzung kann ‚nur‘ auf Grund eines Beschlusses auf Abänderung des Gesellschaftsvertrages und nach Durchführung des Aufgebotsverfahrens erfolgen: notwendige Bedingung (`notwendigeBedingung`). Fehlt der Beschluss oder steht fest, dass das Aufgebot nicht durchgeführt ist, `ausgeschlossen`; liegt beides vor, ‚nicht geregelt‘ (die übrigen Voraussetzungen stehen in Abs 3 und 4). Ob das Aufgebot durchgeführt ist, rechnet `aufgebotDurchgefuehrt56`. Beim Vorbehalt nach § 58 (‚ohne Durchführung des Aufgebotsverfahrens‘) tritt Abs 1 zurück (‚nicht geregelt‘, Lesart; die Zurückzahlung rechnet `zurueckzahlung58`). Bestätigt durch OGH RS0112795 (Aufgebot über eine Rundungsdifferenz hinaus) und den Rechtssatz RI0100230 eines Oberlandesgerichts.
    * @key 10001720/p54/abs1/satz1 -/
def herabsetzungMoeglich54 (weg : Herabsetzungsweg54) (abaenderungsbeschluss : Bool) (aufgebotsverfahrenDurchgefuehrt : Wertung) : Ausgang :=
  match weg with
  | .ordentlich => notwendigeBedingung (Wertung.und (Wertung.ofBool abaenderungsbeschluss) aufgebotsverfahrenDurchgefuehrt)
  | .vorbehalt58 => .nichtGeregelt

/-- **§ 54 Abs 1 Satz 2:** Entspricht der Beschluss dem Text? Er muss den Umfang und den Zweck bestimmt bezeichnen und die Art der Durchführung festsetzen (je eine Wertung). Eine Tatfrage: Der Text nennt keine Folge eines Mangels, das Modell schließt daraus nichts aus.
    * @key 10001720/p54/abs1/satz2 -/
def beschlussinhaltEntspricht54 (umfangBestimmt zweckBestimmt artDerDurchfuehrungFestgesetzt : Wertung) : Wertung :=
  Wertung.und umfangBestimmt (Wertung.und zweckBestimmt artDerDurchfuehrungFestgesetzt)

/-! ## Mindestbeträge (§ 54 Abs 3 und 4) -/

/-- **§ 54 Abs 3 Satz 1:** 10 000 Euro in Cent (der Betrag steht im Text selbst; gleich dem Mindestnennbetrag des § 6 Abs 1: `betraege54_wie_6`).
    * @key 10001720/p54/abs3/satz1 -/
def zehntausendEuro54 : Nat := 1000000

/-- **§ 54 Abs 3 Satz 2 und § 58 Satz 4:** 70 Euro in Cent (wie § 6 Abs 1: `betraege54_wie_6`).
    * @key 10001720/p54/abs3/satz2
    * @key 10001720/p58/t1/satz4 -/
def siebzigEuro54 : Nat := 7000

/-- Die Rechtsform: GmbH oder FlexKapG (nach § 3 FlexKapGG mindestens 1 Euro je Stammeinlage, ‚abweichend von § 6 Abs. 1, § 54 Abs. 3 und § 58 GmbHG‘). -/
inductive Rechtsform54 where
  | gmbh
  | flexKapG
  deriving DecidableEq, Repr

/-- **§ 54 Abs 3 Satz 2, § 58 Satz 4 mit § 3 FlexKapGG:** Der Betrag, unter den eine Stammeinlage nicht herabgesetzt werden darf: 70 Euro bei der GmbH, 1 Euro bei der FlexKapG (`FlexKapGG.Anteile.mindestStammeinlageFlex`).
    * @key 10001720/p54/abs3/satz2
    * @key 10001720/p58/t1/satz4 -/
def mindestStammeinlage54 : Rechtsform54 → Nat
  | .gmbh => siebzigEuro54
  | .flexKapG => FlexKapGG.Anteile.mindestStammeinlageFlex

/-- Eine zugleich mit der Herabsetzung beschlossene Erhöhung des Stammkapitals (§ 54 Abs 4 Satz 1; Tatsachen ohne Voreinstellung). -/
structure Erhoehung54 where
  /-- Der Betrag der Erhöhung in Cent. -/
  betrag : Nat
  /-- Bei der Erhöhung sind Sacheinlagen bedungen. -/
  sacheinlagenBedungen : Bool
  deriving DecidableEq, Repr

/-- **§ 54 Abs 3 Satz 1 und Abs 4 Satz 1, § 58 Satz 1:** Darf das Stammkapital auf den Betrag `stammkapitalNachher` herabgesetzt werden? Unter 10 000 Euro ist die Herabsetzung ‚unzulässig‘ (`ausgeschlossen`), ‚jedoch‘ (Abs 4) kann sie unter den Mindestnennbetrag des § 6 Abs 1 (`Gesellschaftsvertrag4.mindestStammkapital6`) gehen, wenn eine zugleich beschlossene Erhöhung ohne Sacheinlagen ihn wieder erreicht (Befugnis `besteht`). Ab 10 000 Euro regelt Abs 3 nichts (‚nicht geregelt‘). Beim Vorbehalt nach § 58 (‚ohne Rücksicht auf die Höhe des übrig bleibenden Stammkapitals‘) ‚nicht geregelt‘. Keine Verminderung (nachher nicht kleiner als vorher) ist keine Herabsetzung: `none`.
    * @key 10001720/p54/abs3/satz1
    * @key 10001720/p54/abs4/satz1
    * @key 10001720/p58/t1/satz1 -/
def mindestkapital54 (weg : Herabsetzungsweg54) (stammkapitalVorher stammkapitalNachher : Nat) (erhoehung : Option Erhoehung54) : Option Ausgang :=
  if stammkapitalVorher ≤ stammkapitalNachher then none
  else if weg = .vorbehalt58 then some .nichtGeregelt
  else if zehntausendEuro54 ≤ stammkapitalNachher then some .nichtGeregelt
  else match erhoehung with
    | some e =>
        if !e.sacheinlagenBedungen && Gesellschaftsvertrag4.mindestStammkapital6 ≤ stammkapitalNachher + e.betrag
        then some .besteht else some .ausgeschlossen
    | none => some .ausgeschlossen

/-- **§ 54 Abs 3 Satz 2:** Erfolgt die Herabsetzung durch Zurückzahlung von Stammeinlagen oder durch Befreiung von der Volleinzahlung, darf der verbleibende Betrag jeder Stammeinlage nicht unter 70 Euro (FlexKapG: 1 Euro) herabgesetzt werden. Je Stammeinlage der Betrag vorher und nachher: `ausgeschlossen`, wenn bei einer der verbleibende Betrag darunter liegt; sonst ‚nicht geregelt‘. Für die Herabsetzung des Nennbetrags und die Stundung regelt der Satz nichts. Ein Betrag nachher über dem vorher ist keine Herabsetzung: `none`. Beim Vorbehalt nach § 58 gilt dessen Satz 4 (`zurueckzahlung58`).
    * @key 10001720/p54/abs3/satz2 -/
def mindesteinlage54 (rf : Rechtsform54) (art : Art54) (stammeinlagen : List (Nat × Nat)) : Option Ausgang :=
  if stammeinlagen.any (fun p => p.1 < p.2) then none
  else match art with
    | .rueckzahlungVonStammeinlagen | .befreiungVonDerVolleinzahlung =>
        if stammeinlagen.any (fun p => p.2 < mindestStammeinlage54 rf) then some .ausgeschlossen else some .nichtGeregelt
    | _ => some .nichtGeregelt

/-! ## Eintragungsfrist bei Herabsetzung unter den Mindestnennbetrag (§ 54 Abs 4 Satz 2 mit § 181 Abs 2 AktG) -/

/-- **§ 54 Abs 4 Satz 2 mit § 181 Abs 2 Satz 2 AktG (sinngemäß):** Die Beschlüsse und die Durchführung der Erhöhung sind gemeinsam einzutragen: Tatfrage, ob beides am selben Tag eingetragen ist (eine Folge nennt Satz 2 nicht; für die Frist zählt der spätere Tag, `nichtig54`).
    * @key 10001720/p54/abs4/satz2 -/
def gemeinsamEingetragen54 (eintragungHerabsetzung eintragungErhoehung : Datum) : Bool :=
  eintragungHerabsetzung.toTag = eintragungErhoehung.toTag

/-- **§ 54 Abs 4 Satz 2 mit § 181 Abs 2 Satz 1 AktG (sinngemäß):** Im Fall des Abs 4 sind die Beschlüsse nichtig, wenn sie und die Durchführung der Erhöhung nicht binnen sechs Monaten nach der Beschlussfassung eingetragen worden sind; der Lauf ist gehemmt, solange eine Klage (sinngemäß nach § 41) anhängig ist oder eine beantragte Genehmigung aussteht (Zahl der gehemmten Tage). Maßgeblich ist der spätere der beiden Eintragungstage. Nichtigkeit `besteht` nach dem spätesten Ende, `offen` zwischen den Enden, davor ‚nicht geregelt‘. Außerhalb des Abs 4 ‚nicht geregelt‘. Eine Eintragung vor der Beschlussfassung ist unmöglich: `none`; eine am Tag der Beschlussfassung ist rechtzeitig.
    * @key 10001720/p54/abs4/satz2 -/
def nichtig54 (k : Fristkalender) (fallDesAbs4 : Bool) (beschluss eintragungHerabsetzung eintragungErhoehung : Datum) (hemmungstage : Nat) : Option Ausgang :=
  let e := max eintragungHerabsetzung.toTag eintragungErhoehung.toTag
  if min eintragungHerabsetzung.toTag eintragungErhoehung.toTag < beschluss.toTag then none
  else if !fallDesAbs4 then some .nichtGeregelt
  else some (folgeWenn (Wertung.nicht ((eintragungsfristEnde54 k 6 beschluss hemmungstage).rechtzeitig e)))

/-! ## Anmeldung und Gläubigeraufruf (§ 55) -/

/-- **§ 55 Abs 1 Satz 1:** Melden sämtliche Geschäftsführer die beabsichtigte Herabsetzung an? `some true` genau dann, wenn alle anmelden. Kein Geschäftsführer oder mehr Anmeldende als Geschäftsführer ist eine unmögliche Eingabe: `none`. Eine Folge der Anmeldung durch weniger nennt der Satz nicht (anders als § 9 Abs 1 mit ‚nur‘: `anmeldung55_wie_9`).
    * @key 10001720/p55/abs1/satz1 -/
def anmeldungDurchSaemtliche55 (geschaeftsfuehrer anmeldende : Nat) : Option Bool :=
  if geschaeftsfuehrer = 0 ∨ geschaeftsfuehrer < anmeldende then none
  else some (decide (anmeldende = geschaeftsfuehrer))

/-- **§ 55 Abs 1 Satz 2:** Das Gericht hat unter sinngemäßer Anwendung des § 11 über die Eintragung zu beschließen: Pflicht `besteht`, sobald die beabsichtigte Herabsetzung angemeldet ist; ohne Anmeldung ‚nicht geregelt‘. Den Inhalt der Eintragung rechnet das Modell nicht (siehe Wortlautfragen zu ‚§ 11, Absatz 1‘).
    * @key 10001720/p55/abs1/satz2 -/
def beschlussUeberEintragung55 (angemeldet : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool angemeldet)

/-- Die Mitteilungen des § 55 Abs 2. -/
inductive Mitteilung55 where
  /-- Satz 1: Veröffentlichung in den Bekanntmachungsblättern. -/
  | veroeffentlichung
  /-- Satz 3: unmittelbare Mitteilung an einen Gläubiger. -/
  | unmittelbareMitteilung
  deriving DecidableEq, Repr

/-- **§ 55 Abs 2 Satz 1 und 3:** Besteht die Pflicht zur Mitteilung? Die Veröffentlichung ‚unverzüglich, nachdem sie von der Eintragung benachrichtigt worden sind‘: `besteht` nach der Benachrichtigung, vorher ‚nicht geregelt‘. Die unmittelbare Mitteilung an einen Gläubiger, wenn er bekannt ist (‚diese Mitteilung‘, also ebenfalls nach der Benachrichtigung); an unbekannte regelt Satz 3 nichts. ‚Unverzüglich‘ ist keine Zahl und nicht gerechnet.
    * @key 10001720/p55/abs2/satz1
    * @key 10001720/p55/abs2/satz3 -/
def mitteilungspflicht55 (m : Mitteilung55) (vonDerEintragungBenachrichtigt glaeubigerBekannt : Bool) : Ausgang :=
  if !vonDerEintragungBenachrichtigt then .nichtGeregelt
  else match m with
    | .veroeffentlichung => .besteht
    | .unmittelbareMitteilung => if glaeubigerBekannt then .besteht else .nichtGeregelt

/-- **§ 55 Abs 2 Satz 2 (Inhalt):** Enthält die Bekanntmachung beides, was Satz 2 verlangt: die Bereitschaft zu Befriedigung oder Sicherstellung und den Hinweis, dass Gläubiger ohne Meldung als zustimmend erachtet würden? Tatfrage (geht in `aufgebotDurchgefuehrt56` ein).
    * @key 10001720/p55/abs2/satz2 -/
def bekanntmachungVollstaendig55 (bereitschaftErklaert hinweisAufZustimmung : Bool) : Bool :=
  bereitschaftErklaert && hinweisAufZustimmung

/-- **§ 55 Abs 2 Satz 2 (erfasste Forderungen):** Die Forderung besteht ‚am Tage der letzten Veröffentlichung‘: begründet an diesem Tag oder davor.
    * @key 10001720/p55/abs2/satz2 -/
def forderungErfasst55 (forderungBegruendet letzteVeroeffentlichung : Datum) : Bool :=
  decide (forderungBegruendet.toTag ≤ letzteVeroeffentlichung.toTag)

/-- **§ 55 Abs 2 Satz 2 (Meldefrist, ein Rahmen):** Drei Monate ‚von dem bezeichneten Tag an‘ (Tag der letzten Veröffentlichung, `Datum.plusMonate` mit Klemmregel); ein Ende an einem freien Tag verschiebt der Rahmen `r`.
    * @key 10001720/p55/abs2/satz2 -/
def meldefristEndeNach55 (r : Regel) (k : Fristkalender) (letzteVeroeffentlichung : Datum) : Ende :=
  r.ende k (Datum.plusMonate letzteVeroeffentlichung 3).toTag

/-- **§ 55 Abs 2 Satz 2 (Meldefrist, offener Rahmen):** Die Meldung ist eine Handlung des Gläubigers bei einer materiellrechtlichen Frist: Sonntag und Feiertag verschieben (§ 903 Satz 3 ABGB, `Regel.abgb903`); ob auch der Samstag verschiebt (Art 5 EuFrÜb, `Regel.art5`), sagt weder Text noch Rechtsprechung zu dieser Frist. `offen` dazwischen (`rahmenOffen54`).
    * @key 10001720/p55/abs2/satz2 -/
def meldefristEnde55 (k : Fristkalender) (letzteVeroeffentlichung : Datum) : Ende :=
  rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate letzteVeroeffentlichung 3).toTag

/-- **§ 55 Abs 2 Satz 2:** Meldet sich der Gläubiger am Tag `meldung` binnen der drei Monate? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen. Vor dem Tag der letzten Veröffentlichung beginnt die Frist nicht; dazu sagt der Text nichts: `none`. Eine Meldung am Tag der letzten Veröffentlichung ist rechtzeitig.
    * @key 10001720/p55/abs2/satz2 -/
def meldungRechtzeitig55 (k : Fristkalender) (letzteVeroeffentlichung meldung : Datum) : Option Wertung :=
  if meldung.toTag < letzteVeroeffentlichung.toTag then none
  else some ((meldefristEnde55 k letzteVeroeffentlichung).rechtzeitig meldung.toTag)

/-- **§ 55 Abs 2 Satz 2 (Anspruch):** Hat der Gläubiger Anspruch auf Befriedigung oder Sicherstellung? `besteht`, wenn seine Forderung am Tag der letzten Veröffentlichung besteht und er sie rechtzeitig verlangt (sich meldet); bei offener Rechtzeitigkeit `offen`; ohne Meldung, mit verspäteter Meldung oder mit später entstandener Forderung ‚nicht geregelt‘. Eine bescheinigte Gefährdung der Forderung ist nach OGH RS0112750 nicht nötig (»ihr Sicherstellungsinteresse … nicht bescheinigen«): Der Parameter ist unerheblich (`gefaehrdung_unerheblich55`). `none` wie bei `meldungRechtzeitig55`.
    * @key 10001720/p55/abs2/satz2 -/
def anspruch55 (k : Fristkalender) (forderungBegruendet letzteVeroeffentlichung : Datum) (meldung : Option Datum) (_gefaehrdungBescheinigt : Bool) : Option Ausgang :=
  if !forderungErfasst55 forderungBegruendet letzteVeroeffentlichung then some .nichtGeregelt
  else match meldung with
    | none => some .nichtGeregelt
    | some m => (meldungRechtzeitig55 k letzteVeroeffentlichung m).map folgeWenn

/-- **§ 55 Abs 2 Satz 2 (Zustimmung):** Gilt der Gläubiger als der Herabsetzung zustimmend? Ohne Meldung `ja`; mit Meldung nach dem spätesten Ende `ja`, bis zum frühesten `nein`, dazwischen `offen`. Für Forderungen, die erst nach dem Tag der letzten Veröffentlichung entstehen, sagt der Satz nichts (`none`); ebenso für eine Meldung vor diesem Tag.
    * @key 10001720/p55/abs2/satz2 -/
def giltAlsZustimmend55 (k : Fristkalender) (forderungBegruendet letzteVeroeffentlichung : Datum) (meldung : Option Datum) : Option Wertung :=
  if !forderungErfasst55 forderungBegruendet letzteVeroeffentlichung then none
  else match meldung with
    | none => some .ja
    | some m => (meldungRechtzeitig55 k letzteVeroeffentlichung m).map Wertung.nicht

/-! ## Anmeldung der Abänderung und Aufgebot (§ 56) -/

/-- **§ 56 Abs 1:** Die Abänderung kann ‚erst nach Ablauf‘ der Meldefrist angemeldet werden: notwendige Bedingung. Am Tag `anmeldung` bis zum frühesten Ende `ausgeschlossen`, nach dem spätesten ‚nicht geregelt‘ (die Bedingung ist erfüllt), dazwischen `offen`. Eine Anmeldung vor der letzten Veröffentlichung liegt sicher vor dem Ablauf (`ausgeschlossen`).
    * @key 10001720/p56/abs1 -/
def anmeldungDerAbaenderung56 (k : Fristkalender) (letzteVeroeffentlichung anmeldung : Datum) : Ausgang :=
  notwendigeBedingung (Wertung.nicht ((meldefristEnde55 k letzteVeroeffentlichung).rechtzeitig anmeldung.toTag))

/-- Eine Beilage der Anmeldung nach § 56 Abs 2. -/
inductive Beilage56 where
  /-- Z 1: Nachweis der Veröffentlichung. -/
  | nachweisDerVeroeffentlichung
  /-- Z 2: Nachweis der Befriedigung oder Sicherstellung der Gläubiger, die sich gemeldet haben. -/
  | nachweisDerBefriedigung
  /-- Z 3: Erklärung über die Mitteilung an die bekannten Gläubiger und das Ergebnis des Aufgebots. -/
  | erklaerung
  deriving DecidableEq, Repr

/-- Was der Anmeldung beiliegt (§ 56 Abs 2; Tatsachen ohne Voreinstellung). -/
structure Beilagen56 where
  nachweisDerVeroeffentlichung : Bool
  nachweisDerBefriedigung : Bool
  erklaerung : Bool
  deriving DecidableEq, Repr

/-- **§ 56 Abs 2 Satz 1 und Z 1 bis 3:** Die fehlenden Beilagen in der Reihenfolge des Gesetzes. Tatfrage: Eine Folge des Fehlens nennt Abs 2 nicht (wie `Anmeldung9.fehlendeBeilagen9` zu § 9 Abs 2).
    * @key 10001720/p56/abs2/satz1
    * @key 10001720/p56/abs2/z1
    * @key 10001720/p56/abs2/z2
    * @key 10001720/p56/abs2/z3 -/
def fehlendeBeilagen56 (b : Beilagen56) : List Beilage56 :=
  (if b.nachweisDerVeroeffentlichung then [] else [.nachweisDerVeroeffentlichung]) ++
  (if b.nachweisDerBefriedigung then [] else [.nachweisDerBefriedigung]) ++
  (if b.erklaerung then [] else [.erklaerung])

/-- **§ 54 Abs 1 Satz 1 mit § 55 Abs 2 und § 56 Abs 1, Abs 2 Z 2 und 3 (Durchführung des Aufgebotsverfahrens, Lesart):** Ist das Aufgebot am Tag `stichtag` durchgeführt? Veröffentlichung mit vollständigem Inhalt, Mitteilung an alle bekannten Gläubiger, alle Gläubiger, die sich gemeldet haben, befriedigt oder sichergestellt, und die Meldefrist abgelaufen (bis zum frühesten Ende `nein`, nach dem spätesten `ja`, dazwischen `offen`). Mehr befriedigte als gemeldete Gläubiger ist unmöglich: `none`.
    * @key 10001720/p54/abs1/satz1
    * @key 10001720/p56/abs2/z2
    * @key 10001720/p56/abs2/z3 -/
def aufgebotDurchgefuehrt56 (k : Fristkalender) (veroeffentlichtMitInhalt bekannteVerstaendigt : Bool)
    (letzteVeroeffentlichung stichtag : Datum) (gemeldete befriedigtOderSichergestellt : Nat) : Option Wertung :=
  if gemeldete < befriedigtOderSichergestellt then none
  else some (Wertung.und
    (Wertung.ofBool (veroeffentlichtMitInhalt && bekannteVerstaendigt && decide (befriedigtOderSichergestellt = gemeldete)))
    (Wertung.nicht ((meldefristEnde55 k letzteVeroeffentlichung).rechtzeitig stichtag.toTag)))

/-- Welche Angabe falsch ist (§ 56 Abs 3). -/
inductive Angabe56 where
  /-- Nachweis der Befriedigung oder Sicherstellung von Gläubigern (Abs 2 Z 2). -/
  | nachweisDerBefriedigung
  /-- Erklärung über das Ergebnis des Aufgebotsverfahrens (Abs 2 Z 3). -/
  | erklaerungUeberDasAufgebot
  /-- Nachweis der Veröffentlichung (Abs 2 Z 1); Abs 3 nennt ihn nicht. -/
  | nachweisDerVeroeffentlichung
  deriving DecidableEq, Repr

/-- **§ 56 Abs 3 und 4:** Haftet ein Geschäftsführer dem Gläubiger, betreffs dessen eine falsche Angabe gemacht wurde? Abs 3 nennt den Nachweis der Befriedigung oder Sicherstellung und die Erklärung über das Ergebnis des Aufgebots; für den Nachweis der Veröffentlichung und ohne falsche Angabe ‚nicht geregelt‘. Die Haftung gilt ‚für den ihnen dadurch verursachten Schaden‘ (Wertung). Abs 4: Beweist der Geschäftsführer, dass er die Unrichtigkeit trotz der Sorgfalt eines ordentlichen Geschäftsmannes nicht gekannt hat (Wertung), trifft ihn die Haftung nicht (`ausgeschlossen`, vor dem Schaden geprüft: feststehend schlägt offen).
    * @key 10001720/p56/abs3
    * @key 10001720/p56/abs4 -/
def haftung56 (a : Angabe56) (falsch : Bool) (schadenVerursacht entlastungsbeweis : Wertung) : Ausgang :=
  if !falsch || a = .nachweisDerVeroeffentlichung then .nichtGeregelt
  else match entlastungsbeweis with
    | .ja => .ausgeschlossen
    | .nein => folgeWenn schadenVerursacht
    | .offen => if schadenVerursacht = .nein then .nichtGeregelt else .offen

/-- **§ 56 Abs 3 (Höchstbetrag):** Die Haftung reicht ‚bis zu dem Betrage, für den aus dem Gesellschaftsvermögen Befriedigung nicht erlangt werden konnte‘: das Kleinere von Schaden und Ausfall (Forderung abzüglich des aus dem Gesellschaftsvermögen Erlangten), in Cent. Mehr erlangt als die Forderung ist unmöglich: `none`.
    * @key 10001720/p56/abs3 -/
def hoechstbetrag56 (schaden forderung ausDemGesellschaftsvermoegenErlangt : Nat) : Option Nat :=
  if forderung < ausDemGesellschaftsvermoegenErlangt then none
  else some (min schaden (forderung - ausDemGesellschaftsvermoegenErlangt))

/-- **§ 56 Abs 3 (‚zur ungeteilten Hand‘):** Was der Gläubiger von jedem haftenden Geschäftsführer noch verlangen kann: der Höchstbetrag abzüglich dessen, was alle zusammen geleistet haben (dieselbe Rechnung wie § 10 Abs 4: `Anmeldung9.restschuld10`); mehr geleistet ist eine Rückforderung, die Abs 3 nicht regelt (`none`).
    * @key 10001720/p56/abs3 -/
def restschuld56 (hoechstbetrag : Nat) (geleistet : List Nat) : Option Nat :=
  Anmeldung9.restschuld10 hoechstbetrag geleistet

/-! ## Zahlungen und Befreiung erst nach Eintragung (§ 57) -/

/-- **§ 57 Abs 1:** Zahlungen an die Gesellschafter auf Grund der Herabsetzung sind ‚erst nach Eintragung‘ der Abänderung zulässig: notwendige Bedingung. Vor dem Tag der Eintragung oder ohne Eintragung `ausgeschlossen`, danach ‚nicht geregelt‘, am Tag der Eintragung `offen` (`nachEintragung57`).
    * @key 10001720/p57/abs1 -/
def zahlungZulaessig57 (eintragung : Option Datum) (zahlung : Datum) : Ausgang :=
  notwendigeBedingung (nachEintragung57 eintragung zahlung)

/-- **§ 57 Abs 2:** ‚In dem gleichen Zeitpunkte‘ (mit der Eintragung) erlangt eine durch die Herabsetzung bezweckte Befreiung von der Einzahlungspflicht Wirksamkeit: nach dem Tag der Eintragung `besteht`, davor oder ohne Eintragung `ausgeschlossen`, am Tag selbst `offen`. Ohne bezweckte Befreiung ‚nicht geregelt‘.
    * @key 10001720/p57/abs2 -/
def befreiungWirksam57 (befreiungBezweckt : Bool) (eintragung : Option Datum) (tag : Datum) : Ausgang :=
  if !befreiungBezweckt then .nichtGeregelt
  else match nachEintragung57 eintragung tag with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-! ## Vorbehaltene Zurückzahlung (§ 58) -/

/-- Die Tatsachen und Wertungen einer Zurückzahlung nach § 58 (Pflichtfelder, Beträge in Cent). -/
structure Zurueckzahlung58 where
  /-- Die Zurückzahlung ist im Gesellschaftsvertrag vorbehalten. -/
  vorbehaltImGesellschaftsvertrag : Bool
  /-- Die Vermögenssubstanz muss durch den Geschäftsbetrieb naturgemäß ganz oder größtenteils aufgezehrt werden (Wertung). -/
  vermoegenssubstanzAufgezehrt : Wertung
  /-- Das Vermögen besteht aus zeitlich beschränkten Rechten (Wertung). -/
  zeitlichBeschraenkteRechte : Wertung
  /-- Die Stammeinlage. -/
  stammeinlage : Nat
  /-- Darauf eingezahlt. -/
  eingezahlt : Nat
  /-- Der zurückgezahlte Betrag. -/
  betrag : Nat
  /-- Der im Bilanzjahr erzielte Reinertrag. -/
  reinertragDesBilanzjahres : Nat
  /-- Die in den Vorjahren reservierten Reinerträgnisse. -/
  reservierteReinertraegnisse : Nat
  deriving DecidableEq, Repr

/-- **§ 58 Satz 1 und 4:** Ist die vorbehaltene Zurückzahlung ohne Aufgebot und ohne Rücksicht auf die Höhe des Stammkapitals befugt? Ohne Vorbehalt im Vertrag ‚nicht geregelt‘ (es gelten §§ 54 bis 57). Gilt § 58 für die Gesellschaft (aufzehrende Vermögenssubstanz oder zeitlich beschränkte Rechte, Kleene-‚oder‘): Satz 4 schließt eine teilweise Zurückzahlung aus, nach der die Stammeinlage unter 70 Euro (FlexKapG: 1 Euro) liegt; ‚nur aus‘ den Reinerträgnissen des Bilanzjahres und den reservierten der Vorjahre schließt einen höheren Betrag aus; vor vollständiger Einzahlung greift die Ausnahme nicht (‚nicht geregelt‘); sonst Befugnis `besteht`. Gilt § 58 feststehend nicht: ‚nicht geregelt‘; offen: `offen`, außer es wäre ohnehin ‚nicht geregelt‘. Kein Betrag, mehr als die Stammeinlage zurückgezahlt oder mehr eingezahlt als die Stammeinlage: `none`.
    * @key 10001720/p58/t1/satz1
    * @key 10001720/p58/t1/satz4 -/
def zurueckzahlung58 (rf : Rechtsform54) (z : Zurueckzahlung58) : Option Ausgang :=
  if z.betrag = 0 ∨ z.stammeinlage < z.betrag ∨ z.stammeinlage < z.eingezahlt then none
  else if !z.vorbehaltImGesellschaftsvertrag then some .nichtGeregelt
  else
    let rest := z.stammeinlage - z.betrag
    let innen : Ausgang :=
      if 0 < rest ∧ rest < mindestStammeinlage54 rf then .ausgeschlossen
      else if z.reinertragDesBilanzjahres + z.reservierteReinertraegnisse < z.betrag then .ausgeschlossen
      else if z.eingezahlt < z.stammeinlage then .nichtGeregelt
      else .besteht
    some (match Wertung.oder z.vermoegenssubstanzAufgezehrt z.zeitlichBeschraenkteRechte with
      | .ja => innen
      | .nein => .nichtGeregelt
      | .offen => if innen = .nichtGeregelt then .nichtGeregelt else .offen)

/-- **§ 58 Satz 2:** Der Betrag, der in der Bilanz als Passivpost aufzuführen ist: die Summe der zurückgezahlten Stammeinlagen (`Gesellschaftsvertrag4.summe6`).
    * @key 10001720/p58/t1/satz2 -/
def passivpost58 (zurueckgezahlt : List Nat) : Nat :=
  Gesellschaftsvertrag4.summe6 zurueckgezahlt

/-- **§ 58 Satz 2:** Ist ein ‚gleichkommender‘ Betrag als Passivpost aufgeführt? Tatfrage (eine Folge nennt der Satz nicht).
    * @key 10001720/p58/t1/satz2 -/
def passivpostEntspricht58 (ausgewiesen : Nat) (zurueckgezahlt : List Nat) : Bool :=
  decide (ausgewiesen = passivpost58 zurueckgezahlt)

/-- **§ 58 Satz 3:** Sind Art und Voraussetzungen der Zurückzahlung im Vertrag genau bestimmt? Je eine Wertung; die Folge eines Mangels nennt der Satz nicht (Wortlautfrage), die Wertung schließt nichts aus.
    * @key 10001720/p58/t1/satz3 -/
def vorbehaltGenauBestimmt58 (artGenauBestimmt voraussetzungenGenauBestimmt : Wertung) : Wertung :=
  Wertung.und artGenauBestimmt voraussetzungenGenauBestimmt

/-! ## Sätze -/

/-- **Satz (§ 54 Abs 3 und § 6 Abs 1, dieselben Beträge):** 10 000 Euro und 70 Euro sind die Mindestbeträge des § 6 Abs 1 in `Gesellschaftsvertrag4` und `Gruendung`, der Grundbetrag der vereinfachten Gründung (`Anmeldung9.stammkapital9a`) und die 70 Euro des § 10 Abs 1 (`Anmeldung9.siebzigEuro10`). -/
theorem betraege54_wie_6 :
    zehntausendEuro54 = Gesellschaftsvertrag4.mindestStammkapital6 ∧ zehntausendEuro54 = Gruendung.mindestStammkapital ∧
    zehntausendEuro54 = Anmeldung9.stammkapital9a ∧ siebzigEuro54 = Gesellschaftsvertrag4.mindestStammeinlage6 ∧
    siebzigEuro54 = Gruendung.mindestStammeinlage ∧ siebzigEuro54 = Anmeldung9.siebzigEuro10 := by decide

/-- **Grenze (§ 54 Abs 3 Satz 1):** Von 20 000 Euro auf 9 999,99 Euro ausgeschlossen, auf 10 000 Euro ‚nicht geregelt‘; keine Verminderung `none`; beim Vorbehalt nach § 58 auch auf 100 Euro ‚nicht geregelt‘. -/
theorem mindestkapital54_grenze :
    mindestkapital54 .ordentlich 2000000 999999 none = some .ausgeschlossen ∧
    mindestkapital54 .ordentlich 2000000 1000000 none = some .nichtGeregelt ∧
    mindestkapital54 .ordentlich 2000000 2000000 none = none ∧
    mindestkapital54 .ordentlich 2000000 2000001 none = none ∧
    mindestkapital54 .vorbehalt58 2000000 10000 none = some .nichtGeregelt := by decide

/-- **§ 54 Abs 4 Satz 1:** Herabsetzung auf null mit einer bar zu leistenden Erhöhung um 10 000 Euro: Befugnis; um 9 999,99 Euro oder mit Sacheinlagen: ausgeschlossen. Ab 10 000 Euro ist die Erhöhung unerheblich. -/
theorem abs4_54_beispiele :
    mindestkapital54 .ordentlich 2000000 0 (some ⟨1000000, false⟩) = some .besteht ∧
    mindestkapital54 .ordentlich 2000000 0 (some ⟨999999, false⟩) = some .ausgeschlossen ∧
    mindestkapital54 .ordentlich 2000000 0 (some ⟨1000000, true⟩) = some .ausgeschlossen ∧
    mindestkapital54 .ordentlich 2000000 500000 (some ⟨500000, false⟩) = some .besteht ∧
    mindestkapital54 .ordentlich 2000000 1000000 (some ⟨0, true⟩) = some .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (§ 54 Abs 3 Satz 1 und § 6 Abs 1, für alle Beträge):** Ohne Erhöhung ist die Herabsetzung auf `n` genau dann ausgeschlossen, wenn `Gesellschaftsvertrag4.maengel6` für ein Stammkapital `n` (in Euro, eine Stammeinlage `n`) den Mangel ‚unter dem Mindestbetrag‘ meldet. -/
theorem mindestkapital54_wie_maengel6 (v n : Nat) (h : n < v) :
    mindestkapital54 .ordentlich v n none = some .ausgeschlossen ↔
      Gesellschaftsvertrag4.Mangel6.stammkapitalUnterMindestbetrag ∈ Gesellschaftsvertrag4.maengel6 false ⟨.euro, n, [[n]]⟩ := by
  have h1 : ¬ v ≤ n := by omega
  by_cases h2 : 1000000 ≤ n
  · simp [mindestkapital54, Gesellschaftsvertrag4.maengel6, Gesellschaftsvertrag4.mindestStammkapital6, zehntausendEuro54, h1, h2]
  · simp [mindestkapital54, Gesellschaftsvertrag4.maengel6, Gesellschaftsvertrag4.mindestStammkapital6, zehntausendEuro54, h1, h2]

/-- **Grenze (§ 54 Abs 3 Satz 2):** Bei Zurückzahlung bleibt von 100 Euro ein Betrag von 70 Euro (‚nicht geregelt‘), 69,99 Euro sind ausgeschlossen, ebenso bei der Befreiung; bei der Nennbetragsherabsetzung regelt der Satz nichts; ein höherer Betrag nachher ist keine Herabsetzung. -/
theorem mindesteinlage54_grenze :
    mindesteinlage54 .gmbh .rueckzahlungVonStammeinlagen [(10000, 7000), (20000, 20000)] = some .nichtGeregelt ∧
    mindesteinlage54 .gmbh .rueckzahlungVonStammeinlagen [(10000, 6999), (20000, 20000)] = some .ausgeschlossen ∧
    mindesteinlage54 .gmbh .befreiungVonDerVolleinzahlung [(20000, 20000), (10000, 6999)] = some .ausgeschlossen ∧
    mindesteinlage54 .gmbh .herabsetzungDesNennbetrages [(10000, 5000)] = some .nichtGeregelt ∧
    mindesteinlage54 .gmbh .stundung [(10000, 5000)] = some .nichtGeregelt ∧
    mindesteinlage54 .gmbh .rueckzahlungVonStammeinlagen [(10000, 10001)] = none := by decide

/-- **Abweichung von § 6 Abs 1 (Nennbetragsherabsetzung, Wortlautfrage):** Wird der Nennbetrag einer Stammeinlage auf 50 Euro herabgesetzt, regelt § 54 Abs 3 Satz 2 nichts, `Gesellschaftsvertrag4.maengel6` meldet für den geänderten Vertrag eine Stammeinlage unter dem Mindestbetrag. -/
theorem nennbetrag54_und_6 :
    mindesteinlage54 .gmbh .herabsetzungDesNennbetrages [(10000, 5000), (995000, 995000)] = some .nichtGeregelt ∧
    Gesellschaftsvertrag4.Mangel6.stammeinlageUnterMindestbetrag ∈
      Gesellschaftsvertrag4.maengel6 false ⟨.euro, 1000000, [[5000], [995000]]⟩ := by decide

/-- **Abgleich mit `FlexKapGG.Anteile` (§ 3 FlexKapGG weicht von § 54 Abs 3 und § 58 ab):** Bleiben bei einer Zurückzahlung 50 Euro, ist das bei der GmbH ausgeschlossen, bei der FlexKapG nicht; 99 Cent sind auch bei der FlexKapG ausgeschlossen, 1 Euro nicht. Dasselbe bei der teilweisen Zurückzahlung nach § 58 Satz 4. -/
theorem flexkapg54_58_abweichung :
    mindesteinlage54 .gmbh .rueckzahlungVonStammeinlagen [(10000, 5000)] = some .ausgeschlossen ∧
    mindesteinlage54 .flexKapG .rueckzahlungVonStammeinlagen [(10000, 5000)] = some .nichtGeregelt ∧
    mindesteinlage54 .flexKapG .rueckzahlungVonStammeinlagen [(10000, 99)] = some .ausgeschlossen ∧
    mindesteinlage54 .flexKapG .rueckzahlungVonStammeinlagen [(10000, 100)] = some .nichtGeregelt ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 10000, 10000, 5000, 5000, 0⟩ = some .ausgeschlossen ∧
    zurueckzahlung58 .flexKapG ⟨true, .ja, .nein, 10000, 10000, 5000, 5000, 0⟩ = some .besteht := by decide

/-- **Satz (Mindestbeträge des § 54 Abs 3 Satz 2 wie `Gruendung.stammeinlagenOk`, für alle Beträge):** Bei der Zurückzahlung einer einzigen Stammeinlage auf den Betrag `n` ist die Herabsetzung genau dann ausgeschlossen, wenn `Gruendung.stammeinlagenOk` mit dem Mindestbetrag der Rechtsform (`Gruendung.mindestStammeinlage` bzw. `FlexKapGG.Anteile.mindestStammeinlageFlex`) eine Bareinlage von `n` zurückweist. -/
theorem mindesteinlage54_wie_gruendung (v n : Nat) (h : n ≤ v) :
    (mindesteinlage54 .gmbh .rueckzahlungVonStammeinlagen [(v, n)] = some .ausgeschlossen ↔
      Gruendung.stammeinlagenOk Gruendung.mindestStammeinlage [{ bar := n }] = false) ∧
    (mindesteinlage54 .flexKapG .rueckzahlungVonStammeinlagen [(v, n)] = some .ausgeschlossen ↔
      Gruendung.stammeinlagenOk FlexKapGG.Anteile.mindestStammeinlageFlex [{ bar := n }] = false) := by
  have h1 : ¬ v < n := by omega
  have g1 : Gruendung.mindestStammeinlage = 7000 := rfl
  have g2 : FlexKapGG.Anteile.mindestStammeinlageFlex = 100 := rfl
  simp only [Gruendung.stammeinlagenOk, List.all_cons, List.all_nil, Bool.and_true, decide_eq_false_iff_not,
    Gruendung.Einlage.stammeinlage, g1, g2]
  constructor
  · by_cases h2 : n < 7000 <;>
      simp [mindesteinlage54, mindestStammeinlage54, siebzigEuro54, h1, h2] <;> omega
  · by_cases h2 : n < 100 <;>
      simp [mindesteinlage54, FlexKapGG.Anteile.mindestStammeinlageFlex, mindestStammeinlage54, h1, h2] <;> omega

/-- **§ 54 Abs 2 und Stundung (Spannung, RS0060575):** Zurückzahlung mit Verminderung gilt als Herabsetzung, ohne Verminderung regelt Abs 2 nichts; die Stundung nach dem Wortlaut nicht, nach der Rechtsprechung schon. -/
theorem stundung54_wortlaut_und_rechtsprechung :
    giltAlsHerabsetzung54 .wortlaut .rueckzahlungVonStammeinlagen 2000000 1500000 = .besteht ∧
    giltAlsHerabsetzung54 .wortlaut .befreiungVonDerVolleinzahlung 2000000 2000000 = .nichtGeregelt ∧
    giltAlsHerabsetzung54 .rechtsprechung .herabsetzungDesNennbetrages 2000000 1999999 = .besteht ∧
    giltAlsHerabsetzung54 .wortlaut .stundung 2000000 2000000 = .nichtGeregelt ∧
    giltAlsHerabsetzung54 .rechtsprechung .stundung 2000000 2000000 = .besteht := by decide

/-- § 54 Abs 1: Ohne Beschluss oder ohne Aufgebot ausgeschlossen; mit beidem ‚nicht geregelt‘; offenes Aufgebot offen; beim Vorbehalt nach § 58 ‚nicht geregelt‘. -/
theorem beschluss54_beispiele :
    herabsetzungMoeglich54 .ordentlich false .ja = .ausgeschlossen ∧ herabsetzungMoeglich54 .ordentlich true .nein = .ausgeschlossen ∧
    herabsetzungMoeglich54 .ordentlich true .ja = .nichtGeregelt ∧ herabsetzungMoeglich54 .ordentlich true .offen = .offen ∧
    herabsetzungMoeglich54 .vorbehalt58 false .nein = .nichtGeregelt := by decide

/-- § 54 Abs 1 Satz 2: Der Inhalt des Beschlusses als Tatfrage, Kleene-‚und‘ der drei Wertungen. -/
theorem beschlussinhalt54_beispiele :
    beschlussinhaltEntspricht54 .ja .ja .ja = .ja ∧ beschlussinhaltEntspricht54 .ja .nein .ja = .nein ∧
    beschlussinhaltEntspricht54 .ja .ja .offen = .offen ∧ beschlussinhaltEntspricht54 .nein .ja .ja = .nein ∧
    beschlussinhaltEntspricht54 .ja .ja .nein = .nein := by decide

/-- **Satz (§ 58 Satz 1, ohne Aufgebot und ohne Rücksicht auf die Höhe des Stammkapitals, für alle Eingaben):** Beim Vorbehalt nach § 58 schließt weder das fehlende Aufgebot (§ 54 Abs 1) noch die Höhe des übrig bleibenden Stammkapitals (§ 54 Abs 3 Satz 1) etwas aus. -/
theorem vorbehalt58_ohne_mindestkapital (b : Bool) (w : Wertung) (v n : Nat) (e : Option Erhoehung54) (h : n < v) :
    herabsetzungMoeglich54 .vorbehalt58 b w = .nichtGeregelt ∧ mindestkapital54 .vorbehalt58 v n e = some .nichtGeregelt := by
  have h1 : ¬ v ≤ n := by omega
  simp [herabsetzungMoeglich54, mindestkapital54, h1]

/-- **§ 54 Abs 4 Satz 2 mit § 181 Abs 2 AktG, Fristende auf einem Feiertag:** Beschluss am Montag, 8. 6. 2026: Die sechs Monate enden rechnerisch am Feiertag, Dienstag, 8. 12. 2026; ohne Verschiebung dort, nach Art 5 EuFrÜb am 9. 12. Eintragung am 8. 12.: nicht nichtig (‚nicht geregelt‘); am 9. 12.: `offen`; am 10. 12.: nichtig. Mit zehn gehemmten Tagen ist die Eintragung am 18. 12. 2026 (Freitag) noch rechtzeitig. Eine Eintragung am Tag des Beschlusses ist rechtzeitig, eine davor unmöglich. Außerhalb des Abs 4 ‚nicht geregelt‘. -/
theorem nichtig54_feiertag :
    eintragungsfristEnde54 (argKalender .offen) 6 ⟨2026, 6, 8⟩ 0 = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 8⟩ ⟨2026, 12, 8⟩ 0 = some .nichtGeregelt ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 9⟩ ⟨2026, 12, 9⟩ 0 = some .offen ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 0 = some .besteht ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 18⟩ ⟨2026, 12, 18⟩ 10 = some .nichtGeregelt ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 19⟩ ⟨2026, 12, 19⟩ 10 = some .besteht ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 6, 8⟩ ⟨2026, 6, 8⟩ 0 = some .nichtGeregelt ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 6, 7⟩ ⟨2026, 6, 8⟩ 0 = none ∧
    nichtig54 (argKalender .offen) false ⟨2026, 6, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 0 = some .nichtGeregelt := by decide +kernel

/-- **§ 181 Abs 2 Satz 1 AktG (sinngemäß), Hemmung:** Beschluss am 8. 6. 2026 und zehn gehemmte Tage: ohne Verschiebung endet die Frist am Freitag, 18. 12. 2026, ebenso nach Art 5 EuFrÜb; der offene Rahmen ist der eines einzigen Tages. Ohne Hemmung endet sie ohne Verschiebung am Feiertag 8. 12., nach Art 5 am 9. 12. -/
theorem hemmung54_beispiele :
    eintragungsfristEndeNach54 .keine (argKalender .offen) 6 ⟨2026, 6, 8⟩ 10 = .am (tagNr 2026 12 18) ∧
    eintragungsfristEndeNach54 .art5 (argKalender .offen) 6 ⟨2026, 6, 8⟩ 10 = .am (tagNr 2026 12 18) ∧
    eintragungsfristEnde54 (argKalender .offen) 6 ⟨2026, 6, 8⟩ 10 = .am (tagNr 2026 12 18) ∧
    eintragungsfristEndeNach54 .keine (argKalender .offen) 6 ⟨2026, 6, 8⟩ 0 = .am (tagNr 2026 12 8) ∧
    eintragungsfristEndeNach54 .art5 (argKalender .offen) 6 ⟨2026, 6, 8⟩ 0 = .am (tagNr 2026 12 9) := by decide +kernel

/-- **§ 181 Abs 2 Satz 2 AktG (sinngemäß):** Werden Herabsetzung und Erhöhung an verschiedenen Tagen eingetragen, ist das nicht ‚gemeinsam‘, und für die Frist zählt der spätere Tag: Herabsetzung am 1. 12. 2026, Erhöhung am 10. 12. 2026: nichtig. -/
theorem nichtig54_gemeinsam :
    gemeinsamEingetragen54 ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = false ∧ gemeinsamEingetragen54 ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ = true ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ 0 = some .besteht ∧
    nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 1⟩ 0 = some .besteht := by decide +kernel

/-- § 55 Abs 1: Drei Geschäftsführer, drei melden an: sämtliche; zwei: nicht sämtliche; vier oder kein Geschäftsführer: unmöglich. Das Gericht beschließt nach der Anmeldung. -/
theorem anmeldung55_beispiele :
    anmeldungDurchSaemtliche55 3 3 = some true ∧ anmeldungDurchSaemtliche55 3 2 = some false ∧
    anmeldungDurchSaemtliche55 3 4 = none ∧ anmeldungDurchSaemtliche55 0 0 = none ∧
    beschlussUeberEintragung55 true = .besteht ∧ beschlussUeberEintragung55 false = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Anmeldung9` (§ 55 Abs 1 Satz 1 und § 9 Abs 1, für alle Zahlen):** Bei mindestens einem Geschäftsführer und höchstens so vielen Anmeldenden sind die Anmeldenden genau dann nicht ‚sämtliche‘, wenn `Anmeldung9.eintragungAufGrundDerAnmeldung9` die Eintragung ausschließt. Die Folge weicht ab: § 9 Abs 1 (‚nur‘) schließt aus, § 55 Abs 1 nennt keine Folge. -/
theorem anmeldung55_wie_9 (n u : Nat) (hn : 0 < n) (hu : u ≤ n) :
    anmeldungDurchSaemtliche55 n u = some false ↔ Anmeldung9.eintragungAufGrundDerAnmeldung9 n u = .ausgeschlossen := by
  have h1 : ¬ (n = 0 ∨ n < u) := by omega
  by_cases h : u = n
  · subst h; simp [anmeldungDurchSaemtliche55, Anmeldung9.eintragungAufGrundDerAnmeldung9, hn]
  · have h3 : ¬ n ≤ u := by omega
    simp [anmeldungDurchSaemtliche55, Anmeldung9.eintragungAufGrundDerAnmeldung9, h1, h, h3]

/-- § 55 Abs 2 Satz 1 und 3: Veröffentlichung nach der Benachrichtigung; unmittelbare Mitteilung nur an bekannte Gläubiger; vor der Benachrichtigung ‚nicht geregelt‘. -/
theorem mitteilung55_beispiele :
    mitteilungspflicht55 .veroeffentlichung true false = .besteht ∧ mitteilungspflicht55 .veroeffentlichung false true = .nichtGeregelt ∧
    mitteilungspflicht55 .unmittelbareMitteilung true true = .besteht ∧ mitteilungspflicht55 .unmittelbareMitteilung true false = .nichtGeregelt ∧
    mitteilungspflicht55 .unmittelbareMitteilung false true = .nichtGeregelt := by decide

/-- § 55 Abs 2 Satz 2: Die Bekanntmachung ist nur mit beiden Angaben vollständig. -/
theorem bekanntmachung55_beispiele :
    bekanntmachungVollstaendig55 true true = true ∧ bekanntmachungVollstaendig55 true false = false ∧
    bekanntmachungVollstaendig55 false true = false := by decide

/-- **Grenze (§ 55 Abs 2 Satz 2, erfasste Forderungen):** Letzte Veröffentlichung am 8. 9. 2026: Eine Forderung vom 8. 9. ist erfasst, eine vom 9. 9. nicht; für sie besteht kein Anspruch nach § 55 und keine Zustimmungsfiktion (`none`). -/
theorem forderung55_grenze :
    forderungErfasst55 ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ = true ∧ forderungErfasst55 ⟨2026, 9, 9⟩ ⟨2026, 9, 8⟩ = false ∧
    anspruch55 (argKalender .offen) ⟨2026, 9, 9⟩ ⟨2026, 9, 8⟩ (some ⟨2026, 9, 10⟩) false = some .nichtGeregelt ∧
    giltAlsZustimmend55 (argKalender .offen) ⟨2026, 9, 9⟩ ⟨2026, 9, 8⟩ none = none := by decide +kernel

/-- **§ 55 Abs 2 und § 56 Abs 1, Fristende auf einem Feiertag:** Letzte Veröffentlichung am Dienstag, 8. 9. 2026: Die drei Monate enden am Feiertag, Dienstag, 8. 12. 2026; beide Rahmen verschieben auf Mittwoch, 9. 12. Meldung am 9. 12. rechtzeitig, am 10. 12. nicht mehr (der Gläubiger gilt dann als zustimmend); Meldung am Tag der letzten Veröffentlichung rechtzeitig, davor `none`. Die Abänderung kann am 9. 12. noch nicht, am 10. 12. angemeldet werden. -/
theorem meldefrist55_feiertag :
    meldefristEnde55 (argKalender .offen) ⟨2026, 9, 8⟩ = .am (tagNr 2026 12 9) ∧
    meldungRechtzeitig55 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ = some .ja ∧
    meldungRechtzeitig55 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ = some .nein ∧
    meldungRechtzeitig55 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ = some .ja ∧
    meldungRechtzeitig55 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 9, 7⟩ = none ∧
    giltAlsZustimmend55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ (some ⟨2026, 12, 10⟩) = some .ja ∧
    giltAlsZustimmend55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ (some ⟨2026, 12, 9⟩) = some .nein ∧
    giltAlsZustimmend55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ none = some .ja ∧
    anspruch55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ (some ⟨2026, 12, 9⟩) false = some .besteht ∧
    anspruch55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ (some ⟨2026, 12, 10⟩) false = some .nichtGeregelt ∧
    anspruch55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ none false = some .nichtGeregelt ∧
    anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ = .ausgeschlossen ∧
    anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ = .nichtGeregelt := by decide +kernel

/-- **§ 55 Abs 2 und § 56 Abs 1, Samstag (offener Rahmen):** Letzte Veröffentlichung am 5. 9. 2026: Ende rechnerisch am Samstag, 5. 12. 2026; nach § 903 Satz 3 ABGB dort, nach Art 5 EuFrÜb am Montag, 7. 12. Meldung am Samstag `ja`, am Montag `offen`, am Dienstag `nein`; Anmeldung der Abänderung am Samstag ausgeschlossen, am Sonntag und Montag `offen`, am Dienstag, dem Feiertag 8. 12., ‚nicht geregelt‘. -/
theorem meldefrist55_samstag :
    meldefristEndeNach55 .abgb903 (argKalender .offen) ⟨2026, 9, 5⟩ = .am (tagNr 2026 12 5) ∧
    meldefristEndeNach55 .art5 (argKalender .offen) ⟨2026, 9, 5⟩ = .am (tagNr 2026 12 7) ∧
    meldefristEnde55 (argKalender .offen) ⟨2026, 9, 5⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    meldungRechtzeitig55 (argKalender .offen) ⟨2026, 9, 5⟩ ⟨2026, 12, 5⟩ = some .ja ∧
    meldungRechtzeitig55 (argKalender .offen) ⟨2026, 9, 5⟩ ⟨2026, 12, 7⟩ = some .offen ∧
    meldungRechtzeitig55 (argKalender .offen) ⟨2026, 9, 5⟩ ⟨2026, 12, 8⟩ = some .nein ∧
    anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 5⟩ ⟨2026, 12, 5⟩ = .ausgeschlossen ∧
    anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 5⟩ ⟨2026, 12, 6⟩ = .offen ∧
    anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 5⟩ ⟨2026, 12, 7⟩ = .offen ∧
    anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 5⟩ ⟨2026, 12, 8⟩ = .nichtGeregelt ∧
    giltAlsZustimmend55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 5⟩ (some ⟨2026, 12, 7⟩) = some .offen ∧
    anspruch55 (argKalender .offen) ⟨2026, 9, 1⟩ ⟨2026, 9, 5⟩ (some ⟨2026, 12, 7⟩) true = some .offen := by decide +kernel

/-- **Satz (OGH RS0112750, die Gefährdung ist unerheblich, für alle Eingaben):** Ob der Gläubiger eine Gefährdung seiner Forderung bescheinigt, ändert am Anspruch nach § 55 Abs 2 nichts. -/
theorem gefaehrdung_unerheblich55 (k : Fristkalender) (f l : Datum) (m : Option Datum) :
    anspruch55 k f l m true = anspruch55 k f l m false := rfl

/-- § 56 Abs 2 und Aufgebot: Fehlende Beilagen in der Reihenfolge des Gesetzes. Letzte Veröffentlichung am 8. 9. 2026, Stichtag 10. 12.: durchgeführt, wenn alles vorliegt und alle drei Gemeldeten befriedigt sind; mit zwei nicht; am 9. 12. noch nicht; vier befriedigte von drei Gemeldeten unmöglich. Am Samstagsende offen. -/
theorem aufgebot56_beispiele :
    fehlendeBeilagen56 ⟨true, true, true⟩ = [] ∧
    fehlendeBeilagen56 ⟨false, true, false⟩ = [.nachweisDerVeroeffentlichung, .erklaerung] ∧
    fehlendeBeilagen56 ⟨true, false, true⟩ = [.nachweisDerBefriedigung] ∧
    aufgebotDurchgefuehrt56 (argKalender .offen) true true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 3 3 = some .ja ∧
    aufgebotDurchgefuehrt56 (argKalender .offen) true true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 3 2 = some .nein ∧
    aufgebotDurchgefuehrt56 (argKalender .offen) true false ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 3 3 = some .nein ∧
    aufgebotDurchgefuehrt56 (argKalender .offen) false true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 3 3 = some .nein ∧
    aufgebotDurchgefuehrt56 (argKalender .offen) true true ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ 3 3 = some .nein ∧
    aufgebotDurchgefuehrt56 (argKalender .offen) true true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 3 4 = none ∧
    aufgebotDurchgefuehrt56 (argKalender .offen) true true ⟨2026, 9, 5⟩ ⟨2026, 12, 7⟩ 0 0 = some .offen ∧
    herabsetzungMoeglich54 .ordentlich true .ja = .nichtGeregelt := by decide +kernel

/-- § 56 Abs 3 und 4: Haftung für einen falschen Nachweis der Befriedigung oder eine falsche Erklärung; nicht für den Nachweis der Veröffentlichung; Entlastungsbeweis schließt aus; ohne Schaden ‚nicht geregelt‘; offene Wertungen. -/
theorem haftung56_beispiele :
    haftung56 .nachweisDerBefriedigung true .ja .nein = .besteht ∧ haftung56 .erklaerungUeberDasAufgebot true .ja .nein = .besteht ∧
    haftung56 .nachweisDerVeroeffentlichung true .ja .nein = .nichtGeregelt ∧ haftung56 .nachweisDerBefriedigung false .ja .nein = .nichtGeregelt ∧
    haftung56 .nachweisDerBefriedigung true .ja .ja = .ausgeschlossen ∧ haftung56 .nachweisDerBefriedigung true .nein .nein = .nichtGeregelt ∧
    haftung56 .nachweisDerBefriedigung true .offen .nein = .offen ∧ haftung56 .nachweisDerBefriedigung true .ja .offen = .offen ∧
    haftung56 .nachweisDerBefriedigung true .nein .offen = .nichtGeregelt ∧ haftung56 .nachweisDerBefriedigung true .offen .ja = .ausgeschlossen := by decide

/-- **Grenze (§ 56 Abs 3, Höchstbetrag):** Forderung 1 000 Euro, aus dem Gesellschaftsvermögen 400 Euro erlangt: Ausfall 600 Euro. Schaden 599,99 Euro: 599,99 Euro; Schaden 600,01 Euro: 600 Euro; mehr erlangt als die Forderung: `none`. Zur ungeteilten Hand: 600 Euro, geleistet 250 und 250 Euro, offen 100 Euro. -/
theorem hoechstbetrag56_grenze :
    hoechstbetrag56 59999 100000 40000 = some 59999 ∧ hoechstbetrag56 60001 100000 40000 = some 60000 ∧
    hoechstbetrag56 60000 100000 100000 = some 0 ∧ hoechstbetrag56 60000 100000 100001 = none ∧
    restschuld56 60000 [25000, 25000] = some 10000 ∧ restschuld56 60000 [60000, 1] = none := by decide

/-- **Grenze (§ 57):** Eintragung am 10. 12. 2026: Zahlung am 9. 12. ausgeschlossen, am 10. 12. `offen`, am 11. 12. ‚nicht geregelt‘; ohne Eintragung ausgeschlossen. Die Befreiung wird ebenso wirksam; ohne bezweckte Befreiung ‚nicht geregelt‘. -/
theorem eintragung57_grenze :
    zahlungZulaessig57 (some ⟨2026, 12, 10⟩) ⟨2026, 12, 9⟩ = .ausgeschlossen ∧
    zahlungZulaessig57 (some ⟨2026, 12, 10⟩) ⟨2026, 12, 10⟩ = .offen ∧
    zahlungZulaessig57 (some ⟨2026, 12, 10⟩) ⟨2026, 12, 11⟩ = .nichtGeregelt ∧
    zahlungZulaessig57 none ⟨2026, 12, 11⟩ = .ausgeschlossen ∧
    befreiungWirksam57 true (some ⟨2026, 12, 10⟩) ⟨2026, 12, 9⟩ = .ausgeschlossen ∧
    befreiungWirksam57 true (some ⟨2026, 12, 10⟩) ⟨2026, 12, 10⟩ = .offen ∧
    befreiungWirksam57 true (some ⟨2026, 12, 10⟩) ⟨2026, 12, 11⟩ = .besteht ∧
    befreiungWirksam57 true none ⟨2026, 12, 11⟩ = .ausgeschlossen ∧
    befreiungWirksam57 false (some ⟨2026, 12, 10⟩) ⟨2026, 12, 11⟩ = .nichtGeregelt := by decide

/-- **Satz (§ 57 Abs 1 und 2, derselbe Zeitpunkt, für alle Tage):** Eine Zahlung ist genau dann ausgeschlossen, wenn die bezweckte Befreiung noch nicht wirksam ist; sie ist genau dann `offen`, wenn die Befreiung `offen` ist. -/
theorem zahlung57_wie_befreiung57 (e : Option Datum) (t : Datum) :
    (zahlungZulaessig57 e t = .ausgeschlossen ↔ befreiungWirksam57 true e t = .ausgeschlossen) ∧
    (zahlungZulaessig57 e t = .offen ↔ befreiungWirksam57 true e t = .offen) := by
  unfold zahlungZulaessig57 befreiungWirksam57
  cases nachEintragung57 e t <;> simp [notwendigeBedingung]

/-- § 58 Satz 1 und 4: Vorbehalt, voll eingezahlt, aus Reinerträgnissen: Befugnis; ein Cent über den Reinerträgnissen: ausgeschlossen; nicht voll eingezahlt: ‚nicht geregelt‘; ohne Vorbehalt ‚nicht geregelt‘; Gesellschaft nicht von der Art des § 58: ‚nicht geregelt‘, offen: `offen`; die ganze Stammeinlage zurück: Befugnis; ein Rest von 69,99 Euro oder 1 Cent: ausgeschlossen, 70 Euro: Befugnis; unmögliche Beträge `none`. -/
theorem zurueckzahlung58_beispiele :
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100000, 30000, 20000, 10000⟩ = some .besteht ∧
    zurueckzahlung58 .gmbh ⟨true, .nein, .ja, 100000, 100000, 30001, 20000, 10000⟩ = some .ausgeschlossen ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 99999, 30000, 20000, 10000⟩ = some .nichtGeregelt ∧
    zurueckzahlung58 .gmbh ⟨false, .ja, .nein, 100000, 100000, 30000, 20000, 10000⟩ = some .nichtGeregelt ∧
    zurueckzahlung58 .gmbh ⟨true, .nein, .nein, 100000, 100000, 30000, 20000, 10000⟩ = some .nichtGeregelt ∧
    zurueckzahlung58 .gmbh ⟨true, .offen, .nein, 100000, 100000, 30000, 20000, 10000⟩ = some .offen ∧
    zurueckzahlung58 .gmbh ⟨true, .offen, .nein, 100000, 99999, 30000, 20000, 10000⟩ = some .nichtGeregelt ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100000, 100000, 100000, 0⟩ = some .besteht ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100000, 93001, 100000, 0⟩ = some .ausgeschlossen ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100000, 93000, 100000, 0⟩ = some .besteht ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100000, 99999, 100000, 0⟩ = some .ausgeschlossen ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100000, 0, 0, 0⟩ = none ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100000, 100001, 200000, 0⟩ = none ∧
    zurueckzahlung58 .gmbh ⟨true, .ja, .nein, 100000, 100001, 1000, 2000, 0⟩ = none := by decide

/-- § 58 Satz 2 und 3: Passivpost in Höhe der zurückgezahlten Stammeinlagen (300 und 200 Euro: 500 Euro; 499,99 Euro entspricht nicht); Art und Voraussetzungen genau bestimmt. -/
theorem passivpost58_beispiele :
    passivpost58 [30000, 20000] = 50000 ∧ passivpostEntspricht58 50000 [30000, 20000] = true ∧
    passivpostEntspricht58 49999 [30000, 20000] = false ∧ passivpostEntspricht58 50001 [30000, 20000] = false ∧
    vorbehaltGenauBestimmt58 .ja .ja = .ja ∧ vorbehaltGenauBestimmt58 .ja .nein = .nein ∧
    vorbehaltGenauBestimmt58 .offen .ja = .offen ∧ vorbehaltGenauBestimmt58 .nein .ja = .nein := by decide

/-- Ein Beschlussgegenstand für `Generalversammlung34.beschlusserfordernis35`: die Herabsetzung des Stammkapitals, die § 35 Abs 1 nicht nennt (übrige Felder ohne Bedeutung). -/
def musterFall35Herabsetzung54 : Generalversammlung34.Fall35 :=
  { gegenstand := .anderer, gewinnverteilungVorbehalten := false, vertretungDurchGeschaeftsfuehrerOderAufsichtsrat := true,
    dauerndZumGeschaeftsbetrieb := .nein, stammkapital := 1000000, verguetung := 0, liegenschaftInZwangsversteigerung := false }

/-- **Abgleich mit `GmbHG.Generalversammlung34` (§ 54 Abs 1 und § 35):** § 35 Abs 1 nennt die Herabsetzung nicht (`Generalversammlung34.unterliegtAbs1_35` gibt `nein`, `Generalversammlung34.beschlusserfordernis35` ohne Zuweisung im Vertrag ‚nicht geregelt‘); das Erfordernis des Beschlusses kommt aus § 54 Abs 1 (‚an anderen Stellen bezeichnete Gegenstände‘): ohne Beschluss ausgeschlossen. Kein Widerspruch. Die Ankündigung einer Herabsetzung als Änderung des Vertrags braucht nach § 38 Abs 2 auch den wesentlichen Inhalt (`Generalversammlung34.ankuendigungGenuegt38`). -/
theorem beschluss54_und_35 :
    Generalversammlung34.unterliegtAbs1_35 musterFall35Herabsetzung54 = .nein ∧
    Generalversammlung34.beschlusserfordernis35 (argKalender .offen) musterFall35Herabsetzung54 .schweigt ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ = some .nichtGeregelt ∧
    herabsetzungMoeglich54 .ordentlich false .ja = .ausgeschlossen ∧
    Generalversammlung34.ankuendigungGenuegt38 .ja true .nein = .nein ∧
    Generalversammlung34.ankuendigungGenuegt38 .ja true .ja = .ja := by decide

end AustrianLawLean.GmbHG.Kapitalherabsetzung54
