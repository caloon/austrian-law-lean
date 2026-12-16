import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen

/-!
# Mündliche Verhandlung in Verwaltungsstrafsachen (§§ 44 bis 48a VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 44 (`NOR40189047`), § 45 (`NOR40189048`), § 46 (`NOR40254646`), § 47 (`NOR40205676`), § 48 (`NOR40205677`), § 48a (`NOR40254649`).

Zitate:
* **§ 44 VwGVG:**
  * § 44 Abs 1: „Das Verwaltungsgericht hat eine öffentliche mündliche Verhandlung durchzuführen.“
  * § 44 Abs 2: „Die Verhandlung entfällt, wenn der Antrag der Partei oder die Beschwerde zurückzuweisen ist oder bereits auf Grund der Aktenlage feststeht, dass der mit Beschwerde angefochtene Bescheid aufzuheben ist.“
  * § 44 Abs 3 Satz 1: „Das Verwaltungsgericht kann von einer Verhandlung absehen, wenn“
  * § 44 Abs 3 Z 1: „in der Beschwerde nur eine unrichtige rechtliche Beurteilung behauptet wird oder“
  * § 44 Abs 3 Z 2: „sich die Beschwerde nur gegen die Höhe der Strafe richtet oder“
  * § 44 Abs 3 Z 3: „im angefochtenen Bescheid eine 500 Euro nicht übersteigende Geldstrafe verhängt wurde oder“
  * § 44 Abs 3 Z 4: „sich die Beschwerde gegen einen verfahrensrechtlichen Bescheid richtet“
  * § 44 Abs 3 Schlussteil Satz 1: „und keine Partei die Durchführung einer Verhandlung beantragt hat.“
  * § 44 Abs 3 Schlussteil Satz 2: „Der Beschwerdeführer hat die Durchführung einer Verhandlung in der Beschwerde oder im Vorlageantrag zu beantragen.“
  * § 44 Abs 3 Schlussteil Satz 3: „Den sonstigen Parteien ist Gelegenheit zu geben, einen Antrag auf Durchführung einer Verhandlung zu stellen.“
  * § 44 Abs 3 Schlussteil Satz 4: „Ein Antrag auf Durchführung einer Verhandlung kann nur mit Zustimmung der anderen Parteien zurückgezogen werden.“
  * § 44 Abs 4: „Soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist, kann das Verwaltungsgericht ungeachtet eines Parteiantrages von einer Verhandlung absehen, wenn es einen Beschluss zu fassen hat, die Akten erkennen lassen, dass die mündliche Erörterung eine weitere Klärung der Rechtssache nicht erwarten lässt, und einem Entfall der Verhandlung weder Art. 6 Abs. 1 der Konvention zum Schutze der Menschenrechte und Grundfreiheiten noch Art. 47 der Charta der Grundrechte der Europäischen Union entgegenstehen.“
  * § 44 Abs 5 Satz 1: „Das Verwaltungsgericht kann von der Durchführung (Fortsetzung) einer Verhandlung absehen, wenn die Parteien ausdrücklich darauf verzichten.“
  * § 44 Abs 5 Satz 2: „Ein solcher Verzicht kann bis zum Beginn der (fortgesetzten) Verhandlung erklärt werden.“
  * § 44 Abs 6: „Die Parteien sind so rechtzeitig zur Verhandlung zu laden, dass ihnen von der Zustellung der Ladung an mindestens zwei Wochen zur Vorbereitung zur Verfügung stehen.“
* **§ 45 VwGVG:**
  * § 45 Abs 1 Satz 1: „Die Verhandlung beginnt mit dem Aufruf der Rechtssache.“
  * § 45 Abs 1 Satz 2: „Zeugen haben daraufhin das Verhandlungszimmer zu verlassen.“
  * § 45 Abs 2: „Wenn eine Partei trotz ordnungsgemäßer Ladung nicht erschienen ist, dann hindert dies weder die Durchführung der Verhandlung noch die Fällung des Erkenntnisses.“
  * § 45 Abs 3 Satz 1: „Zu Beginn der Verhandlung ist der Gegenstand der Verhandlung zu bezeichnen und der bisherige Gang des Verfahrens zusammenzufassen.“
  * § 45 Abs 3 Satz 2: „Sodann ist den Parteien Gelegenheit zu geben, sich zu äußern.“
* **§ 46 VwGVG:**
  * § 46 Abs 1: „Das Verwaltungsgericht hat die zur Entscheidung der Rechtssache erforderlichen Beweise aufzunehmen.“
  * § 46 Abs 2 Satz 1: „Außer dem Verhandlungsleiter sind die Parteien und ihre Vertreter, insbesondere der Beschuldigte, im Verfahren vor dem Senat auch die sonstigen Mitglieder berechtigt, an jede Person, die vernommen wird, Fragen zu stellen.“
  * § 46 Abs 2 Satz 2: „Der Verhandlungsleiter erteilt ihnen hiezu das Wort.“
  * § 46 Abs 2 Satz 3: „Er kann Fragen, die nicht der Aufklärung des Sachverhaltes dienen, zurückweisen.“
  * § 46 Abs 3 Satz 1: „Niederschriften über die Vernehmung des Beschuldigten oder von Zeugen sowie die Gutachten der Sachverständigen dürfen nur verlesen werden, wenn“
  * § 46 Abs 3 Z 1: „die Vernommenen in der Zwischenzeit gestorben sind, ihr Aufenthalt unbekannt ist oder ihr persönliches Erscheinen wegen ihres Alters, wegen Krankheit oder Behinderung oder wegen entfernten Aufenthaltes oder aus anderen erheblichen Gründen nicht verlangt werden kann und ihnen, sofern es sich um im Inland aufhältige Personen handelt, eine Teilnahme an der Verhandlung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung nicht zumutbar ist oder“
  * § 46 Abs 3 Z 2: „die in der mündlichen Verhandlung Vernommenen in wesentlichen Punkten von ihren früheren Aussagen abweichen oder“
  * § 46 Abs 3 Z 3: „Zeugen, ohne dazu berechtigt zu sein, oder Beschuldigte die Aussage verweigern oder“
  * § 46 Abs 3 Z 4: „alle anwesenden Parteien zustimmen.“
  * § 46 Abs 4 Satz 1: „Sonstige Beweismittel, wie Augenscheinsaufnahmen, Fotos oder Urkunden, müssen dem Beschuldigten vorgehalten werden.“
  * § 46 Abs 4 Satz 2: „Es ist ihm Gelegenheit zu geben, sich dazu zu äußern.“
* **§ 47 VwGVG:**
  * § 47 Abs 1 Satz 1: „Das Verfahren ist möglichst in einer Verhandlung abzuschließen.“
  * § 47 Abs 1 Satz 2: „Wenn sich die Vernehmung des der Verhandlung ferngebliebenen Beschuldigten oder die Aufnahme weiterer Beweise als notwendig erweist, dann ist die Verhandlung zu vertagen.“
  * § 47 Abs 2: „Wenn die Rechtssache reif zur Entscheidung ist, dann ist die Beweisaufnahme zu schließen.“
  * § 47 Abs 3 Satz 1: „Nach Schluss der Beweisaufnahme ist den Parteien Gelegenheit zu ihren Schlussausführungen zu geben.“
  * § 47 Abs 3 Satz 2: „Dem Beschuldigten steht das Recht zu, sich als letzter zu äußern.“
  * § 47 Abs 4 Satz 1: „Hierauf ist die Verhandlung zu schließen.“
  * § 47 Abs 4 Satz 2: „Im Verfahren vor dem Senat zieht sich dieser zur Beratung und Abstimmung zurück.“
  * § 47 Abs 4 Satz 3: „Der Spruch des Erkenntnisses und seine wesentliche Begründung sind nach Möglichkeit sofort zu beschließen und zu verkünden.“
* **§ 48 VwGVG:**
  * § 48 Abs 1 Satz 1: „Wenn eine Verhandlung durchgeführt wurde, dann ist bei der Fällung des Erkenntnisses nur auf das Rücksicht zu nehmen, was in dieser Verhandlung vorgekommen ist.“
  * § 48 Abs 1 Satz 2: „Auf Aktenstücke ist nur insoweit Rücksicht zu nehmen, als sie bei der Verhandlung verlesen wurden, es sei denn, der Beschuldigte hätte darauf verzichtet, oder als es sich um Beweiserhebungen handelt, deren Erörterung infolge des Verzichts auf eine fortgesetzte Verhandlung gemäß § 44 Abs. 5 entfallen ist.“
  * § 48 Abs 2: „Eine Verlesung von Aktenstücken kann unterbleiben, wenn diese Aktenstücke von der Partei, die die Verlesung verlangt, selbst stammen oder wenn es sich um Aktenstücke handelt, die der die Verlesung begehrenden Partei nachweislich zugestellt wurden.“
* **§ 48a VwGVG:**
  * § 48a Abs 1 Satz 1: „§ 25a ist mit folgenden Maßgaben anzuwenden:“
  * § 48a Abs 1 Z 1: „In der Ladung darf nur dann angeordnet werden, dass der Beschuldigte unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung teilzunehmen hat, wenn er auf das persönliche Erscheinen verzichtet hat.“
  * § 48a Abs 1 Z 2: „Zeugen und Beteiligte, die vernommen werden sollen, sind möglichst persönlich vorzuladen, es sei denn, der Beschuldigte hätte darauf verzichtet.“
  * § 48a Abs 2: „Zeugen, die unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung an der Verhandlung teilnehmen, sind nach dem Aufruf der Rechtssache bis zu ihrer Vernehmung von der Teilnahme auszuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: Justiz am 15. Dezember 2026 (`ris.py judikatur "VwGVG §44"` bis `"VwGVG §48a"`, je 0 Treffer; das heißt nur, dass unter diesen Normen nichts
verzeichnet ist). VwGH am 15. Dezember 2026 (`ris.py judikatur "VwGVG §44" --gericht Vwgh --text` und die folgenden Paragraphen), je die ersten zehn
gelesen: § 44 (249 Treffer), § 45 (35), § 46 (69), § 47 (54), § 48 (71), § 48a (0). VfGH nicht abgefragt.
* **VwGH Ra 2024/12/0053 (ECLI:AT:VWGH:2026:RA2024120053.L01), zu § 44 Abs 1:** »Das Verwaltungsgericht hat gemäß § 44 Abs. 1 VwGVG grundsätzlich eine öffentliche mündliche Verhandlung durchzuführen.« In den Abs 2 bis 5 fänden sich Ausnahmen von der Verhandlungspflicht (`verhandlung_beispiele`).
* **VwGH Ra 2025/03/0056 (ECLI:AT:VWGH:2026:RA2025030056.L04), zu § 44 Abs 2:** »Nach § 44 Abs. 2 dritter Fall VwGVG entfällt die Verhandlung, wenn bereits auf Grund der Aktenlage feststeht, dass der mit Beschwerde angefochtene Bescheid aufzuheben ist.« Das gelte auch für die mit einer Bescheidaufhebung verbundene Einstellung eines Verwaltungsstrafverfahrens nach § 45 Abs 1 VStG.
* **VwGH Ra 2025/17/0082 (ECLI:AT:VWGH:2026:RA2025170082.L01), zu § 44 Abs 3:** »Das Absehen von einer mündlichen Verhandlung nach § 44 Abs. 3 VwGVG ist zulässig, wenn keine Partei die Durchführung einer Verhandlung beantragt hat und darüber hinaus kumulativ (VwGH 29.1.2026, Ra 2025/17/0090) ein in § 44 Abs. 3 Z 1 bis 4 VwGVG aufgezählter Fall vorliegt.« (`absehenNachAbs3_beispiele`)
* **VwGH Ra 2025/17/0082 (ECLI:AT:VWGH:2026:RA2025170082.L02), zu § 44 Abs 4:** »Das Absehen von einer beantragten Verhandlung in Verwaltungsstrafsachen setzt jedoch - wenn nicht ein Fall des § 44 Abs. 2 VwGVG oder ein Verzicht im Sinn des § 44 Abs. 5 VwGVG vorliegt - gemäß § 44 Abs. 4 VwGVG überdies voraus, dass das Verwaltungsgericht einen Beschluss zu fassen hat.« (`absehenNachAbs4_beispiele`)
* **VwGH Ra 2026/02/0057 (ECLI:AT:VWGH:2026:RA2026020057.L01), zu § 44 Abs 5:** Durch die Wortfolge „wenn die Parteien ausdrücklich darauf verzichten“ wurde klargestellt, »dass es hiebei auf eine ausdrückliche Willenserklärung der Parteien ankommt«. Dagegen Ra 2026/09/0018 (ECLI:AT:VWGH:2026:RA2026090018.L03): »§ 44 VwGVG 2014 ist verfassungskonform dahingehend zu verstehen, dass er ein Absehen von der mündlichen Verhandlung erlaubt, wenn auch nach der Rechtsprechung des EGMR zu Art. 6 MRK von einem konkludenten Verzicht auf die Durchführung der mündlichen Verhandlung auszugehen ist.« Siehe „Spannungen“.
* **VwGH Ra 2025/07/0248 (ECLI:AT:VWGH:2026:RA2025070248.L01), zu § 44 Abs 6:** »Eine ordnungsgemäße Ladung setzt die Wahrung der in § 44 Abs. 6 VwGVG vorgesehenen Frist voraus« (`ladungsfristGewahrt`, `ordnungsgemaess_ladung_beispiele`).
* **VwGH Ra 2025/04/0197 (ECLI:AT:VWGH:2026:RA2025040197.L03), zu § 45 Abs 2:** »Gemäß § 45 Abs. 2 VwGVG hindert das Nichterscheinen einer Partei trotz ordnungsgemäßer Ladung weder die Durchführung der Verhandlung noch die Fällung des Erkenntnisses.« Voraussetzung sei eine ordnungsgemäße Ladung, von der nicht gesprochen werden könne, wenn einer der in § 19 Abs 3 AVG genannten Gründe das Nichterscheinen rechtfertigt.
* **VwGH Ra 2026/17/0013 (ECLI:AT:VWGH:2026:RA2026170013.L06), zu § 45 Abs 2:** »Jeglicher Mangel der Ladung hindert die Durchführung der Verhandlung in Abwesenheit der Partei« (zu § 51f Abs 2 VStG aF, auf § 45 Abs 2 VwGVG übertragen; `ausbleiben_beispiele`).
* **VwGH Ra 2024/03/0094 (ECLI:AT:VWGH:2025:RA2024030094.L01), zu § 46 Abs 3:** »§ 46 Abs. 3 VwGVG 2014 regelt nach seinem klaren Wortlaut die Zulässigkeit der Verlesung von Niederschriften über die Vernehmung des Beschuldigten oder von Zeugen sowie von Gutachten der Sachverständigen.« Daneben seien die Anforderungen an ein faires Verfahren zu beachten (`verlesungZulaessig_beispiele`).
* **VwGH Ra 2025/07/0248 (ECLI:AT:VWGH:2026:RA2025070248.L02), zu § 47 Abs 4:** »Gemäß § 47 Abs. 4 letzter Satz VwGVG sind nach dem Schluss der Verhandlung der Spruch des Erkenntnisses und seine wesentliche Begründung nach Möglichkeit sofort zu beschließen und zu verkünden.« Kann das Erkenntnis nicht sogleich verkündet werden, entfällt die Verkündung; ein Absehen ist nach L04 (ECLI:AT:VWGH:2026:RA2025070248.L04) zu begründen (`verkuendung_beispiele`).
* **VwGH Ra 2024/12/0124 (ECLI:AT:VWGH:2026:RA2024120124.L02), zu § 47 Abs 3:** Die Erlassung einer Entscheidung »noch vor Schluss des Beweisverfahrens und ohne Gelegenheit zu Schlussausführungen des Beschuldigten« verletze fundamentale Verfahrensbestimmungen (`ablauf_beispiele`).
* **VwGH Ra 2025/02/0134 (ECLI:AT:VWGH:2026:RA2025020134.L01), zu § 48:** »Ein Verstoß gegen den in § 48 VwGVG 2014 normierten Unmittelbarkeitsgrundsatz liegt nur dann vor, wenn die verwerteten Beweismittel auch sonst nicht in der Verhandlung "vorgekommen" sind« (`beruecksichtigbar_beispiele`).
* Gelesen und nicht übernommen: Ra 2026/06/0097 (Relevanzdarlegung bei Unterbleiben einer weiteren Tagsatzung), Ra 2026/02/0057 (L02 und L03: Folgen der Verletzung der Verhandlungspflicht für die Revision), Ra 2023/02/0247 und Ra 2023/06/0094 (Rechtfertigungsgrund und Arbeitsunfähigkeitsmeldung nach § 19 Abs 3 AVG), Ra 2025/04/0226 (Ablehnung von Vertagungsanträgen), Ra 2025/02/0234 und Ra 2023/08/0030 (Amtswegigkeit, Beweisanträge, Zeugen im Ausland), Ra 2023/06/0107 und Ra 2023/12/0164 (Zweck der Verhandlung, Art 6 MRK), Ra 2024/02/0027 und Ra 2024/02/0114 (Verzicht und Verkündung), Ro 2022/02/0003 (Belehrung bei mündlicher Verkündung nach § 29), Ra 2025/20/0331 (Begründungsmängel der mündlichen Verkündung), Ra 2025/02/0171 (Relevanz des Verstoßes gegen die Unmittelbarkeit): keine Rechenregel, die das Modell nicht schon trägt oder deren Gegenstand außerhalb des Pakets liegt.

## Spannungen

### Verzicht auf die Verhandlung: „ausdrücklich“ nach dem Wortlaut, auch konkludent nach dem VwGH
**Art:** Höchstgericht

**Wortlaut:** § 44 Abs 5 Satz 1 VwGVG: „Das Verwaltungsgericht kann von der Durchführung (Fortsetzung) einer Verhandlung absehen, wenn die Parteien ausdrücklich darauf verzichten.“ (`NOR40189047`)

**Rechtsprechung:** VwGH Ra 2026/02/0057 (ECLI:AT:VWGH:2026:RA2026020057.L01): es komme auf eine ausdrückliche Willenserklärung an; VwGH Ra 2026/09/0018 (ECLI:AT:VWGH:2026:RA2026090018.L03): § 44 sei verfassungskonform dahin zu verstehen, dass ein Absehen auch bei einem konkludenten Verzicht nach der Rechtsprechung des EGMR zu Art 6 MRK erlaubt sei. Die beiden Rechtssätze stehen in verschiedenen Entscheidungen; ob und wie die zweite die erste einschränkt, sagen sie nicht.

**Modell:** Das Modell folgt dem Wortlaut und nimmt nur den ausdrücklichen Verzicht aller Parteien (`verzichtAllerParteien`); der konkludente Verzicht ist nicht modelliert. Wer einen konkludenten Verzicht annimmt, muss ihn als ausdrücklichen Verzicht eingeben und sieht dann nicht, dass der Text ihn nicht trägt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 44 Abs 3 Z 3 nennt „eine 500 Euro nicht übersteigende Geldstrafe“; das Modell liest das als Geldstrafe bis einschließlich 500 Euro (`absehenNachAbs3`). Ob eine daneben verhängte Freiheitsstrafe die Z 3 ausschließt, sagt der Text nicht; das Modell nimmt nur die Geldstrafe als Eingabe.
* § 44 Abs 3 Z 1 bis 4 sind mit „oder“ verbunden; das Modell liest sie als Alternativen (VwGH Ra 2025/17/0082, L01: kumulativ mit dem Fehlen eines Parteiantrags).
* § 44 Abs 6: „von der Zustellung der Ladung an mindestens zwei Wochen“. Ob der Tag der Zustellung mitzählt, sagt der Text nicht (zwei Lesarten, `Zaehlung`; eine Rechtsprechungsstelle zur Zählung wurde nicht gefunden, VwGH zu dieser Frage nicht abgefragt).
* § 45 Abs 2 setzt „ordnungsgemäße Ladung“ voraus; das Modell fasst darunter die Wahrung der Frist nach § 44 Abs 6 und das Fehlen sonstiger Mängel der Ladung (VwGH Ra 2025/04/0197, Ra 2026/17/0013) als Eingabe zusammen.
* § 46 Abs 2 Satz 1 nennt „außer dem Verhandlungsleiter“ die Parteien, ihre Vertreter, den Beschuldigten und im Senat die sonstigen Mitglieder als zur Frage berechtigt; ob der Verhandlungsleiter das Fragerecht aus dieser Bestimmung oder aus der Verhandlungsleitung hat, sagt der Text nicht; das Modell führt ihn nicht auf (`darfFragen`).
* § 46 Abs 3 Z 3 spricht von „Zeugen, ohne dazu berechtigt zu sein, oder Beschuldigte“, die die Aussage verweigern; der Beschuldigte muss also kein Recht zur Verweigerung verletzen. Das Modell liest die Bestimmung so (`verlesungZulaessig`).
* § 47 Abs 4 Satz 3 („nach Möglichkeit sofort“): Der Rechtssatz Ra 2025/07/0248 (L02, L04) sagt, bei Unmöglichkeit entfalle die Verkündung, und das Absehen sei zu begründen (`Verkuendung`).
* § 46 Abs 3 sagt „nur dann“: Das Modell liefert bei erfüllter Ziffer `.ja` im Sinn von „Voraussetzung erfüllt“ (`verlesungZulaessig`); ob die Verlesung dann auch geboten oder nach den Anforderungen eines fairen Verfahrens zulässig ist, sagt § 46 Abs 3 nicht (Ra 2024/03/0094, L01 nennt diese Anforderungen daneben). Ebenso bei § 38a Abs 5 (`Strafsachen.lean`).
* § 47 Abs 2 sagt nur: wenn reif zur Entscheidung, ist die Beweisaufnahme zu schließen. Das Modell fügt hinzu, dass bei notwendiger Vertagung nach Abs 1 Satz 2 nicht zu schließen ist (`beweisaufnahmeSchliessen`); der Text sagt das nicht ausdrücklich, es ist eine Lesart des Zusammenspiels beider Bestimmungen.
* § 48 Abs 1 Satz 1 spricht von dem, „was in dieser Verhandlung vorgekommen ist“, Satz 2 von Aktenstücken (nur verlesen, sonst Verzicht des Beschuldigten) und von Beweiserhebungen, deren Erörterung nach § 44 Abs 5 entfallen ist. Das Modell trennt Aktenstücke von anderen Beweisen (`beruecksichtigbar`): Der Verzicht des Beschuldigten gilt nur bei Aktenstücken; was sonst „vorgekommen“ bedeutet, ist Eingabe (Ra 2025/02/0134, L01).
* § 48 Abs 1 Satz 2 kennt drei Ausnahmen von der Verlesung (Verzicht des Beschuldigten, Verzicht auf die fortgesetzte Verhandlung nach § 44 Abs 5); die Verlesung kann nach Abs 2 unterbleiben, wenn das Aktenstück von der Partei stammt oder ihr nachweislich zugestellt wurde. Ob ein nach Abs 2 nicht verlesenes Aktenstück berücksichtigt werden darf, sagt der Text nicht; das Modell sagt dann `none`.

## Befunde

* **Verhandlungspflicht (`verhandlung_beispiele`, `verhandlung_mono_abs2`, `verhandlung_mono_abs4`):** Grundsätzlich ist zu verhandeln; die Verhandlung entfällt bei Zurückweisung und feststehender Aufhebung aus der Aktenlage; das Gericht kann absehen bei Verzicht aller Parteien, bei den Fällen der Z 1 bis 4 ohne Parteiantrag und in den Fällen des Abs 4 bei einem zu fassenden Beschluss; ein feststehender Entfall schlägt offene Gründe.
* **Antrag (`antrag_beispiele`):** Der Antrag des Beschwerdeführers muss in der Beschwerde oder im Vorlageantrag stehen; seine Rücknahme ist ohne Zustimmung der anderen Parteien unwirksam.
* **Ladung (`ladungsfristGewahrt_grenzen`, `lesarten_ladung_ein_tag`):** Zwei Wochen (14 Tage) von der Zustellung bis zur Verhandlung; die beiden Lesarten der Zählung unterscheiden sich um genau einen Tag.
* **Ausbleiben (`ausbleiben_beispiele`):** Das Nichterscheinen trotz ordnungsgemäßer Ladung hindert nichts; ohne ordnungsgemäße Ladung sagt der Text nichts.
* **Ablauf (`ablauf_beispiele`, `beschuldigter_zuletzt`):** Aufruf, Zeugen verlassen den Raum, Gegenstand und Gang, Äußerung der Parteien, Beweisaufnahme, Schlussausführungen (der Beschuldigte als letzter), Schluss, bei einem Senat Beratung, Verkündung.
* **Beweise (`darfFragen_beispiele`, `verlesungZulaessig_beispiele`, `vertagen_beispiele`, `beruecksichtigbar_beispiele`):** Fragerecht der Parteien, Verlesung nur in den Fällen des Abs 3, Vertagung bei notwendiger weiterer Beweisaufnahme, nur Verhandelte ist zu berücksichtigen.
* **Videoverhandlung (`videoAnordnung_beispiele`, `ladungsart_beispiele`, `ausschluss_beispiele`):** Die Anordnung der Teilnahme per Bild- und Tonübertragung braucht den Verzicht des Beschuldigten auf das persönliche Erscheinen.

**Annahmen:**
* Alle Eingaben sind Tatsachen oder Wertungen des Aufrufers; die Verhandlungstermine und Zustellungstage sind Tageszahlen (`AVG.Fristen`).
* Die Bedingungen für das Absehen nach Abs 4 und das Abhalten per Bild- und Tonübertragung nach § 25a VwGVG (andere Paket) sind als Wertung außerhalb gegeben.

## Nicht modelliert

* @nicht-modelliert p44/abs3/s1/satz3: Pflicht, den sonstigen Parteien Gelegenheit zu geben, einen Antrag auf Durchführung einer Verhandlung zu stellen; der Text nennt keine Frist und keine Rechtsfolge einer Versäumnis.
* @nicht-modelliert p46/abs1: Pflicht des Verwaltungsgerichts, die zur Entscheidung erforderlichen Beweise aufzunehmen (Amtswegigkeit); der Maßstab „erforderlich“ ist eine Wertung ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert p46/abs2/satz2: Der Verhandlungsleiter erteilt das Wort; Ordnungsvorschrift der Verhandlungsleitung ohne Voraussetzung.
* @nicht-modelliert p46/abs4/satz1: Sonstige Beweismittel (Augenschein, Fotos, Urkunden) müssen dem Beschuldigten vorgehalten werden; Pflicht ohne Frist, die Rechtsfolge einer Unterlassung (Verwertungsverbot) steht nicht im Text.
* @nicht-modelliert p46/abs4/satz2: Gelegenheit zur Äußerung nach dem Vorhalt; Pflicht ohne Frist oder Folge.
* @nicht-modelliert p47/abs1/satz1: Das Verfahren ist möglichst in einer Verhandlung abzuschließen; Sollvorschrift ohne Maß („möglichst“).
* @nicht-modelliert p49/t1: nicht in diesem Modul, siehe `VwGVG/Strafsachen.lean`.

## Mutationstest

Lauf mit `tools/mutiere.py` (`-j 4`): 139 Mutanten, 133 gültig, 127 getötet, 6 überlebt, 6 ungültig.
* Die 6 Überlebenden (Zeilen in `entfallNachAbs2`, `absehenNachAbs4`, `verlesungZulaessig`, `vertagen`, `beweisaufnahmeSchliessen`, `videoAnordnungMoeglich`) sind Vertauschungen der Operanden von `Wertung.und` und `Wertung.oder` (zum Teil mit `Wertung.nicht` in einem Operanden) und damit äquivalente Mutanten: `und_kommutativ`, `oder_kommutativ`, `und_assoziativ` und `oder_assoziativ` beweisen die Kommutativität und Assoziativität beider Verknüpfungen für alle drei Werte.
* Sätze ohne brechenden Mutanten: `und_kommutativ`, `oder_kommutativ`, `und_assoziativ`, `oder_assoziativ` (Begründung der äquivalenten Mutanten); `verhandlung_mono_abs2`, `verhandlung_mono_abs4` und `verkuendung_mono` sind Monotoniebeweise (sie prüfen die Schnittstelle, nicht einen Wert, und brechen nur bei einer Änderung der Definition mit offenem Ausgang); `zurueckweisung_beispiele`, weil `zurueckweisungZulaessig` nur `Wertung.nicht` anwendet und ihre Mutanten (Wegfall der Negation) nicht übersetzen.
* Definition ohne gültigen Mutanten: `zurueckweisungZulaessig` (eine einzelne Negation).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 45, 46, 47, 48, 48a VwGVG | `absehenNachAbs3_beispiele`, `antrag_beispiele`, `absehenNachAbs4_beispiele`, `verzicht_beispiele`

namespace AustrianLawLean.VwGVG.VerhandlungStrafsachen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## § 44 VwGVG: Verhandlungspflicht -/

/-- § 44 Abs 2 VwGVG: Die Verhandlung entfällt, wenn der Antrag der Partei oder die Beschwerde zurückzuweisen ist (Tatsache) oder bereits auf
    Grund der Aktenlage feststeht, dass der mit Beschwerde angefochtene Bescheid aufzuheben ist (Wertung).
    @key p44/abs2 -/
def entfallNachAbs2 (zurueckzuweisen : Bool) (aufhebungAusAktenlage : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool zurueckzuweisen) aufhebungAusAktenlage

/-- Die Beträge der Geldstrafe in Cent, bis zu der nach Abs 3 Z 3 abgesehen werden kann (500 Euro, einschließlich). -/
def geldstrafeGrenzeCent : Nat := 50000

/-- **Satz (Beispiele, alle Ausgänge):** Eine Zurückweisung lässt die Verhandlung entfallen, auch wenn die Aktenlage offen ist; ohne Zurückweisung entscheidet die
    Aktenlage allein. -/
theorem entfall_beispiele :
    entfallNachAbs2 true .nein = .ja ∧ entfallNachAbs2 true .offen = .ja ∧ entfallNachAbs2 false .nein = .nein ∧
    entfallNachAbs2 false .ja = .ja ∧ entfallNachAbs2 false .offen = .offen := by
  decide

/-- § 44 Abs 3 Satz 1, Z 1 bis 4 VwGVG: Das Verwaltungsgericht kann von einer Verhandlung absehen, wenn Z 1 in der Beschwerde nur eine unrichtige
    rechtliche Beurteilung behauptet wird oder Z 2 sich die Beschwerde nur gegen die Höhe der Strafe richtet oder Z 3 im angefochtenen Bescheid
    eine 500 Euro nicht übersteigende Geldstrafe verhängt wurde oder Z 4 sich die Beschwerde gegen einen verfahrensrechtlichen Bescheid richtet
    (Schlussteil Satz 1) und keine Partei die Durchführung einer Verhandlung beantragt hat. `geldstrafeCent` ist die im Bescheid verhängte
    Geldstrafe (`none`: keine Geldstrafe).
    @key p44/abs3/satz1
    @key p44/abs3/z1
    @key p44/abs3/z2
    @key p44/abs3/z3
    @key p44/abs3/z4
    @key p44/abs3/s1/satz1 -/
def absehenNachAbs3 (nurRechtlicheBeurteilung nurStrafhoehe : Bool) (geldstrafeCent : Option Nat) (verfahrensrechtlicherBescheid : Bool)
    (parteiHatVerhandlungBeantragt : Bool) : Bool :=
  (nurRechtlicheBeurteilung || nurStrafhoehe ||
      (match geldstrafeCent with | none => false | some g => decide (g ≤ geldstrafeGrenzeCent)) ||
      verfahrensrechtlicherBescheid) &&
    !parteiHatVerhandlungBeantragt

/-- **Satz (Grenzfälle, beidseitig; VwGH Ra 2025/17/0082):** Jede der vier Ziffern genügt allein; ein Parteiantrag schließt das Absehen aus,
    auch wenn eine Ziffer erfüllt ist; ohne Ziffer geht es nicht. Eine Geldstrafe von genau 500 Euro lässt das Absehen zu, von 500,01 Euro nicht;
    ohne Geldstrafe gilt Z 3 nicht. -/
theorem absehenNachAbs3_beispiele :
    absehenNachAbs3 true false none false false = true ∧ absehenNachAbs3 false true none false false = true ∧
    absehenNachAbs3 false false none true false = true ∧ absehenNachAbs3 false false (some 50000) false false = true ∧
    absehenNachAbs3 false false (some 50001) false false = false ∧ absehenNachAbs3 false false none false false = false ∧
    absehenNachAbs3 true true (some 100) true true = false ∧ absehenNachAbs3 false false (some 0) false true = false := by
  decide

/-- § 44 Abs 3 Schlussteil Satz 2 und 4 VwGVG: Der Beschwerdeführer hat die Durchführung einer Verhandlung in der Beschwerde oder im
    Vorlageantrag zu beantragen; ein Antrag auf Durchführung einer Verhandlung kann nur mit Zustimmung der anderen Parteien zurückgezogen werden.
    Der Antrag besteht, wenn er formgerecht gestellt und nicht wirksam zurückgezogen wurde.
    @key p44/abs3/s1/satz2
    @key p44/abs3/s1/satz4 -/
def antragBesteht (inBeschwerdeOderVorlageantrag zurueckgezogen zustimmungDerAnderenParteien : Bool) : Bool :=
  inBeschwerdeOderVorlageantrag && !(zurueckgezogen && zustimmungDerAnderenParteien)

/-- **Satz (Beispiele, beidseitig):** Formgerecht gestellt und nicht zurückgezogen: besteht; zurückgezogen mit Zustimmung: besteht nicht;
    zurückgezogen ohne Zustimmung: besteht weiter; nicht formgerecht gestellt: besteht nicht. -/
theorem antrag_beispiele :
    antragBesteht true false false = true ∧ antragBesteht true true true = false ∧ antragBesteht true true false = true ∧
    antragBesteht false false false = false ∧ antragBesteht false true true = false := by
  decide

/-- § 44 Abs 4 VwGVG: Soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist (`anderesBestimmt`), kann das Verwaltungsgericht ungeachtet
    eines Parteiantrags von einer Verhandlung absehen, wenn es einen Beschluss zu fassen hat, die Akten erkennen lassen, dass die mündliche
    Erörterung eine weitere Klärung nicht erwarten lässt (Wertung), und dem Entfall weder Art 6 Abs 1 EMRK noch Art 47 GRC entgegenstehen
    (Wertung). Ist anderes bestimmt, trägt diese Bestimmung das Absehen nicht.
    @key p44/abs4 -/
def absehenNachAbs4 (anderesBestimmt beschlussZuFassen : Bool) (klaerungNichtZuErwarten konventionEntgegen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!anderesBestimmt && beschlussZuFassen))
    (Wertung.und klaerungNichtZuErwarten (Wertung.nicht konventionEntgegen))

/-- **Satz (Beispiele, alle Ausgänge; VwGH Ra 2025/17/0082, L02):** Ohne Beschluss (Erkenntnis) oder bei abweichender Regelung trägt Abs 4 das
    Absehen nicht, auch wenn die Wertungen offen sind; sonst entscheiden die beiden Wertungen. -/
theorem absehenNachAbs4_beispiele :
    absehenNachAbs4 false true .ja .nein = .ja ∧ absehenNachAbs4 false false .ja .nein = .nein ∧
    absehenNachAbs4 true true .ja .nein = .nein ∧ absehenNachAbs4 false true .nein .nein = .nein ∧
    absehenNachAbs4 false true .ja .ja = .nein ∧ absehenNachAbs4 false true .offen .nein = .offen ∧
    absehenNachAbs4 false false .offen .offen = .nein := by
  decide

/-- § 44 Abs 5 VwGVG: Das Verwaltungsgericht kann von der Durchführung (Fortsetzung) einer Verhandlung absehen, wenn die Parteien ausdrücklich
    darauf verzichten; ein solcher Verzicht kann bis zum Beginn der (fortgesetzten) Verhandlung erklärt werden. Alle Parteien müssen
    ausdrücklich verzichtet haben (`parteien` ist ihre Zahl, `ausdruecklichVerzichtet` die Zahl der ausdrücklich Verzichtenden), und zwar bis
    zum Beginn (einschließlich des Tages des Beginns).
    @key p44/abs5/satz1
    @key p44/abs5/satz2 -/
def verzichtAllerParteien (parteien ausdruecklichVerzichtet : Nat) (verzichtTag beginnDerVerhandlung : Tag) : Bool :=
  decide (0 < parteien) && decide (ausdruecklichVerzichtet = parteien) && decide (verzichtTag ≤ beginnDerVerhandlung)

/-- **Satz (Grenzfälle, beidseitig):** Alle zwei Parteien verzichten am Tag vor oder am Tag des Beginns: wirksam; am Tag danach nicht; verzichtet
    nur eine von zwei, nicht; ohne Parteien nicht. -/
theorem verzicht_beispiele :
    verzichtAllerParteien 2 2 9 10 = true ∧ verzichtAllerParteien 2 2 10 10 = true ∧ verzichtAllerParteien 2 2 11 10 = false ∧
    verzichtAllerParteien 1 1 9 10 = true ∧ verzichtAllerParteien 2 1 9 10 = false ∧ verzichtAllerParteien 0 0 9 10 = false := by
  decide

/-- Was § 44 für die Verhandlung ergibt. -/
inductive Verhandlungspflicht where
  /-- Die Verhandlung entfällt (Abs 2). -/
  | entfaellt
  /-- Das Verwaltungsgericht kann von der Verhandlung absehen (Abs 3, 4 oder 5). -/
  | absehenMoeglich
  /-- Es ist eine öffentliche mündliche Verhandlung durchzuführen (Abs 1). -/
  | durchzufuehren
  /-- Offen: hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 1 bis 5 VwGVG: Das Verwaltungsgericht hat eine öffentliche mündliche Verhandlung durchzuführen (Abs 1), außer die Verhandlung entfällt
    (Abs 2, zwingend) oder es kann absehen (Abs 3, Abs 5, Abs 4). Ein feststehender Entfall nach Abs 2 geht vor; ist Abs 2 offen, bleibt es offen.
    `nachAbs3` und `nachAbs5` sind die Ergebnisse von `absehenNachAbs3` und `verzichtAllerParteien`, `nachAbs4` das von `absehenNachAbs4`.
    @key p44/abs1 -/
def verhandlungspflicht (nachAbs2 : Wertung) (nachAbs3 nachAbs5 : Bool) (nachAbs4 : Wertung) : Verhandlungspflicht :=
  match nachAbs2 with
  | .ja => .entfaellt
  | .offen => .offen
  | .nein =>
    if nachAbs3 || nachAbs5 then .absehenMoeglich
    else match nachAbs4 with
      | .ja => .absehenMoeglich
      | .offen => .offen
      | .nein => .durchzufuehren

/-- **Satz (Beispiele, alle Ausgänge; VwGH Ra 2024/12/0053):** Ohne Ausnahme ist zu verhandeln; ein feststehender Entfall geht vor; ein Absehen
    nach Abs 3 oder Abs 5 oder (feststehend) nach Abs 4 lässt es zu; sind Abs 2 oder Abs 4 offen und trägt kein Bool, bleibt es offen; trägt ein
    Bool das Absehen, schlägt es eine offene Wertung des Abs 4, nicht aber eine offene des Abs 2. -/
theorem verhandlung_beispiele :
    verhandlungspflicht .nein false false .nein = .durchzufuehren ∧ verhandlungspflicht .ja false false .nein = .entfaellt ∧
    verhandlungspflicht .ja true true .ja = .entfaellt ∧ verhandlungspflicht .nein true false .nein = .absehenMoeglich ∧
    verhandlungspflicht .nein false true .nein = .absehenMoeglich ∧ verhandlungspflicht .nein false false .ja = .absehenMoeglich ∧
    verhandlungspflicht .nein false false .offen = .offen ∧ verhandlungspflicht .nein true false .offen = .absehenMoeglich ∧
    verhandlungspflicht .offen false false .nein = .offen ∧ verhandlungspflicht .offen true true .ja = .offen := by
  decide

/-- Die Verhandlungspflicht als flacher Ergebnistyp mit dem Offen-Ausgang `Verhandlungspflicht.offen`. -/
instance : Verfeinerbar Verhandlungspflicht := Verfeinerbar.flach Verhandlungspflicht.offen

/-- **Satz (Monotonie in der Wertung des Abs 2):** Entscheidet man sie, verfeinert sich die Verhandlungspflicht. -/
theorem verhandlung_mono_abs2 (abs3 abs5 : Bool) (w4 : Wertung) :
    Monoton (fun w : Wertung => verhandlungspflicht w abs3 abs5 w4) := by
  intro a a' hab
  rcases hab with h1 | h1
  · subst h1
    show _ = _ ∨ _ = _
    cases a' <;> cases abs3 <;> cases abs5 <;> cases w4 <;> simp [verhandlungspflicht]
  · subst h1
    exact Or.inr rfl

/-- **Satz (Monotonie in der Wertung des Abs 4):** Entscheidet man sie, verfeinert sich die Verhandlungspflicht. -/
theorem verhandlung_mono_abs4 (w2 : Wertung) (abs3 abs5 : Bool) :
    Monoton (fun w : Wertung => verhandlungspflicht w2 abs3 abs5 w) := by
  intro a a' hab
  rcases hab with h1 | h1
  · subst h1
    show _ = _ ∨ _ = _
    cases w2 <;> cases a' <;> cases abs3 <;> cases abs5 <;> simp [verhandlungspflicht]
  · subst h1
    exact Or.inr rfl

/-- Praktische Sicht auf `verhandlungspflicht` als Wertung: Es besteht keine Pflicht zur Verhandlung (sie entfällt oder das Gericht kann absehen). Anders als
    `verhandlungspflicht` ist das Ergebnis `.ja`, wenn ein Absehen nach Abs 3 oder Abs 5 trägt, auch wenn Abs 2 offen ist: Beide Ausgänge
    (`entfaellt`, `absehenMoeglich`) bedeuten „keine Pflicht“. -/
def keinePflichtZurVerhandlung (nachAbs2 : Wertung) (nachAbs3 nachAbs5 : Bool) (nachAbs4 : Wertung) : Wertung :=
  Wertung.oder nachAbs2 (Wertung.oder (Wertung.ofBool (nachAbs3 || nachAbs5)) nachAbs4)

/-- **Satz (Beispiele, alle Ausgänge):** Ohne Ausnahme besteht die Pflicht; jede der Ausnahmen genügt; ein tragendes Absehen schlägt ein offenes Abs 2. -/
theorem keinePflicht_beispiele :
    keinePflichtZurVerhandlung .nein false false .nein = .nein ∧ keinePflichtZurVerhandlung .ja false false .nein = .ja ∧
    keinePflichtZurVerhandlung .nein true false .nein = .ja ∧ keinePflichtZurVerhandlung .nein false true .nein = .ja ∧
    keinePflichtZurVerhandlung .nein false false .ja = .ja ∧ keinePflichtZurVerhandlung .offen true false .nein = .ja ∧
    keinePflichtZurVerhandlung .offen false false .nein = .offen ∧ keinePflichtZurVerhandlung .nein false false .offen = .offen := by
  decide

/-- **Satz (Zusammenhang):** Besteht nach der Wertungssicht keine Pflicht, ist das Ergebnis von `verhandlungspflicht` nicht `durchzufuehren`; steht die Pflicht
    fest (`.nein`), ist es `durchzufuehren`. -/
theorem keinePflicht_vertraeglich (a : Wertung) (b c : Bool) (d : Wertung) :
    (keinePflichtZurVerhandlung a b c d = .ja → verhandlungspflicht a b c d ≠ .durchzufuehren) ∧
    (keinePflichtZurVerhandlung a b c d = .nein → verhandlungspflicht a b c d = .durchzufuehren) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Wie die Tage der Zweiwochenfrist des Abs 6 gezählt werden. -/
inductive Zaehlung where
  /-- Der Tag der Zustellung zählt nicht mit (wie bei den Fristen nach § 32 AVG): 14 volle Tage nach der Zustellung. -/
  | zustellungstagNichtGezaehlt
  /-- Der Tag der Zustellung zählt als erster Tag. -/
  | zustellungstagGezaehlt
  deriving DecidableEq, Repr

/-- § 44 Abs 6 VwGVG: Die Parteien sind so rechtzeitig zur Verhandlung zu laden, dass ihnen von der Zustellung der Ladung an mindestens zwei
    Wochen zur Vorbereitung zur Verfügung stehen. `zustellung` ist der Tag der Zustellung der Ladung, `verhandlung` der Tag der Verhandlung.
    @key p44/abs6 -/
def ladungsfristGewahrt (z : Zaehlung) (zustellung verhandlung : Tag) : Bool :=
  match z with
  | .zustellungstagNichtGezaehlt => decide (zustellung + 14 ≤ verhandlung)
  | .zustellungstagGezaehlt => decide (zustellung + 13 ≤ verhandlung)

/-- **Satz (Grenzfälle, beidseitig):** Zustellung am Tag 100, Verhandlung am Tag 114: gewahrt; am Tag 113 nur bei Mitzählen des Zustellungstages; am Tag
    112 nie. -/
theorem ladungsfristGewahrt_grenzen :
    ladungsfristGewahrt .zustellungstagNichtGezaehlt 100 114 = true ∧ ladungsfristGewahrt .zustellungstagNichtGezaehlt 100 113 = false ∧
    ladungsfristGewahrt .zustellungstagGezaehlt 100 113 = true ∧ ladungsfristGewahrt .zustellungstagGezaehlt 100 112 = false ∧
    ladungsfristGewahrt .zustellungstagNichtGezaehlt 100 112 = false := by
  decide

/-- **Satz (die Lesarten gehen um genau einen Tag auseinander):** Bei jeder Zustellung und Verhandlung ist die Frist nach der strengeren Lesart
    nur gewahrt, wenn sie es auch nach der anderen ist; unterschiedlich fällt es genau am Tag, der 13 Tage nach der Zustellung liegt. -/
theorem lesarten_ladung_ein_tag (z v : Nat) :
    (ladungsfristGewahrt .zustellungstagNichtGezaehlt z v = true → ladungsfristGewahrt .zustellungstagGezaehlt z v = true) ∧
    (ladungsfristGewahrt .zustellungstagGezaehlt z v ≠ ladungsfristGewahrt .zustellungstagNichtGezaehlt z v ↔ v = z + 13) := by
  unfold ladungsfristGewahrt
  by_cases h1 : z + 14 ≤ v
  · have h2 : z + 13 ≤ v := by omega
    have h3 : v ≠ z + 13 := by omega
    simp [h1, h2, h3]
  · by_cases h2 : z + 13 ≤ v
    · have h3 : v = z + 13 := by omega
      simp [h3]
    · have h3 : v ≠ z + 13 := by omega
      simp [h1, h2, h3]

/-! ## § 45 VwGVG: Ausbleiben einer Partei -/

/-- Eine Ladung ist ordnungsgemäß, wenn die Frist des § 44 Abs 6 gewahrt ist (VwGH Ra 2025/07/0248, L01) und kein sonstiger Mangel der Ladung vorliegt
    (zum Beispiel ein Rechtfertigungsgrund nach § 19 Abs 3 AVG, VwGH Ra 2025/04/0197, Ra 2026/17/0013).
    @key p44/abs6 -/
def ordnungsgemaessGeladen (z : Zaehlung) (zustellung verhandlung : Tag) (keinSonstigerMangel : Bool) : Bool :=
  ladungsfristGewahrt z zustellung verhandlung && keinSonstigerMangel

/-- **Satz (beidseitig):** Bei verkürzter Frist oder bei sonstigem Mangel ist die Ladung nicht ordnungsgemäß. -/
theorem ordnungsgemaess_ladung_beispiele :
    ordnungsgemaessGeladen .zustellungstagNichtGezaehlt 100 114 true = true ∧ ordnungsgemaessGeladen .zustellungstagNichtGezaehlt 100 113 true = false ∧
    ordnungsgemaessGeladen .zustellungstagNichtGezaehlt 100 114 false = false := by
  decide

/-- Die Wirkung des Ausbleibens einer Partei. -/
inductive Folge where
  /-- Das Nichterscheinen hindert weder die Durchführung der Verhandlung noch die Fällung des Erkenntnisses (Abs 2). -/
  | hindertNicht
  /-- Der Text sagt dazu nichts (nicht ordnungsgemäß geladen oder erschienen). -/
  | ungeregelt
  deriving DecidableEq, Repr

/-- § 45 Abs 2 VwGVG: Wenn eine Partei trotz ordnungsgemäßer Ladung nicht erschienen ist, hindert dies weder die Durchführung der Verhandlung noch die
    Fällung des Erkenntnisses. Für alle anderen Fälle sagt der Text nichts (`ungeregelt`), nicht „hindert“.
    @key p45/abs2 -/
def ausbleiben (ordnungsgemaessGeladen nichtErschienen : Bool) : Folge :=
  if ordnungsgemaessGeladen && nichtErschienen then .hindertNicht else .ungeregelt

/-- **Satz (Beispiele, beidseitig; VwGH Ra 2026/17/0013):** Nur wer ordnungsgemäß geladen wurde und nicht erschienen ist, hindert nichts; bei Mangel der
    Ladung, oder wenn die Partei erschienen ist, ist nichts geregelt. -/
theorem ausbleiben_beispiele :
    ausbleiben true true = .hindertNicht ∧ ausbleiben false true = .ungeregelt ∧ ausbleiben true false = .ungeregelt ∧
    ausbleiben false false = .ungeregelt := by
  decide

/-! ## § 45 Abs 1 und 3, § 46, § 47 Abs 3 und 4 VwGVG: Ablauf der Verhandlung -/

/-- Die Schritte der Verhandlung nach §§ 45 bis 47. -/
inductive Schritt where
  /-- Aufruf der Rechtssache (§ 45 Abs 1 Satz 1). -/
  | aufruf
  /-- Die Zeugen verlassen das Verhandlungszimmer (§ 45 Abs 1 Satz 2). -/
  | zeugenVerlassen
  /-- Bezeichnung des Gegenstandes der Verhandlung und Zusammenfassung des bisherigen Ganges des Verfahrens (§ 45 Abs 3 Satz 1). -/
  | gegenstandUndGang
  /-- Gelegenheit der Parteien, sich zu äußern (§ 45 Abs 3 Satz 2). -/
  | aeusserungDerParteien
  /-- Beweisaufnahme (§ 46, § 47 Abs 2). -/
  | beweisaufnahme
  /-- Schlussausführungen der Parteien (§ 47 Abs 3). -/
  | schlussausfuehrungen
  /-- Schluss der Verhandlung (§ 47 Abs 4 Satz 1). -/
  | schlussDerVerhandlung
  /-- Rückzug zur Beratung und Abstimmung im Senat (§ 47 Abs 4 Satz 2). -/
  | beratungImSenat
  /-- Beschluss und Verkündung von Spruch und wesentlicher Begründung (§ 47 Abs 4 Satz 3). -/
  | verkuendung
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1 und 2, Abs 3 Satz 1 und 2, § 47 Abs 3 Satz 1, Abs 4 Satz 1 und 2 VwGVG: Die Reihenfolge der Schritte; die Beratung gibt es nur im
    Verfahren vor dem Senat.
    @key p45/abs1/satz1
    @key p45/abs1/satz2
    @key p45/abs3/satz1
    @key p45/abs3/satz2
    @key p47/abs3/satz1
    @key p47/abs4/satz1
    @key p47/abs4/satz2 -/
def ablauf (senat : Bool) : List Schritt :=
  [.aufruf, .zeugenVerlassen, .gegenstandUndGang, .aeusserungDerParteien, .beweisaufnahme, .schlussausfuehrungen,
    .schlussDerVerhandlung] ++ (if senat then [Schritt.beratungImSenat] else []) ++ [.verkuendung]

/-- Die Stelle eines Schrittes im Ablauf (Zahl der Schritte davor). -/
def stelle (senat : Bool) (s : Schritt) : Nat := (ablauf senat).findIdx (· == s)

/-- **Satz (Beispiele, beidseitig; VwGH Ra 2024/12/0124):** Schlussausführungen vor Schluss und Verkündung, Schluss vor der Verkündung, die Beratung
    nur im Senat und zwischen Schluss und Verkündung; der Aufruf ist der erste, die Verkündung der letzte Schritt. -/
theorem ablauf_beispiele :
    (ablauf false).length = 8 ∧ (ablauf true).length = 9 ∧
    stelle false .aufruf < stelle false .zeugenVerlassen ∧ stelle false .zeugenVerlassen < stelle false .gegenstandUndGang ∧
    stelle false .gegenstandUndGang < stelle false .aeusserungDerParteien ∧
    stelle false .aeusserungDerParteien < stelle false .beweisaufnahme ∧
    stelle false .beweisaufnahme < stelle false .schlussausfuehrungen ∧
    stelle false .schlussausfuehrungen < stelle false .schlussDerVerhandlung ∧
    stelle false .schlussDerVerhandlung < stelle false .verkuendung ∧
    stelle true .schlussDerVerhandlung < stelle true .beratungImSenat ∧ stelle true .beratungImSenat < stelle true .verkuendung ∧
    (ablauf false).head? = some .aufruf ∧ (ablauf true).getLast? = some .verkuendung ∧
    Schritt.beratungImSenat ∉ ablauf false := by
  decide

/-- § 47 Abs 3 Satz 2 VwGVG: Dem Beschuldigten steht das Recht zu, sich als letzter zu äußern. Die Reihenfolge der Schlussausführungen: die anderen
    Parteien (Kennungen, in ihrer Reihenfolge), zuletzt der Beschuldigte.
    @key p47/abs3/satz2 -/
def schlussreihenfolge (parteien : List Nat) (beschuldigter : Nat) : List Nat :=
  parteien.filter (· != beschuldigter) ++ [beschuldigter]

/-- **Satz (beidseitig):** Der Beschuldigte äußert sich als letzter, auch wenn er in der Liste vorne stand; die anderen behalten ihre Reihenfolge. -/
theorem beschuldigter_zuletzt :
    (schlussreihenfolge [7, 1, 2, 3] 1).getLast? = some 1 ∧ schlussreihenfolge [7, 1, 2, 3] 1 = [7, 2, 3, 1] ∧
    schlussreihenfolge [1] 1 = [1] ∧ schlussreihenfolge [] 5 = [5] := by
  decide

/-! ## § 46 VwGVG: Beweisaufnahme -/

/-- Wer im Verfahren auftritt (für das Fragerecht des § 46 Abs 2 Satz 1). -/
inductive Teilnehmer where
  /-- Eine Partei. -/
  | partei
  /-- Der Vertreter einer Partei. -/
  | vertreter
  /-- Der Beschuldigte. -/
  | beschuldigter
  /-- Ein sonstiges Mitglied des Senats. -/
  | sonstigesSenatsmitglied
  /-- Jede andere Person (zum Beispiel Zuhörer). -/
  | andere
  deriving DecidableEq, Repr

/-- § 46 Abs 2 Satz 1 VwGVG: Außer dem Verhandlungsleiter sind die Parteien und ihre Vertreter, insbesondere der Beschuldigte, im Verfahren vor dem
    Senat auch die sonstigen Mitglieder berechtigt, an jede Person, die vernommen wird, Fragen zu stellen. Für andere Personen sagt der Text
    nichts (`none`).
    @key p46/abs2/satz1 -/
def darfFragen (senat : Bool) : Teilnehmer → Option Bool
  | .partei => some true
  | .vertreter => some true
  | .beschuldigter => some true
  | .sonstigesSenatsmitglied => if senat then some true else none
  | .andere => none

/-- **Satz (Beispiele, beidseitig):** Parteien, Vertreter und Beschuldigter dürfen fragen; sonstige Mitglieder nur im Senatsverfahren (sonst sagt
    der Text nichts); andere Personen: nichts. -/
theorem darfFragen_beispiele :
    darfFragen false .partei = some true ∧ darfFragen false .vertreter = some true ∧ darfFragen false .beschuldigter = some true ∧
    darfFragen true .sonstigesSenatsmitglied = some true ∧ darfFragen false .sonstigesSenatsmitglied = none ∧
    darfFragen true .andere = none := by
  decide

/-- § 46 Abs 2 Satz 3 VwGVG: Der Verhandlungsleiter kann Fragen, die nicht der Aufklärung des Sachverhaltes dienen, zurückweisen. Das Ergebnis sagt,
    ob die Zurückweisung zulässig ist (Wertung des Aufrufers: dient die Frage der Aufklärung?).
    @key p46/abs2/satz3 -/
def zurueckweisungZulaessig (dientDerAufklaerung : Wertung) : Wertung := Wertung.nicht dientDerAufklaerung

/-- **Satz (alle Ausgänge):** Eine Frage, die der Aufklärung dient, darf nicht zurückgewiesen werden; eine, die ihr nicht dient, darf es; bleibt es
    offen, ob sie ihr dient, bleibt auch das offen. -/
theorem zurueckweisung_beispiele :
    zurueckweisungZulaessig .ja = .nein ∧ zurueckweisungZulaessig .nein = .ja ∧ zurueckweisungZulaessig .offen = .offen := by
  decide

/-- § 46 Abs 3 Satz 1, Z 1 bis 4 VwGVG: Niederschriften über die Vernehmung des Beschuldigten oder von Zeugen sowie die Gutachten der Sachverständigen
    dürfen nur verlesen werden, wenn Z 1 die Vernommenen gestorben sind, ihr Aufenthalt unbekannt ist oder ihr persönliches Erscheinen nicht
    verlangt werden kann (Wertung) und, bei im Inland aufhältigen Personen, die Teilnahme per Bild- und Tonübertragung nicht zumutbar ist
    (Wertung), oder Z 2 die Vernommenen in wesentlichen Punkten von ihren früheren Aussagen abweichen (Wertung) oder Z 3 Zeugen ohne Berechtigung
    oder Beschuldigte die Aussage verweigern (Tatsache) oder Z 4 alle anwesenden Parteien zustimmen (`alleZustimmen`). „Nur wenn“ nennt
    notwendige Bedingungen: `.ja` heißt, eine der Voraussetzungen ist erfüllt, nicht, dass die Verlesung geboten oder sonst zulässig ist (Fairness, Art 6 EMRK: VwGH
    Ra 2024/03/0094); `.nein` heißt, keine ist erfüllt.
    @key p46/abs3/satz1
    @key p46/abs3/z1
    @key p46/abs3/z2
    @key p46/abs3/z3
    @key p46/abs3/z4 -/
def verlesungZulaessig (gestorbenUnbekanntOderNichtVerlangbar : Wertung) (imInland : Bool) (uebertragungZumutbar : Wertung)
    (abweichungInWesentlichen : Wertung) (zeugeOhneRechtOderBeschuldigterVerweigert alleZustimmen : Bool) : Wertung :=
  Wertung.oder
    (Wertung.und gestorbenUnbekanntOderNichtVerlangbar (if imInland then Wertung.nicht uebertragungZumutbar else Wertung.ja))
    (Wertung.oder abweichungInWesentlichen (Wertung.ofBool (zeugeOhneRechtOderBeschuldigterVerweigert || alleZustimmen)))

/-- **Satz (Beispiele, alle Ausgänge; VwGH Ra 2024/03/0094):** Jede Ziffer genügt allein; bei Z 1 muss im Inland die Übertragung unzumutbar sein, im Ausland
    nicht; ohne Ziffer ist die Verlesung unzulässig; ein feststehender Grund schlägt offene andere. -/
theorem verlesungZulaessig_beispiele :
    verlesungZulaessig .ja true .nein .nein false false = .ja ∧ verlesungZulaessig .ja true .ja .nein false false = .nein ∧
    verlesungZulaessig .ja false .ja .nein false false = .ja ∧ verlesungZulaessig .nein true .nein .ja false false = .ja ∧
    verlesungZulaessig .nein true .nein .nein true false = .ja ∧ verlesungZulaessig .nein true .nein .nein false true = .ja ∧
    verlesungZulaessig .nein true .nein .nein false false = .nein ∧ verlesungZulaessig .offen true .nein .nein false false = .offen ∧
    verlesungZulaessig .offen true .offen .offen false true = .ja := by
  decide

/-- § 46 Abs 3 Z 4 VwGVG: Alle anwesenden Parteien stimmen zu. -/
def alleZustimmen (anwesend zugestimmt : Nat) : Bool := decide (0 < anwesend) && decide (zugestimmt = anwesend)

/-- **Satz (beidseitig):** Zustimmen müssen alle Anwesenden; ohne Anwesende gibt es keine Zustimmung. -/
theorem zustimmung_beispiele :
    alleZustimmen 2 2 = true ∧ alleZustimmen 1 1 = true ∧ alleZustimmen 2 1 = false ∧ alleZustimmen 0 0 = false := by
  decide

/-! ## § 47 VwGVG: Schluss der Verhandlung -/

/-- § 47 Abs 1 Satz 2 VwGVG: Wenn sich die Vernehmung des der Verhandlung ferngebliebenen Beschuldigten oder die Aufnahme weiterer Beweise als notwendig
    erweist, ist die Verhandlung zu vertagen. Beides sind Wertungen des Aufrufers.
    @key p47/abs1/satz2 -/
def vertagen (vernehmungDesFerngebliebenenNotwendig weitereBeweiseNotwendig : Wertung) : Wertung :=
  Wertung.oder vernehmungDesFerngebliebenenNotwendig weitereBeweiseNotwendig

/-- § 47 Abs 2 VwGVG: Wenn die Rechtssache reif zur Entscheidung ist, ist die Beweisaufnahme zu schließen. Das Ergebnis sagt, ob zu schließen ist
    (Wertung: reif zur Entscheidung). Der Zusatz, dass keine Vertagung notwendig sein darf, steht nicht in Abs 2; er ist eine Lesart des Zusammenspiels mit
    § 47 Abs 1 Satz 2 (siehe „Spannungen“).
    @key p47/abs2 -/
def beweisaufnahmeSchliessen (reifZurEntscheidung vertagungNotwendig : Wertung) : Wertung :=
  Wertung.und reifZurEntscheidung (Wertung.nicht vertagungNotwendig)

/-- **Satz (Beispiele, alle Ausgänge):** Jede der beiden Notwendigkeiten verpflichtet zur Vertagung; ohne beide nicht; reif und nichts mehr notwendig:
    Beweisaufnahme schließen; reif, aber Vertagung notwendig: nicht schließen. -/
theorem vertagen_beispiele :
    vertagen .ja .nein = .ja ∧ vertagen .nein .ja = .ja ∧ vertagen .nein .nein = .nein ∧ vertagen .offen .nein = .offen ∧
    vertagen .offen .ja = .ja ∧ beweisaufnahmeSchliessen .ja .nein = .ja ∧ beweisaufnahmeSchliessen .ja .ja = .nein ∧
    beweisaufnahmeSchliessen .nein .nein = .nein ∧ beweisaufnahmeSchliessen .ja .offen = .offen ∧
    beweisaufnahmeSchliessen .nein .offen = .nein := by
  decide

/-- Die Verkündung nach § 47 Abs 4 Satz 3. -/
inductive Verkuendung where
  /-- Spruch und wesentliche Begründung werden sofort beschlossen und verkündet. -/
  | sofort
  /-- Die sofortige Verkündung ist nicht möglich; das Absehen ist zu begründen (VwGH Ra 2025/07/0248, L04). -/
  | spaeterMitBegruendung
  /-- Offen, ob die sofortige Verkündung möglich ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 47 Abs 4 Satz 3 VwGVG: Der Spruch des Erkenntnisses und seine wesentliche Begründung sind nach Möglichkeit sofort zu beschließen und zu verkünden.
    `moeglich` ist die Wertung, ob das sofort möglich ist.
    @key p47/abs4/satz3 -/
def verkuendung (moeglich : Wertung) : Verkuendung :=
  match moeglich with
  | .ja => .sofort
  | .nein => .spaeterMitBegruendung
  | .offen => .offen

/-- Die Verkündung als flacher Ergebnistyp mit dem Offen-Ausgang `Verkuendung.offen`. -/
instance : Verfeinerbar Verkuendung := Verfeinerbar.flach Verkuendung.offen

/-- **Satz (Monotonie):** Entscheidet man die Wertung, ob die sofortige Verkündung möglich ist, verfeinert sich das Ergebnis. -/
theorem verkuendung_mono : Monoton verkuendung := by
  intro a a' hab
  rcases hab with h1 | h1
  · subst h1
    show _ = _ ∨ _ = _
    cases a' <;> simp [verkuendung]
  · subst h1
    exact Or.inr rfl

/-- **Satz (alle Ausgänge; VwGH Ra 2025/07/0248):** Möglich: sofort; nicht möglich: später, mit Begründung; offen: offen. -/
theorem verkuendung_beispiele :
    verkuendung .ja = .sofort ∧ verkuendung .nein = .spaeterMitBegruendung ∧ verkuendung .offen = .offen := by
  decide

/-! ## § 48 und § 48a VwGVG -/

/-- § 48 Abs 1 Satz 1 und 2 VwGVG: Wenn eine Verhandlung durchgeführt wurde, ist bei der Fällung des Erkenntnisses nur auf das Rücksicht zu nehmen, was
    in dieser Verhandlung vorgekommen ist; auf Aktenstücke nur, soweit sie verlesen wurden, es sei denn, der Beschuldigte hat darauf verzichtet, oder
    es sind Beweiserhebungen, deren Erörterung infolge des Verzichts auf eine fortgesetzte Verhandlung (§ 44 Abs 5) entfallen ist. Wurde keine
    Verhandlung durchgeführt, sagt Abs 1 nichts (`none`). Bei einem Aktenstück heißt „vorgekommen“, dass es verlesen wurde; der Verzicht des
    Beschuldigten (Satz 2) gilt nur für Aktenstücke, die entfallene Erörterung nach § 44 Abs 5 für Beweiserhebungen.
    @key p48/abs1/satz1
    @key p48/abs1/satz2 -/
def beruecksichtigbar (verhandlungDurchgefuehrt istAktenstueck inVerhandlungVorgekommen beschuldigterHatVerzichtet
    eroerterungEntfallenDurchVerzicht : Bool) : Option Bool :=
  if verhandlungDurchgefuehrt then
    some (inVerhandlungVorgekommen || eroerterungEntfallenDurchVerzicht || (istAktenstueck && beschuldigterHatVerzichtet))
  else none

/-- **Satz (Beispiele, alle Ausgänge):** Ein verlesenes Aktenstück ist zu berücksichtigen; ein nicht verlesenes Aktenstück nur bei Verzicht des Beschuldigten oder bei
    entfallener Erörterung; bei einer anderen Beweiserhebung hilft der Verzicht des Beschuldigten nicht; ohne Ausnahme nicht; ohne Verhandlung sagt Abs 1 nichts. -/
theorem beruecksichtigbar_beispiele :
    beruecksichtigbar true true true false false = some true ∧ beruecksichtigbar true true false true false = some true ∧
    beruecksichtigbar true true false false true = some true ∧ beruecksichtigbar true true false false false = some false ∧
    beruecksichtigbar true false false true false = some false ∧ beruecksichtigbar true false true false false = some true ∧
    beruecksichtigbar false true true true true = none := by
  decide

/-- § 48 Abs 2 VwGVG: Eine Verlesung von Aktenstücken kann unterbleiben, wenn diese Aktenstücke von der Partei, die die Verlesung verlangt, selbst stammen
    oder wenn es sich um Aktenstücke handelt, die der die Verlesung begehrenden Partei nachweislich zugestellt wurden.
    @key p48/abs2 -/
def verlesungKannUnterbleiben (stammtVonVerlangender nachweislichZugestellt : Bool) : Bool := stammtVonVerlangender || nachweislichZugestellt

/-- **Satz (beidseitig):** Jeder der beiden Gründe genügt; ohne einen kann die Verlesung nicht unterbleiben. -/
theorem verlesung_unterbleiben_beispiele :
    verlesungKannUnterbleiben true false = true ∧ verlesungKannUnterbleiben false true = true ∧
    verlesungKannUnterbleiben false false = false := by
  decide

/-- § 48a Abs 1 Z 1 VwGVG: In der Ladung darf nur dann angeordnet werden, dass der Beschuldigte unter Verwendung technischer Einrichtungen zur Wort- und
    Bildübertragung teilzunehmen hat, wenn er auf das persönliche Erscheinen verzichtet hat; die übrigen Voraussetzungen des § 25a VwGVG (anderes
    Paket) sind eine Wertung des Aufrufers.
    @key p48a/abs1/satz1
    @key p48a/abs1/z1 -/
def videoAnordnungMoeglich (beschuldigterHatAufErscheinenVerzichtet : Bool) (sonstigeVoraussetzungenNach25a : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool beschuldigterHatAufErscheinenVerzichtet) sonstigeVoraussetzungenNach25a

/-- **Satz (Beispiele, alle Ausgänge):** Ohne Verzicht ist die Anordnung ausgeschlossen, auch wenn die übrigen Voraussetzungen offen sind. -/
theorem videoAnordnung_beispiele :
    videoAnordnungMoeglich true .ja = .ja ∧ videoAnordnungMoeglich false .ja = .nein ∧ videoAnordnungMoeglich false .offen = .nein ∧
    videoAnordnungMoeglich true .offen = .offen ∧ videoAnordnungMoeglich true .nein = .nein := by
  decide

/-- Wie Zeugen und Beteiligte zu laden sind. -/
inductive Ladungsart where
  /-- Möglichst persönlich vorzuladen. -/
  | moeglichstPersoenlich
  /-- Die persönliche Vorladung ist nicht geboten: der Beschuldigte hat darauf verzichtet. -/
  | auchPerUebertragung
  deriving DecidableEq, Repr

/-- § 48a Abs 1 Z 2 VwGVG: Zeugen und Beteiligte, die vernommen werden sollen, sind möglichst persönlich vorzuladen, es sei denn, der Beschuldigte hätte
    darauf verzichtet.
    @key p48a/abs1/z2 -/
def ladungsart (beschuldigterHatVerzichtet : Bool) : Ladungsart :=
  if beschuldigterHatVerzichtet then .auchPerUebertragung else .moeglichstPersoenlich

/-- **Satz (beidseitig):** Ohne Verzicht möglichst persönlich, mit Verzicht auch per Übertragung. -/
theorem ladungsart_beispiele :
    ladungsart false = .moeglichstPersoenlich ∧ ladungsart true = .auchPerUebertragung := by
  decide

/-- Der Zeitpunkt der Verhandlung gegenüber einem Zeugen, der per Übertragung teilnimmt. -/
inductive Phase where
  /-- Vor dem Aufruf der Rechtssache. -/
  | vorAufruf
  /-- Nach dem Aufruf der Rechtssache bis zur Vernehmung. -/
  | nachAufrufVorVernehmung
  /-- Ab der Vernehmung. -/
  | abVernehmung
  deriving DecidableEq, Repr

/-- § 48a Abs 2 VwGVG: Zeugen, die unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung an der Verhandlung teilnehmen, sind nach dem
    Aufruf der Rechtssache bis zu ihrer Vernehmung von der Teilnahme auszuschließen. Für andere Zeugen und andere Zeitpunkte sagt der Text nichts
    (`none`).
    @key p48a/abs2 -/
def ausgeschlossen (perUebertragung : Bool) : Phase → Option Bool
  | .nachAufrufVorVernehmung => if perUebertragung then some true else none
  | _ => none

/-- **Satz (Beispiele, beidseitig):** Nur der Zeuge per Übertragung zwischen Aufruf und Vernehmung ist auszuschließen; sonst sagt der Text nichts. -/
theorem ausschluss_beispiele :
    ausgeschlossen true .nachAufrufVorVernehmung = some true ∧ ausgeschlossen false .nachAufrufVorVernehmung = none ∧
    ausgeschlossen true .vorAufruf = none ∧ ausgeschlossen true .abVernehmung = none := by
  decide

/-! ## Kommutativität und Assoziativität von `und` und `oder` (Grundlage für die Mutationsbehandlung) -/

/-- **Satz:** Die dreiwertige Verknüpfung `und` ist kommutativ; Vertauschungen ihrer Operanden ändern kein Ergebnis dieses Moduls. -/
theorem und_kommutativ (x y : Wertung) : Wertung.und x y = Wertung.und y x := by cases x <;> cases y <;> rfl

/-- **Satz:** Die dreiwertige Verknüpfung `oder` ist kommutativ. -/
theorem oder_kommutativ (x y : Wertung) : Wertung.oder x y = Wertung.oder y x := by cases x <;> cases y <;> rfl

/-- **Satz:** Die dreiwertige Verknüpfung `und` ist assoziativ; Umklammerungen ändern kein Ergebnis. -/
theorem und_assoziativ (x y z : Wertung) : Wertung.und (Wertung.und x y) z = Wertung.und x (Wertung.und y z) := by
  cases x <;> cases y <;> cases z <;> rfl

/-- **Satz:** Die dreiwertige Verknüpfung `oder` ist assoziativ. -/
theorem oder_assoziativ (x y z : Wertung) : Wertung.oder (Wertung.oder x y) z = Wertung.oder x (Wertung.oder y z) := by
  cases x <;> cases y <;> cases z <;> rfl

end AustrianLawLean.VwGVG.VerhandlungStrafsachen
