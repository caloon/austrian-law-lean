import AustrianLawLean.ZPO.ZeugenAusbleiben333
import AustrianLawLean.ZPO.ZeugenVernehmung339

/-!
# Verzicht auf Zeugen, Anbringen des Zeugen, Rechtsmittelausschluss und sachverständige Zeugen (§§ 345, 348 bis 350 ZPO)

Das Modul erfasst den Verzicht auf einen vorgeschlagenen Zeugen und das Verlangen des Gegners (§ 345), die Form, in der ein Zeuge Anzeigen, Gesuche und Rekurse anbringen kann (§ 348), den Ausschluss abgesonderter Rechtsmittel gegen Entscheidungen über die Weigerung, die Beeidigung und die Vernehmung (§ 349) und die Anwendung der Zeugenvorschriften auf sachkundige Personen (§ 350). Wo der Text einen unbestimmten Begriff nennt (Sachkunde „erforderlich“), steht eine **Wertung** mit offenem Ausgang; wo er schweigt, antwortet das Modell `nichtGeregelt`. Beim Rechtsmittel heißt `besteht`: Das abgesonderte Rechtsmittel ist zulässig; `ausgeschlossen`: Es ist ausgeschlossen; `nichtGeregelt`: Der Ausschluss des § 349 erfasst die Entscheidung nicht, die Zulässigkeit richtet sich nach den allgemeinen Regeln. Die Beträge und Fristen der Rechtsmittel selbst (§§ 514 ff.) sind nicht Gegenstand des Moduls.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 345 (`NOR12020481`), § 348 (`NOR12020484`), § 349 (`NOR12020485`), § 350 (`NOR12020486`).

Zitate:
* **§ 345 ZPO:**
  * § 345 Satz 1: „Die Partei kann auf einen Zeugen, welchen sie vorgeschlagen hat, verzichten.“
  * § 345 Satz 2: „Der Gegner kann jedoch verlangen, dass der Zeuge, falls er bereits zur Vernehmung erschienen ist, ungeachtet dieses Verzichtes vernommen oder dessen Vernehmung, wenn sie bereits begonnen hat, fortgesetzt werde.“
* **§ 348 ZPO:**
  * § 348: „Anzeigen, Gesuche und Recurse eines Zeugen können außerhalb der Tagsatzung mittels Schriftsatzes angebracht oder mündlich zu gerichtlichem Protokoll erklärt werden.“
* **§ 349 ZPO:**
  * § 349 Abs 1 Satz 1: „Gegen die Entscheidung über die Rechtmäßigkeit der Weigerung einer Aussage, der Ableistung des Eides oder der Beantwortung einzelner Fragen, gegen den Beschluss, dass die Abhörung eines Zeugen zufolge §.“
  * § 349 Abs 1 Satz 2: „337 zu unterbleiben hat, sowie gegen die im Sinne der §§.“
  * § 349 Abs 1 Satz 3: „339 bis 342 bei der Vernehmung gefassten Beschlüsse und getroffenen Verfügungen findet ein abgesondertes Rechtsmittel nicht statt.“
  * § 349 Abs 2: „Die Entscheidung des erkennenden Gerichtes über den Fortgang des Verfahrens bei Weigerung der Aussage oder der Eidesleistung durch einen Zeugen und über die Fortsetzung der Verhandlung in den Fällen der §§ 332 und 335, die Beschlüsse, durch welche die Ladung eines Zeugen oder dessen Vorführung angeordnet wird, sowie die über die Beeidigung eines Zeugen gefaßten Beschlüsse können durch ein Rechtsmittel nicht angefochten werden.“
* **§ 350 ZPO:**
  * § 350: „Die Vorschriften über den Zeugenbeweis finden auch Anwendung, insoweit zum Beweise vergangener Thatsachen oder Zustände, zu deren Wahrnehmung eine besondere Sachkunde erforderlich war, solche sachkundige Personen zu vernehmen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 345 (3 Treffer), § 348 (2), § 349 (13, 3 nicht abgefragt), § 350 (2). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 345, OGH **RS0040428** (`ECLI:AT:OGH0002:1956:RS0040428`, 1Ob594/56; 3Ob85/10m; 2010-08-04): »Die Gemeinschaftlichkeit des Zeugen - und des Urkundenbeweises tritt erst dann ein, wenn der Zeuge bereits zur Vernehmung erschienen oder die Urkunde vorgelegt worden ist.« Einordnung: Die Gemeinschaftlichkeit des Zeugen- und des Urkundenbeweises tritt erst ein, wenn der Zeuge bereits zur Vernehmung erschienen oder die Urkunde vorgelegt worden ist; modelliert in `verlangenDesGegners` (Stand `nochNichtErschienen`: ausgeschlossen); die Urkunde ist nicht modelliert (Urkundenbeweis, andere Vorschrift).
* § 345, OGH **RS0126198** (`ECLI:AT:OGH0002:2010:RS0126198`, 3Ob85/10m; 2010-08-04): »§ 345 ZPO ist im Grunde nicht notwendig, da ein eigener, nicht überflüssiger Beweisantrag des Gegners des Verzichtenden zu bewilligen wäre. Daraus folgt, dass bei Stellung eines solchen eigenen Beweisantrags ein allfälliger Verstoß gegen § 345 zweiter Satz ZPO keinen wesentlichen Verfahrensmangel iSd § 496 Abs 1 Z 2 ZPO begründet.« Einordnung: § 345 ist im Grunde nicht notwendig, da ein eigener, nicht überflüssiger Beweisantrag des Gegners zu bewilligen wäre; bei Stellung eines solchen Antrags begründet ein Verstoß gegen Satz 2 keinen wesentlichen Verfahrensmangel; modelliert in `verstossGegenVerlangenAlsMangel`.
* § 345, OGH **RS0040540** (`ECLI:AT:OGH0002:1976:RS0040540`, 6Ob182/75; 1Ob632/80; 1980-06-18): »Der Grundsatz der Gemeinschaftlichkeit der Beweismittel kommt keinesfalls schon mit dem Beweisantrag zum Tragen.« Einordnung: Der Grundsatz der Gemeinschaftlichkeit der Beweismittel kommt keinesfalls schon mit dem Beweisantrag zum Tragen; modelliert in `verlangenDesGegners` (Stand `nochNichtErschienen`).
* § 348, OLG Innsbruck **RI0100045** (`ECLI:AT:OLG0819:2017:RI0100045`, 4R79/17z; 2017-07-05): »Seit 1.1.2011 können Rekurse von Parteien, die nicht durch einen Rechtsanwalt vertreten sind, nur mehr gegen Beschlüsse über die Verfahrenshilfe, von Zeugen und Sachverständigen und gegen Gebührenbestimmungsbeschlüsse und nur beim in der Sache zuständigen Erstgericht zu Protokoll gegeben werden. Es schadet dem Rekurswerber jedoch nicht, wenn von einem unzuständigen Gericht ein Protokollarrekurs aufgenommen oder ein unzulässiger Rekurs zu Protokoll genommen wird und dieser innerhalb der offenen Rekursfrist aufgenommene Rekurs beim zuständigen Gericht erst nach Ablauf der Rekursfrist einlangt.« Einordnung: Seit 1. 1. 2011 können Rekurse von Parteien, die nicht durch einen Rechtsanwalt vertreten sind, nur gegen Beschlüsse über die Verfahrenshilfe, von Zeugen und Sachverständigen und gegen Gebührenbestimmungsbeschlüsse und nur beim in der Sache zuständigen Erstgericht zu Protokoll gegeben werden; ein Protokollarrekurs bei einem unzuständigen Gericht schadet innerhalb der offenen Frist nicht; betrifft das Rekursrecht der Parteien und die Zuständigkeit für den Protokollrekurs, nicht die Form des Anbringens des Zeugen nach § 348; nicht modelliert.
* § 348, OGH **RS0110422** (`ECLI:AT:OGH0002:1998:RS0110422`, 3Ob184/98z; 1998-07-15): »Für den Rekurs eines Vertreters, der nicht Rechtsanwalt ist, gegen einen Beschluß des Rekursgerichtes, mit dem über ihn eine Ordnungsstrafe verhängt wurde, besteht keine Anwaltspflicht.« Einordnung: Für den Rekurs eines Vertreters, der nicht Rechtsanwalt ist, gegen einen Beschluss des Rekursgerichtes, mit dem über ihn eine Ordnungsstrafe verhängt wurde, besteht keine Anwaltspflicht; betrifft die Anwaltspflicht des Vertreters im Rekursverfahren, nicht den Zeugen; nicht modelliert.
* § 349, OGH **RS0040543** (`ECLI:AT:OGH0002:1967:RS0040543`, 5Ob208/67; 6Ob1/02v; 1Ob231/22k; 10Ob18/26h; 2026-04-21): »Gegen die hier aufgezählten Entscheidungen ist kein abgesondertes Rechtsmittel zulässig, daher auch nicht gegen den Ausspruch, daß die Weigerung eines Zeugen, auszusagen, unrechtmäßig sei. Dieser Grundsatz erfährt nur dann eine Einschränkung, wenn in dieser Sache keine weiteren anfechtbaren Entscheidungen zu erwarten sind. Die Zustellung einer nicht abgesondert anfechtbaren Entscheidung eröffnet noch kein weiteres Rekursrecht.« Einordnung: Gegen die hier aufgezählten Entscheidungen, auch gegen den Ausspruch, dass die Weigerung eines Zeugen unrechtmäßig sei, ist kein abgesondertes Rechtsmittel zulässig; der Grundsatz erfährt nur dann eine Einschränkung, wenn in dieser Sache keine weiteren anfechtbaren Entscheidungen zu erwarten sind; die Zustellung einer nicht abgesondert anfechtbaren Entscheidung eröffnet noch kein weiteres Rechtsmittel; modelliert in `abgesondertesRechtsmittel349` (Wertung: sind keine weiteren anfechtbaren Entscheidungen zu erwarten, bleibt das Ergebnis offen, weil „nur dann“ eine notwendige, keine hinreichende Bedingung nennt).
* § 349, OGH **RS0040546** (`ECLI:AT:OGH0002:1979:RS0040546`, 6Ob685/79; 8Ob23/15p; 1Ob231/22k; 10Ob18/26h; 2026-04-21): »Gemäß § 349 Abs 1 ZPO findet unter anderem gegen die Entscheidung über die Rechtmäßigkeit der Weigerung einer Aussage ein abgesondertes Rechtsmittel nicht statt. Dies muss mangels einer im Gesetz getroffenen Unterscheidung sowohl für in erster Instanz als auch für in zweiter Instanz gefaßte derartige Beschlüsse gelten.« Einordnung: Der Rechtsmittelausschluss gegen die Entscheidung über die Rechtmäßigkeit der Weigerung gilt mangels einer Unterscheidung im Gesetz für Beschlüsse der ersten und der zweiten Instanz; modelliert in `abgesondertesRechtsmittel349` (Instanz; Satz `rechtsmittelausschluss_unabhaengig_von_instanz`).
* § 349, OGH **RS0040565** (`ECLI:AT:OGH0002:1966:RS0040565`, 5Ob194/66; 6Ob685/79; 5Ob584/80; 1Ob8/94 (1Ob9/94); 2Ob61/13d; 8Ob23/15p; 1Ob231/22k; 2022-12-20): »Wird die Entscheidung, die Aussagenverweigerung des Zeugen sei ungerechtfertigt, zusammen mit der Entscheidung der Verlängerung einer Geldstrafe (§ 325 Abs 1 ZPO) mit Rekurs bekämpft, so ist dieses Rechtsmittel gegen die erstere Entscheidung zulässig, weil die Entscheidung über die Geldstrafe eine nächstfolgende anfechtbare Entscheidung darstellt (§ 515 ZPO).« Einordnung: Wird die Entscheidung, die Aussagenverweigerung des Zeugen sei ungerechtfertigt, zusammen mit der Entscheidung über die Verlängerung einer Geldstrafe (§ 325 Abs 1) mit Rekurs bekämpft, ist das Rechtsmittel gegen die erstere Entscheidung zulässig, weil die Geldstrafenentscheidung eine nächstfolgende anfechtbare Entscheidung ist (§ 515); modelliert in `abgesondertesRechtsmittel349` (Fall `unrechtmaessigerklaerungMitGeldstrafe`).
* § 349, OGH **RS0040539** (`ECLI:AT:OGH0002:1972:RS0040539`, 1Ob93/72; 7Ob233/07a; 2007-11-28): »Die Bestimmung des § 349 Abs 1 ZPO, dass gegen die Entscheidung über die Rechtmäßigkeit der Weigerung einer Aussage ein abgesondertes Rechtsmittel nicht stattfindet, gilt nur für Fälle der Verweigerung des Zeugnisses (§ 321 ZPO), nicht aber für Fälle der Unzulässigkeit des Zeugnisses (§ 320 ZPO). Beschlüsse, die Fälle des § 320 ZPO betreffen, sind auch abgesondert anfechtbar.« Einordnung: Der Rechtsmittelausschluss gilt nur für die Verweigerung des Zeugnisses (§ 321), nicht für die Unzulässigkeit des Zeugnisses (§ 320); Beschlüsse zu § 320 sind abgesondert anfechtbar; modelliert in `abgesondertesRechtsmittel349` (Fall `unzulaessigkeit320`).
* § 349, OGH **RS0040571** (`ECLI:AT:OGH0002:1953:RS0040571`, 2Ob973/52; 1Ob97/57; 1Ob33/62; 5Ob191/69; 7Ob191/69; 2Ob101/71; 1Ob166/73; 1Ob23/75; 1Ob619/76; 8Ob554/76; 5Ob32/81 (5Ob33/81); 5Ob518/88; 1988-03-15): »Der Beschluß, mit welchem einer Partei zum Zweck der Durchführung eines Sachverständigenbeweises bei sonstiger Abstandnahme von diesem Beweismittel ein Vorschuß auferlegt wird, unterliegt nicht der Anfechtung.« Einordnung: Der Beschluss, mit dem einer Partei zum Zweck des Sachverständigenbeweises bei sonstiger Abstandnahme von diesem Beweismittel ein Vorschuss auferlegt wird, unterliegt nicht der Anfechtung; modelliert in `abgesondertesRechtsmittel349` (Fall `vorschussFuerSachverstaendigenbeweis`).
* § 349, OGH **RS0040553** (`ECLI:AT:OGH0002:1964:RS0040553`, 7Ob250/64; 5Ob197/72; 7Ob259/72; 1Ob539/82; 1982-03-31): »Gemäß § 349 Abs 2 ZPO kann eine Entscheidung des erkennenden Gerichtes über die Fortsetzung der Verhandlung in den Fällen der §§ 332 und 335 ZPO durch ein Rechtsmittel nicht angefochten werden (so auch Neumann, Kommentar zur ZPO S 1059). Dabei ist es ohne Bedeutung, ob der Beschluß vom Prozeßgericht erster oder zweiter Instanz gefaßt wurde und ob er den Bestimmungen des § 332 Abs 2 ZPO entspricht.« Einordnung: Die Entscheidung des erkennenden Gerichts über die Fortsetzung der Verhandlung in den Fällen der §§ 332 und 335 kann durch ein Rechtsmittel nicht angefochten werden, gleichgültig, ob sie in erster oder zweiter Instanz erging und ob sie den Bestimmungen des § 332 Abs 2 entspricht; modelliert in `abgesondertesRechtsmittel349` (Fälle `fortsetzung332` und `fortsetzung335`, Instanz als Parameter; das Entsprechen mit § 332 Abs 2 wird nicht unterschieden).
* § 349, OGH **RS0037261** (`ECLI:AT:OGH0002:1974:RS0037261`, 7Ob139/74; 1Ob739/79; 1979-10-30): »Der Beschluß, womit eine Aussageverweigerung für rechtmäßig erklärt wird, ist wenn auch nicht abgesondert, anfechtbar. Die Bestimmung des § 196 Abs 1 ZPO bleibt außer Betracht.« Einordnung: Der Beschluss, womit eine Aussageverweigerung für rechtmäßig erklärt wird, ist, wenn auch nicht abgesondert, anfechtbar; § 196 Abs 1 bleibt außer Betracht; modelliert in `anfechtbarMitHauptsache` (Fall `weigerungFuerRechtmaessigErklaert`).
* § 349, OGH **RS0040542** (`ECLI:AT:OGH0002:1953:RS0040542`, 2Ob176/53; 1Ob166/73; 1973-10-03): »Ein Beschluß, durch den behufs Erlag eines Vorschusses für die dem Zeugen zu gewärtigende Vergütung eine Frist bestimmt wird, kann durch ein Rechtsmittel nicht angefochten werden, auch dann nicht, wenn strittig ist, von welcher Partei der Vorschuß zu erlegen ist.« Einordnung: Ein Beschluss, durch den für den Erlag eines Vorschusses für die dem Zeugen gebührende Vergütung eine Frist bestimmt wird, kann durch ein Rechtsmittel nicht angefochten werden, auch nicht, wenn strittig ist, von welcher Partei der Vorschuss zu erlegen ist; modelliert in `abgesondertesRechtsmittel349` (Fall `fristFuerZeugenvorschuss`; die Partei wird nicht unterschieden).
* § 349, OGH **RS0040551** (`ECLI:AT:OGH0002:1964:RS0040551`, 4Ob110/64; 7Ob54/72; 7Ob259/72; 1972-11-29): »In den Fällen der §§ 365, 332 Abs 2 ZPO gilt der Rechtsmittelausschluss nur für den Fortsetzungsbeschluss, nicht aber für die Entscheidung, mit der ein Fortsetzungsantrag abgelehnt wird.« Einordnung: In den Fällen der §§ 365 und 332 Abs 2 gilt der Rechtsmittelausschluss nur für den Fortsetzungsbeschluss, nicht für die Entscheidung, mit der ein Fortsetzungsantrag abgelehnt wird; modelliert in `abgesondertesRechtsmittel349` (Fall `ablehnungDesFortsetzungsantrags`: nicht erfasst, `nichtGeregelt`); § 365 ist nicht Gegenstand des Moduls.
* § 349, OGH **RS0048412** (`ECLI:AT:OGH0002:1957:RS0048412`, 1Ob97/57; 2Ob444/57; 6Ob174/58; 1Ob318/59; 1Ob203/61; 1Ob33/62; 1Ob103/62; 5Ob246/63; 5Ob374/66; 1Ob1/67; 6Ob75/69; 5Ob191/69; 1Ob140/69; 6Ob51/72; 1972-03-16): »Nimmt sich der im Vaterschaftsstreit Beklagte durch Nichterlag eines Sachverständigenvorschusses selbst die Möglichkeit, die Vermutung des § 163 ABGB zu widerlegen, dann liegt kein Grund für die amtswegige Durchführung des Sachverständigenbeweises vor; der Beklagte hat die Folgen dieser Versäumnis zu tragen.« Einordnung: Nimmt sich der im Vaterschaftsstreit Beklagte durch Nichterlag eines Sachverständigenvorschusses selbst die Möglichkeit, die Vermutung des § 163 ABGB zu widerlegen, besteht kein Grund für die amtswegige Durchführung des Sachverständigenbeweises; Beweislast im Abstammungsrecht (ABGB), keine Rechtsmittelfrage; nicht modelliert.
* § 350, OGH **RS0040558** (`ECLI:AT:OGH0002:1975:RS0040558`, 1Ob208/75; 3Ob503/85; 8Ob110/02p; 3Ob80/10a; 10ObS34/14v; 2014-04-23): »Einen "sachverständigen" Zeugen kennt das Gesetz nur im § 350 ZPO; er hat seine Sachkunde nur als Erkenntnisquelle für Tatsachen zu benützen und ist deshalb ebenfalls Zeuge und nicht Sachverständiger (Fasching 407).« Einordnung: Einen „sachverständigen“ Zeugen kennt das Gesetz nur in § 350; er hat seine Sachkunde nur als Erkenntnisquelle für Tatsachen zu benützen und ist deshalb Zeuge, nicht Sachverständiger; modelliert in `rolleDesSachkundigen`.
* § 350, OGH **RS0040562** (`ECLI:AT:OGH0002:1954:RS0040562`, 2Ob941/53; 1954-05-05): »Die Vernehmung eines sachverständigen Zeugen als Sachverständiger ist zulässig, setzt aber die Bestellung dieses Zeugen zum Sachverständigen voraus.« Einordnung: Die Vernehmung eines sachverständigen Zeugen als Sachverständiger ist zulässig, setzt aber seine Bestellung zum Sachverständigen voraus; modelliert in `vernehmungAlsSachverstaendiger`.
* § 324, RS0040541 (in `ZeugnisVerweigerung320` zu § 324 abgefragt und hierher verwiesen): Der Beschluss, dass ein aussagebereiter Zeuge wegen Verschwiegenheitspflicht nicht vernommen werden darf, ist nicht abgesondert anfechtbar; modelliert in `abgesondertesRechtsmittel349` (Fall `abhoerungUnterbleibt337`).
* § 333, RS0036270 (in `ZeugenAusbleiben333` zu § 333 abgefragt): Der Rekurs gegen die Verhängung einer Ordnungsstrafe durch das Berufungs- oder Rekursgericht ist zulässig; das ist keine Entscheidung des § 349; modelliert in `Strafen220.rekursGegenStrafe`, hier nicht wiederholt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Reichweite von OGH RS0040543:** Der Rechtssatz spricht von den „hier aufgezählten Entscheidungen“; ob die Ausnahme (keine weiteren anfechtbaren Entscheidungen zu erwarten) auch den absoluten Ausschluss des Abs 2 („durch ein Rechtsmittel nicht angefochten“) erfasst, sagt er nicht. Das Modell wendet sie auf Abs 1 und Abs 2 gleich an und lässt das Ergebnis dann offen (`abgesondertesRechtsmittel349`).
* **Ablehnung des Fortsetzungsantrags (OGH RS0040551):** Der Rechtssatz sagt nur, der Ausschluss gelte nicht für die Ablehnung; ob sie anfechtbar ist, bestimmen die allgemeinen Regeln; das Modell antwortet `nichtGeregelt`.
* **Erschienener Zeuge (§ 345 Satz 2):** „Falls er bereits zur Vernehmung erschienen ist“; ob das Verlangen bei einem noch nicht erschienenen Zeugen ausgeschlossen ist, sagt der Wortlaut nicht. Das Modell folgt OGH RS0040428 und RS0040540 und antwortet für diesen Fall `ausgeschlossen`.
* **Form des Anbringens (§ 348):** Das Gesetz nennt Schriftsatz und Protokoll „außerhalb der Tagsatzung“; was in der Tagsatzung gilt, sagt es nicht (`nichtGeregelt`: `anbringenDesZeugen`).

## Befunde

* **Verzicht (`verzicht_345_beispiele`):** Der Gegner kann die Vernehmung eines erschienenen Zeugen trotz Verzichts verlangen, auch die Fortsetzung einer begonnenen; vor dem Erscheinen nicht (OGH RS0040428, RS0040540); ein Verstoß ist bei eigenem Beweisantrag kein wesentlicher Mangel (OGH RS0126198).
* **Rechtsmittel (`rechtsmittel_349_beispiele`, `rechtsmittelausschluss_unabhaengig_von_instanz`):** Gegen die Entscheidungen des Abs 1 gibt es kein abgesondertes Rechtsmittel, gegen die des Abs 2 überhaupt keines; die Unzulässigkeit nach § 320, die Verbindung mit einer nächstfolgenden anfechtbaren Entscheidung (Verlängerung der Geldstrafe) und die Ablehnung eines Fortsetzungsantrags stehen außerhalb des Ausschlusses.
* **Sachkundige (`sachkundige_350_beispiele`):** Der sachverständige Zeuge ist Zeuge; als Sachverständiger kann er nur nach Bestellung vernommen werden.

**Annahmen:**

* Die Zerlegung des RIS-Textes in „§ 349 Abs 1 Satz 1“ bis „Satz 3“ beruht auf dem Abkürzungspunkt von „§.“ und zerlegt keinen eigenen Rechtssatz: Alle drei Teile gehören zu einem Satz und sind gemeinsam zugeordnet.
* Kodierung wie in `ZeugnisVerweigerung320`: ‚Norm schweigt‘ = `nichtGeregelt`; hier steht `besteht` für ‚Rechtsmittel zulässig‘ und `ausgeschlossen` für ‚Rechtsmittel ausgeschlossen‘.
* Der Rechtsmittelausschluss gilt für Beschlüsse der ersten und der zweiten Instanz gleich (OGH RS0040546, RS0040553).
* Der Zeuge ist in § 348 „Zeuge“ im Sinne der Zeugenvorschriften; der Sachverständige und sein Rekurs sind nicht Gegenstand.

## Nicht modelliert

Nicht abgebildet sind die Voraussetzungen, Fristen und der Zug der Rechtsmittel selbst (§§ 514 ff. ZPO, Rekurs und Berufung), die Anwaltspflicht im Rekursverfahren und die Bestellung von Sachverständigen (siehe `Sachverstaendige351`).

## Mutationstest

`tools/mutiere.py` (`-j 2`): 19 Mutanten, 16 gültig, 16 getötet, 0 überlebt, 3 ungültig. Sätze ohne brechenden Mutanten (1 von 5): `rechtsmittelausschluss_unabhaengig_von_instanz`. Ohne gültigen Mutanten des Werkzeugs: `anfechtbarMitHauptsache`. Von Hand mutiert (das Modul neu übersetzt): `anfechtbarMitHauptsache` mit `weigerungFuerUnrechtmaessigErklaert` bricht `rechtsmittel_349_beispiele`; `abgesondertesRechtsmittel349` mit Abhängigkeit von der Instanz bricht `rechtsmittel_349_beispiele` und `rechtsmittelausschluss_unabhaengig_von_instanz`.

Nach den Review-Fixes (17. 12. 2026; `abgesondertesRechtsmittel349` mit dem umbenannten Fall `unrechtmaessigerklaerungMitGeldstrafe`, `-j 2`): 3 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 1 ungültig.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 345, 348, 349, 350 ZPO, OGH RS0040428, RS0126198, RS0040543, RS0040539, RS0040565, RS0040553, RS0040558, RS0040562 | `verzicht_345_beispiele`, `rechtsmittel_349_beispiele`, `rechtsmittelausschluss_unabhaengig_von_instanz`, `sachkundige_350_beispiele`

namespace AustrianLawLean.ZPO.ZeugenRechtsmittel345

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Verzicht auf den Zeugen (§ 345) -/

/-- Kann die Partei auf einen Zeugen verzichten? Ja (`besteht`), wenn sie ihn vorgeschlagen hat; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p345/t1/satz1 -/
def verzichtAufZeugenMoeglich (vonDerPartieVorgeschlagen : Bool) : Ausgang :=
  if vonDerPartieVorgeschlagen then .besteht else .nichtGeregelt

/-- Der Stand der Vernehmung des Zeugen, auf den verzichtet wurde. -/
inductive Stand where
  /-- Der Zeuge ist noch nicht zur Vernehmung erschienen (auch wenn er beantragt ist: OGH RS0040540). -/
  | nochNichtErschienen
  /-- Der Zeuge ist zur Vernehmung erschienen, die Vernehmung hat noch nicht begonnen. -/
  | erschienen
  /-- Die Vernehmung hat bereits begonnen. -/
  | vernehmungBegonnen
  deriving DecidableEq, Repr

/-- Kann der Gegner verlangen, dass der Zeuge ungeachtet des Verzichts vernommen oder seine begonnene Vernehmung fortgesetzt werde? Ja (`besteht`), wenn der Zeuge schon erschienen ist oder die Vernehmung begonnen hat; vor dem Erscheinen nicht (`ausgeschlossen`; OGH RS0040428, RS0040540: Gemeinschaftlichkeit tritt erst mit dem Erscheinen ein); für die verzichtende Partei selbst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p345/t1/satz2 -/
def verlangenDesGegners (istGegner : Bool) (s : Stand) : Ausgang :=
  if !istGegner then .nichtGeregelt
  else match s with
    | .nochNichtErschienen => .ausgeschlossen
    | .erschienen | .vernehmungBegonnen => .besteht

/-- Ist ein Verstoß gegen das Verlangen des Gegners ein wesentlicher Verfahrensmangel? Nein (`ausgeschlossen`), wenn der Gegner einen eigenen, nicht überflüssigen Beweisantrag gestellt hat (OGH RS0126198); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def verstossGegenVerlangenAlsMangel (eigenerBeweisantragGestellt : Bool) : Ausgang :=
  if eigenerBeweisantragGestellt then .ausgeschlossen else .nichtGeregelt

/-! ## Anbringen des Zeugen (§ 348) -/

/-- Die Form, in der ein Zeuge etwas anbringt. -/
inductive Anbringen where
  /-- Mittels Schriftsatzes. -/
  | schriftsatz
  /-- Mündlich zu gerichtlichem Protokoll. -/
  | zuProtokoll
  /-- Eine andere Form. -/
  | andere
  deriving DecidableEq, Repr

/-- Kann der Zeuge Anzeigen, Gesuche und Rekurse außerhalb der Tagsatzung in dieser Form anbringen? Ja (`besteht`) mittels Schriftsatzes oder mündlich zu Protokoll; in einer anderen Form oder in der Tagsatzung regelt § 348 nichts (`nichtGeregelt`).
    * @key p348/t1 -/
def anbringenDesZeugen (ausserhalbDerTagsatzung : Bool) (a : Anbringen) : Ausgang :=
  if !ausserhalbDerTagsatzung then .nichtGeregelt
  else match a with
    | .schriftsatz | .zuProtokoll => .besteht
    | .andere => .nichtGeregelt

/-! ## Rechtsmittelausschluss (§ 349) -/

/-- Die Instanz, in der die Entscheidung ergangen ist. -/
inductive Instanz where
  /-- Die erste Instanz. -/
  | erste
  /-- Die zweite Instanz (OGH RS0040546, RS0040553). -/
  | zweite
  deriving DecidableEq, Repr

/-- Die Art der Entscheidung, gegen die ein Rechtsmittel in Frage steht. -/
inductive Entscheidung349 where
  /-- Abs 1: Entscheidung, dass die Weigerung der Aussage, der Eidesleistung oder der Antwort auf einzelne Fragen rechtmäßig ist (OGH RS0037261). -/
  | weigerungFuerRechtmaessigErklaert
  /-- Abs 1: Entscheidung, dass die Weigerung unrechtmäßig ist (OGH RS0040543). -/
  | weigerungFuerUnrechtmaessigErklaert
  /-- Abs 1: Beschluss, dass die Abhörung eines Zeugen nach § 337 zu unterbleiben hat (auch wegen Verschwiegenheitspflicht: OGH RS0040541). -/
  | abhoerungUnterbleibt337
  /-- Abs 1: bei der Vernehmung nach den §§ 339 bis 342 gefasste Beschlüsse und getroffene Verfügungen. -/
  | beschlussBeiVernehmung339bis342
  /-- Abs 2: Entscheidung des erkennenden Gerichts über den Fortgang des Verfahrens bei Weigerung der Aussage oder der Eidesleistung. -/
  | fortgangBeiWeigerung
  /-- Abs 2: Entscheidung über die Fortsetzung der Verhandlung im Fall des § 332 (OGH RS0040553). -/
  | fortsetzung332
  /-- Abs 2: Entscheidung über die Fortsetzung der Verhandlung im Fall des § 335 (OGH RS0040553). -/
  | fortsetzung335
  /-- Abs 2: Beschluss, durch den die Ladung eines Zeugen angeordnet wird. -/
  | ladungAngeordnet
  /-- Abs 2: Beschluss, durch den die Vorführung eines Zeugen angeordnet wird. -/
  | vorfuehrungAngeordnet
  /-- Abs 2: Beschluss über die Beeidigung eines Zeugen. -/
  | beeidigungBeschluss
  /-- Beschluss zur Unzulässigkeit des Zeugnisses nach § 320 (OGH RS0040539). -/
  | unzulaessigkeit320
  /-- Die Entscheidung, die Aussageverweigerung des Zeugen sei ungerechtfertigt, wird zusammen mit der Entscheidung über die Verlängerung einer Geldstrafe (§ 325 Abs 1) bekämpft (OGH RS0040565; nur für diese Verbindung belegt, nicht für andere nächstfolgende anfechtbare Entscheidungen oder andere Entscheidungen des Abs 1 und 2). -/
  | unrechtmaessigerklaerungMitGeldstrafe
  /-- Die Entscheidung, mit der ein Fortsetzungsantrag abgelehnt wird (OGH RS0040551). -/
  | ablehnungDesFortsetzungsantrags
  /-- Beschluss, der für den Erlag eines Vorschusses für die Zeugenvergütung eine Frist bestimmt (OGH RS0040542). -/
  | fristFuerZeugenvorschuss
  /-- Beschluss, der zum Sachverständigenbeweis bei sonstiger Abstandnahme einen Vorschuss auferlegt (OGH RS0040571). -/
  | vorschussFuerSachverstaendigenbeweis
  deriving DecidableEq, Repr

/-- Ist gegen die Entscheidung ein abgesondertes Rechtsmittel zulässig? Ausgeschlossen (`ausgeschlossen`) bei den Entscheidungen des Abs 1 und des Abs 2 sowie bei der Fristbestimmung für den Zeugenvorschuss (OGH RS0040542) und dem Vorschuss für den Sachverständigenbeweis (OGH RS0040571), gleich in erster und zweiter Instanz (OGH RS0040546, RS0040553). Sind in der Sache keine weiteren anfechtbaren Entscheidungen zu erwarten, kann der Grundsatz eingeschränkt sein (OGH RS0040543: „nur dann“), deshalb für Abs 1 und Abs 2 dann offen. Zulässig (`besteht`) ist das Rechtsmittel bei Unzulässigkeit nach § 320 (OGH RS0040539) und bei der Verbindung der Entscheidung, die Weigerung sei ungerechtfertigt, mit der Verlängerung einer Geldstrafe (OGH RS0040565; auf andere Entscheidungen des Abs 1 und 2 ist der Rechtssatz nicht verallgemeinert); die Ablehnung des Fortsetzungsantrags erfasst der Ausschluss nicht (`nichtGeregelt`; OGH RS0040551).
    * @key p349/abs1/satz1
    * @key p349/abs1/satz2
    * @key p349/abs1/satz3
    * @key p349/abs2 -/
def abgesondertesRechtsmittel349 (e : Entscheidung349) (_i : Instanz) (keineWeitereAnfechtbareEntscheidungZuErwarten : Bool) : Ausgang :=
  match e with
  | .weigerungFuerRechtmaessigErklaert | .weigerungFuerUnrechtmaessigErklaert | .abhoerungUnterbleibt337
  | .beschlussBeiVernehmung339bis342 | .fortgangBeiWeigerung | .fortsetzung332 | .fortsetzung335
  | .ladungAngeordnet | .vorfuehrungAngeordnet | .beeidigungBeschluss =>
    if keineWeitereAnfechtbareEntscheidungZuErwarten then .offen else .ausgeschlossen
  | .fristFuerZeugenvorschuss | .vorschussFuerSachverstaendigenbeweis => .ausgeschlossen
  | .unzulaessigkeit320 | .unrechtmaessigerklaerungMitGeldstrafe => .besteht
  | .ablehnungDesFortsetzungsantrags => .nichtGeregelt

/-- Ist die Entscheidung, wenn auch nicht abgesondert, anfechtbar? Der Beschluss, womit eine Aussageverweigerung für rechtmäßig erklärt wird, ja (`besteht`; OGH RS0037261: § 196 Abs 1 bleibt außer Betracht); für die anderen Entscheidungen sagt der Rechtssatz nichts (`nichtGeregelt`). -/
def anfechtbarMitHauptsache (e : Entscheidung349) : Ausgang :=
  match e with
  | .weigerungFuerRechtmaessigErklaert => .besteht
  | _ => .nichtGeregelt

/-! ## Sachverständige Zeugen (§ 350) -/

/-- Sind die Vorschriften über den Zeugenbeweis anzuwenden? Ja (`besteht`), wenn zum Beweis vergangener Tatsachen oder Zustände sachkundige Personen zu vernehmen sind, zu deren Wahrnehmung eine besondere Sachkunde erforderlich war (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen); sonst regelt § 350 nichts (`nichtGeregelt`).
    * @key p350/t1 -/
def zeugenvorschriftenAnwendbar (vergangeneTatsacheOderZustand : Bool) (besondereSachkundeErforderlich : Wertung) : Ausgang :=
  if vergangeneTatsacheOderZustand then Ausgang.ausWertung besondereSachkundeErforderlich else .nichtGeregelt

/-- Die Rolle der sachkundigen Person im Verfahren. -/
inductive Rolle where
  /-- Zeuge. -/
  | zeuge
  /-- Sachverständiger. -/
  | sachverstaendiger
  deriving DecidableEq, Repr

/-- Welche Rolle hat der sachverständige Zeuge? Zeuge, wenn er seine Sachkunde nur als Erkenntnisquelle für Tatsachen benützt (OGH RS0040558); sonst sagt der Rechtssatz nichts (`none`). -/
def rolleDesSachkundigen (sachkundeNurAlsErkenntnisquelleFuerTatsachen : Bool) : Option Rolle :=
  if sachkundeNurAlsErkenntnisquelleFuerTatsachen then some .zeuge else none

/-- Darf der sachverständige Zeuge als Sachverständiger vernommen werden? Ja (`besteht`), wenn er zum Sachverständigen bestellt ist; ohne Bestellung nicht (`ausgeschlossen`; OGH RS0040562: setzt die Bestellung voraus). -/
def vernehmungAlsSachverstaendiger (zumSachverstaendigenBestellt : Bool) : Ausgang :=
  if zumSachverstaendigenBestellt then .besteht else .ausgeschlossen

/-! ## Beispiele und Sätze -/

/-- § 345 und die Rechtssätze: Verzicht nur auf den eigenen Zeugen, Verlangen des Gegners nur nach dem Erscheinen, kein wesentlicher Mangel bei eigenem Antrag. -/
theorem verzicht_345_beispiele :
    verzichtAufZeugenMoeglich true = .besteht ∧ verzichtAufZeugenMoeglich false = .nichtGeregelt ∧
    verlangenDesGegners true .nochNichtErschienen = .ausgeschlossen ∧ verlangenDesGegners true .erschienen = .besteht ∧
    verlangenDesGegners true .vernehmungBegonnen = .besteht ∧ verlangenDesGegners false .erschienen = .nichtGeregelt ∧
    verstossGegenVerlangenAlsMangel true = .ausgeschlossen ∧ verstossGegenVerlangenAlsMangel false = .nichtGeregelt := by decide

/-- § 348: Schriftsatz oder Protokoll außerhalb der Tagsatzung. -/
theorem anbringen_348_beispiele :
    anbringenDesZeugen true .schriftsatz = .besteht ∧ anbringenDesZeugen true .zuProtokoll = .besteht ∧
    anbringenDesZeugen true .andere = .nichtGeregelt ∧ anbringenDesZeugen false .schriftsatz = .nichtGeregelt := by decide

/-- § 349: Ausschluss in Abs 1 und Abs 2 (bei weiteren anfechtbaren Entscheidungen offen), Ausnahmen der Rechtssätze, Vorschussbeschlüsse; die Ablehnung des Fortsetzungsantrags liegt außerhalb. -/
theorem rechtsmittel_349_beispiele :
    abgesondertesRechtsmittel349 .weigerungFuerUnrechtmaessigErklaert .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .weigerungFuerRechtmaessigErklaert .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .abhoerungUnterbleibt337 .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .beschlussBeiVernehmung339bis342 .zweite false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .fortgangBeiWeigerung .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .fortsetzung332 .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .fortsetzung335 .zweite false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .ladungAngeordnet .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .vorfuehrungAngeordnet .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .beeidigungBeschluss .erste false = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .weigerungFuerUnrechtmaessigErklaert .erste true = .offen ∧
    abgesondertesRechtsmittel349 .fortsetzung332 .erste true = .offen ∧
    abgesondertesRechtsmittel349 .unzulaessigkeit320 .erste false = .besteht ∧
    abgesondertesRechtsmittel349 .unrechtmaessigerklaerungMitGeldstrafe .erste false = .besteht ∧
    abgesondertesRechtsmittel349 .ablehnungDesFortsetzungsantrags .erste false = .nichtGeregelt ∧
    abgesondertesRechtsmittel349 .fristFuerZeugenvorschuss .erste true = .ausgeschlossen ∧
    abgesondertesRechtsmittel349 .vorschussFuerSachverstaendigenbeweis .erste true = .ausgeschlossen ∧
    anfechtbarMitHauptsache .weigerungFuerRechtmaessigErklaert = .besteht ∧
    anfechtbarMitHauptsache .weigerungFuerUnrechtmaessigErklaert = .nichtGeregelt ∧
    anfechtbarMitHauptsache .fortsetzung332 = .nichtGeregelt := by decide

/-- OGH RS0040546 und RS0040553: Der Rechtsmittelausschluss gilt in erster und zweiter Instanz gleich. -/
theorem rechtsmittelausschluss_unabhaengig_von_instanz (e : Entscheidung349) (k : Bool) :
    abgesondertesRechtsmittel349 e .erste k = abgesondertesRechtsmittel349 e .zweite k := rfl

/-- § 350 und die Rechtssätze: Zeugenvorschriften bei erforderlicher Sachkunde, der sachverständige Zeuge ist Zeuge, Vernehmung als Sachverständiger nur nach Bestellung. -/
theorem sachkundige_350_beispiele :
    zeugenvorschriftenAnwendbar true .ja = .besteht ∧ zeugenvorschriftenAnwendbar true .nein = .nichtGeregelt ∧
    zeugenvorschriftenAnwendbar true .offen = .offen ∧ zeugenvorschriftenAnwendbar false .ja = .nichtGeregelt ∧
    rolleDesSachkundigen true = some .zeuge ∧ rolleDesSachkundigen false = none ∧
    vernehmungAlsSachverstaendiger true = .besteht ∧ vernehmungAlsSachverstaendiger false = .ausgeschlossen := by decide

end AustrianLawLean.ZPO.ZeugenRechtsmittel345
