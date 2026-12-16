import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wirkungsbereich und Bestellung: Vorsorgevollmacht, gewählte und gerichtliche Erwachsenenvertretung (§§ 261, 265, 272, 273, 274 Abs 4, 275 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Sechstes Hauptstück: § 261 (`NOR40193067`, „Wirkungsbereich“ der Vorsorgevollmacht), § 265 (`NOR40193071`, „Wirkungsbereich“ der gewählten Erwachsenenvertretung), § 272 (`NOR40193027`, „Wirkungsbereich“ der gerichtlichen Erwachsenenvertretung), § 273 (`NOR40193028`, „Auswahl und Bestellung“), § 274 (`NOR40269689`, in der Fassung bis 31. 12. 2028; Abs 5 aufgehoben durch BGBl I Nr 25/2025) und § 275 (`NOR40269690`, Fassung vom 1. 7. 2025 bis 31. 12. 2028). Für § 275 gilt vor dem 1. 7. 2025 und ab dem 1. 1. 2029 ein anderer Wortlaut (`NOR40193030`, ab 2029 `NOR40272241`, mit § 274 Abs 5 `NOR40272240`); beide Fassungen sind hier abgebildet. Die Vertretungsarten und die Folge der Kandidaten nach § 274 Abs 1 bis 4 (`bestellung`) stehen in `ABGB.Erwachsenenschutz`; die Voraussetzungen der Tätigkeit des Erwachsenenvertreters in `ABGB.ErwachsenenvertretungGrundsaetze`; die Pflichten in `ABGB.ErwachsenenvertreterPflichten`; die Entschädigung in `ABGB.ErwachsenenvertreterEntschaedigung`.

Zitate:
* **§ 261 ABGB:** „Die Vorsorgevollmacht kann für einzelne Angelegenheiten oder für Arten von Angelegenheiten erteilt werden.“
* **§ 265 ABGB (Abs 2 bis 4):** „(2) Die Vereinbarung über die gewählte Erwachsenenvertretung kann – ausgenommen die Vertretung vor Gericht – vorsehen, dass der Erwachsenenvertreter nur im Einvernehmen mit der vertretenen Person rechtswirksam Vertretungshandlungen vornehmen kann. Ebenso kann die Vereinbarung – ausgenommen die Vertretung vor Gericht – vorsehen, dass die vertretene Person selbst nur mit Genehmigung des Erwachsenenvertreters rechtswirksam Erklärungen abgeben kann. (3) Die Vertretungsbefugnisse können einzelne Angelegenheiten oder Arten von Angelegenheiten betreffen. (4) Die Übertragung der Angelegenheiten umfasst, soweit nichts anderes vereinbart ist, immer auch die Vertretung vor Gericht. In allen Fällen kann die Vertretungsbefugnis aber auch auf die Ausübung von Einsichts- und Auskunftsrechten beschränkt werden.“
* **§ 272 ABGB:** „(1) Ein gerichtlicher Erwachsenenvertreter darf nur für einzelne oder Arten von gegenwärtig zu besorgenden und bestimmt zu bezeichnenden Angelegenheiten bestellt werden. (2) Nach Erledigung der übertragenen Angelegenheit ist die gerichtliche Erwachsenenvertretung einzuschränken oder zu beenden. Darauf hat der Erwachsenenvertreter unverzüglich bei Gericht hinzuwirken.“
* **§ 273 ABGB:** „(1) Bei der Auswahl des gerichtlichen Erwachsenenvertreters ist auf die Bedürfnisse der volljährigen Person und deren Wünsche, die Eignung des Erwachsenenvertreters und auf die zu besorgenden Angelegenheiten Bedacht zu nehmen. (2) Eine Person, die das Gericht zum gerichtlichen Erwachsenenvertreter bestellen will, hat alle Umstände, die sie dafür ungeeignet erscheinen lassen, dem Gericht unverzüglich mitzuteilen. Treten solche Umstände nach der Bestellung ein, so hat sie diese ebenso unverzüglich offen zu legen. Unterlässt sie diese Mitteilung schuldhaft, so haftet sie für alle der volljährigen Person daraus entstehenden Nachteile.“
* **§ 274 Abs 4 ABGB:** „Ist auch die Bestellung eines Erwachsenenschutzvereins nicht möglich, so ist – nach Maßgabe des § 275 – ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) oder mit deren Zustimmung eine andere geeignete Person zu bestellen.“
* **§ 275 ABGB (Fassung 2025 bis 2028):** „(1) Ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) ist vor allem dann zum Erwachsenenvertreter zu bestellen, wenn die Besorgung der Angelegenheiten vorwiegend Rechtskenntnisse erfordert, ein Erwachsenenschutzverein (§ 1 ErwSchVG) vor allem dann, wenn sonst besondere Anforderungen mit der Erwachsenenvertretung verbunden sind. (2) Ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) kann die Übernahme einer gerichtlichen Erwachsenenvertretung ablehnen, wenn 1. er nachweist, dass ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter), der in der Liste von zur Übernahme von Vorsorgevollmachten und gerichtlichen Erwachsenenvertretungen besonders geeigneten Rechtsanwälten oder Notaren aufrecht eingetragen ist, mit der Übernahme der Erwachsenenvertretung einverstanden wäre oder 2. ihm diese unter Berücksichtigung seiner persönlichen, familiären, beruflichen und sonstigen Verhältnisse nicht zugemutet werden kann. Das wird bei mehr als fünf gerichtlichen Erwachsenenvertretungen vermutet.“
* **§ 275 ABGB (Fassung vor dem 1. 7. 2025 und ab dem 1. 1. 2029, `NOR40193030`, `NOR40272241`):** „Ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter), der nicht aufrecht in der Liste von zur Übernahme von Vorsorgevollmachten und gerichtlichen Erwachsenenvertretungen besonders geeigneten Rechtsanwälten oder Notaren eingetragen ist, kann die Übernahme einer gerichtlichen Erwachsenenvertretung nur ablehnen, wenn 1. die Besorgung der Angelegenheiten nicht vorwiegend Rechtskenntnisse erfordert, 2. er nachweist, dass ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter), der in der Liste von zur Übernahme von Vorsorgevollmachten und gerichtlichen Erwachsenenvertretungen besonders geeigneten Rechtsanwälten oder Notaren aufrecht eingetragen ist, mit der Übernahme der Erwachsenenvertretung einverstanden wäre oder 3. ihm diese unter Berücksichtigung seiner persönlichen, familiären, beruflichen und sonstigen Verhältnisse nicht zugemutet werden kann. Dies wird bei mehr als fünf gerichtlichen Erwachsenenvertretungen vermutet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Fassungsgrenzen des § 275 (Wechsel zwischen `NOR40193030` und `NOR40269690` am 1. 7. 2025, zu `NOR40272241` am 1. 1. 2029) sind am RIS mit Abfragen des Standes vom 30. 6. 2025, 1. 7. 2025, 31. 12. 2028 und 1. 1. 2029 geprüft.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 261 (2 Treffer), § 265 (4), § 272 (12, davon zehn gezeigt), § 273 (58, zehn gezeigt), § 274 (20, zehn gezeigt), § 275 (18, zehn gezeigt). Nur die gezeigten Treffer sind gelesen; Rechtssätze, die nur in den weiteren Treffern stehen könnten, sind nicht gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 261, OGH RS0143723** (`ECLI:AT:OGH0002:2026:RS0143723`): »Die Auslegung von Vorsorgevollmachten erfolgt nach den allgemeinen Auslegungsregeln für Willenserklärungen. Da es sich um eine einseitige, bloß berechtigende Willenserklärung handelt, ist die Willenstheorie anzuwenden.« Das gibt die Auslegungsregel für den Umfang einer erteilten Vorsorgevollmacht vor; das Modell nimmt den Umfang als Eingabe (`Umfang`).
* **§ 272 Abs 1, OGH RS0135427** (`ECLI:AT:OGH0002:2025:RS0135427`): »Ein Erwachsenenvertreter darf nur für Angelegenheiten bestellt werden, die aktuell oder in naher Zukunft zu besorgen sein werden.« (siehe Spannungen).
* **§ 272 Abs 2, OGH RS0132520** (`ECLI:AT:OGH0002:2019:RS0132520`): »Dass die gerichtliche Erwachsenenvertretung nach Erledigung der übertragenen Angelegenheit einzuschränken oder zu beenden ist (§ 272 Abs 2 Satz 1 ABGB), hat den Sinn, die – vom Willen der vertretenen Person – unabhängige Stellvertretung nur solange und so weitgehend wie unbedingt nötig aufrecht zu erhalten.« und **RS0132521** (`ECLI:AT:OGH0002:2019:RS0132521`): »Wurde der Erwachsenenvertreter mit der Besorgung einer Art von Angelegenheiten betraut reicht es für eine Aufrechterhaltung der Erwachsenenvertretung, dass die Art von Angelegenheiten als solche weiterhin den Erwachsenenvertreter erfordert.« Das RIS ordnet beide Rechtssätze ‚§ 272 Abs 2 Satz 1 idF vor dem 2.ErwSchG‘ zu; der im Rechtssatz angeführte Satz entspricht dem heutigen Wortlaut („nach Erledigung der übertragenen Angelegenheit … einzuschränken oder zu beenden“). Verwertet mit diesem Vorbehalt.
* **§ 273, OGH RS0132245** (`ECLI:AT:OGH0002:2018:RS0132245`): »Auch nach dem 2. Erwachsenenschutz-Gesetz besteht für den Betroffenen kein Recht auf freie Auswahl des gerichtlichen Erwachsenenvertreters. Maßgebend ist allein das Wohl des Betroffenen.« Die Normenkette des RIS nennt § 246 Abs 3 Z 2 und § 259 Abs 4, nicht § 273; der Rechtssatz betrifft aber die Auswahl nach § 273 Abs 1 und ist deshalb hier verwertet (ohne Modellierung, siehe „Nicht modelliert“).
* **§ 275 (Fassung mit drei Gründen), OGH RS0134776** (`ECLI:AT:OGH0002:2024:RS0134776`): »Ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) kann die Übernahme einer Erwachsenenvertretung nach § 275 Z 1 ABGB dann nicht ablehnen, wenn eine Angelegenheit des Betroffenen vorliegt oder zumindest konkret absehbar ist, die von einer Person ohne juristische Ausbildung nicht eigenständig erfüllt werden könnte. Die bloß abstrakte Möglichkeit, dass in Zukunft Prozesse und Verfahren anfallen oder Rechtskenntnisse künftig von Vorteil sein könnten, genügt nicht. Vielmehr müssen diese Angelegenheiten aktuell oder in naher Zukunft zu besorgen sein.« **RS0134777** (`ECLI:AT:OGH0002:2024:RS0134777`): »Rechtliche Fachkenntnisse für die Besorgung von Angelegenheiten eines Betroffenen werden in der Regel für die Vertretung vor Ämtern, Behörden und Gerichten (insbesondere zur Durchsetzung von Ansprüchen) oder für den Abschluss komplizierter Verträge erforderlich sein.« **RS0133167** (`ECLI:AT:OGH0002:2020:RS0133167`): »Bei Vorliegen der Voraussetzungen des § 275 Z 2 ABGB hat das Gericht nicht eigenständig zu prüfen, ob die in die Liste von zur Übernahme von gerichtlichen Erwachsenenvertretungen besonders geeigneten Rechtsanwälten bzw Notaren eingetragene Person tatsächlich diese besondere Eignung aufweist. Das Gericht ist auch nicht verpflichtet, diesen „Ersatzmann“ zu bestellen.« Alle drei beziehen sich auf die Fassung mit den Ziffern 1 bis 3, nicht auf die vom 1. 7. 2025 bis 31. 12. 2028 geltende (siehe Spannungen).
* **Nicht verwertet:** zu § 261 **RS0105982** (Schlussrechnung des Vormunds, Zählung vor 2013); zu § 265 alle vier Treffer (**RS0048944**, **RS0105209**, **RS0048945**, **RS0048939**, Haftung des Vormundschaftsgerichts, Rechtslage vor 2013); zu § 272 **RS0106744**, **RS0048925**, **RS0113804**, **RS0049211**, **RS0123214**, **RS0007713**, **RS0086871** (Sachwalter, Tod des Pflegebefohlenen, Firmenbuchgericht und Kuratoren, alte Zählung); zu §§ 273 bis 275 **RS0049104**, **RS0048982**, **RS0118046**, **RS0106166**, **RS0049003**, **RS0072687**, **RS0087091**, **RS0117452**, **RS0049109**, **RS0087131**, **RS0123440**, **RS0006548**, **RS0123572**, **RS0123296**, **RS0048950**, **RS0124000**, **RS0049117**, **RS0118993**, **RS0110987**, **RS0131748**, **RS0131749**, **RS0081747**, **RS0130542**, **RS0126077** (Sachwalter und Sachwalterschaft nach der Zählung vor dem Zweiten Erwachsenenschutz-Gesetz, Kinder- und Vormundschaftsrecht der Zählung vor 2013, einstweilige Verfügungen nach der EO; zu den Sachwalter-Rechtssätzen mit der Zuordnung „idF 2. ErwSchG“ beziehen sich die Texte auf den Sachwalter und werden nicht auf den Erwachsenenvertreter übertragen).

## Spannungen

### § 272 Abs 1: „gegenwärtig“ umfasst nach der Rechtsprechung die nahe Zukunft
**Art:** Ergänzung

**Wortlaut:** § 272 Abs 1 „Ein gerichtlicher Erwachsenenvertreter darf nur für einzelne oder Arten von gegenwärtig zu besorgenden und bestimmt zu bezeichnenden Angelegenheiten bestellt werden.“ (`NOR40193027`)

**Rechtsprechung:** OGH RS0135427 (`ECLI:AT:OGH0002:2025:RS0135427`): »Ein Erwachsenenvertreter darf nur für Angelegenheiten bestellt werden, die aktuell oder in naher Zukunft zu besorgen sein werden.«

**Modell:** `bestellungZulaessig272` hat zwei Lesarten (`LesartGegenwaertig`): Nach dem Wortlaut genügt nur der aktuell zu besorgende Fall, nach der Rechtsprechung auch der in naher Zukunft zu besorgende. Sie gehen genau bei Angelegenheiten in naher Zukunft auseinander (`lesarten_gegenwaertig_weichen_ab_gdw`); ferne Angelegenheiten sind in beiden Lesarten ausgeschlossen (`ferne_nie_zulaessig`).

### § 272 Abs 2: Bei einer Art von Angelegenheiten zählt der fortdauernde Bedarf
**Art:** Ergänzung

**Wortlaut:** § 272 Abs 2 „Nach Erledigung der übertragenen Angelegenheit ist die gerichtliche Erwachsenenvertretung einzuschränken oder zu beenden.“ (`NOR40193027`)

**Rechtsprechung:** OGH RS0132521 (`ECLI:AT:OGH0002:2019:RS0132521`): »Wurde der Erwachsenenvertreter mit der Besorgung einer Art von Angelegenheiten betraut reicht es für eine Aufrechterhaltung der Erwachsenenvertretung, dass die Art von Angelegenheiten als solche weiterhin den Erwachsenenvertreter erfordert.« (Vorbehalt zur Fassung: siehe Rechtsprechung.)

**Modell:** `beendigungGeboten` nimmt für die Einzelangelegenheit das Erledigtsein, für die Art von Angelegenheiten nach der Rechtsprechung den fortbestehenden Bedarf. Der Wortlaut allein (Erledigung) und die Rechtsprechung (Bedarf) gehen bei einer Art von Angelegenheiten auseinander, sobald Erledigung und Bedarf nicht entgegengesetzt sind (`lesarten_beendigung_weichen_ab_gdw`).

### § 275: Rechtssätze zur Ablehnung betreffen die Fassung mit drei Gründen, nicht die geltende
**Art:** Novelle

**Wortlaut:** § 275 Abs 2 (Fassung vom 1. 7. 2025 bis 31. 12. 2028, `NOR40269690`) nennt als Ablehnungsgründe nur den Nachweis über einen einverstandenen Listenvertreter (Z 1) und die Unzumutbarkeit (Z 2). Die Fassung davor und ab 2029 (`NOR40193030`, `NOR40272241`) hat zusätzlich als Z 1 „die Besorgung der Angelegenheiten nicht vorwiegend Rechtskenntnisse erfordert“ und beschränkt das Ablehnungsrecht auf Notare und Rechtsanwälte, die „nicht aufrecht in der Liste“ stehen; der Inhalt des früheren Z 1 steht in der geltenden Fassung in § 275 Abs 1 als Soll-Vorschrift („vor allem dann“), ab 2029 in § 274 Abs 5 (`NOR40272240`).

**Rechtsprechung:** OGH RS0134776 und RS0134777 (zu „§ 275 Z 1“, nur Rechtskenntnisse) und RS0133167 (zu „§ 275 Z 2“, Liste); die Normenketten des RIS nennen die Ziffern der Fassung mit drei Gründen.

**Modell:** `kannAblehnen` rechnet nach beiden Fassungen (`Fassung275`, gewählt über `fassung275` aus dem Datum). Sie gehen auseinander, etwa wenn die Besorgung nicht vorwiegend Rechtskenntnisse erfordert (`fassungen_weichen_ab`); in der geltenden Fassung hat dieser Umstand keine Wirkung auf das Ablehnungsrecht (`rechtskenntnisse_nur_in_dreigruende_fassung`). Ob die Rechtssätze zu Z 1 der früheren Fassung für die Auslegung von § 275 Abs 1 geltender Fassung („vor allem“) herangezogen werden, sagt keine der gelesenen Entscheidungen; das Modell nimmt sie nicht auf.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 261 und § 265 Abs 3 nennen „einzelne Angelegenheiten oder Arten von Angelegenheiten“; ob eine Vollmacht für alle Angelegenheiten zulässig ist, sagt der Wortlaut nicht. Das Modell gibt dafür `offen` (`umfangZulaessig`, `nur_alle_offen`).
* § 265 Abs 4 Satz 1 „soweit nichts anderes vereinbart ist“ und Satz 2 „In allen Fällen kann die Vertretungsbefugnis … beschränkt werden“: Das Modell liest beides als Ausschluss der Vertretung vor Gericht (`umfasstGerichtsvertretung`).
* § 273 Abs 2 Satz 3 nennt „alle … daraus entstehenden Nachteile“, ohne eine Mäßigung zu erwähnen; das Modell führt die Haftung nur dem Grund nach (`haftet273`).
* § 275 Abs 2 Satz 2 „Das wird bei mehr als fünf gerichtlichen Erwachsenenvertretungen vermutet“: Das Modell liest sie als widerlegliche Vermutung der Unzumutbarkeit (`unzumutbarMitVermutung`); dass sie widerleglich ist, sagt der Wortlaut nicht ausdrücklich.
* § 274 Abs 4: ‚nach Maßgabe des § 275 ein Notar … oder mit deren Zustimmung eine andere geeignete Person‘: Die Zustimmung bezieht sich nach der Satzstellung auf die andere Person, nicht auf Notare und Rechtsanwälte (`bestellbar274Abs4`).

## Befunde

* **§ 261, § 265 Abs 3: Einzelne Angelegenheiten und Arten von Angelegenheiten sind zulässig, „alle Angelegenheiten“ ist nicht geregelt (`umfangZulaessig`, `nur_alle_offen`).**
* **§ 265 Abs 2, 4: Ein Einvernehmens- oder Genehmigungsvorbehalt ist bei der Vertretung vor Gericht ausgeschlossen (`vorbehaltZulaessig`, `kein_vorbehalt_vor_gericht`); die Übertragung umfasst die Vertretung vor Gericht, außer anderes ist vereinbart oder die Befugnis ist auf Einsicht und Auskunft beschränkt (`umfasstGerichtsvertretung`, `gericht_umfasst_gdw`).**
* **§ 272: Bestellung nur für gegenwärtig zu besorgende, bestimmt bezeichnete Angelegenheiten, nach der Rechtsprechung auch in naher Zukunft (`bestellungZulaessig272`, `lesarten_gegenwaertig_weichen_ab_gdw`, `ferne_nie_zulaessig`, `unbestimmt_nie_zulaessig`); Beendigung oder Einschränkung nach Erledigung, bei einer Art von Angelegenheiten nach dem fortbestehenden Bedarf (`beendigungGeboten`, `lesarten_beendigung_weichen_ab_gdw`, `einzelangelegenheit_lesarten_gleich`).**
* **§ 273 Abs 2: Haftung für alle Nachteile aus der schuldhaft unterlassenen Mitteilung ungeeigneter Umstände (`haftet273`, `haftung273_gdw`, `mitteilung_keine_haftung`, `ohne_nachteil_keine_haftung`).**
* **§ 274 Abs 4: Notare und Rechtsanwälte brauchen keine Zustimmung, aber können nach § 275 ablehnen; eine andere geeignete Person nur mit Zustimmung (`bestellbar274Abs4`, `notar_zustimmung_unerheblich`, `andere_gdw_zustimmung`).**
* **§ 275 Abs 2: Zwei Fassungen: seit 1. 7. 2025 bis 31. 12. 2028 nur Listennachweis und Unzumutbarkeit (mit Vermutung ab dem sechsten Verfahren), sonst drei Gründe für Nichtlistenmitglieder (`fassung275`, `fassung_grenzen`, `kannAblehnen`, `neue_fassung_gdw`, `vermutung_grenze`, `rechtskenntnisse_nur_in_dreigruende_fassung`, `listenmitglied_alt_nicht_geregelt`, `fassungen_weichen_ab`).**

**Annahmen:** (1) Wertungen (Erledigung einer Art von Angelegenheiten, fortbestehender Bedarf, Unzumutbarkeit, Besorgung vorwiegend Rechtskenntnisse, ungeeignete Umstände, Verschulden, Bestimmtheit der Bezeichnung) sind `Wertung`, nie vorbelegt. (2) „Aktuell“, „nahe Zukunft“ und „ferne“ sind Eingaben, die das Gericht festlegt. (3) Die Fassungsgrenzen des § 275 sind nach dem RIS gesetzt (1. 7. 2025 und 1. 1. 2029), das Übergangsrecht (§ 1503 Abs 27) ist nicht modelliert. (4) Eine „widerlegliche“ Vermutung ergibt: offen wird zu „unzumutbar“; ein feststehendes „zumutbar“ bleibt (`unzumutbarMitVermutung`).

## Nicht modelliert

* § 261: Die Auslegung des Umfangs einer Vollmacht im Einzelnen (Willenstheorie, RS0143723). § 265 Abs 1: Der Inhalt der Vereinbarung (§ 1002 ABGB). § 265 Abs 2: Die Rechtsfolgen eines Vorbehalts im Einzelnen (siehe `ABGB.Erwachsenenschutz`).
* § 272: Das Verfahren der Beendigung und Einschränkung (AußStrG).
* § 273 Abs 1: Die Abwägung der Bedürfnisse, Wünsche, Eignung und Angelegenheiten; nach RS0132245 hat die Person kein Recht auf freie Auswahl, maßgebend allein das Wohl. Das Modell gibt dafür keine Rechnung, weil der Wortlaut („Bedacht zu nehmen“) und der Rechtssatz („allein das Wohl“) nur eine Abwägung nennen, kein Rechenverfahren.
* § 274 Abs 1 bis 3 und die Folge der Kandidaten (siehe `ABGB.Erwachsenenschutz`). § 275 Abs 1: Die Soll-Vorschrift („vor allem dann“) über den Vorrang von Notar oder Rechtsanwalt bei Rechtskenntnissen und von Erwachsenenschutzvereinen bei besonderen Anforderungen ist Ermessen des Gerichts; das Modell gibt keine Rechnung. Die Liste nach § 10b RAO und § 134 Abs 2 Z 16 NO, die Zumutbarkeit im Einzelnen und die Verfahrensfragen der Ablehnung (AußStrG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 261, 265, 272, 273, 274 Abs 4, 275 ABGB, OGH RS0135427, RS0132521, RS0132245, RS0134776 | `lesarten_gegenwaertig_weichen_ab_gdw`, `lesarten_beendigung_weichen_ab_gdw`, `haftung273_gdw`, `fassung_grenzen`, `vermutung_grenze`, `fassungen_weichen_ab`

namespace AustrianLawLean.ABGB.ErwachsenenvertretungBestellung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 261 und § 265 Abs 3: Umfang der Befugnis -/

/-- Der Umfang einer Vorsorgevollmacht oder der Vertretungsbefugnisse einer gewählten Erwachsenenvertretung (§ 261, § 265 Abs 3). -/
inductive Umfang where
  /-- Einzelne Angelegenheiten. -/
  | einzelneAngelegenheiten
  /-- Arten von Angelegenheiten. -/
  | artenVonAngelegenheiten
  /-- Alle Angelegenheiten (vom Wortlaut nicht genannt). -/
  | alleAngelegenheiten
  deriving DecidableEq, Repr

/-- § 261, § 265 Abs 3: Zulässig sind einzelne Angelegenheiten und Arten von Angelegenheiten; für alle Angelegenheiten sagt der Wortlaut nichts. -/
def umfangZulaessig : Umfang → Wertung
  | .einzelneAngelegenheiten => ja
  | .artenVonAngelegenheiten => ja
  | .alleAngelegenheiten => offen

/-- **Befund (§ 261, § 265 Abs 3):** Nur „alle Angelegenheiten“ bleibt offen, die genannten Fälle sind zulässig. -/
theorem nur_alle_offen (u : Umfang) : umfangZulaessig u = offen ↔ u = .alleAngelegenheiten := by
  cases u <;> simp [umfangZulaessig]

/-- **Befund (§ 261, § 265 Abs 3):** Einzelne Angelegenheiten und Arten von Angelegenheiten sind zulässig. -/
theorem genannte_zulaessig : umfangZulaessig .einzelneAngelegenheiten = ja ∧ umfangZulaessig .artenVonAngelegenheiten = ja := ⟨rfl, rfl⟩

/-! ## § 265 Abs 2 und 4: Vertretung vor Gericht -/

/-- § 265 Abs 2: Ein Vorbehalt des Einvernehmens oder der Genehmigung kann vereinbart werden, ausgenommen für die Vertretung vor Gericht. -/
def vorbehaltZulaessig (vertretungVorGericht : Bool) : Bool := !vertretungVorGericht

/-- **Befund (§ 265 Abs 2):** Für die Vertretung vor Gericht kann kein Vorbehalt vereinbart werden, sonst schon (beide Seiten). -/
theorem kein_vorbehalt_vor_gericht : vorbehaltZulaessig true = false ∧ vorbehaltZulaessig false = true := ⟨rfl, rfl⟩

/-- § 265 Abs 4: Die Übertragung der Angelegenheiten umfasst, soweit nichts anderes vereinbart ist, immer auch die Vertretung vor Gericht; die Befugnis kann auf Einsichts- und Auskunftsrechte beschränkt
    werden. -/
def umfasstGerichtsvertretung (anderesVereinbart nurEinsichtUndAuskunft : Bool) : Bool :=
  !anderesVereinbart && !nurEinsichtUndAuskunft

/-- **Befund (§ 265 Abs 4):** Die Vertretung vor Gericht ist umfasst genau dann, wenn weder etwas anderes vereinbart noch auf Einsicht und Auskunft beschränkt wurde. -/
theorem gericht_umfasst_gdw (a e : Bool) : umfasstGerichtsvertretung a e = true ↔ (a = false ∧ e = false) := by
  cases a <;> cases e <;> simp [umfasstGerichtsvertretung]

/-! ## § 272: Wirkungsbereich der gerichtlichen Erwachsenenvertretung -/

/-- Der Zeitpunkt, zu dem die Angelegenheit zu besorgen ist (Eingabe des Gerichts). -/
inductive Zeitpunkt where
  /-- Aktuell zu besorgen. -/
  | aktuell
  /-- In naher Zukunft zu besorgen. -/
  | naheZukunft
  /-- In ferner Zukunft oder nur abstrakt möglich. -/
  | ferne
  deriving DecidableEq, Repr

/-- Die beiden Lesarten von „gegenwärtig zu besorgenden“ in § 272 Abs 1. -/
inductive LesartGegenwaertig where
  /-- Wortlaut: nur aktuell zu besorgende Angelegenheiten. -/
  | wortlaut
  /-- Rechtsprechung (RS0135427): aktuell oder in naher Zukunft. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist die Angelegenheit nach der Lesart „gegenwärtig zu besorgen“? -/
def gegenwaertig (l : LesartGegenwaertig) (z : Zeitpunkt) : Bool :=
  match l, z with
  | _, .aktuell => true
  | .rechtsprechung, .naheZukunft => true
  | _, _ => false

/-- § 272 Abs 1: Bestellung nur für gegenwärtig zu besorgende und bestimmt zu bezeichnende Angelegenheiten. -/
def bestellungZulaessig272 (l : LesartGegenwaertig) (z : Zeitpunkt) (bestimmtBezeichnet : Wertung) : Wertung :=
  und (ofBool (gegenwaertig l z)) bestimmtBezeichnet

/-- **Befund (§ 272 Abs 1, Spannung):** Die Lesarten gehen genau dann auseinander, wenn die Angelegenheit erst in naher Zukunft zu besorgen ist und die Bezeichnung nicht feststehend fehlt. -/
theorem lesarten_gegenwaertig_weichen_ab_gdw (z : Zeitpunkt) (b : Wertung) :
    bestellungZulaessig272 .wortlaut z b ≠ bestellungZulaessig272 .rechtsprechung z b ↔ (z = .naheZukunft ∧ b ≠ nein) := by
  cases z <;> cases b <;> simp [bestellungZulaessig272, gegenwaertig, Wertung.und, ofBool]

/-- **Befund (§ 272 Abs 1):** Für ferne Angelegenheiten ist die Bestellung in keiner Lesart zulässig, auch nicht bei feststehender Bestimmtheit. -/
theorem ferne_nie_zulaessig (l : LesartGegenwaertig) (b : Wertung) : bestellungZulaessig272 l .ferne b = nein := by
  cases l <;> cases b <;> rfl

/-- **Befund (§ 272 Abs 1, Beispiele beidseitig):** Aktuell zu besorgende, bestimmt bezeichnete Angelegenheiten sind in beiden Lesarten zulässig; die in naher Zukunft zu besorgenden nur nach der
    Rechtsprechung; die fernen in keiner; bei offener Bestimmtheit bleibt es offen. -/
theorem gegenwaertig_beispiele :
    bestellungZulaessig272 .wortlaut .aktuell ja = ja ∧ bestellungZulaessig272 .rechtsprechung .aktuell ja = ja ∧
    bestellungZulaessig272 .wortlaut .naheZukunft ja = nein ∧ bestellungZulaessig272 .rechtsprechung .naheZukunft ja = ja ∧
    bestellungZulaessig272 .wortlaut .ferne ja = nein ∧ bestellungZulaessig272 .rechtsprechung .ferne ja = nein ∧
    bestellungZulaessig272 .rechtsprechung .aktuell offen = offen := by
  decide

/-- **Befund (§ 272 Abs 1 „bestimmt zu bezeichnenden“):** Fehlt feststehend die bestimmte Bezeichnung, ist die Bestellung in keiner Lesart und für keinen Zeitpunkt zulässig. -/
theorem unbestimmt_nie_zulaessig (l : LesartGegenwaertig) (z : Zeitpunkt) : bestellungZulaessig272 l z nein = nein := by
  cases l <;> cases z <;> rfl

/-- Der Gegenstand der gerichtlichen Erwachsenenvertretung (§ 272 Abs 2). -/
inductive Gegenstand272 where
  /-- Eine einzelne Angelegenheit. -/
  | einzelangelegenheit
  /-- Eine Art von Angelegenheiten. -/
  | artVonAngelegenheiten
  deriving DecidableEq, Repr

/-- Die beiden Lesarten von § 272 Abs 2 bei einer Art von Angelegenheiten. -/
inductive LesartBeendigung where
  /-- Wortlaut: Maßgebend ist die Erledigung der übertragenen Angelegenheit. -/
  | wortlaut
  /-- Rechtsprechung (RS0132521): bei einer Art von Angelegenheiten maßgebend, ob sie weiterhin den Vertreter erfordert. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 272 Abs 2: Ist die gerichtliche Erwachsenenvertretung einzuschränken oder zu beenden? `erledigt`: die übertragene Angelegenheit ist erledigt; `artErfordertWeiterhin`: die Art von
    Angelegenheiten erfordert weiterhin den Vertreter. -/
def beendigungGeboten (l : LesartBeendigung) (g : Gegenstand272) (erledigt : Bool) (artErfordertWeiterhin : Wertung) : Wertung :=
  match g, l with
  | .einzelangelegenheit, _ => ofBool erledigt
  | .artVonAngelegenheiten, .wortlaut => ofBool erledigt
  | .artVonAngelegenheiten, .rechtsprechung => nicht artErfordertWeiterhin

/-- **Befund (§ 272 Abs 2):** Bei einer Einzelangelegenheit haben beide Lesarten dasselbe Ergebnis. -/
theorem einzelangelegenheit_lesarten_gleich (e : Bool) (w : Wertung) :
    beendigungGeboten .wortlaut .einzelangelegenheit e w = beendigungGeboten .rechtsprechung .einzelangelegenheit e w := rfl

/-- **Befund (§ 272 Abs 2, Spannung):** Bei einer Art von Angelegenheiten gehen die Lesarten genau dann auseinander, wenn „erledigt“ und ‚Art erfordert nicht weiterhin‘ nicht dasselbe aussagen. -/
theorem lesarten_beendigung_weichen_ab_gdw (e : Bool) (w : Wertung) :
    beendigungGeboten .wortlaut .artVonAngelegenheiten e w ≠ beendigungGeboten .rechtsprechung .artVonAngelegenheiten e w ↔
      ofBool e ≠ nicht w := by
  simp [beendigungGeboten]

/-- **Befund (§ 272 Abs 2, Beispiele beidseitig):** Einzelne erledigte Angelegenheit führt zur Beendigung; eine Art von Angelegenheiten, die weiterhin den Vertreter erfordert, nach der
    Rechtsprechung nicht, auch wenn Einzelangelegenheiten erledigt sind. -/
theorem beendigung_beispiele :
    beendigungGeboten .wortlaut .einzelangelegenheit true offen = ja ∧ beendigungGeboten .wortlaut .einzelangelegenheit false offen = nein ∧
    beendigungGeboten .rechtsprechung .artVonAngelegenheiten true ja = nein ∧ beendigungGeboten .wortlaut .artVonAngelegenheiten true ja = ja ∧
    beendigungGeboten .rechtsprechung .artVonAngelegenheiten false nein = ja ∧ beendigungGeboten .rechtsprechung .artVonAngelegenheiten false offen = offen := by
  decide

/-! ## § 273 Abs 2: Mitteilungspflicht und Haftung -/

/-- § 273 Abs 2: Wer vom Gericht zum gerichtlichen Erwachsenenvertreter bestellt werden soll, hat alle Umstände, die ihn ungeeignet erscheinen lassen, unverzüglich mitzuteilen; unterlässt er das
    schuldhaft, haftet er für die daraus entstehenden Nachteile (dem Grunde nach). -/
def haftet273 (ungeeigneteUmstaende : Wertung) (unverzueglichMitgeteilt : Bool) (schuldhaft : Wertung) (nachteilEntstanden : Bool) : Wertung :=
  und ungeeigneteUmstaende (und (ofBool (!unverzueglichMitgeteilt)) (und schuldhaft (ofBool nachteilEntstanden)))

/-- **Befund (§ 273 Abs 2):** Die Haftung steht fest genau dann, wenn ungeeignete Umstände bestehen, nicht unverzüglich mitgeteilt wurde, die Unterlassung schuldhaft war und ein Nachteil
    entstand. -/
theorem haftung273_gdw (u : Wertung) (m : Bool) (s : Wertung) (n : Bool) :
    haftet273 u m s n = ja ↔ (u = ja ∧ m = false ∧ s = ja ∧ n = true) := by
  cases u <;> cases m <;> cases s <;> cases n <;> simp [haftet273, Wertung.und, ofBool]

/-- **Befund (§ 273 Abs 2):** Wurde unverzüglich mitgeteilt, besteht keine Haftung, auch bei offenen Wertungen. -/
theorem mitteilung_keine_haftung (u s : Wertung) (n : Bool) : haftet273 u true s n = nein := by
  cases u <;> cases s <;> cases n <;> rfl

/-- **Befund (§ 273 Abs 2 „daraus entstehenden Nachteile“):** Ohne entstandenen Nachteil besteht keine Haftung. -/
theorem ohne_nachteil_keine_haftung (u : Wertung) (m : Bool) (s : Wertung) : haftet273 u m s false = nein := by
  cases u <;> cases m <;> cases s <;> rfl

/-! ## § 274 Abs 4: Notar, Rechtsanwalt oder andere geeignete Person -/

/-- Die vierte Stufe der Bestellung (§ 274 Abs 4). -/
inductive Person4 where
  /-- Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter). -/
  | notarOderRechtsanwalt
  /-- Eine andere geeignete Person. -/
  | andereGeeignete
  deriving DecidableEq, Repr

/-- § 274 Abs 4: Ein Notar oder Rechtsanwalt ist nach Maßgabe des § 275 zu bestellen (ohne Zustimmung, aber nicht, wenn er rechtmäßig ablehnen kann), eine andere geeignete Person mit ihrer
    Zustimmung. `ablehnungBerechtigt`: das Ergebnis von `kannAblehnen`. -/
def bestellbar274Abs4 (p : Person4) (zustimmung : Bool) (ablehnungBerechtigt : Wertung) : Wertung :=
  match p with
  | .notarOderRechtsanwalt => nicht ablehnungBerechtigt
  | .andereGeeignete => ofBool zustimmung

/-- **Befund (§ 274 Abs 4):** Bei Notaren und Rechtsanwälten ist die Zustimmung unerheblich. -/
theorem notar_zustimmung_unerheblich (z z' : Bool) (a : Wertung) :
    bestellbar274Abs4 .notarOderRechtsanwalt z a = bestellbar274Abs4 .notarOderRechtsanwalt z' a := rfl

/-- **Befund (§ 274 Abs 4):** Eine andere geeignete Person ist nur mit Zustimmung zu bestellen; das Ablehnungsrecht des § 275 spielt keine Rolle. -/
theorem andere_gdw_zustimmung (z : Bool) (a : Wertung) : bestellbar274Abs4 .andereGeeignete z a = ja ↔ z = true := by
  cases z <;> simp [bestellbar274Abs4, ofBool]

/-- **Befund (§ 274 Abs 4 „nach Maßgabe des § 275“):** Ein Notar, der feststehend ablehnen darf, ist nicht zu bestellen; einer, der feststehend nicht ablehnen darf, ist zu bestellen. -/
theorem notar_nach_massgabe_275 :
    bestellbar274Abs4 .notarOderRechtsanwalt false ja = nein ∧ bestellbar274Abs4 .notarOderRechtsanwalt false nein = ja ∧
    bestellbar274Abs4 .notarOderRechtsanwalt false offen = offen := by
  decide

/-! ## § 275: Ablehnung der Übernahme durch Notare und Rechtsanwälte -/

/-- Die beiden Fassungen des § 275 Abs 2: mit den drei Ablehnungsgründen und der Beschränkung auf Nichtlistenmitglieder (bis 30. 6. 2025 und ab 1. 1. 2029) und mit den zwei Gründen (1. 7. 2025 bis
    31. 12. 2028). -/
inductive Fassung275 where
  /-- Fassung `NOR40193030` und `NOR40272241`: drei Ablehnungsgründe, nur für Nichtlistenmitglieder. -/
  | dreiGruende
  /-- Fassung `NOR40269690`: zwei Ablehnungsgründe für Notare und Rechtsanwälte schlechthin. -/
  | zweiGruende
  deriving DecidableEq, Repr

/-- Die Fassung, die an einem Tag gilt (nach Abfragen des RIS-Standes: 30. 6. 2025 drei Gründe, 1. 7. 2025 zwei Gründe, 31. 12. 2028 zwei Gründe, 1. 1. 2029 drei Gründe). -/
def fassung275 (d : Datum) : Fassung275 :=
  if Datum.le ⟨2025, 7, 1⟩ d && Datum.le d ⟨2028, 12, 31⟩ then .zweiGruende else .dreiGruende

/-- **Befund (§ 275, Fassungsgrenzen beidseitig):** Der Wechsel erfolgt am 1. 7. 2025 und am 1. 1. 2029. -/
theorem fassung_grenzen :
    fassung275 ⟨2025, 6, 30⟩ = .dreiGruende ∧ fassung275 ⟨2025, 7, 1⟩ = .zweiGruende ∧
    fassung275 ⟨2028, 12, 31⟩ = .zweiGruende ∧ fassung275 ⟨2029, 1, 1⟩ = .dreiGruende ∧
    fassung275 ⟨2026, 12, 15⟩ = .zweiGruende := by
  decide

/-- Die Lage eines Notars oder Rechtsanwalts, der zum gerichtlichen Erwachsenenvertreter bestellt werden soll. -/
structure Lage275 where
  /-- Er ist aufrecht in die Liste der besonders geeigneten Rechtsanwälte oder Notare eingetragen. -/
  inListe : Bool
  /-- Er weist nach, dass ein aufrecht eingetragener Listenvertreter mit der Übernahme einverstanden wäre. -/
  listenvertreterEinverstanden : Bool
  /-- Die Besorgung der Angelegenheiten erfordert nicht vorwiegend Rechtskenntnisse (Z 1 der Fassung mit drei Gründen). -/
  nichtVorwiegendRechtskenntnisse : Wertung
  /-- Die Übernahme kann ihm unter Berücksichtigung seiner persönlichen, familiären, beruflichen und sonstigen Verhältnisse nicht zugemutet werden (ohne die Vermutung). -/
  unzumutbar : Wertung
  /-- Zahl der gerichtlichen Erwachsenenvertretungen, die er schon führt. -/
  anzahlGerichtlicheVertretungen : Nat
  deriving DecidableEq, Repr

/-- § 275 Abs 2 Satz 2: Bei mehr als fünf gerichtlichen Erwachsenenvertretungen wird die Unzumutbarkeit vermutet. -/
def vermutungUnzumutbar (anzahl : Nat) : Bool := decide (5 < anzahl)

/-- Die Unzumutbarkeit mit Vermutung: Ist die Vermutung gegeben, wird aus „offen“ „unzumutbar“; ein feststehendes „zumutbar“ widerlegt die Vermutung. -/
def unzumutbarMitVermutung (anzahl : Nat) (w : Wertung) : Wertung :=
  if vermutungUnzumutbar anzahl then (match w with | .offen => ja | x => x) else w

/-- **Befund (§ 275 Abs 2 Satz 2, Grenzfall beidseitig):** Mit fünf Vertretungen keine Vermutung, mit sechs ja; ein feststehendes „zumutbar“ widerlegt die Vermutung, ein feststehendes „unzumutbar“
    bleibt. -/
theorem vermutung_grenze :
    vermutungUnzumutbar 5 = false ∧ vermutungUnzumutbar 6 = true ∧
    unzumutbarMitVermutung 5 offen = offen ∧ unzumutbarMitVermutung 6 offen = ja ∧
    unzumutbarMitVermutung 6 nein = nein ∧ unzumutbarMitVermutung 6 ja = ja := by
  decide

/-- § 275 Abs 2: Kann der Notar oder Rechtsanwalt die Übernahme ablehnen? Bei zwei Gründen: Listennachweis oder Unzumutbarkeit. Bei drei Gründen und Nichtlistenmitgliedern: nicht vorwiegend
    Rechtskenntnisse, Listennachweis oder Unzumutbarkeit; für Listenmitglieder regelt der frühere Wortlaut die Ablehnung nicht (`offen`). -/
def kannAblehnen (f : Fassung275) (l : Lage275) : Wertung :=
  let z := unzumutbarMitVermutung l.anzahlGerichtlicheVertretungen l.unzumutbar
  match f with
  | .zweiGruende => oder (ofBool l.listenvertreterEinverstanden) z
  | .dreiGruende =>
      if l.inListe then offen
      else oder l.nichtVorwiegendRechtskenntnisse (oder (ofBool l.listenvertreterEinverstanden) z)

/-- **Befund (§ 275 Abs 2, geltende Fassung):** Ablehnung steht fest genau dann, wenn der Listennachweis geführt ist oder die Unzumutbarkeit (mit Vermutung) feststeht. -/
theorem neue_fassung_gdw (l : Lage275) :
    kannAblehnen .zweiGruende l = ja ↔
      (l.listenvertreterEinverstanden = true ∨ unzumutbarMitVermutung l.anzahlGerichtlicheVertretungen l.unzumutbar = ja) := by
  simp only [kannAblehnen]
  cases h : l.listenvertreterEinverstanden <;> cases h2 : unzumutbarMitVermutung l.anzahlGerichtlicheVertretungen l.unzumutbar <;>
    simp [Wertung.oder, ofBool]

/-- **Befund (§ 275 Abs 2 Fassung mit zwei Gründen):** Ob die Besorgung vorwiegend Rechtskenntnisse erfordert, ändert das Ablehnungsrecht nicht. -/
theorem rechtskenntnisse_nur_in_dreigruende_fassung (l : Lage275) (w : Wertung) :
    kannAblehnen .zweiGruende { l with nichtVorwiegendRechtskenntnisse := w } = kannAblehnen .zweiGruende l := rfl

/-- **Befund (§ 275 Fassung mit drei Gründen „der nicht aufrecht in der Liste … eingetragen ist“):** Für Listenmitglieder regelt der frühere Wortlaut die Ablehnung nicht. -/
theorem listenmitglied_alt_nicht_geregelt (l : Lage275) (h : l.inListe = true) : kannAblehnen .dreiGruende l = offen := by
  simp [kannAblehnen, h]

/-- **Befund (§ 275, Spannung Novelle):** Ein Nichtlistenmitglied, bei dem die Besorgung nicht vorwiegend Rechtskenntnisse erfordert, kann nach der Fassung mit drei Gründen ablehnen, nach der Fassung
    mit zwei Gründen ohne Listennachweis und ohne Unzumutbarkeit nicht. -/
theorem fassungen_weichen_ab :
    kannAblehnen .dreiGruende ⟨false, false, ja, nein, 0⟩ = ja ∧ kannAblehnen .zweiGruende ⟨false, false, ja, nein, 0⟩ = nein := by
  decide

/-- **Befund (§ 275, Beispiele):** Listennachweis und die Vermutung bei sechs Vertretungen begründen das Ablehnungsrecht in beiden Fassungen; fünf Vertretungen und offene Zumutbarkeit lassen es
    offen. -/
theorem ablehnung_beispiele :
    kannAblehnen .zweiGruende ⟨true, true, nein, nein, 0⟩ = ja ∧ kannAblehnen .dreiGruende ⟨false, true, nein, nein, 0⟩ = ja ∧
    kannAblehnen .zweiGruende ⟨false, false, nein, offen, 6⟩ = ja ∧ kannAblehnen .dreiGruende ⟨false, false, nein, offen, 6⟩ = ja ∧
    kannAblehnen .zweiGruende ⟨false, false, nein, offen, 5⟩ = offen ∧ kannAblehnen .zweiGruende ⟨false, false, nein, nein, 6⟩ = nein := by
  decide

end AustrianLawLean.ABGB.ErwachsenenvertretungBestellung
