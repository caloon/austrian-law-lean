import AustrianLawLean.Grundlagen.Wertung

/-!
# Gütergemeinschaft unter Ehegatten (§§ 1233 bis 1236, 1262 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), 28. Hauptstück (Ehepakte und Ausstattung):
§ 1233 (`NOR40108833`, „Gütergemeinschaft“), § 1234 (`NOR12018976`), § 1235 (`NOR12018977`), § 1236 (`NOR12018978`), § 1262 (`NOR12019004`).
Der Begriff der Ehepakte (§ 1217) und der gesetzliche Güterstand (§ 1237, siehe `ABGB.EhegattenVermoegen`) stehen in anderen Modulen; die Beendigung durch Nichtigerklärung und Scheidung (§§ 1265, 1266) steht in `ABGB.EhepakteEnde`.

Zitate:
* **§ 1233 ABGB:** „Die eheliche Verbindung allein begründet noch keine Gemeinschaft der Güter zwischen den Eheleuten. Dazu wird ein besonderer Vertrag erfordert, dessen Umfang und rechtliche Form nach den §§. 1177 und 1178 des vorigen Hauptstückes beurtheilet wird.“
* **§ 1234 ABGB:** „Die Gütergemeinschaft unter Ehegatten wird in der Regel nur auf den Todesfall verstanden. Sie gibt dem Ehegatten das Recht auf die Hälfte dessen, was von den der Gemeinschaft wechselseitig unterzogenen Gütern nach Ableben des andern Ehegatten noch vorhanden seyn wird.“
* **§ 1235 ABGB:** „Bey einer Gemeinschaft, die sich auf das ganze Vermögen bezieht, sind vor der Theilung alle Schulden ohne Ausnahme; bey einer Gemeinschaft aber, die bloß das gegenwärtige, oder bloß das künftige Vermögen zum Gegenstande hat, nur diejenigen Schulden abzuziehen, die zum Nutzen des gemeinschaftlichen Gutes verwendet worden sind.“
* **§ 1236 ABGB:** „Besitzt ein Ehegatte ein unbewegliches Gut, und wird das Recht des andern Ehegatten zur Gemeinschaft in die öffentlichen Bücher eingetragen; so erhält dieser durch die Eintragung auf die Hälfte der Substanz des Gutes ein dingliches Recht, vermöge dessen der eine Ehegatte über diese Hälfte keine Anordnung machen kann; auf die Nutzungen aber während der Ehe erhält er durch die Einverleibung keinen Anspruch. Nach dem Tode des Ehegatten gebührt dem überlebenden Theile sogleich das freye Eigenthum seines Antheiles. Doch kann eine solche Einverleibung den auf das Gut früher eingetragenen Gläubigern nicht zum Nachtheile gereichen.“
* **§ 1262 ABGB:** „Ist zwischen den Ehegatten eine Gemeinschaft der Güter bedungen; so hört dieselbe durch den Concurs des einen oder des andern Ehegatten auf, und das zwischen ihnen gemeinschaftliche Vermögen wird, wie bey dem Tode, getheilt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1233 (58 Treffer), § 1234 (15 Treffer), § 1235 (26 Treffer) und § 1236 (23 Treffer): je die ersten zehn gelesen; § 1262 (6 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1233, OGH RS0089454** (`ECLI:AT:OGH0002:1995:RS0089454`, 4 Entscheidungen, zuletzt 2022): »Die eheliche Gütergemeinschaft unter Lebenden begründet schlichtes Miteigentum am Gesamtgut. Sie begründet zunächst nur obligatorisch und erst durch Verbücherung mit dinglicher Wirkung die wechselseitige Verpflichtung, über das Gesamtgut nur gemeinsam zu verfügen«. **RS0022320** (`ECLI:AT:OGH0002:1952:RS0022320`, 15 Entscheidungen, zuletzt 2022): Die allgemeine Gütergemeinschaft zwischen Lebenden wirke »nur inter partes«; »Dem österreichischen Recht ist ein Eigentum zur gesamten Hand unbekannt.« Beide betreffen die Rechtsnatur, nicht die Voraussetzungen des § 1233; nicht modelliert.
* **§ 1233, OGH RS0015600, RS0089477, RS0089467, RS0022351, RS0024184, RS0104946** (je gelesen): Rekurslegitimation des Miteigentümers im Grundbuchsverfahren (RS0015600), Rechnungslegung des verwaltenden Ehegatten und sinngemäße Anwendung des 16. Hauptstücks (RS0089477, RS0089467), kein Regress bei Leistungen aus dem Gemeinschaftsvermögen (RS0022351), Haftung bei Gütergemeinschaft unter Lebenden (RS0024184), Berechtigung aus Geschäften über eine Liegenschaft der Gemeinschaft (RS0104946). Nicht modelliert.
* **§ 1234, OGH RS0104945** (`ECLI:AT:OGH0002:1996:RS0104945`, 3 Entscheidungen, zuletzt 2021): »Gütergemeinschaft unter Lebenden muss nach der Vermutungsregel des ersten Satzes des § 1234 ABGB besonders vereinbart werden.« Das Modell führt es als `vermutung`. **RS0025752** (`ECLI:AT:OGH0002:1967:RS0025752`, 3 Entscheidungen, zuletzt 2021): Die Vorschriften über die Gütergemeinschaft auf den Todesfall (§§ 1234 ff) seien auch bei einer Gütergemeinschaft unter Lebenden und auf den Todesfall anzuwenden; bei Aufhebung durch den Tod eines Ehegatten sei das gemeinschaftliche Vermögen zu teilen, »sodaß die Hälfte den Nachlaß des Verstorbenen bildet«.
* **§ 1234, OGH RS0127164** (`ECLI:AT:OGH0002:2011:RS0127164`, 2 Entscheidungen, zuletzt 2021): Bei einer Gütergemeinschaft auf den Todesfall falle der dem Überlebenden gebührende Anteil nicht in den Nachlass des Verstorbenen, »sondern nur der dem Verstorbenen zustehende Anteil am Gesamtvermögen«. Das Modell trennt so in `teilen`. **RS0133552** (Begründung einer allgemeinen Gütergemeinschaft unter Lebenden keine Schenkung, wenn keine Schenkungsabsicht und kein krasses Missverhältnis), **RS0014974** und **RS0022359** (Aufgriffsrecht), **RS0022363** (Aufgriffsrecht bei zusammengefassten Ehepakten), **RS0108894** (Schlüssigkeit des Herausgabeanspruchs): gelesen, nicht modelliert.
* **§ 1235, OGH RS0022297** (`ECLI:AT:OGH0002:1936:RS0022297`, 8 Entscheidungen, zuletzt 2001): Die allgemeine Gütergemeinschaft umfasse Aktiven und Passiven; jeder Ehegatte sei Personalschuldner der Gläubiger des anderen, »er haftet jedoch für die Schulden des anderen Eheteiles nur mit dem gemeinsamen Vermögen und nicht mit dem etwaigen Sondergut«. **RS0104949** (`ECLI:AT:OGH0002:1996:RS0104949`, 1996): »Der Begriff des ‚Vermögens‘ im § 1235 ABGB ist umfassend zu verstehen, nämlich als alle ‚dem einen und dem anderen Gatten gehörigen Sachen, Rechte und Schulden‘.« Beide gehen über die Rechnung der Teilung hinaus; die Haftung gegenüber Gläubigern ist nicht modelliert. **RS0112375**, **RS0112373** (Gesellschaft bürgerlichen Rechts, Analogie zu § 1235): nicht modelliert.
* **§ 1236, OGH RS0022373** (`ECLI:AT:OGH0002:1973:RS0022373`, 9 Entscheidungen, zuletzt 2022): Die Gütergemeinschaft unter Lebenden müsse, »um dingliche Wirkung zu haben, im Grundbuch in der Weise ersichtlich gemacht werden, dass für jeden Ehegatten das Eigentumsrecht mit der Beschränkung einverleibt wird, dass während der Dauer der Gütergemeinschaft kein Teil einseitig über seinen ideellen Anteil verfügen kann.« Der bloße Verweis im Hauptbuch auf einen Ehevertrag und Erbvertrag begründe keine dingliche Wirkung.
* **§ 1236, OGH RS0125567** (`ECLI:AT:OGH0002:2009:RS0125567`, 2 Entscheidungen, zuletzt 2022): Bei der Verbücherung einer Gütergemeinschaft auf den Todesfall sei »der bloße Hinweis auf den Ehepakt nicht ausreichend. Es ist erforderlich, die Verfügungsbeschränkung auf die Hälfte der Liegenschaft zu beschränken.« **RS0125565** (`ECLI:AT:OGH0002:2009:RS0125565`, 2009): »Um dem anderen Ehepartner die Absicherung durch Einverleibung einer Verfügungsbeschränkung zu ermöglichen, muss eine Verbücherung eindeutig vereinbart und die sich aus der Verbücherung ergebende Rechtsfolge der Verfügungsbeschränkung nachweislich gewollt sein.« **RS0125566** (`ECLI:AT:OGH0002:2009:RS0125566`, 2009): Eine Gütergemeinschaft auf den Todesfall erzeuge, solange beide leben, »keine wirkliche Gemeinschaft, sondern zunächst überhaupt keine rechtliche Wirkung«; § 1236 schaffe für den Fall der Verbücherung ein sofort wirksames Belastungs- und Veräußerungsverbot hinsichtlich der Hälfte. Das Modell führt es in `rechte` und `dinglichWirksam` (siehe Spannungen).
* **§ 1236, OGH RS0012209, RS0015802, RS0015086, RS0000359** (je gelesen): Hälfte einer während der Ehe erworbenen Liegenschaft im Nachlass auch ohne bücherliche Übertragung (RS0012209), Verwirklichung der Ehepakte bei unterlassener Grundbuchslage (RS0015802), Genehmigung durch Beerbung (RS0015086), Exekution bei verbücherter Gütergemeinschaft (RS0000359). Nicht modelliert.
* **§ 1262, OGH RS0022314** (`ECLI:AT:OGH0002:1989:RS0022314`, 2 Entscheidungen, zuletzt 1995): »Die eheliche Gütergemeinschaft unter Lebenden ist im Gesetz nicht ausdrücklich geregelt. Die Rechtsnatur und die Rechtswirkungen einer solchen Vereinbarung werden grundsätzlich unter dem Gesichtspunkt der Bestimmungen der §§ 1233 ff ABGB des § 1262 ABGB und des § 1266 ABGB beurteilt.« **RS0022337** (`ECLI:AT:OGH0002:1974:RS0022337`, 1974): Die Konkurseröffnung über den einen Gemeinschafter führe nicht zur Konkurseröffnung gegenüber dem anderen Gatten, »es sei denn, diese wird beantragt und die Eröffnungsvoraussetzungen liegen auch gegenüber dem anderen Gemeinschafter vor.« **RS0022370** (`ECLI:AT:OGH0002:1930:RS0022370`, 3 Entscheidungen, zuletzt 1974): Nach Konkurseröffnung über das Vermögen des einen Ehegatten könne der Masseverwalter die dem anderen gehörige Hälfte des Vermögens verwerten. **RS0022335**, **RS0022340**, **RS0002509**: Exekution, Wirkung der Konkurseröffnung, Ausgleichsverfahren: gelesen, nicht modelliert.

## Spannungen

### § 1236: Der Wortlaut nennt nur die Eintragung, die Rechtsprechung verlangt eine eindeutig vereinbarte, auf die Hälfte beschränkte Verbücherung
**Art:** Ergänzung

**Wortlaut:** § 1236 „Besitzt ein Ehegatte ein unbewegliches Gut, und wird das Recht des andern Ehegatten zur Gemeinschaft in die öffentlichen Bücher eingetragen; so erhält dieser durch die Eintragung auf die Hälfte der Substanz des Gutes ein dingliches Recht“ (`NOR12018978`)

**Rechtsprechung:** OGH RS0125567 (5Ob205/09x u. a., zuletzt 5Ob30/22f, 1. 6. 2022): »Daher ist bei der Verbücherung einer Gütergemeinschaft auf den Todesfall gemäß § 1236 ABGB der bloße Hinweis auf den Ehepakt nicht ausreichend. Es ist erforderlich, die Verfügungsbeschränkung auf die Hälfte der Liegenschaft zu beschränken.« Ebenso OGH RS0125565 (5Ob205/09x, 10. 11. 2009): »… muss eine Verbücherung eindeutig vereinbart und die sich aus der Verbücherung ergebende Rechtsfolge der Verfügungsbeschränkung nachweislich gewollt sein.«

**Modell:** `dinglichWirksam .wortlaut` fragt nur nach der Eintragung; `dinglichWirksam .mitRechtsprechung` verlangt zusätzlich die eindeutige Vereinbarung, die Beschränkung auf die Hälfte und mehr als einen bloßen Hinweis auf den Ehepakt (`nur_hinweis_lesarten`). Die Rechtsprechung verlangt nur mehr, nie weniger (`rechtsprechung_nur_strenger`).

**Wortlautfragen, die das Modell offenlässt:**
* § 1233 verweist für „Umfang und rechtliche Form“ auf „den §§. 1177 und 1178 des vorigen Hauptstückes“. Am 15. 12. 2026 am RIS gelesen: Diese Paragraphen tragen heute die Überschriften Gesellschaftsname (§ 1177) und Gesellschaftsvermögen (§ 1178) und regeln den Namen und das Vermögen der Gesellschaft bürgerlichen Rechts, keine Form. Ob der Verweis ins Leere geht oder sinngemäß zu lesen ist, sagt der Wortlaut nicht; keiner der gelesenen Rechtssätze äußert sich dazu. Das Modell nimmt die Form als Wertung (`form`) und nennt den Verweis nur (Hinweis für ein Issue nach AGENTS.md 8a; hier nicht angelegt).
* § 1234 „Hälfte“: Bei ungerader Zahl von Cent sagt der Wortlaut nicht, wem der Rest zufällt. Das Modell gibt dem Überlebenden die abgerundete Hälfte und dem Nachlass den Rest (`teilen`).
* § 1234 und § 1235: „was … noch vorhanden seyn wird“ und „vor der Theilung“: Das Modell zieht erst die Schulden ab (§ 1235) und teilt dann das Übrige (§ 1234); übersteigen die abzuziehenden Schulden das Vermögen, ist das Übrige null und nicht negativ (`teilmasse`).
* § 1236 „in die öffentlichen Bücher eingetragen“: Zum Rang gegenüber früher eingetragenen Gläubigern sagt der Wortlaut „früher“; das Modell vergleicht die Ränge als Zahlen, gleicher Rang ist nicht früher (`glaeubigerVorrang`, Grenze beidseitig).
* § 1262 „Concurs“: Welche Verfahren heute darunter fallen, sagt der Wortlaut nicht; die gelesenen Rechtssätze sprechen von Konkurs und Ausgleich. Das Modell führt nur das Wort als Eingabe (konkursEinesEhegatten).
* § 1262 „wie bey dem Tode, getheilt“: Wem bei der Teilung im Konkurs welche Hälfte zusteht, sagt der Wortlaut nicht (RS0022370: der Masseverwalter verwerte die dem anderen gehörige Hälfte); das Modell nimmt dieselbe Rechnung wie beim Tod (`konkurs_wie_tod`) und ordnet die Teile nicht Personen zu.

## Befunde

* **§ 1233: Die Ehe allein begründet keine Gütergemeinschaft (`ehe_allein_genuegt_nicht`); sie entsteht, wenn verheiratet, ein besonderer Vertrag besteht und die Form erfüllt ist, und bleibt offen, solange die Form offen ist (`entstehung_beispiele`).**
* **§ 1234: Ohne besondere Vereinbarung gilt die Gütergemeinschaft nur auf den Todesfall (`vermutung_beispiele`); der Überlebende erhält die abgerundete Hälfte, der Nachlass den Rest, zusammen alles (`teilen_summe`, `ueberlebender_nicht_mehr_als_nachlass`).**
* **§ 1235: Bei einer Gemeinschaft am ganzen Vermögen werden alle Schulden abgezogen, bei einer auf das gegenwärtige oder künftige Vermögen beschränkten nur die zum Nutzen des Gemeinschaftsguts verwendeten (`abzug_ganzes_alle`, `abzug_beschraenkt_nur_nutzen`); der Abzug beim ganzen Vermögen ist nie kleiner (`ganzes_zieht_mehr_ab`), die Teilmasse daher nie größer (`teilmasse_ganzes_kleiner`).**
* **§ 1236: Eingetragen, erhält der andere Ehegatte ein dingliches Recht an der Hälfte; der Eigentümer kann über sie nicht verfügen, einen Nutzungsanspruch während der Ehe gibt es nicht, nach dem Tod gebührt sofort das freie Eigentum am Anteil (`rechte_beispiele`, `erwerb_nach_tod_beispiele`); ein früher eingetragener Gläubiger geht vor, Gleichrang nicht (`glaeubiger_grenze`).**
* **§ 1262: Die bedungene Gütergemeinschaft endet mit dem Konkurs eines Ehegatten (`ende_durch_konkurs`) und wird wie beim Tod geteilt (`konkurs_wie_tod`).**

**Annahmen:** (1) Alle Tatsachen (Ehe, Vertrag, Eintragung, Vereinbarung, Beschränkung, Ränge als Zahlen, Beträge in ganzen Cent) sind Eingaben ohne Voreinstellung. (2) Die Erfüllung der Form (§ 1233) ist eine Wertung (`ja`, `nein`, `offen`), weil der Verweis nicht rechenbar ist. (3) Die Rundung der Hälfte und die Zuordnung der Teile im Konkurs sind Modellannahmen (siehe Wortlautfragen). (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* Die Rechtsnatur der Gütergemeinschaft (schlichtes Miteigentum, RS0089454, RS0022320), Verwaltung und Rechnungslegung (RS0089477, RS0089467), Haftung gegenüber Gläubigern (RS0022297, RS0024184), Aufgriffsrecht (RS0014974, RS0022359, RS0022363) und die Pflichtteilsfragen (RS0127164 nur soweit oben als Teilung geführt).
* Das Grundbuchsverfahren im Einzelnen (RS0015600, RS0125567 im Übrigen, RS0012209, RS0015802) und die Exekution und das Insolvenzverfahren im Einzelnen (RS0000359, RS0022335, RS0022337, RS0022340, RS0022370, RS0002509).
* Der Verweis auf die §§ 1177 und 1178 (Paket 8, Gesellschaft bürgerlichen Rechts) und die sinngemäße Anwendung auf eingetragene Partner (§ 1217 Abs 2, Paket 8): nur im Text genannt, nicht importiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1233–1236, 1262 ABGB, OGH RS0125567, RS0125565, RS0104949 | `ehe_allein_genuegt_nicht`, `teilen_summe`, `ganzes_zieht_mehr_ab`, `glaeubiger_grenze`, `konkurs_wie_tod`

namespace AustrianLawLean.ABGB.Guetergemeinschaft

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Entstehung (§ 1233 ABGB) -/

/-- Ob die Gütergemeinschaft entstanden ist. -/
inductive Entstehung where
  /-- Verheiratet, besonderer Vertrag, Form erfüllt. -/
  | entstanden
  /-- Die Ehe allein genügt nicht, oder die Form fehlt. -/
  | nichtEntstanden
  /-- Die Form ist offen. -/
  | offen
  /-- Ohne Ehe trifft § 1233 keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1233: Die eheliche Verbindung allein begründet keine Gemeinschaft; dazu wird ein besonderer Vertrag erfordert, dessen Form nach dem Verweis zu beurteilen ist (`form`, Wertung). -/
def entstehung (verheiratet besondererVertrag : Bool) (form : Wertung) : Entstehung :=
  if verheiratet = false then .nichtErfasst
  else if besondererVertrag = false then .nichtEntstanden
  else match form with
    | .ja => .entstanden
    | .nein => .nichtEntstanden
    | .offen => .offen

/-- **Befund (§ 1233):** Die eheliche Verbindung allein begründet keine Gütergemeinschaft, gleich wie die Form steht. -/
theorem ehe_allein_genuegt_nicht (f : Wertung) : entstehung true false f = .nichtEntstanden := by
  simp [entstehung]

/-- **Beispiel (§ 1233, alle Ausgänge):** Mit Vertrag und erfüllter Form entsteht sie, ohne Form nicht, bei offener Form bleibt es offen, ohne Ehe ist die Vorschrift nicht erfasst. -/
theorem entstehung_beispiele :
    entstehung true true .ja = .entstanden ∧ entstehung true true .nein = .nichtEntstanden ∧
    entstehung true true .offen = .offen ∧ entstehung false true .ja = .nichtErfasst := by
  decide

/-! ## Gütergemeinschaft auf den Todesfall (§ 1234 ABGB) -/

/-- Zeitpunkt der Wirkung der Gütergemeinschaft. -/
inductive Art where
  /-- Nur auf den Todesfall (Regel des § 1234 Satz 1). -/
  | aufDenTodesfall
  /-- Schon unter Lebenden (besonders zu vereinbaren, RS0104945). -/
  | unterLebenden
  deriving DecidableEq, Repr

/-- § 1234 Satz 1 mit RS0104945: Die Gütergemeinschaft wird in der Regel nur auf den Todesfall verstanden; unter Lebenden gilt sie nur, wenn das besonders vereinbart ist. -/
def vermutung (unterLebendenBesondersVereinbart : Bool) : Art :=
  if unterLebendenBesondersVereinbart then .unterLebenden else .aufDenTodesfall

/-- **Beispiel (§ 1234 Satz 1):** Ohne besondere Vereinbarung nur auf den Todesfall, mit ihr unter Lebenden. -/
theorem vermutung_beispiele : vermutung false = .aufDenTodesfall ∧ vermutung true = .unterLebenden := by
  decide

/-- Aufteilung des Vorhandenen beim Tod eines Ehegatten (in Cent). -/
structure Teilung where
  /-- Anteil des überlebenden Ehegatten. -/
  ueberlebender : Nat
  /-- Anteil des Nachlasses des Verstorbenen. -/
  nachlass : Nat
  deriving DecidableEq, Repr

/-- § 1234 Satz 2: Der überlebende Ehegatte hat das Recht auf die Hälfte des Vorhandenen. Bei ungerader Zahl von Cent bekommt er die abgerundete Hälfte (Annahme), der Nachlass den Rest (RS0127164). -/
def teilen (vorhanden : Nat) : Teilung where
  ueberlebender := vorhanden / 2
  nachlass := vorhanden - vorhanden / 2

/-- **Befund (§ 1234):** Überlebender und Nachlass erhalten zusammen genau das Vorhandene. -/
theorem teilen_summe (v : Nat) : (teilen v).ueberlebender + (teilen v).nachlass = v := by
  simp [teilen]
  omega

/-- **Befund (§ 1234 Satz 2):** Der überlebende Ehegatte erhält höchstens die Hälfte, sein Anteil ist nie größer als der des Nachlasses; bei gerader Zahl sind sie gleich, bei ungerader ist der Nachlass um einen Cent größer. -/
theorem ueberlebender_nicht_mehr_als_nachlass (v : Nat) : (teilen v).ueberlebender ≤ (teilen v).nachlass := by
  simp [teilen]
  omega

/-- **Beispiel (§ 1234, Grenzen beidseitig):** 100 Cent: 50 und 50; 101 Cent: 50 und 51; 0 Cent: 0 und 0. -/
theorem teilen_beispiele :
    teilen 100 = ⟨50, 50⟩ ∧ teilen 101 = ⟨50, 51⟩ ∧ teilen 0 = ⟨0, 0⟩ := by
  decide

/-! ## Schulden vor der Teilung (§ 1235 ABGB) -/

/-- Worauf sich die Gemeinschaft bezieht. -/
inductive Umfang where
  /-- Auf das ganze Vermögen. -/
  | ganzesVermoegen
  /-- Bloß auf das gegenwärtige Vermögen. -/
  | nurGegenwaertiges
  /-- Bloß auf das künftige Vermögen. -/
  | nurKuenftiges
  deriving DecidableEq, Repr

/-- Die Masse, die geteilt wird (in Cent). -/
structure Masse where
  /-- Aktiven der Gemeinschaft. -/
  aktiven : Nat
  /-- Alle Schulden. -/
  schuldenGesamt : Nat
  /-- Davon die zum Nutzen des gemeinschaftlichen Gutes verwendeten Schulden. -/
  schuldenZumNutzen : Nat
  deriving DecidableEq, Repr

/-- § 1235: Bei einer Gemeinschaft am ganzen Vermögen sind alle Schulden abzuziehen, bei einer am gegenwärtigen oder künftigen Vermögen nur die zum Nutzen des gemeinschaftlichen Gutes verwendeten. -/
def abzug (u : Umfang) (m : Masse) : Nat :=
  match u with
  | .ganzesVermoegen => m.schuldenGesamt
  | .nurGegenwaertiges => m.schuldenZumNutzen
  | .nurKuenftiges => m.schuldenZumNutzen

/-- Das Vorhandene nach Abzug der Schulden, nie negativ (Annahme: Übersteigen die Schulden die Aktiven, bleibt nichts zu teilen). -/
def teilmasse (u : Umfang) (m : Masse) : Nat := m.aktiven - abzug u m

/-- **Befund (§ 1235):** Beim ganzen Vermögen sind alle Schulden abzuziehen. -/
theorem abzug_ganzes_alle (m : Masse) : abzug .ganzesVermoegen m = m.schuldenGesamt := rfl

/-- **Befund (§ 1235):** Beim gegenwärtigen oder künftigen Vermögen allein sind es nur die zum Nutzen verwendeten Schulden. -/
theorem abzug_beschraenkt_nur_nutzen (m : Masse) :
    abzug .nurGegenwaertiges m = m.schuldenZumNutzen ∧ abzug .nurKuenftiges m = m.schuldenZumNutzen := ⟨rfl, rfl⟩

/-- **Befund (§ 1235):** Sind die zum Nutzen verwendeten Schulden Teil aller Schulden, ist der Abzug beim ganzen Vermögen nie kleiner als bei einer beschränkten Gemeinschaft. -/
theorem ganzes_zieht_mehr_ab (u : Umfang) (m : Masse) (h : m.schuldenZumNutzen ≤ m.schuldenGesamt) :
    abzug u m ≤ abzug .ganzesVermoegen m := by
  cases u <;> simp [abzug, h]

/-- **Befund (§ 1235):** Die Teilmasse beim ganzen Vermögen ist daher nie größer als bei einer beschränkten Gemeinschaft. -/
theorem teilmasse_ganzes_kleiner (u : Umfang) (m : Masse) (h : m.schuldenZumNutzen ≤ m.schuldenGesamt) :
    teilmasse .ganzesVermoegen m ≤ teilmasse u m := by
  have := ganzes_zieht_mehr_ab u m h
  simp only [teilmasse]
  omega

/-- **Beispiel (§ 1235, beide Seiten der Grenze):** Aktiven 100, Schulden 40, davon 10 zum Nutzen: ganzes Vermögen 60, gegenwärtiges 90; Schulden über den Aktiven: 0. -/
theorem teilmasse_beispiele :
    teilmasse .ganzesVermoegen ⟨100, 40, 10⟩ = 60 ∧ teilmasse .nurGegenwaertiges ⟨100, 40, 10⟩ = 90 ∧
    teilmasse .nurKuenftiges ⟨100, 40, 10⟩ = 90 ∧ teilmasse .ganzesVermoegen ⟨30, 40, 10⟩ = 0 := by
  decide

/-- Teilung beim Tod eines Ehegatten: erst die Schulden nach § 1235, dann die Hälfte nach § 1234. -/
def teilungBeiTod (u : Umfang) (m : Masse) : Teilung := teilen (teilmasse u m)

/-- **Beispiel (§§ 1234, 1235):** Aktiven 101, Schulden 1 beim ganzen Vermögen: 100 bleiben, je 50. -/
theorem teilung_bei_tod_beispiel : teilungBeiTod .ganzesVermoegen ⟨101, 1, 0⟩ = ⟨50, 50⟩ := by
  decide

/-! ## Eintragung ins Grundbuch (§ 1236 ABGB) -/

/-- Lesarten: allein der Wortlaut des § 1236 oder der Wortlaut mit RS0125565 und RS0125567. -/
inductive Lesart where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Der Wortlaut mit den genannten Rechtssätzen. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Die Eintragung des Rechts des anderen Ehegatten. Keine Voreinstellungen. -/
structure Eintragung where
  /-- Das Recht des anderen Ehegatten zur Gemeinschaft ist in die öffentlichen Bücher eingetragen. -/
  eingetragen : Bool
  /-- Die Verbücherung ist eindeutig vereinbart und die Rechtsfolge gewollt (RS0125565). -/
  eindeutigVereinbart : Bool
  /-- Die Verfügungsbeschränkung ist auf die Hälfte der Liegenschaft beschränkt (RS0125567). -/
  beschraenktAufHaelfte : Bool
  /-- Es wird nur auf den Ehepakt hingewiesen (RS0125567, RS0022373). -/
  nurHinweisAufEhepakt : Bool
  deriving DecidableEq, Repr

/-- § 1236 Satz 1: Das dingliche Recht an der Hälfte entsteht durch die Eintragung; mit der Rechtsprechung nur bei eindeutiger Vereinbarung, Beschränkung auf die Hälfte und mehr als einem bloßen Hinweis. -/
def dinglichWirksam (les : Lesart) (e : Eintragung) : Bool :=
  match les with
  | .wortlaut => e.eingetragen
  | .mitRechtsprechung => e.eingetragen && e.eindeutigVereinbart && e.beschraenktAufHaelfte && !e.nurHinweisAufEhepakt

/-- **Befund (Spannung zu § 1236):** Die Rechtsprechung verlangt nur mehr als der Wortlaut: Wirkt die Eintragung nach ihr, wirkt sie auch nach dem Wortlaut. -/
theorem rechtsprechung_nur_strenger (e : Eintragung) :
    dinglichWirksam .mitRechtsprechung e = true → dinglichWirksam .wortlaut e = true := by
  cases e with
  | mk a b c d => cases a <;> simp [dinglichWirksam]

/-- **Befund (Spannung zu § 1236):** Eine Eintragung, die nur auf den Ehepakt hinweist, begründet nach dem Wortlaut das dingliche Recht, nach der Rechtsprechung nicht. -/
theorem nur_hinweis_lesarten :
    dinglichWirksam .wortlaut ⟨true, true, true, true⟩ = true ∧ dinglichWirksam .mitRechtsprechung ⟨true, true, true, true⟩ = false ∧
    dinglichWirksam .mitRechtsprechung ⟨true, true, true, false⟩ = true ∧ dinglichWirksam .mitRechtsprechung ⟨false, true, true, false⟩ = false := by
  decide

/-- Die Rechte des anderen Ehegatten am Gut des Eigentümers. -/
structure Rechte where
  /-- Dingliches Recht an der Hälfte der Substanz. -/
  dinglichesRechtAnHaelfte : Bool
  /-- Der Eigentümer kann über die Hälfte verfügen (Anordnung machen). -/
  eigentuemerKannUeberHaelfteVerfuegen : Bool
  /-- Anspruch auf die Nutzungen während der Ehe. -/
  nutzungsanspruchWaehrendEhe : Bool
  deriving DecidableEq, Repr

/-- § 1236 Satz 1: Bei wirksamer Eintragung hat der andere Ehegatte ein dingliches Recht an der Hälfte, der Eigentümer kann darüber nicht verfügen; einen Anspruch auf die Nutzungen während der Ehe gibt es nie. Ohne wirksame Eintragung wirkt die Gütergemeinschaft auf den Todesfall noch nicht (RS0125566). -/
def rechte (wirksam : Bool) : Rechte where
  dinglichesRechtAnHaelfte := wirksam
  eigentuemerKannUeberHaelfteVerfuegen := !wirksam
  nutzungsanspruchWaehrendEhe := false

/-- **Befund (§ 1236 Satz 1):** Nutzungen während der Ehe stehen dem anderen Ehegatten nie zu, auch nicht mit Eintragung. -/
theorem kein_nutzungsanspruch (w : Bool) : (rechte w).nutzungsanspruchWaehrendEhe = false := rfl

/-- **Beispiel (§ 1236 Satz 1, beide Seiten):** Mit Eintragung dingliches Recht und keine Verfügung des Eigentümers über die Hälfte, ohne sie umgekehrt. -/
theorem rechte_beispiele :
    rechte true = ⟨true, false, false⟩ ∧ rechte false = ⟨false, true, false⟩ := by
  decide

/-- Erwerb des Überlebenden beim Tod des Ehegatten. -/
inductive Erwerb where
  /-- Sogleich das freie Eigentum an seinem Anteil (§ 1236 Satz 2). -/
  | sofortFreiesEigentumAmAnteil
  /-- Ein Anspruch auf die Hälfte nach § 1234, fällig beim Tod (RS0125566). -/
  | anspruchAufHaelfte
  deriving DecidableEq, Repr

/-- § 1236 Satz 2: Bei wirksamer Eintragung gebührt dem überlebenden Teil sogleich das freie Eigentum an seinem Anteil, sonst bleibt der Anspruch nach § 1234. -/
def erwerbNachTod (wirksam : Bool) : Erwerb :=
  if wirksam then .sofortFreiesEigentumAmAnteil else .anspruchAufHaelfte

/-- **Beispiel (§ 1236 Satz 2, beide Seiten):** Mit wirksamer Eintragung sofort freies Eigentum, ohne den Anspruch auf die Hälfte. -/
theorem erwerb_nach_tod_beispiele :
    erwerbNachTod true = .sofortFreiesEigentumAmAnteil ∧ erwerbNachTod false = .anspruchAufHaelfte := by
  decide

/-- § 1236 Satz 3: Die Einverleibung kann den auf das Gut früher eingetragenen Gläubigern nicht zum Nachteil gereichen: Ein Gläubiger geht vor, wenn sein Rang früher ist (kleinere Zahl) als der der Einverleibung. -/
def glaeubigerVorrang (glaeubigerRang einverleibungRang : Nat) : Bool := decide (glaeubigerRang < einverleibungRang)

/-- **Beispiel (§ 1236 Satz 3, Grenze beidseitig):** Rang 3 geht Rang 4 vor, gleicher Rang 4 nicht, ein späterer Rang 5 nicht. -/
theorem glaeubiger_grenze :
    glaeubigerVorrang 3 4 = true ∧ glaeubigerVorrang 4 4 = false ∧ glaeubigerVorrang 5 4 = false := by
  decide

/-! ## Ende durch Konkurs (§ 1262 ABGB) -/

/-- Ereignis, mit dem die Gütergemeinschaft endet. -/
inductive Ende where
  /-- Tod eines Ehegatten (§ 1234). -/
  | tod
  /-- Konkurs eines Ehegatten (§ 1262). -/
  | konkurs
  deriving DecidableEq, Repr

/-- § 1262: Ist eine Gemeinschaft der Güter bedungen, hört sie durch den Konkurs des einen oder des anderen Ehegatten auf. -/
def endetDurchKonkurs (bedungen konkursEinesEhegatten : Bool) : Bool := bedungen && konkursEinesEhegatten

/-- § 1262: Das gemeinschaftliche Vermögen wird beim Ende „wie bey dem Tode“ geteilt, gleich wodurch sie endet. -/
def teilungBeiEnde (_ : Ende) (u : Umfang) (m : Masse) : Teilung := teilungBeiTod u m

/-- **Befund (§ 1262):** Die bedungene Gütergemeinschaft endet mit dem Konkurs eines Ehegatten; ohne Konkurs oder ohne Gütergemeinschaft trifft § 1262 nichts. -/
theorem ende_durch_konkurs :
    endetDurchKonkurs true true = true ∧ endetDurchKonkurs true false = false ∧ endetDurchKonkurs false true = false := by
  decide

/-- **Befund (§ 1262):** Beim Konkurs wird so geteilt wie beim Tod. -/
theorem konkurs_wie_tod (u : Umfang) (m : Masse) : teilungBeiEnde .konkurs u m = teilungBeiEnde .tod u m := rfl

end AustrianLawLean.ABGB.Guetergemeinschaft
