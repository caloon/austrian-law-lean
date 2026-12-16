import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Wiederaufnahme

/-!
# Verwaltungsstrafsachen: Dolmetscher, Verfahrenshilfe, Verbot der höheren Strafe, Erkenntnis (§§ 38 bis 42, 49, 50 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 38 (`NOR40147951`), § 38a (`NOR40205682`), § 39 (`NOR40147952`), § 40 (`NOR40254645`), § 41 (`NOR40147954`), § 42 (`NOR40147955`), § 49 (`NOR40147962`), § 50 (`NOR40205678`).

Zitate:
* **§ 38 VwGVG:**
  * § 38 Satz 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, sind auf das Verfahren über Beschwerden gemäß Art. 130 Abs. 1 B-VG in Verwaltungsstrafsachen die Bestimmungen des Verwaltungsstrafgesetzes 1991 – VStG, BGBl. Nr. 52/1991, mit Ausnahme des 5. Abschnittes des II.“
  * § 38 Satz 2: „Teiles, und des Finanzstrafgesetzes – FinStrG, BGBl. Nr. 129/1958, und im Übrigen jene verfahrensrechtlichen Bestimmungen in Bundes- oder Landesgesetzen sinngemäß anzuwenden, die die Behörde in dem dem Verfahren vor dem Verwaltungsgericht vorangegangenen Verfahren angewendet hat oder anzuwenden gehabt hätte.“
* **§ 38a VwGVG:**
  * § 38a Abs 1 Satz 1: „Ist ein Beschuldigter der deutschen Sprache nicht hinreichend kundig, gehörlos oder hochgradig hör- oder sprachbehindert, hat er das Recht auf Beiziehung eines Dolmetschers.“
  * § 38a Abs 1 Satz 2: „Dies gilt insbesondere für Beweisaufnahmen, an denen der Beschuldigte teilnimmt, für Verhandlungen und auf Verlangen auch für den Kontakt des Beschuldigten mit seinem Verteidiger, sofern dies in unmittelbarem Zusammenhang mit einer Verhandlung oder sonstigen Amtshandlung, an der der Beschuldigte teilnimmt, steht und im Interesse einer zweckentsprechenden Verteidigung erforderlich ist.“
  * § 38a Abs 2: „Können Dolmetschleistungen für die Sprache, die für den Beschuldigten verständlich ist, nicht binnen angemessener Zeit zur Verfügung gestellt werden und ist das persönliche Erscheinen des Dolmetschers für die Gewährleistung eines fairen Verfahrens nicht erforderlich, kann die Dolmetschleistung nach Maßgabe der technischen Möglichkeiten des Verwaltungsgerichtes unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung erbracht werden.“
  * § 38a Abs 3 Satz 1: „Soweit dies zur Wahrung der Verteidigungsrechte und eines fairen Verfahrens erforderlich ist, hat ein der deutschen Sprache nicht hinreichend kundiger Beschuldigter das Recht auf schriftliche Übersetzung der wesentlichen Aktenstücke innerhalb einer angemessenen Frist.“
  * § 38a Abs 3 Satz 2: „Als wesentlich gelten insbesondere die zur Beschwerde erstatteten Äußerungen, die schriftliche Ausfertigung des Erkenntnisses und eine gegen das Erkenntnis von einer anderen Partei als dem Beschuldigten erhobene Revision.“
  * § 38a Abs 3 Satz 3: „Auf Antrag des Beschuldigten sind ihm weitere konkret zu bezeichnende Aktenstücke schriftlich zu übersetzen, soweit die Erforderlichkeit einer Übersetzung hinreichend begründet wird oder offenkundig ist.“
  * § 38a Abs 3 Satz 4: „Die schriftliche Übersetzung kann durch auszugsweise Darstellung des wesentlichen Inhalts, durch mündliche Übersetzung oder, wenn der Beschuldigte durch einen Verteidiger vertreten ist, durch mündliche Zusammenfassung ersetzt werden, sofern dies einem fairen Verfahren nicht entgegensteht.“
  * § 38a Abs 4 Satz 1: „Über sein Recht auf Beiziehung eines Dolmetschers und Übersetzers ist der Beschuldigte in einer für ihn verständlichen Sprache zu belehren.“
  * § 38a Abs 4 Satz 2: „Der Umstand der Belehrung ist schriftlich festzuhalten.“
  * § 38a Abs 5 Satz 1: „Ein Verzicht des Beschuldigten auf schriftliche Übersetzung ist nur zulässig, wenn er zuvor über sein Recht und die Folgen des Verzichts in einer für ihn verständlichen Sprache belehrt wurde.“
  * § 38a Abs 5 Satz 2: „Belehrung und Verzicht sind schriftlich festzuhalten.“
  * § 38a Abs 6: „Die Entscheidung über die Beiziehung eines Dolmetschers und Übersetzers erfolgt durch verfahrensleitenden Beschluss.“
* **§ 39 VwGVG:**
  * § 39: „Der Beschuldigte kann während einer Anhaltung einen Beschwerdeverzicht (§ 7 Abs. 2) nicht wirksam abgeben.“
* **§ 40 VwGVG:**
  * § 40 Abs 1: „Ist ein Beschuldigter außerstande, die Kosten der Verteidigung ohne Beeinträchtigung des notwendigen Unterhalts zu bestreiten, so hat das Verwaltungsgericht auf Antrag des Beschuldigten zu beschließen, dass diesem ein Verteidiger beigegeben wird, dessen Kosten der Beschuldigte nicht zu tragen hat, soweit dies im Interesse der Rechtspflege, vor allem im Interesse einer zweckentsprechenden Verteidigung, erforderlich und auf Grund des Art. 6 Abs. 1 und Abs. 3 lit. c der Konvention zum Schutze der Menschenrechte und Grundfreiheiten oder des Art. 47 der Charta der Grundrechte der Europäischen Union geboten ist.“
  * § 40 Abs 2: „§ 8a Abs. 3 bis 10 ist sinngemäß anzuwenden, § 8a Abs. 3 mit der Maßgabe, dass der Antrag auch mündlich gestellt werden kann.“
* **§ 41 VwGVG:**
  * § 41: „Die aufschiebende Wirkung der Beschwerde kann nicht ausgeschlossen werden.“
* **§ 42 VwGVG:**
  * § 42: „Auf Grund einer vom Beschuldigten oder auf Grund einer zu seinen Gunsten erhobenen Beschwerde darf in einem Erkenntnis oder in einer Beschwerdevorentscheidung keine höhere Strafe verhängt werden als im angefochtenen Bescheid.“
* **§ 49 VwGVG:**
  * § 49: „§ 26 gilt nicht für Beteiligte.“
* **§ 50 VwGVG:**
  * § 50 Abs 1: „Sofern die Beschwerde nicht zurückzuweisen oder das Verfahren einzustellen ist, hat das Verwaltungsgericht über Beschwerden gemäß Art. 130 Abs. 1 Z 1 B-VG in der Sache selbst zu entscheiden.“
  * § 50 Abs 2 Satz 1: „Die gekürzte Ausfertigung des Erkenntnisses hat überdies zu enthalten:“
  * § 50 Abs 2 Z 1: „im Fall der Verhängung einer Strafe die vom Verwaltungsgericht als erwiesen angenommenen Tatsachen in gedrängter Darstellung sowie die für die Strafbemessung maßgebenden Umstände in Schlagworten;“
  * § 50 Abs 2 Z 2: „im Fall des § 45 Abs. 1 VStG eine gedrängte Darstellung der dafür maßgebenden Gründe.“
  * § 50 Abs 3: „Jedes Erkenntnis hat einen Hinweis auf die Voraussetzungen für die Bewilligung der Verfahrenshilfe im Verfahren vor dem Verfassungsgerichtshof und im Verfahren vor dem Verwaltungsgerichtshof zu enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: Justiz am 15. Dezember 2026 (`ris.py judikatur "VwGVG §38"` und folgende, je 0 Treffer; das heißt nur, dass unter diesen Normen nichts verzeichnet ist).
VwGH am 15. Dezember 2026, je die ersten zehn gelesen: § 38 (1413 Treffer), § 38a (0), § 39 (0), § 40 (35), § 41 (5), § 42 (89), § 50 (234); zu
§ 49 VwGVG nicht abgefragt. VfGH nicht abgefragt.
* **VwGH Ra 2024/02/0167 (ECLI:AT:VWGH:2026:RA2024020167.L01), zu § 38:** »Gemäß § 38 VwGVG gilt im Verwaltungsstrafverfahren vor den Verwaltungsgerichten gemäß § 25 Abs. 1 VStG das Amtswegigkeitsprinzip und gemäß § 25 Abs. 2 VStG der Grundsatz der Erforschung der materiellen Wahrheit«. Beispiel für die Wirkung der Verweisung; das Modell gibt nur die Ausnahme des 5. Abschnitts wieder (`vstgAnwendbar`).
* **VwGH Ra 2024/09/0023 (ECLI:AT:VWGH:2024:RA2024090023.L01), zu § 40 Abs 1:** »Die Beigabe eines Verfahrenshilfeverteidigers ist nur dann vorgesehen, wenn beide in § 40 Abs. 1 VwGVG genannten Voraussetzungen (Beeinträchtigung des notwendigen Unterhalts, Interesse der Rechtspflege) kumulativ vorliegen« (`verfahrenshilfeverteidiger_beispiele`).
* **VwGH Ra 2024/09/0023 (ECLI:AT:VWGH:2024:RA2024090023.L02), zu § 40:** »Die Beigebung eines Verfahrenshilfeverteidigers zum Zweck der Einbringung oder Verbesserung des Antrags auf Verfahrenshilfe ist im VwGVG nicht vorgesehen.« Das Modell kennt nur die Beigebung für das Verfahren selbst.
* **VwGH Ra 2022/03/0234 (ECLI:AT:VWGH:2023:RA2022030234.L01), zu § 40 Abs 1:** Bei der Beurteilung der Interessen der Rechtspflege ist vor allem auf die zweckentsprechende Verteidigung Bedacht zu nehmen; als Gründe nennt der Stammrechtssatz besondere Schwierigkeiten der Sach- oder Rechtslage, besondere persönliche Umstände und die besondere Tragweite des Rechtsfalles. Das Modell nimmt das Interesse der Rechtspflege als Wertung.
* **VwGH Ro 2024/04/0035 (ECLI:AT:VWGH:2025:RO2024040035.J06), zu § 42:** »Das in § 42 VwGVG 2014 normierte Verbot der reformatio in peius verbietet jede Erhöhung einer Geldstrafe oder auch nur einer Ersatzfreiheitsstrafe.« Das Modell vergleicht Geldstrafe, Freiheitsstrafe und Ersatzfreiheitsstrafe einzeln (`hoehereStrafe`); für die Freiheitsstrafe ist das Analogie zu diesem Rechtssatz.
* **VwGH Ro 2024/04/0035 (ECLI:AT:VWGH:2025:RO2024040035.J01), zu § 42:** »Das in § 42 VwGVG normierte Verbot der reformatio in peius steht einer eigenständigen Strafbemessung des VwG aufgrund eigenen Ermessens grundsätzlich nicht entgegen«; solange die Strafe nicht erhöht wird, bleibt eine eigene Bemessung zulässig (`reformatio_beispiele`).
* **VwGH Ra 2025/02/0181 (ECLI:AT:VWGH:2025:RA2025020181.L02), zu § 42:** Die Verwaltungsgerichte seien in Verwaltungsstrafsachen berechtigt, die als erwiesen angenommene Tat einer anderen rechtlichen Subsumtion zu unterziehen, »unter Beachtung der durch das Verbot der reformatio in peius (§ 42 VwGVG) gezogenen Grenzen«. Die rechtliche Subsumtion ist nicht modelliert.
* **VwGH Ra 2024/01/0325 (ECLI:AT:VWGH:2024:RA2024010325.L01), zu § 42:** Kein Verstoß liege vor, wenn das VwG bei eigener Bewertung von Milderungs- und Erschwerungsgründen begründet zur gleichen Strafhöhe wie die Verwaltungsstrafbehörde gelangt; im Modell ist die gleiche Strafe nicht höher (`reformatio_beispiele`).
* **VwGH Fr 2014/01/0048 (ECLI:AT:VWGH:2014:FR2014010048.F04), gefunden unter § 41:** »Die sechsmonatige Entscheidungsfrist des § 34 Abs. 1 VwGVG gilt im verwaltungsgerichtlichen Strafverfahren nur in jenen Fällen, in denen nicht vom Beschuldigten Beschwerde erhoben wird, zB. im Falle der Erhebung einer Amtsbeschwerde zu Lasten des Beschuldigten sowie in einem Wiedereinsetzungs- oder Wiederaufnahmeverfahren.« Siehe `VwGVG/Entscheidungspflicht.lean`. Zur aufschiebenden Wirkung nach § 41 selbst enthalten die fünf Rechtssätze keine Aussage, die über den Wortlaut hinausgeht (So 2020/05/0001 betrifft die Zuerkennung beim Verwaltungsgerichtshof).
* **VwGH Ro 2026/02/0005 (ECLI:AT:VWGH:2026:RO2026020005.J01), zu § 50:** »Prozessgegenstand des verwaltungsgerichtlichen Verfahrens ist die Verwaltungsstrafsache im Umfang des vom bekämpften Straferkenntnis erfassten und erledigten Sachverhalts« (Stammrechtssatz). Der Umfang der Sachentscheidung nach § 50 Abs 1 ist nicht modelliert.
* Gelesen und nicht übernommen: Ra 2025/12/0030 (Auswechslung des Tatvorwurfs), Ra 2024/02/0183 (L01, Herabsetzung der Strafe bei Reduktion des Tatvorwurfs), Ra 2026/01/0064 und Ra 2026/03/0003 (Beschränkung auf die Strafhöhe), Ra 2024/02/0061 (Gegenstand bei Zurückweisung des Einspruchs), Ra 2022/03/0194 und weitere (Begriff der Verwaltungsstrafsache nach § 25a Abs 4 VwGG): keine Rechenregel, die das Modell nicht schon trägt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 38 Satz 1 und 2 sind durch die Abkürzung „II.“ in der Textfassung des RIS getrennt, gehören aber zu einem Satz („… mit Ausnahme des 5. Abschnittes des II. Teiles, und des Finanzstrafgesetzes …“); das Modell liest sie als einen Satz. Dass die Verweisung nur auf Beschwerden gemäß Art 130 Abs 1 B-VG geht, nicht auf das Verhalten einer Behörde nach Art 130 Abs 2 Z 1 B-VG, ergibt sich aus dem Wortlaut; ob § 53 VwGVG diese Lücke schließt (Verweisung auf die Bestimmungen über die Befehls- und Zwangsgewalt), ist offen (`vstgAnwendbar` sagt dann `none`).
* § 38a Abs 1 Satz 1 nennt drei Merkmale (nicht hinreichend kundig, gehörlos, hochgradig hör- oder sprachbehindert), die durch „oder“ verbunden sind; das Modell liest sie als Alternativen (`dolmetscherRecht`). Satz 2 steht mit „insbesondere“; er ist nicht abschließend, und für andere Anlässe gilt Satz 1.
* § 38a Abs 4 Satz 1 verlangt die Belehrung „in einer für ihn verständlichen Sprache“; ob die Belehrung ohne diese Form unwirksam ist, sagt der Text nicht; das Modell nennt nur, ob sie vollständig ist (`belehrungVollstaendig`).
* § 38a Abs 5 Satz 1 sagt, ein Verzicht auf die Übersetzung sei „nur zulässig“, wenn zuvor belehrt wurde; das ist eine notwendige, keine hinreichende Voraussetzung. Das Modell lässt die sonstigen Voraussetzungen als Wertung offen (`verzichtZulaessig`).
* § 40 Abs 1 verbindet die Merkmale (Beeinträchtigung des notwendigen Unterhalts, Erforderlichkeit im Interesse der Rechtspflege, Gebotensein nach Art 6 EMRK oder Art 47 GRC) ohne eine ausdrückliche Aufzählung mit „und“; der VwGH liest die ersten beiden kumulativ (Ra 2024/09/0023, L01). Das Modell verlangt alle drei Merkmale.
* § 42 spricht von „keine höhere Strafe“, ohne zu sagen, wie eine Geldstrafe mit einer Freiheitsstrafe verglichen wird; das Modell erlaubt keinen Anstieg in irgendeinem Bestandteil (Analogie zu Ro 2024/04/0035, J06) und lässt offen, ob Umwandlungen in Härteres und Milderes zusammen zulässig wären.
* § 50 Abs 1 beginnt mit „Sofern die Beschwerde nicht zurückzuweisen oder das Verfahren einzustellen ist“; was gilt, wenn beides zugleich zuträfe, sagt der Text nicht; das Modell antwortet dann `none`.

## Befunde

* **Anwendbares Recht (`vstgAnwendbar_beispiele`):** In Strafsachen gilt das VStG mit Ausnahme des 5. Abschnitts des II. Teiles; für Beschwerden wegen des Verhaltens einer Behörde sagt § 38 nichts.
* **Dolmetscher und Übersetzer (`dolmetscherRecht_beispiele`, `kontakt_beispiele`, `video_beispiele`, `wesentlich_beispiele`, `ersatz_beispiele`):** Jedes der drei Merkmale begründet das Recht; für den Kontakt mit dem Verteidiger kommen Verlangen, Zusammenhang mit einer Verhandlung oder Amtshandlung und Erforderlichkeit dazu. Dolmetschen per Bild- und Tonübertragung nur bei fehlender Verfügbarkeit in angemessener Zeit, nicht erforderlichem Erscheinen und vorhandener Technik. Die Aufstellung der wesentlichen Aktenstücke ist nicht abschließend; die mündliche Zusammenfassung als Ersatz der schriftlichen Übersetzung setzt einen Verteidiger voraus.
* **Belehrung und Verzicht (`belehrung_beispiele`, `verzicht_beispiele`):** Die Belehrung ist vollständig, wenn sie erfolgt, in verständlicher Sprache und schriftlich festgehalten ist; ein Verzicht auf die Übersetzung braucht die vorherige Belehrung.
* **Beschwerdeverzicht (`verzicht_anhaltung_beispiele`, `verzicht_anhaltung_wirkungslos`):** Während der Anhaltung ist ein Verzicht nicht wirksam; die Beschwerde ist dann so zulässig, als hätte es den Verzicht nicht gegeben.
* **Verfahrenshilfeverteidiger (`verfahrenshilfeverteidiger_beispiele`):** Antrag, Unvermögen, Interesse der Rechtspflege und Gebotensein zusammen; ein feststehend fehlendes Merkmal schlägt offene.
* **Aufschiebende Wirkung (`aufschiebend_wirkung_strafsache_beispiele`, `ausschluss_unterschied`):** Eine rechtzeitige und zulässige Beschwerde hat aufschiebende Wirkung; ein Ausschluss durch die Behörde ist nicht möglich.
* **Verbot der höheren Strafe (`reformatio_beispiele`, `gleiche_strafe_nie_hoeher`):** Jede Erhöhung einer Geld-, Freiheits- oder Ersatzfreiheitsstrafe ist verboten, wenn die Beschwerde vom Beschuldigten oder zu seinen Gunsten erhoben wurde; die gleiche Strafe ist nie höher.
* **Gebühren der Beteiligten (`gebuehren_beispiele`), Erkenntnis (`entscheidung_beispiele`, `ausfertigung_beispiele`, `hinweis_beispiele`):** § 26 gilt nicht für Beteiligte; die Sachentscheidung ist der Regelfall, die gekürzte Ausfertigung enthält bei einer Strafe die erwiesenen Tatsachen und die Strafbemessungsumstände, jedes Erkenntnis den Hinweis auf die Verfahrenshilfe.

**Annahmen:**
* Alle Eingaben sind Tatsachen oder Wertungen des Aufrufers (Voreinstellung offen, hier nicht gesetzt). Die Zulässigkeit der Beschwerde folgt `VwGVG/Beschwerde.lean`; § 8a (Verfahrenshilfe im Allgemeinen) steht nicht in diesem Zweig.
* Beträge der Strafe in ganzen Cent, Dauer in Tagen (Strafsache einer Person).

## Nicht modelliert

* @nicht-modelliert p38/t1/satz2: Verweisung auf das FinStrG und auf die verfahrensrechtlichen Bestimmungen, die die Behörde angewendet hat oder hätte anwenden müssen; der Inhalt dieser Bestimmungen steht nicht im VwGVG und nicht in diesem Paket (das FinStrG ist in `FinStrG/Tatbestand.lean` und anderen Modulen nur materiell erfasst).
* § 38a Abs 3 Satz 1 verlangt die Übersetzung „innerhalb einer angemessenen Frist“, Satz 3 „konkret zu bezeichnende“ Aktenstücke; beides nennt keine Zahl und ist nicht modelliert (`uebersetzungsrecht` nimmt die Bezeichnung als Teil des Antrags).
* @nicht-modelliert p40/abs2: Verweis auf § 8a Abs 3 bis 10 VwGVG mit der Maßgabe, dass der Antrag auch mündlich gestellt werden kann; § 8a gehört zu einem anderen Paket und liegt in diesem Zweig nicht vor.
* @nicht-modelliert p50/abs2/satz1: Die Einleitung „Die gekürzte Ausfertigung des Erkenntnisses hat überdies zu enthalten“ ist ein Verweis auf § 29 VwGVG (andere Paket); modelliert sind nur die Zusätze in Z 1 und Z 2 (`ausfertigungBestandteile`).
* Zuständigkeit innerhalb des Verwaltungsgerichts, die Beweiswürdigung, die rechtliche Subsumtion (Ra 2025/02/0181) und der Umfang der Sachentscheidung (Ro 2026/02/0005), die Gründe für die Einstellung nach § 45 Abs 1 VStG und die Voraussetzungen der Verfahrenshilfe im Verfahren vor dem Verfassungsgerichtshof und dem Verwaltungsgerichtshof (§ 50 Abs 3: nur der Hinweis).

## Mutationstest

Lauf mit `tools/mutiere.py` (`-j 4`): 108 Mutanten, 106 gültig, 100 getötet, 6 überlebt, 2 ungültig.
* Die 6 Überlebenden sind alle Vertauschungen oder Umklammerungen der Operanden von `Wertung.und` und `Wertung.oder` (Zeilen in `dolmetscherRecht`, `uebertragungMoeglich`, `uebersetzungsrecht` zweimal in verschiedenen Zweigen und `verzichtZulaessig`). Sie sind äquivalente Mutanten: `und_kommutativ`, `oder_kommutativ`, `und_assoziativ` und `oder_assoziativ` beweisen, dass beide Verknüpfungen kommutativ und assoziativ sind, auch für `offen`.
* Sätze ohne brechenden Mutanten: `und_kommutativ`, `oder_kommutativ`, `und_assoziativ` und `oder_assoziativ` (sie begründen die äquivalenten Mutanten und sind selbst keine Aussage über eine Definition mit Mutanten); `dolmetscherbeschluss_nicht_wiederaufnehmbar` folgt aus der Definition von `dolmetscherEntscheidungsart`, deren einzige Mutanten nicht übersetzen.
* Definition ohne gültigen Mutanten: `dolmetscherEntscheidungsart` (eine konstante Zuordnung; die beiden möglichen Mutanten sind Übersetzungsfehler).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 38a, 39, 40, 41, 42, 49, 50 VwGVG | `vstgAnwendbar_beispiele`, `dolmetscherRecht_beispiele`, `kontakt_beispiele`, `video_beispiele`

namespace AustrianLawLean.VwGVG.Strafsachen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde (Art Zulaessigkeit zulaessigkeit aufschiebendeWirkung)
open AustrianLawLean.VwGVG.Wiederaufnahme (Entscheidungsart)

/-! ## § 38 VwGVG: Anzuwendendes Recht -/

/-- § 38 Satz 1 VwGVG: Auf das Verfahren über Beschwerden gemäß Art 130 Abs 1 B-VG in Verwaltungsstrafsachen sind, soweit das VwGVG nicht anderes
    bestimmt, die Bestimmungen des VStG mit Ausnahme des 5. Abschnittes des II. Teiles sinngemäß anzuwenden. `teil` und `abschnitt` bezeichnen
    die Gliederung des VStG. Für die Beschwerde wegen des Verhaltens einer Behörde (Art 130 Abs 2 Z 1 B-VG) sagt Satz 1 nichts (`none`). Das Modell
    gilt für Verwaltungsstrafsachen; in einer Finanzstrafsache (`finanzstrafsache`) verweist Satz 2 zugleich auf das FinStrG und auf die von der Behörde
    angewendeten Verfahrensbestimmungen, daher sagt die Funktion dort nichts (`none`).
    @key p38/t1/satz1 -/
def vstgAnwendbar (finanzstrafsache : Bool) (art : Art) (teil abschnitt : Nat) : Option Bool :=
  if finanzstrafsache then none else
  match art with
  | .bescheid => some (!(decide (teil = 2) && decide (abschnitt = 5)))
  | .zwangsgewalt => some (!(decide (teil = 2) && decide (abschnitt = 5)))
  | .verhalten => none

/-- **Satz (Beispiele, beidseitig):** Der 5. Abschnitt des II. Teiles ist ausgenommen, der 4. Abschnitt desselben Teiles, der 5. Abschnitt des
    I. Teiles und andere sind es nicht; bei der Beschwerde wegen des Verhaltens einer Behörde sagt § 38 nichts. -/
theorem vstgAnwendbar_beispiele :
    vstgAnwendbar false .bescheid 2 5 = some false ∧ vstgAnwendbar false .bescheid 2 4 = some true ∧ vstgAnwendbar false .bescheid 1 5 = some true ∧
    vstgAnwendbar false .bescheid 3 5 = some true ∧ vstgAnwendbar false .zwangsgewalt 2 5 = some false ∧
    vstgAnwendbar false .zwangsgewalt 1 1 = some true ∧ vstgAnwendbar false .zwangsgewalt 2 4 = some true ∧ vstgAnwendbar false .zwangsgewalt 1 5 = some true ∧ vstgAnwendbar false .verhalten 1 1 = none ∧ vstgAnwendbar false .verhalten 2 5 = none ∧
    vstgAnwendbar true .bescheid 1 1 = none ∧ vstgAnwendbar true .zwangsgewalt 2 5 = none := by
  decide

/-! ## § 38a VwGVG: Dolmetscher und Übersetzer -/

/-- § 38a Abs 1 Satz 1 VwGVG: Ist ein Beschuldigter der deutschen Sprache nicht hinreichend kundig, gehörlos oder hochgradig hör- oder
    sprachbehindert, hat er das Recht auf Beiziehung eines Dolmetschers. Jedes der drei Merkmale genügt (Wertungen des Aufrufers).
    @key p38a/abs1/satz1 -/
def dolmetscherRecht (nichtHinreichendKundig gehoerlos hochgradigBehindert : Wertung) : Wertung :=
  Wertung.oder nichtHinreichendKundig (Wertung.oder gehoerlos hochgradigBehindert)

/-- **Satz (Beispiele, alle Ausgänge):** Jedes Merkmal einzeln genügt; ohne Merkmal kein Recht; offene Merkmale lassen es offen, ein
    feststehendes schlägt sie. -/
theorem dolmetscherRecht_beispiele :
    dolmetscherRecht .ja .nein .nein = .ja ∧ dolmetscherRecht .nein .ja .nein = .ja ∧ dolmetscherRecht .nein .nein .ja = .ja ∧
    dolmetscherRecht .nein .nein .nein = .nein ∧ dolmetscherRecht .offen .nein .nein = .offen ∧
    dolmetscherRecht .offen .ja .offen = .ja := by
  decide

/-- Anlässe, bei denen der Dolmetscher beizuziehen ist (§ 38a Abs 1 Satz 2). -/
inductive Anlass where
  /-- Beweisaufnahmen, an denen der Beschuldigte teilnimmt. -/
  | beweisaufnahmeMitTeilnahme
  /-- Verhandlungen. -/
  | verhandlung
  /-- Der Kontakt mit dem Verteidiger: nur auf Verlangen (`aufVerlangen`) und wenn er in unmittelbarem Zusammenhang mit einer Verhandlung oder
      sonstigen Amtshandlung steht, an der der Beschuldigte teilnimmt (`zusammenhang`). -/
  | kontaktMitVerteidiger (aufVerlangen zusammenhang : Bool)
  deriving DecidableEq, Repr

/-- § 38a Abs 1 Satz 2 VwGVG: Das Recht gilt insbesondere für Beweisaufnahmen, an denen der Beschuldigte teilnimmt, für Verhandlungen und auf
    Verlangen auch für den Kontakt des Beschuldigten mit seinem Verteidiger, sofern dies in unmittelbarem Zusammenhang mit einer Verhandlung
    oder sonstigen Amtshandlung steht und im Interesse einer zweckentsprechenden Verteidigung erforderlich ist (Wertung).
    @key p38a/abs1/satz2 -/
def dolmetscherFuer (recht erforderlichFuerVerteidigung : Wertung) : Anlass → Wertung
  | .beweisaufnahmeMitTeilnahme => recht
  | .verhandlung => recht
  | .kontaktMitVerteidiger v z =>
      Wertung.und recht (Wertung.und (Wertung.ofBool (v && z)) erforderlichFuerVerteidigung)

/-- **Satz (Kontakt mit dem Verteidiger, beidseitig):** Verlangen, Zusammenhang und Erforderlichkeit müssen zusammentreffen; fehlt eines
    feststehend, ist das Recht für diesen Anlass nicht gegeben, auch bei offener Erforderlichkeit. Für Beweisaufnahmen und Verhandlungen
    genügt das Recht nach Satz 1. -/
theorem kontakt_beispiele :
    dolmetscherFuer .ja .ja (.kontaktMitVerteidiger true true) = .ja ∧
    dolmetscherFuer .ja .ja (.kontaktMitVerteidiger false true) = .nein ∧
    dolmetscherFuer .ja .ja (.kontaktMitVerteidiger true false) = .nein ∧
    dolmetscherFuer .ja .nein (.kontaktMitVerteidiger true true) = .nein ∧
    dolmetscherFuer .ja .offen (.kontaktMitVerteidiger true true) = .offen ∧
    dolmetscherFuer .ja .offen (.kontaktMitVerteidiger false true) = .nein ∧
    dolmetscherFuer .ja .nein .verhandlung = .ja ∧ dolmetscherFuer .ja .nein .beweisaufnahmeMitTeilnahme = .ja ∧
    dolmetscherFuer .nein .ja .verhandlung = .nein ∧ dolmetscherFuer .offen .ja .beweisaufnahmeMitTeilnahme = .offen := by
  decide

/-- § 38a Abs 2 VwGVG: Können Dolmetschleistungen für die Sprache, die für den Beschuldigten verständlich ist, nicht binnen angemessener Zeit zur
    Verfügung gestellt werden und ist das persönliche Erscheinen des Dolmetschers für die Gewährleistung eines fairen Verfahrens nicht
    erforderlich (beides Wertungen), kann die Dolmetschleistung nach Maßgabe der technischen Möglichkeiten des Verwaltungsgerichts unter
    Verwendung technischer Einrichtungen zur Wort- und Bildübertragung erbracht werden.
    @key p38a/abs2 -/
def uebertragungMoeglich (nichtBinnenAngemessenerZeit persoenlichesErscheinenNichtErforderlich : Wertung)
    (technischMoeglich : Bool) : Wertung :=
  Wertung.und (Wertung.und nichtBinnenAngemessenerZeit persoenlichesErscheinenNichtErforderlich) (Wertung.ofBool technischMoeglich)

/-- **Satz (Beispiele, beidseitig):** Alle drei Voraussetzungen; fehlt die Technik, ist es ausgeschlossen, auch wenn die Wertungen offen sind. -/
theorem video_beispiele :
    uebertragungMoeglich .ja .ja true = .ja ∧ uebertragungMoeglich .ja .ja false = .nein ∧
    uebertragungMoeglich .nein .ja true = .nein ∧ uebertragungMoeglich .ja .nein true = .nein ∧
    uebertragungMoeglich .offen .ja true = .offen ∧ uebertragungMoeglich .offen .offen false = .nein := by
  decide

/-- Die Aktenstücke, deren Übersetzung § 38a Abs 3 regelt. -/
inductive Aktenstueck where
  /-- Die zur Beschwerde erstatteten Äußerungen. -/
  | aeusserungenZurBeschwerde
  /-- Die schriftliche Ausfertigung des Erkenntnisses. -/
  | ausfertigungDesErkenntnisses
  /-- Eine gegen das Erkenntnis von einer anderen Partei als dem Beschuldigten erhobene Revision. -/
  | revisionAndererPartei
  /-- Jedes andere Aktenstück. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 38a Abs 3 Satz 2 VwGVG: Als wesentlich gelten insbesondere die zur Beschwerde erstatteten Äußerungen, die schriftliche Ausfertigung des
    Erkenntnisses und eine gegen das Erkenntnis von einer anderen Partei als dem Beschuldigten erhobene Revision. Die Aufzählung ist nicht
    abschließend; für andere Aktenstücke sagt Satz 2 nichts (`none`).
    @key p38a/abs3/satz2 -/
def wesentlich : Aktenstueck → Option Bool
  | .aeusserungenZurBeschwerde => some true
  | .ausfertigungDesErkenntnisses => some true
  | .revisionAndererPartei => some true
  | .sonstiges => none

/-- **Satz (Beispiele, beidseitig):** Die drei genannten Aktenstücke sind wesentlich; über jedes andere sagt Satz 2 nichts, es ist nicht
    „unwesentlich“. -/
theorem wesentlich_beispiele :
    wesentlich .aeusserungenZurBeschwerde = some true ∧ wesentlich .ausfertigungDesErkenntnisses = some true ∧
    wesentlich .revisionAndererPartei = some true ∧ wesentlich .sonstiges = none := by
  decide

/-- § 38a Abs 3 Satz 1 und 3 VwGVG: Soweit zur Wahrung der Verteidigungsrechte und eines fairen Verfahrens erforderlich (Wertung), hat ein der
    deutschen Sprache nicht hinreichend kundiger Beschuldigter das Recht auf schriftliche Übersetzung der wesentlichen Aktenstücke; auf
    Antrag sind weitere konkret bezeichnete Aktenstücke zu übersetzen, soweit die Erforderlichkeit hinreichend begründet wird oder
    offenkundig ist (Wertung).
    @key p38a/abs3/satz1
    @key p38a/abs3/satz3 -/
def uebersetzungsrecht (nichtHinreichendKundig erforderlichFuerFaires : Wertung) (a : Aktenstueck) (antragAufWeiteres : Bool)
    (begruendetOderOffenkundig : Wertung) : Wertung :=
  match wesentlich a with
  | some true => Wertung.und nichtHinreichendKundig erforderlichFuerFaires
  | _ =>
    -- Ob ein anderes Aktenstück wesentlich ist, sagt Satz 2 nicht (nicht abschließend): Satz 1 bleibt offen, Satz 3 gilt auf Antrag.
    Wertung.oder (Wertung.und (Wertung.und nichtHinreichendKundig (Wertung.ofBool antragAufWeiteres)) begruendetOderOffenkundig)
      (Wertung.und nichtHinreichendKundig (Wertung.und Wertung.offen erforderlichFuerFaires))

/-- **Satz (Beispiele, beidseitig):** Wesentliche Aktenstücke: ohne Antrag, wenn erforderlich; andere Aktenstücke auf Antrag und bei hinreichender
    Begründung, ohne Antrag oder ohne Begründung bleibt offen, ob sie wesentlich sind (Satz 2 ist nicht abschließend); ein der Sprache kundiger
    Beschuldigter hat das Recht nicht. -/
theorem uebersetzung_beispiele :
    uebersetzungsrecht .ja .ja .ausfertigungDesErkenntnisses false .nein = .ja ∧
    uebersetzungsrecht .ja .nein .ausfertigungDesErkenntnisses false .ja = .nein ∧
    uebersetzungsrecht .ja .offen .revisionAndererPartei false .nein = .offen ∧
    uebersetzungsrecht .nein .ja .ausfertigungDesErkenntnisses false .ja = .nein ∧
    uebersetzungsrecht .ja .ja .sonstiges true .ja = .ja ∧ uebersetzungsrecht .ja .ja .sonstiges false .ja = .offen ∧
    uebersetzungsrecht .ja .ja .sonstiges true .nein = .offen ∧ uebersetzungsrecht .ja .ja .sonstiges true .offen = .offen ∧
    uebersetzungsrecht .ja .nein .sonstiges false .nein = .nein ∧ uebersetzungsrecht .nein .ja .sonstiges true .ja = .nein := by
  decide

/-- Ersatz für die schriftliche Übersetzung (§ 38a Abs 3 Satz 4). -/
inductive Ersatzform where
  /-- Auszugsweise Darstellung des wesentlichen Inhalts. -/
  | auszugsweiseDarstellung
  /-- Mündliche Übersetzung. -/
  | muendlicheUebersetzung
  /-- Mündliche Zusammenfassung (nur bei Vertretung durch einen Verteidiger). -/
  | muendlicheZusammenfassung
  deriving DecidableEq, Repr

/-- § 38a Abs 3 Satz 4 VwGVG: Die schriftliche Übersetzung kann durch auszugsweise Darstellung des wesentlichen Inhalts, durch mündliche
    Übersetzung oder, wenn der Beschuldigte durch einen Verteidiger vertreten ist, durch mündliche Zusammenfassung ersetzt werden, sofern
    dies einem fairen Verfahren nicht entgegensteht (Wertung).
    @key p38a/abs3/satz4 -/
def ersatzMoeglich (f : Ersatzform) (durchVerteidigerVertreten : Bool) (fairemVerfahrenEntgegen : Wertung) : Wertung :=
  Wertung.und
    (Wertung.ofBool (match f with | .muendlicheZusammenfassung => durchVerteidigerVertreten | _ => true))
    (Wertung.nicht fairemVerfahrenEntgegen)

/-- **Satz (Beispiele, beidseitig):** Auszug und mündliche Übersetzung brauchen keinen Verteidiger, die mündliche Zusammenfassung schon; steht
    ein faires Verfahren entgegen, ist jeder Ersatz ausgeschlossen. -/
theorem ersatz_beispiele :
    ersatzMoeglich .auszugsweiseDarstellung false .nein = .ja ∧ ersatzMoeglich .muendlicheUebersetzung false .nein = .ja ∧
    ersatzMoeglich .muendlicheZusammenfassung false .nein = .nein ∧ ersatzMoeglich .muendlicheZusammenfassung true .nein = .ja ∧
    ersatzMoeglich .auszugsweiseDarstellung false .ja = .nein ∧ ersatzMoeglich .muendlicheZusammenfassung true .ja = .nein ∧
    ersatzMoeglich .muendlicheUebersetzung false .offen = .offen ∧ ersatzMoeglich .muendlicheZusammenfassung false .offen = .nein := by
  decide

/-- § 38a Abs 4 Satz 1 und 2 VwGVG: Über sein Recht auf Beiziehung eines Dolmetschers und Übersetzers ist der Beschuldigte in einer für ihn
    verständlichen Sprache zu belehren; der Umstand der Belehrung ist schriftlich festzuhalten. Die Belehrung ist vollständig, wenn sie
    erfolgt ist, in verständlicher Sprache erfolgte und schriftlich festgehalten wurde.
    @key p38a/abs4/satz1
    @key p38a/abs4/satz2 -/
def belehrungVollstaendig (erfolgt inVerstaendlicherSprache schriftlichFestgehalten : Bool) : Bool :=
  erfolgt && inVerstaendlicherSprache && schriftlichFestgehalten

/-- **Satz (Beispiele, beidseitig):** Jede der drei Bedingungen ist nötig. -/
theorem belehrung_beispiele :
    belehrungVollstaendig true true true = true ∧ belehrungVollstaendig false true true = false ∧
    belehrungVollstaendig true false true = false ∧ belehrungVollstaendig true true false = false := by
  decide

/-- § 38a Abs 5 Satz 1 VwGVG: Ein Verzicht des Beschuldigten auf schriftliche Übersetzung ist nur zulässig, wenn er zuvor über sein Recht und die
    Folgen des Verzichts in einer für ihn verständlichen Sprache belehrt wurde. Das ist eine notwendige Voraussetzung; die sonstigen
    Voraussetzungen (Wertung) bleiben außerhalb.
    @key p38a/abs5/satz1 -/
def verzichtZulaessig (zuvorBelehrtInVerstaendlicherSprache : Bool) (sonstigeVoraussetzungen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool zuvorBelehrtInVerstaendlicherSprache) sonstigeVoraussetzungen

/-- § 38a Abs 5 Satz 2 VwGVG: Belehrung und Verzicht sind schriftlich festzuhalten.
    @key p38a/abs5/satz2 -/
def verzichtFestgehalten (belehrungSchriftlich verzichtSchriftlich : Bool) : Bool := belehrungSchriftlich && verzichtSchriftlich

/-- **Satz (Beispiele, beidseitig):** Ohne vorherige Belehrung ist der Verzicht unzulässig (auch bei offenen sonstigen Voraussetzungen); mit
    ihr hängt es von den übrigen Voraussetzungen ab; die Aufzeichnung braucht beides. -/
theorem verzicht_beispiele :
    verzichtZulaessig false .offen = .nein ∧ verzichtZulaessig true .offen = .offen ∧ verzichtZulaessig true .ja = .ja ∧
    verzichtZulaessig true .nein = .nein ∧ verzichtFestgehalten true true = true ∧ verzichtFestgehalten true false = false ∧
    verzichtFestgehalten false true = false := by
  decide

/-- § 38a Abs 6 VwGVG: Die Entscheidung über die Beiziehung eines Dolmetschers und Übersetzers erfolgt durch verfahrensleitenden Beschluss.
    @key p38a/abs6 -/
def dolmetscherEntscheidungsart : Entscheidungsart := .beschlussVerfahrensleitend

/-- **Satz (Folgerung aus § 38a Abs 6 und § 32 Abs 5 Satz 2):** Die Entscheidung über die Beiziehung ist ein verfahrensleitender Beschluss; auf
    solche Beschlüsse gilt § 32 (Wiederaufnahme) nicht (siehe `VwGVG/Wiederaufnahme.lean`). -/
theorem dolmetscherbeschluss_nicht_wiederaufnehmbar :
    dolmetscherEntscheidungsart = .beschlussVerfahrensleitend ∧
    AustrianLawLean.VwGVG.Wiederaufnahme.gilt32 dolmetscherEntscheidungsart = false := by
  decide

/-! ## § 39 VwGVG: Beschwerdeverzicht -/

/-- § 39 VwGVG: Der Beschuldigte kann während einer Anhaltung einen Beschwerdeverzicht (§ 7 Abs 2) nicht wirksam abgeben. Ein Verzicht
    zählt nur, wenn er nicht während der Anhaltung erklärt wurde.
    @key p39/t1 -/
def verzichtWirksam (verzichtErklaert waehrendAnhaltung : Bool) : Bool := verzichtErklaert && !waehrendAnhaltung

/-- Zulässigkeit der Beschwerde in der Verwaltungsstrafsache: wie `VwGVG.Beschwerde.zulaessigkeit`, aber ein Verzicht während der
    Anhaltung zählt nicht.
    @key p39/t1 -/
def zulaessigkeitStrafsache (k : Kalender) (art : Art) (verzichtErklaert waehrendAnhaltung : Bool) (beginn : Option Tag)
    (eingebracht : Tag) : Zulaessigkeit :=
  zulaessigkeit k art (verzichtWirksam verzichtErklaert waehrendAnhaltung) beginn eingebracht

/-- **Satz (Beispiele, alle Fälle):** Ein Verzicht außerhalb der Anhaltung schließt die Beschwerde aus; ein Verzicht während der Anhaltung
    ist unwirksam, die Beschwerde ist dann nach der Frist zulässig oder verspätet, als wäre nichts erklärt worden. -/
theorem verzicht_anhaltung_beispiele :
    verzichtWirksam true false = true ∧ verzichtWirksam true true = false ∧ verzichtWirksam false false = false ∧
    verzichtWirksam false true = false ∧
    zulaessigkeitStrafsache kalender2026 .bescheid true false (some (tagNr 2026 12 4)) (tagNr 2027 1 4) = .verzichtet ∧
    zulaessigkeitStrafsache kalender2026 .bescheid true true (some (tagNr 2026 12 4)) (tagNr 2027 1 4) = .zulaessig ∧
    zulaessigkeitStrafsache kalender2026 .bescheid true true (some (tagNr 2026 12 4)) (tagNr 2027 1 5) = .verspaetet := by
  decide

/-- **Satz:** Während der Anhaltung ändert der erklärte Verzicht nichts an der Zulässigkeit. -/
theorem verzicht_anhaltung_wirkungslos (k : Kalender) (art : Art) (beginn : Option Tag) (eingebracht : Tag) :
    zulaessigkeitStrafsache k art true true beginn eingebracht = zulaessigkeitStrafsache k art false true beginn eingebracht := by
  rfl

/-! ## § 40 VwGVG: Verfahrenshilfeverteidiger -/

/-- § 40 Abs 1 VwGVG: Ist ein Beschuldigter außerstande, die Kosten der Verteidigung ohne Beeinträchtigung des notwendigen Unterhalts zu
    bestreiten, hat das Verwaltungsgericht auf Antrag zu beschließen, dass ihm ein Verteidiger beigegeben wird, soweit dies im Interesse der
    Rechtspflege, vor allem einer zweckentsprechenden Verteidigung, erforderlich und auf Grund des Art 6 EMRK oder des Art 47 GRC geboten
    ist. Alle Merkmale müssen zusammentreffen (VwGH Ra 2024/09/0023, L01 für die ersten beiden).
    @key p40/abs1 -/
def verfahrenshilfeverteidiger (antrag : Bool) (ausserstande interesseDerRechtspflege geboten : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool antrag) (Wertung.und ausserstande (Wertung.und interesseDerRechtspflege geboten))

/-- **Satz (Beispiele, alle Ausgänge; VwGH Ra 2024/09/0023):** Antrag und alle Merkmale zusammen; fehlt eines feststehend (auch der Antrag), ist
    nicht beizugeben, auch bei offenen anderen; sind sie sonst offen, bleibt es offen. -/
theorem verfahrenshilfeverteidiger_beispiele :
    verfahrenshilfeverteidiger true .ja .ja .ja = .ja ∧ verfahrenshilfeverteidiger false .ja .ja .ja = .nein ∧
    verfahrenshilfeverteidiger true .nein .ja .ja = .nein ∧ verfahrenshilfeverteidiger true .ja .nein .ja = .nein ∧
    verfahrenshilfeverteidiger true .ja .ja .nein = .nein ∧ verfahrenshilfeverteidiger true .offen .nein .offen = .nein ∧
    verfahrenshilfeverteidiger true .ja .offen .ja = .offen ∧ verfahrenshilfeverteidiger false .offen .offen .offen = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man ein Merkmal, verfeinert sich das Ergebnis. -/
theorem verfahrenshilfeverteidiger_mono (antrag : Bool) {a a' b b' c c' : Wertung} (ha : Wertung.Verfeinert a a')
    (hb : Wertung.Verfeinert b b') (hc : Wertung.Verfeinert c c') :
    Wertung.Verfeinert (verfahrenshilfeverteidiger antrag a b c) (verfahrenshilfeverteidiger antrag a' b' c') :=
  Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono ha (Wertung.und_mono hb hc))

/-! ## § 41 VwGVG: Aufschiebende Wirkung -/

/-- § 41 VwGVG: Die aufschiebende Wirkung der Beschwerde kann nicht ausgeschlossen werden. In Verwaltungsstrafsachen hat die rechtzeitige und
    zulässige Beschwerde (gegen den Bescheid) also stets aufschiebende Wirkung nach § 13 Abs 1; die Möglichkeit der Behörde, sie nach § 13
    Abs 2 mit Bescheid auszuschließen, besteht hier nicht (der Ausschluss ist `false`).
    @key p41/t1 -/
def aufschiebendeWirkungStrafsache (z : Zulaessigkeit) : Option Bool :=
  aufschiebendeWirkung .bescheid z false

/-- **Satz (Beispiele, alle Ausgänge):** Die zulässige Beschwerde hat aufschiebende Wirkung, die verspätete, die verzichtete und die nicht
    zugestellte nicht. -/
theorem aufschiebend_wirkung_strafsache_beispiele :
    aufschiebendeWirkungStrafsache .zulaessig = some true ∧ aufschiebendeWirkungStrafsache .verspaetet = some false ∧
    aufschiebendeWirkungStrafsache .verzichtet = some false ∧ aufschiebendeWirkungStrafsache .nichtZugestellt = some false := by
  decide

/-- **Satz (Unterschied zu § 13 Abs 2):** Hat die Behörde die aufschiebende Wirkung nach § 13 Abs 2 mit Bescheid ausgeschlossen, hat die zulässige
    Beschwerde keine; in der Verwaltungsstrafsache ist das nach § 41 nicht möglich, sie hat sie dann. -/
theorem ausschluss_unterschied :
    aufschiebendeWirkung .bescheid .zulaessig true = some false ∧ aufschiebendeWirkungStrafsache .zulaessig = some true := by
  decide

/-! ## § 42 VwGVG: Verbot der Verhängung einer höheren Strafe -/

/-- Eine verhängte Strafe nach ihren Bestandteilen: Geldstrafe in Cent, Freiheitsstrafe und Ersatzfreiheitsstrafe in Tagen. -/
structure Strafmass where
  /-- Die Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Die Freiheitsstrafe in Tagen. -/
  freiheitsTage : Nat
  /-- Die Ersatzfreiheitsstrafe in Tagen. -/
  ersatzFreiheitsTage : Nat
  deriving DecidableEq, Repr

/-- Ist die neue Strafe in irgendeinem Bestandteil höher als die alte? (VwGH Ro 2024/04/0035, J06: verboten ist jede Erhöhung einer Geldstrafe
    oder auch nur einer Ersatzfreiheitsstrafe; für die Freiheitsstrafe Analogie.) -/
def hoehereStrafe (neu alt : Strafmass) : Bool :=
  decide (alt.geldCent < neu.geldCent) || decide (alt.freiheitsTage < neu.freiheitsTage) ||
    decide (alt.ersatzFreiheitsTage < neu.ersatzFreiheitsTage)

/-- § 42 VwGVG: Auf Grund einer vom Beschuldigten oder zu seinen Gunsten erhobenen Beschwerde darf in einem Erkenntnis oder in einer
    Beschwerdevorentscheidung keine höhere Strafe verhängt werden als im angefochtenen Bescheid. Das Ergebnis sagt, ob die neue Strafe
    gegen das Verbot verstößt; ist die Beschwerde nicht vom Beschuldigten oder zu seinen Gunsten erhoben, sagt § 42 nichts (`none`).
    @key p42/t1 -/
def verstossGegenVerbot (zuGunstenDesBeschuldigten : Bool) (neu alt : Strafmass) : Option Bool :=
  if zuGunstenDesBeschuldigten then some (hoehereStrafe neu alt) else none

/-- **Satz (Grenzfälle, beidseitig; VwGH Ro 2024/04/0035):** Die gleiche, eine niedrigere Strafe sind erlaubt; jede Erhöhung eines Bestandteils
    (Geld, Freiheit, Ersatzfreiheit) ist verboten, auch wenn ein anderer sinkt; bei Beschwerde zu Lasten des Beschuldigten sagt § 42 nichts. -/
theorem reformatio_beispiele :
    verstossGegenVerbot true ⟨10000, 3, 5⟩ ⟨10000, 3, 5⟩ = some false ∧ verstossGegenVerbot true ⟨9999, 3, 5⟩ ⟨10000, 3, 5⟩ = some false ∧
    verstossGegenVerbot true ⟨10001, 3, 5⟩ ⟨10000, 3, 5⟩ = some true ∧ verstossGegenVerbot true ⟨10000, 4, 5⟩ ⟨10000, 3, 5⟩ = some true ∧
    verstossGegenVerbot true ⟨10000, 3, 6⟩ ⟨10000, 3, 5⟩ = some true ∧ verstossGegenVerbot true ⟨5000, 3, 6⟩ ⟨10000, 3, 5⟩ = some true ∧
    verstossGegenVerbot false ⟨20000, 9, 9⟩ ⟨10000, 3, 5⟩ = none := by
  decide

/-- **Satz:** Die gleiche Strafe ist nie höher. -/
theorem gleiche_strafe_nie_hoeher (s : Strafmass) : hoehereStrafe s s = false := by
  simp [hoehereStrafe]

/-! ## § 49 VwGVG: Gebühren der Beteiligten -/

/-- Wer im Verfahren auftritt, soweit § 49 es braucht. -/
inductive Person where
  /-- Ein Beteiligter. -/
  | beteiligter
  /-- Jede andere Person (Zeugen, Sachverständige, Dolmetscher). -/
  | andere
  deriving DecidableEq, Repr

/-- § 49 VwGVG: § 26 (Gebühren) gilt nicht für Beteiligte. Für andere Personen sagt § 49 nichts (`none`), nicht „gilt“.
    @key p49/t1 -/
def gilt26 : Person → Option Bool
  | .beteiligter => some false
  | .andere => none

/-- **Satz (beidseitig):** Beteiligte haben keinen Gebührenanspruch nach § 26; für alle anderen sagt § 49 nichts. -/
theorem gebuehren_beispiele : gilt26 .beteiligter = some false ∧ gilt26 .andere = none := by
  decide

/-! ## § 50 VwGVG: Erkenntnisse -/

/-- Wie das Verwaltungsgericht über die Beschwerde befindet. -/
inductive Vorgehen where
  /-- Die Beschwerde ist zurückzuweisen. -/
  | zurueckweisen
  /-- Das Verfahren ist einzustellen. -/
  | einstellen
  /-- Das Verwaltungsgericht entscheidet in der Sache selbst. -/
  | inDerSache
  deriving DecidableEq, Repr

/-- § 50 Abs 1 VwGVG: Sofern die Beschwerde nicht zurückzuweisen oder das Verfahren einzustellen ist, hat das Verwaltungsgericht über
    Beschwerden gemäß Art 130 Abs 1 Z 1 B-VG in der Sache selbst zu entscheiden. Treffen beide Ausschlussgründe zugleich zu, sagt der Text
    nicht, was vorgeht (`none`).
    @key p50/abs1 -/
def vorgehen (zurueckzuweisen einzustellen : Bool) : Option Vorgehen :=
  match zurueckzuweisen, einzustellen with
  | true, false => some .zurueckweisen
  | false, true => some .einstellen
  | false, false => some .inDerSache
  | true, true => none

/-- **Satz (Beispiele, alle Ausgänge):** Die Sachentscheidung ist der Regelfall, Zurückweisung und Einstellung gehen vor; treffen beide zu,
    sagt der Text nichts. -/
theorem entscheidung_beispiele :
    vorgehen false false = some .inDerSache ∧ vorgehen true false = some .zurueckweisen ∧ vorgehen false true = some .einstellen ∧
    vorgehen true true = none := by
  decide

/-- Zusätzliche Bestandteile der gekürzten Ausfertigung des Erkenntnisses (§ 50 Abs 2). -/
inductive Bestandteil where
  /-- Die als erwiesen angenommenen Tatsachen in gedrängter Darstellung (Z 1). -/
  | erwieseneTatsachen
  /-- Die für die Strafbemessung maßgebenden Umstände in Schlagworten (Z 1). -/
  | strafbemessungsumstaende
  /-- Eine gedrängte Darstellung der Gründe für die Einstellung nach § 45 Abs 1 VStG (Z 2). -/
  | einstellungsgruende
  deriving DecidableEq, Repr

/-- § 50 Abs 2 Z 1 und Z 2 VwGVG: Die gekürzte Ausfertigung hat überdies zu enthalten, im Fall der Verhängung einer Strafe die erwiesenen
    Tatsachen in gedrängter Darstellung sowie die für die Strafbemessung maßgebenden Umstände in Schlagworten, im Fall des § 45 Abs 1 VStG
    eine gedrängte Darstellung der maßgebenden Gründe.
    @key p50/abs2/z1
    @key p50/abs2/z2 -/
def ausfertigungBestandteile (strafeVerhaengt einstellungNach45Abs1VStG : Bool) : List Bestandteil :=
  (if strafeVerhaengt then [Bestandteil.erwieseneTatsachen, Bestandteil.strafbemessungsumstaende] else []) ++
    (if einstellungNach45Abs1VStG then [Bestandteil.einstellungsgruende] else [])

/-- **Satz (Beispiele, alle Fälle):** Bei einer Strafe die zwei Bestandteile der Z 1, bei Einstellung nach § 45 Abs 1 VStG der der Z 2, sonst
    nichts zusätzlich. -/
theorem ausfertigung_beispiele :
    ausfertigungBestandteile true false = [.erwieseneTatsachen, .strafbemessungsumstaende] ∧
    ausfertigungBestandteile false true = [.einstellungsgruende] ∧ ausfertigungBestandteile false false = [] ∧
    ausfertigungBestandteile true true = [.erwieseneTatsachen, .strafbemessungsumstaende, .einstellungsgruende] := by
  decide

/-- § 50 Abs 3 VwGVG: Jedes Erkenntnis hat einen Hinweis auf die Voraussetzungen für die Bewilligung der Verfahrenshilfe im Verfahren vor dem
    Verfassungsgerichtshof und im Verfahren vor dem Verwaltungsgerichtshof zu enthalten. Für Beschlüsse sagt der Text nichts (`none`).
    @key p50/abs3 -/
def hinweisVerfahrenshilfe : Entscheidungsart → Option Bool
  | .erkenntnis => some true
  | .beschlussErledigend => none
  | .beschlussVerfahrensleitend => none

/-- **Satz (beidseitig):** Jedes Erkenntnis braucht den Hinweis; ob Beschlüsse ihn brauchen, sagt § 50 Abs 3 nicht. -/
theorem hinweis_beispiele :
    hinweisVerfahrenshilfe .erkenntnis = some true ∧ hinweisVerfahrenshilfe .beschlussErledigend = none ∧
    hinweisVerfahrenshilfe .beschlussVerfahrensleitend = none := by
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

end AustrianLawLean.VwGVG.Strafsachen
