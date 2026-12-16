import AustrianLawLean.Grundlagen.Wertung

/-!
# Ende der Ehepakte bei Nichtigerklärung, Scheidung und Aufhebung der Ehe (§§ 1265, 1266 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), 28. Hauptstück (Ehepakte und Ausstattung):
§ 1265 (`NOR40108838`, „Nichtigerklärung der Ehe“), § 1266 (`NOR40173058`, „Scheidung oder Aufhebung der Ehe“).
Der Begriff der Ehepakte (§ 1217, Paket 8) steht nicht in diesem Modul; die Gütergemeinschaft in `ABGB.Guetergemeinschaft`, der Erbvertrag in `ABGB.Erbvertrag`.

Zitate:
* **§ 1265 ABGB:** „Wird eine Ehe für ungültig erklärt; so zerfallen auch die Ehe-Pacte; das Vermögen kommt, in so fern es vorhanden ist, in den vorigen Stand zurück. Der schuldtragende Theil hat aber den schuldlosen Theile Entschädigung zu leisten.“
* **§ 1266 ABGB:** „Im Fall einer Scheidung oder Aufhebung der Ehe mit gleichteiligem oder ohne Verschulden oder einer Scheidung im Einvernehmen sind die Ehepakte für beide Teile erloschen, sofern keine andere Vereinbarung getroffen wurde. Ansonsten gebührt dem schuldlosen oder minderschuldigen Ehegatten nicht nur volle Genugtuung, sondern ab dem Zeitpunkt der Scheidung alles dasjenige, was ihm in den Ehepakten auf den Fall des Überlebens bedungen worden ist. Das Vermögen, worüber eine Gütergemeinschaft bestanden hat, wird wie im Falle des Todes geteilt, und das Recht aus einem Erbvertrag bleibt dem Schuldlosen oder Minderschuldigen auf den Todesfall vorbehalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1265 (7 Treffer): alle gelesen; § 1266 (55 Treffer): die ersten zehn gelesen. Nicht abgefragt: die übrigen 45 Treffer zu § 1266, VwGH und VfGH.
* **§ 1265, OGH RS0025555** (`ECLI:AT:OGH0002:1939:RS0025555`, 1939): »Aus dem Grundsatz, daß § 1265 nur beim Vorhandensein von Ehepakten gilt, folgt nicht, daß bei Gütertrennung ein Ehegatte Zuwendungen behalten darf, welche ihn nur mit Rücksicht auf den Bestand der Ehe aus dem Vermögen des anderen Ehegatten gemacht worden sind und ihn bereichert erscheinen lassen.« Das Modell führt es als Eingabe `ehepakteVorhanden`.
* **§ 1265, OGH RS0025539** (`ECLI:AT:OGH0002:1937:RS0025539`, 2 Entscheidungen, zuletzt 1950): Der gutgläubige Ehegatte könne vom schuldigen Teil Ersatz für jene Vermögensnachteile fordern, die ihn ohne Abschluss der ungültigen Ehe nicht getroffen hätten; niemals aber könne die Gattin vom Scheinehegatten auf Grund dieser Gesetzesstelle den Unterhalt begehren. **RS0025552** (`ECLI:AT:OGH0002:1938:RS0025552`, 1938): Sei die Ehe aus dem Verschulden eines Teiles für ungültig erklärt worden, sei der schuldige Teil zur Rückstellung des auf Grund der Ehepakten Empfangenen nur Zug um Zug gegen Rückstellung des von ihm eingebrachten Vermögens verpflichtet. Nicht modelliert (Höhe und Abwicklung).
* **§ 1265, OGH RS0022341** (`ECLI:AT:OGH0002:1971:RS0022341`, 1971): Die Bestimmung, wonach der schuldtragende Teil dem schuldlosen Entschädigung zu leisten hat, sei »durch § 31 EheG fast bedeutungslos geworden«. Das Modell führt die Entschädigung nach dem Wortlaut; ob dieser Satz auf die heutige Fassung des EheG zutrifft, wurde nicht geprüft.
* **§ 1265, OGH RS0022212** (`ECLI:AT:OGH0002:1962:RS0022212`, 5 Entscheidungen, zuletzt 2001): Bei der Aufhebung der Gütergemeinschaft sei für den Aufteilungsschlüssel allein von Bedeutung, wie viel die von jedem Ehegatten eingebrachten Sachen im Zeitpunkt der Einbringung wert waren. **RS0024129** (Ungültigerklärung der Ehe ohne Einfluss auf ein während der Ehe geschlossenes Darlehen): gelesen, nicht modelliert.
* **§ 1266, OGH RS0022395** (`ECLI:AT:OGH0002:1983:RS0022395`, 7 Entscheidungen, zuletzt 2018): »Für das eheliche Gebrauchsvermögen ist auch bei Vorliegen einer Gütergemeinschaft die Regelung der §§ 81 ff EheG anzuwenden.« **RS0022434** (`ECLI:AT:OGH0002:1982:RS0022434`, 9 Entscheidungen, zuletzt 2018): »§ 1266 ABGB steht der Anwendung der Aufteilungsgrundsätze nach den §§ 81 ff EheG nicht entgegen.« **RS0022390** (`ECLI:AT:OGH0002:1985:RS0022390`, 3 Entscheidungen, zuletzt 2002): »Unterliegen in Gütergemeinschaft unter Lebenden stehende Vermögenswerte nicht der Aufteilung, kommt im Fall der Scheidung die Vorschriften des § 1266 ABGB wieder zu Geltung.« Das Modell führt es als Lesart mit Rechtsprechung (siehe Spannungen).
* **§ 1266, OGH RS0113358** (`ECLI:AT:OGH0002:2000:RS0113358`, 26 Entscheidungen, zuletzt 2025): Bei Schenkungen eines Ehegatten an den anderen bleibe der Wert der geschenkten Sache bei der Ermittlung des Ausgleichsbetrags weitestgehend außer Betracht; es entspreche aber der Billigkeit, »die vereinbarte Gütergemeinschaft nicht unbeachtet zu lassen« und nur auf Veränderungen der Marktlage zurückzuführende Wertsteigerungen in sinngemäßer Anwendung des § 1266 nach dem Verhältnis der Einbringungswerte aufzuteilen. **RS0114449**: Mehrwert aus Arbeitsleistungen beider zu gleichen Teilen. **RS0033063**: Einwand des Widerrufs im Aufteilungsverfahren. Nicht modelliert.
* **§ 1266, OGH RS0022300** (`ECLI:AT:OGH0002:1985:RS0022300`): Analoge Anwendung des § 1266 auf Schenkungen unter Ehegatten (siehe `ABGB.EhegattenVermoegen`). **RS0134709**: Verjährung dieses Widerrufs nach 30 Jahren (ebenda). **RS0015802** (Verwirklichung der Ehepakte bei unterlassener Grundbuchslage) und **RS0015280** (Fruchtgenuss als Gegenstand eines Ehepakts, Löschung zufolge Scheidung): gelesen, nicht modelliert.

## Spannungen

### § 1266: Der Wortlaut teilt die Gütergemeinschaft wie im Todesfall, die Rechtsprechung lässt das eheliche Gebrauchsvermögen nach den §§ 81 ff EheG aufteilen
**Art:** Ergänzung

**Wortlaut:** § 1266 „Das Vermögen, worüber eine Gütergemeinschaft bestanden hat, wird wie im Falle des Todes geteilt“ (`NOR40173058`)

**Rechtsprechung:** OGH RS0022395 (8Ob502/83 u. a., zuletzt 1Ob10/18d, 30. 1. 2018): »Für das eheliche Gebrauchsvermögen ist auch bei Vorliegen einer Gütergemeinschaft die Regelung der §§ 81 ff EheG anzuwenden.« Ebenso OGH RS0022434 (3Ob657/81 u. a., zuletzt 1Ob10/18d, 30. 1. 2018): »§ 1266 ABGB steht der Anwendung der Aufteilungsgrundsätze nach den §§ 81 ff EheG nicht entgegen.«

**Modell:** `teilungsregel .wortlaut` kennt nur die Teilung wie im Todesfall; `teilungsregel .mitRechtsprechung` wendet die Aufteilung nach dem EheG an, soweit der Vermögenswert ihr unterliegt, und sonst, mit RS0022390, wieder § 1266 (`teilungsregel_lesarten`). Welche Vermögenswerte der Aufteilung unterliegen, regelt das EheG und ist hier Eingabe (unterliegtAufteilungNachEheG).

**Wortlautfragen, die das Modell offenlässt:**
* § 1265 sagt „für ungültig erklärt“; ob jede Nichtigkeit und Aufhebung der Ehe gemeint ist, sagt der Wortlaut nicht. Das Modell nimmt die Eingabe, dass die Ehe für ungültig erklärt ist.
* § 1265 Satz 2 setzt einen schuldtragenden und einen schuldlosen Teil voraus. Sind beide schuldig oder keiner, sagt der Wortlaut nichts; das Modell gibt dann keinen Entschädigungsanspruch an (`entschaedigung_beispiele`).
* § 1266 Satz 1 nennt Scheidung oder Aufhebung „mit gleichteiligem oder ohne Verschulden“ und die Scheidung im Einvernehmen; Satz 2 beginnt mit „Ansonsten“. Wie es dem Schuldigen oder Mehrschuldigen ergeht, sagt der Wortlaut nicht ausdrücklich (nur dem Schuldlosen oder Minderschuldigen „gebührt“ etwas); das Modell gibt für ihn `nichtGeregelt`.
* § 1266 Satz 3 „wie im Falle des Todes geteilt“: Ob die Teilung auch in den Fällen des Satzes 1 gilt (Ehepakte „erloschen“), sagt der Wortlaut nicht; das Modell wendet sie für jede Art der Scheidung an.
* § 1266 Satz 3 „Recht aus einem Erbvertrag bleibt … auf den Todesfall vorbehalten“: Was dem Schuldigen geschieht, sagt der Wortlaut nicht.

## Befunde

* **§ 1265: Ehepakte zerfallen nur, wenn welche bestehen und die Ehe für ungültig erklärt ist (`zerfall_beispiele`); der schuldtragende Teil leistet dem schuldlosen Entschädigung, nur dann (`entschaedigung_beispiele`); zurückgestellt wird höchstens das Eingebrachte und höchstens das Vorhandene (`rueckstellung_hoechstens`).**
* **§ 1266 Satz 1: Bei gleichteiligem Verschulden, ohne Verschulden und bei einvernehmlicher Scheidung sind die Ehepakte für beide erloschen, außer eine andere Vereinbarung besteht, dann gilt diese (`erloschen_beide`, `andere_vereinbarung_geht_vor`).**
* **§ 1266 Satz 2 und 3: Dem schuldlosen oder minderschuldigen Ehegatten gebühren das auf den Fall des Überlebens Bedungene ab der Scheidung, Genugtuung und der Vorbehalt aus dem Erbvertrag; dem Schuldigen gibt der Wortlaut nichts (`schuldloser_beguenstigt`, `schuldiger_nicht_geregelt`, `beguenstigt_nur_einseitig`, `ohne_einseitiges_verschulden_keiner`).**
* **§ 1266 Satz 3 mit Rechtsprechung: Das Gebrauchsvermögen wird nach dem EheG aufgeteilt, anderes wie beim Tod (`teilungsregel_lesarten`).**

**Annahmen:** (1) Alle Tatsachen (Ungültigerklärung, Vorhandensein von Ehepakten, Schuld, Art der Scheidung, andere Vereinbarung, Aufteilbarkeit nach dem EheG, Beträge in ganzen Cent) sind Eingaben ohne Voreinstellung. (2) Die Zuordnung der Schuld ist eine Eingabe; wer „minderschuldig“ ist, wird nicht bewertet. (3) `nichtGeregelt` heißt nur: Der Wortlaut sagt dazu nichts.

## Nicht modelliert

* Höhe und Abwicklung der Entschädigung und Rückstellung (RS0025539, RS0025552, RS0022341), die Aufteilung nach den §§ 81 ff EheG selbst und Wertsteigerungen bei Schenkungen (RS0113358, RS0114449, RS0033063, RS0022212) sowie der Zeitpunkt der Auflösung (RS0025544).
* Die Teilung der Gütergemeinschaft im Einzelnen (siehe `ABGB.Guetergemeinschaft`), das Recht aus dem Erbvertrag (siehe `ABGB.Erbvertrag`), der Fruchtgenuss als Gegenstand eines Ehepakts (RS0015280) und die Form der Ehepakte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1265, 1266 ABGB, OGH RS0022395, RS0022434 | `zerfall_beispiele`, `rueckstellung_hoechstens`, `schuldloser_beguenstigt`, `teilungsregel_lesarten`

namespace AustrianLawLean.ABGB.EhepakteEnde

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die beiden Ehegatten. -/
inductive Ehegatte where
  | a
  | b
  deriving DecidableEq, Repr

/-! ## Nichtigerklärung (§ 1265 ABGB) -/

/-- Verschulden an der Ungültigkeit der Ehe (§ 1265 Satz 2). -/
inductive Schuld where
  /-- Keiner trägt Schuld. -/
  | keiner
  /-- Beide tragen Schuld. -/
  | beide
  /-- Nur Ehegatte `a` ist schuldtragend. -/
  | nurA
  /-- Nur Ehegatte `b` ist schuldtragend. -/
  | nurB
  deriving DecidableEq, Repr

/-- § 1265 Satz 1: Wird die Ehe für ungültig erklärt, zerfallen auch die Ehepakte; das gilt nur, wo Ehepakte bestehen (RS0025555). -/
def ehepakteZerfallen (ehepakteVorhanden eheFuerUngueltigErklaert : Bool) : Bool :=
  ehepakteVorhanden && eheFuerUngueltigErklaert

/-- § 1265 Satz 2: Der schuldtragende Teil hat dem schuldlosen Entschädigung zu leisten (Schuldner, Gläubiger). Ohne genau einen schuldtragenden Teil trifft der Wortlaut keine Aussage (`none`). -/
def entschaedigung (s : Schuld) : Option (Ehegatte × Ehegatte) :=
  match s with
  | .nurA => some (.a, .b)
  | .nurB => some (.b, .a)
  | .keiner => none
  | .beide => none

/-- § 1265 Satz 1: Das Vermögen kommt, soweit es vorhanden ist, in den vorigen Stand zurück: Zurückgestellt wird höchstens das Eingebrachte und höchstens das Vorhandene (Cent). -/
def rueckstellung (eingebracht vorhanden : Nat) : Nat := min eingebracht vorhanden

/-- **Beispiel (§ 1265 Satz 1, alle Ausgänge):** Nur mit Ehepakten und bei ungültiger Ehe zerfallen sie. -/
theorem zerfall_beispiele :
    ehepakteZerfallen true true = true ∧ ehepakteZerfallen true false = false ∧ ehepakteZerfallen false true = false := by
  decide

/-- **Beispiel (§ 1265 Satz 2, alle Ausgänge):** Nur wenn genau ein Teil schuldtragend ist, schuldet er dem anderen die Entschädigung. -/
theorem entschaedigung_beispiele :
    entschaedigung .nurA = some (.a, .b) ∧ entschaedigung .nurB = some (.b, .a) ∧
    entschaedigung .keiner = none ∧ entschaedigung .beide = none := by
  decide

/-- **Befund (§ 1265 Satz 2):** Der Schuldner der Entschädigung ist nie derselbe wie ihr Gläubiger. -/
theorem entschaedigung_zwei_personen (s : Schuld) (x y : Ehegatte) (h : entschaedigung s = some (x, y)) : x ≠ y := by
  cases s <;> simp_all [entschaedigung] <;> (rcases h with ⟨rfl, rfl⟩; decide)

/-- **Befund (§ 1265 Satz 1):** Zurückgestellt wird nie mehr als eingebracht und nie mehr als vorhanden; ist beides gleich, genau das. -/
theorem rueckstellung_hoechstens (e v : Nat) : rueckstellung e v ≤ e ∧ rueckstellung e v ≤ v := by
  simp only [rueckstellung]
  omega

/-- **Beispiel (§ 1265 Satz 1, beide Seiten der Grenze):** Eingebracht 100, vorhanden 99: 99; vorhanden 100: 100; vorhanden 101: 100. -/
theorem rueckstellung_beispiele : rueckstellung 100 99 = 99 ∧ rueckstellung 100 100 = 100 ∧ rueckstellung 100 101 = 100 := by
  decide

/-! ## Scheidung und Aufhebung (§ 1266 ABGB) -/

/-- Art der Scheidung oder Aufhebung (§ 1266 Satz 1 und 2). -/
inductive Scheidung where
  /-- Scheidung oder Aufhebung mit gleichteiligem Verschulden. -/
  | gleichteilig
  /-- Scheidung oder Aufhebung ohne Verschulden. -/
  | ohneVerschulden
  /-- Scheidung im Einvernehmen. -/
  | einvernehmlich
  /-- Einseitiges Verschulden: der angegebene Ehegatte ist schuldlos oder minderschuldig. -/
  | einseitig (schuldlosOderMinderschuldig : Ehegatte)
  deriving DecidableEq, Repr

/-- Stellung eines Ehegatten nach der Scheidung hinsichtlich der Ehepakte. -/
inductive Stellung where
  /-- Die Ehepakte sind erloschen (§ 1266 Satz 1). -/
  | erloschen
  /-- Die andere Vereinbarung gilt (§ 1266 Satz 1 „sofern keine andere Vereinbarung getroffen wurde“). -/
  | vereinbarungMassgebend
  /-- Ihm gebührt ab der Scheidung, was ihm auf den Fall des Überlebens bedungen wurde (§ 1266 Satz 2). -/
  | ueberlebensrechtAbScheidung
  /-- Der Wortlaut sagt nichts (Schuldiger oder Mehrschuldiger). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1266 Satz 1 und 2: Stellung des Ehegatten `wer`. -/
def stellung (s : Scheidung) (andereVereinbarung : Bool) (wer : Ehegatte) : Stellung :=
  match s with
  | .gleichteilig => if andereVereinbarung then .vereinbarungMassgebend else .erloschen
  | .ohneVerschulden => if andereVereinbarung then .vereinbarungMassgebend else .erloschen
  | .einvernehmlich => if andereVereinbarung then .vereinbarungMassgebend else .erloschen
  | .einseitig w => if wer = w then .ueberlebensrechtAbScheidung else .nichtGeregelt

/-- § 1266 Satz 2 und 3: Dem schuldlosen oder minderschuldigen Ehegatten gebühren volle Genugtuung, das Überlebensrecht aus den Ehepakten und der Vorbehalt des Rechts aus einem Erbvertrag. -/
def beguenstigt (s : Scheidung) (wer : Ehegatte) : Bool :=
  match s with
  | .einseitig w => decide (wer = w)
  | _ => false

/-- **Befund (§ 1266 Satz 1):** Bei gleichteiligem Verschulden, ohne Verschulden und bei einvernehmlicher Scheidung sind die Ehepakte für beide Teile erloschen. -/
theorem erloschen_beide (wer : Ehegatte) :
    stellung .gleichteilig false wer = .erloschen ∧ stellung .ohneVerschulden false wer = .erloschen ∧
    stellung .einvernehmlich false wer = .erloschen := by
  simp [stellung]

/-- **Befund (§ 1266 Satz 1):** Eine andere Vereinbarung geht vor. -/
theorem andere_vereinbarung_geht_vor (wer : Ehegatte) :
    stellung .gleichteilig true wer = .vereinbarungMassgebend ∧ stellung .ohneVerschulden true wer = .vereinbarungMassgebend ∧
    stellung .einvernehmlich true wer = .vereinbarungMassgebend := by
  simp [stellung]

/-- **Befund (§ 1266 Satz 2):** Der schuldlose oder minderschuldige Ehegatte erhält ab der Scheidung, was ihm auf den Fall des Überlebens bedungen wurde, und ist begünstigt. -/
theorem schuldloser_beguenstigt (w : Ehegatte) (v : Bool) :
    stellung (.einseitig w) v w = .ueberlebensrechtAbScheidung ∧ beguenstigt (.einseitig w) w = true := by
  simp [stellung, beguenstigt]

/-- **Befund (§ 1266 Satz 2, Wortlautfrage):** Für den anderen Ehegatten sagt der Wortlaut nichts. -/
theorem schuldiger_nicht_geregelt :
    stellung (.einseitig .a) false .b = .nichtGeregelt ∧ stellung (.einseitig .b) true .a = .nichtGeregelt ∧
    beguenstigt (.einseitig .a) .b = false := by
  decide

/-- **Befund (§ 1266 Satz 2 und 3):** Begünstigt ist höchstens ein Ehegatte: Sind zwei begünstigt, so sind sie derselbe. -/
theorem beguenstigt_nur_einseitig (s : Scheidung) (x y : Ehegatte) (hx : beguenstigt s x = true) (hy : beguenstigt s y = true) : x = y := by
  cases s <;> simp_all [beguenstigt]

/-- **Befund (§ 1266 Satz 1):** Bei gleichteiligem Verschulden, ohne Verschulden und bei einvernehmlicher Scheidung ist keiner der Ehegatten begünstigt. -/
theorem ohne_einseitiges_verschulden_keiner (wer : Ehegatte) :
    beguenstigt .gleichteilig wer = false ∧ beguenstigt .ohneVerschulden wer = false ∧ beguenstigt .einvernehmlich wer = false := by
  simp [beguenstigt]

/-- Lesarten: allein der Wortlaut des § 1266 Satz 3 oder der Wortlaut mit RS0022395, RS0022434 und RS0022390. -/
inductive Lesart where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Der Wortlaut mit den genannten Rechtssätzen. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Nach welchen Regeln das Vermögen der Gütergemeinschaft geteilt wird. -/
inductive Teilungsregel where
  /-- Wie im Falle des Todes (§ 1266 Satz 3, siehe `ABGB.Guetergemeinschaft`). -/
  | wieImTodesfall
  /-- Aufteilung nach den §§ 81 ff EheG (RS0022395). -/
  | aufteilungNachEheG
  deriving DecidableEq, Repr

/-- § 1266 Satz 3 mit RS0022395 und RS0022390: Nach dem Wortlaut wird das Vermögen wie im Todesfall geteilt; mit der Rechtsprechung gilt für den Teil, der der Aufteilung nach dem EheG unterliegt (eheliches Gebrauchsvermögen), diese, für den Rest wieder § 1266. -/
def teilungsregel (les : Lesart) (unterliegtAufteilungNachEheG : Bool) : Teilungsregel :=
  match les with
  | .wortlaut => .wieImTodesfall
  | .mitRechtsprechung => if unterliegtAufteilungNachEheG then .aufteilungNachEheG else .wieImTodesfall

/-- **Befund (Spannung zu § 1266):** Für das aufteilbare Vermögen gilt nach dem Wortlaut die Teilung wie im Todesfall, nach der Rechtsprechung die Aufteilung nach dem EheG; für anderes Vermögen stimmen beide überein. -/
theorem teilungsregel_lesarten :
    teilungsregel .wortlaut true = .wieImTodesfall ∧ teilungsregel .mitRechtsprechung true = .aufteilungNachEheG ∧
    teilungsregel .wortlaut false = .wieImTodesfall ∧ teilungsregel .mitRechtsprechung false = .wieImTodesfall := by
  decide

end AustrianLawLean.ABGB.EhepakteEnde
