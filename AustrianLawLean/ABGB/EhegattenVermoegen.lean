import AustrianLawLean.Grundlagen.Wertung

/-!
# Vermögen der Ehegatten ohne Ehepakt, Schenkungen unter Ehegatten und Verlobten (§§ 1237, 1246, 1247 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), 28. Hauptstück (Ehepakte und Ausstattung):
§ 1237 (`NOR40108834`, „Gesetzlicher ehelicher Güterstand“), § 1246 (`NOR12018988`, „Schenkungen unter Ehegatten und Verlobten“), § 1247 (`NOR12018989`).
Die Gütergemeinschaft steht in `ABGB.Guetergemeinschaft`, die Beendigung der Ehepakte in `ABGB.EhepakteEnde`, die Schenkung im Allgemeinen in `ABGB.Schenkung` und `ABGB.SchenkungRueckforderung`.

Zitate:
* **§ 1237 ABGB:** „Haben Eheleute über die Verwendung ihres Vermögens keine besondere Uebereinkunft getroffen, so behält jeder Ehegatte sein voriges Eigenthumsrecht, und auf das, was ein jeder Theil während der Ehe erwirbt, und auf was immer für eine Art überkommt, hat der andere , solange die Ehe besteht, keinen Anspruch.“ (So steht es im RIS, mit Leerzeichen vor dem Komma.)
* **§ 1246 ABGB:** „Die Gültigkeit oder Ungültigkeit der Schenkungen zwischen Ehegatten wird nach den für die Schenkungen überhaupt bestehenden Gesetzen beurtheilt.“
* **§ 1247 ABGB:** „Was ein Mann seiner Ehegattinn an Schmuck, Edelsteinen und andern Kostbarkeiten zum Putze gegeben hat, wird im Zweifel nicht für gelehnt; sondern für geschenkt angesehen. Wenn aber ein verlobter Theil dem andern; oder auch ein Dritter dem einen oder andern Theile in Rücksicht auf die künftige Ehe etwas zusichert oder schenket; so kann, wenn die Ehe ohne Verschulden des Geschenkgebers nicht erfolgt, die Schenkung widerrufen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1237 (24 Treffer) und § 1247 (12 Treffer): je die ersten zehn gelesen; § 1246 (3 Treffer): alle gelesen; dazu aus der Abfrage zu § 1266 (55 Treffer, die ersten zehn) der Rechtssatz RS0134709. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1237, OGH RS0022290** (`ECLI:AT:OGH0002:1982:RS0022290`, 2 Entscheidungen, zuletzt 1996): Der Grundsatz des § 1237, dass jeder Ehegatte das eingebrachte und das während der Ehe erworbene Vermögen als sein Eigentum behält (Gütertrennung), sei durch das EheRÄG »sogar noch verschärft« worden; »Die volle Gütertrennung besteht bis zur Nichtigerklärung, Scheidung oder Aufhebung der Ehe.« Das Modell führt es als `anspruchAufErwerb`.
* **§ 1237, OGH RS0022328** (`ECLI:AT:OGH0002:1982:RS0022328`, 6 Entscheidungen, zuletzt 2012): Die §§ 81 ff EheG stünden während aufrechter Ehe der Erhebung von Kondiktionsansprüchen zwischen Ehegatten aus zweckverfehlten Leistungen nicht entgegen. **RS0022336** und **RS0013164** (Eigentum und Miteigentum an gemeinsam angeschafften Gebrauchsgegenständen), **RS0022311** (Widerlegung einer ‚Vermutung des § 1237‘, 1977; der heutige Wortlaut enthält keine Vermutung), **RS0047194**, **RS0009332** (Mitarbeit im Betrieb des anderen Ehegatten), **RS0047268** (Drittschaden), **RS0023180** (6. DVEheG) und **RS0104653** (ausländisches Gericht, Kollisionsrecht): gelesen, nicht modelliert.
* **§ 1246, OGH RS0022300** (`ECLI:AT:OGH0002:1985:RS0022300`, 9 Entscheidungen, zuletzt 2013): »War der Zweck von Schenkungen dem von Ehepakten vergleichbar, dann ist § 1266 ABGB analog anwendbar, dh der an der Scheidung schuldlos oder gleichschuldige Eheteil kann die Schenkung widerrufen. Der Schenkung muss also ebenso wie dem Ehepakt die Erwartung zu Grunde gelegen sein, die Ehe werde Bestand haben.« Das Modell führt es als `widerrufNachScheidung` (siehe Spannungen).
* **§ 1246, OGH RS0134709** (`ECLI:AT:OGH0002:2024:RS0134709`, 2024): »Das Recht zum Widerruf einer Schenkung nach § 1266 ABGB analog verjährt nicht in 3 Jahren, sondern erst in 30 Jahren.« Das Modell führt es als `verjaehrungJahre`.
* **§ 1246, OGH RS0022295** (`ECLI:AT:OGH0002:1987:RS0022295`, 1987): Unentgeltliche Leistungen Dritter seien mangels anderer Vereinbarung im Zweifel als Zuwendungen zu gleichen Teilen an beide Ehegatten anzusehen und bei der Rückabwicklung der analog § 1266 widerrufenen Schenkung in diesem Verhältnis zu berücksichtigen. **RS0024591** (Widerruf wegen groben Undanks nach Scheidung aus beiderseitigem Verschulden): gelesen, nicht modelliert.
* **§ 1247, OGH RS0025629** (`ECLI:AT:OGH0002:1962:RS0025629`, 1962): Für den Widerruf nach § 1247 komme es nicht darauf an, »welchen Verlobten das größere Verschulden an der Auflösung des Verlöbnisses trifft, sondern nur darauf, daß die Ehe ohne Verschulden des die Schenkung zurückfordernden Teiles nicht zustandegekommen ist.« Das Modell führt es als `beschenkter_verschulden_egal`.
* **§ 1247, OGH RS0018870** (`ECLI:AT:OGH0002:1993:RS0018870`, 1993): Ein Vorausverzicht auf den Widerruf wegen groben Undanks sei wirkungslos, das könne aber »nicht auch auf den Widerrufsgrund enttäuschter Eheerwartungen bei Schenkungen an Verlobte übertragen werden«; die Gültigkeit eines Widerrufsverzichts stoße »auf keine Bedenken«. Das Modell führt es als Eingabe `vorausverzicht`.
* **§ 1247, OGH RS0017750** (`ECLI:AT:OGH0002:1973:RS0017750`, 9 Entscheidungen, zuletzt 2002): Schenkungen, die mit Rücksicht auf die Ehe gemacht wurden, verlören »trotz Fehlens einer ausdrücklichen gesetzlichen Bestimmung« ihre Gültigkeit, wenn die Annahme des dauernden Fortbestandes der Ehe für den Geschenkgeber der ausschlaggebende Beweggrund war und sich als Irrtum erwies; bloße Erwartungen, Hoffnungen und Vermutungen genügten nicht. Nicht modelliert (Irrtum im Beweggrund, siehe `ABGB.Irrtum`).
* **§ 1247, OGH RS0009373** (`ECLI:AT:OGH0002:1969:RS0009373`, 5 Entscheidungen, zuletzt 1982): Auch Brautleuten, die im Hinblick auf eine unterbliebene Eheschließung Aufwendungen für ihren Partner gemacht haben, stehe der Bereicherungsanspruch nach § 1435 ABGB zu; »§ 1247 2. Satz ABGB stellt eine Sondervorschrift dar«. **RS0022324**, **RS0009377** (Rückforderung von Anschaffungen und Aufwendungen bei Auflösung des Verlöbnisses), **RS0017402**, **RS0009389** (auflösende Bedingung des Nichtzustandekommens der Ehe): gelesen, nicht modelliert.

## Spannungen

### § 1246: Der Wortlaut verweist auf die allgemeinen Schenkungsregeln, die Rechtsprechung gibt dem an der Scheidung schuldlosen oder gleichschuldigen Teil einen Widerruf in Analogie zu § 1266
**Art:** Analogie

**Wortlaut:** § 1246 „Die Gültigkeit oder Ungültigkeit der Schenkungen zwischen Ehegatten wird nach den für die Schenkungen überhaupt bestehenden Gesetzen beurtheilt.“ (`NOR12018988`)

**Rechtsprechung:** OGH RS0022300 (4Ob504/84 u. a., zuletzt 10Ob22/13b, 4. 11. 2013): »War der Zweck von Schenkungen dem von Ehepakten vergleichbar, dann ist § 1266 ABGB analog anwendbar, dh der an der Scheidung schuldlos oder gleichschuldige Eheteil kann die Schenkung widerrufen.«

**Modell:** `widerrufNachScheidung .wortlaut` kennt keinen Widerruf wegen der Scheidung (nur die allgemeinen Gründe, siehe `ABGB.SchenkungRueckforderung`); `widerrufNachScheidung .mitRechtsprechung` gibt ihn unter den Voraussetzungen des Rechtssatzes (`widerruf_lesarten`). Ob der an der Scheidung Mehrschuldige widerrufen kann, sagt der Rechtssatz nicht; das Modell sieht dann keinen Widerruf vor (Annahme).

**Wortlautfragen, die das Modell offenlässt:**
* § 1237 sagt „keinen Anspruch“ „solange die Ehe besteht“; was danach gilt, regelt der Paragraph nicht (RS0022290: Gütertrennung bis zur Nichtigerklärung, Scheidung oder Aufhebung; die Aufteilung nach den §§ 81 ff EheG ist nicht Teil dieses Moduls). Das Modell gibt dann nichtErfasst.
* § 1237 spricht von „besondere Uebereinkunft“ über die Verwendung des Vermögens; ob jede Vereinbarung oder nur ein Ehepakt gemeint ist, sagt der Wortlaut nicht. Das Modell nimmt als Eingabe, ob eine besondere Übereinkunft besteht (besondereUebereinkunft).
* § 1247 Satz 1 spricht vom „Mann“ und seiner „Ehegattinn“; ob die Vorschrift auch umgekehrt oder bei eingetragenen Partnern gilt, sagt der Wortlaut nicht (zu den eingetragenen Partnern siehe § 1217 Abs 2, Paket 8). Das Modell bildet den Wortlaut ab (vomMannAnEhegattin).
* § 1247 Satz 1: „im Zweifel“ gilt nur, wo der Wille der Parteien nicht feststeht; das Modell lässt die Vereinbarung als Eingabe zu (`vereinbart`) und wendet die Zweifelsregel nur ohne sie an (`im_zweifel_geschenkt`, `vereinbarung_geht_vor`).
* § 1247 Satz 2 nennt „Verschulden des Geschenkgebers“; das Verschulden des Beschenkten spielt nach dem Wortlaut und RS0025629 keine Rolle. Ob auch ein Verschulden Dritter am Unterbleiben der Ehe zählt, sagt der Wortlaut nicht; das Modell nimmt nur das Verschulden des Geschenkgebers (`widerruflich`).

## Befunde

* **§ 1237: Ohne besondere Übereinkunft behält jeder sein Eigentum (`ohne_uebereinkunft_getrennt`); der andere Ehegatte hat auf den Erwerb keinen Anspruch, solange die Ehe besteht, nach dem Ende trifft § 1237 keine Aussage (`anspruch_beispiele`).**
* **§ 1246 mit RS0022300: Nach der Rechtsprechung kann der an der Scheidung schuldlose oder gleichschuldige Teil widerrufen, wenn der Zweck dem von Ehepakten vergleichbar war; nach dem Wortlaut allein gibt es diesen Widerruf nicht (`widerruf_lesarten`); die Frist beträgt 30 Jahre (`verjaehrung_dreissig`).**
* **§ 1247 Satz 1: Schmuck und Kostbarkeiten zum Putze gelten im Zweifel als geschenkt, nicht als geliehen; eine feststehende Vereinbarung geht vor (`im_zweifel_geschenkt`, `vereinbarung_geht_vor`).**
* **§ 1247 Satz 2: Eine Schenkung in Rücksicht auf die künftige Ehe ist widerruflich, wenn die Ehe ohne Verschulden des Geschenkgebers nicht erfolgt (`widerruflich_beispiele`); das Verschulden des Beschenkten ändert daran nichts (`beschenkter_verschulden_egal`); ein Vorausverzicht schließt den Widerruf aus (`verzicht_schliesst_aus`).**

**Annahmen:** (1) Alle Tatsachen (Übereinkunft, Bestehen der Ehe, Scheidung, Schuld, Schmuck, Vereinbarung, Rücksicht auf die Ehe, Erfolg der Ehe, Verschulden, Vorausverzicht) sind Eingaben ohne Voreinstellung. (2) Ob der Zweck der Schenkung dem von Ehepakten vergleichbar war (einschließlich der Erwartung des Bestands der Ehe), ist eine Wertung (`ja`, `nein`, `offen`). (3) Die Frist ist in ganzen Jahren angegeben. (4) `nichtErfasst` und `nichtVorgesehen` heißen nur: Die Vorschrift trifft keine Aussage oder sieht den Widerruf nicht vor.

## Nicht modelliert

* § 1237: Die Aufteilung nach Ende der Ehe (§§ 81 ff EheG), Kondiktion zwischen Ehegatten (RS0022328), Eigentum an gemeinsam angeschafften Sachen (RS0022336, RS0013164), Mitarbeit im Betrieb (RS0047194, RS0009332).
* § 1246: Die Gültigkeit der Schenkung selbst (siehe `ABGB.Schenkung`: Form, wirkliche Übergabe), die Rückabwicklung bei Drittleistungen (RS0022295) und der Widerruf wegen groben Undanks (RS0024591).
* § 1247: Der Wille zur Schenkung oder Leihe im Einzelnen, Rückforderung von Aufwendungen und Anschaffungen nach § 1435 (RS0009373, RS0022324, RS0009377), Irrtum im Beweggrund bei Schenkungen mit Rücksicht auf die Ehe (RS0017750), auflösende Bedingung (RS0009389).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1237, 1246, 1247 ABGB, OGH RS0022300, RS0134709, RS0025629 | `ohne_uebereinkunft_getrennt`, `widerruf_lesarten`, `verjaehrung_dreissig`, `widerruflich_nur_ohne_ehe`

namespace AustrianLawLean.ABGB.EhegattenVermoegen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gesetzlicher Güterstand (§ 1237 ABGB) -/

/-- Güterstand der Ehegatten. -/
inductive Gueterstand where
  /-- Ohne besondere Übereinkunft: Jeder behält sein Eigentum (§ 1237). -/
  | getrennt
  /-- Es besteht eine besondere Übereinkunft über das Vermögen (zum Beispiel Gütergemeinschaft); § 1237 gilt nicht. -/
  | nachUebereinkunft
  deriving DecidableEq, Repr

/-- Ob der andere Ehegatte einen Anspruch auf den Erwerb hat. -/
inductive Anspruch where
  /-- Keinen Anspruch (§ 1237, solange die Ehe besteht). -/
  | keiner
  /-- § 1237 trifft keine Aussage (besondere Übereinkunft, oder die Ehe besteht nicht mehr). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1237: Haben die Eheleute keine besondere Übereinkunft getroffen, behält jeder sein voriges Eigentumsrecht (Gütertrennung). -/
def gueterstand (besondereUebereinkunft : Bool) : Gueterstand :=
  if besondereUebereinkunft then .nachUebereinkunft else .getrennt

/-- § 1237: Auf den Erwerb des anderen Ehegatten hat man keinen Anspruch, solange die Ehe besteht. -/
def anspruchAufErwerb (besondereUebereinkunft eheBesteht : Bool) : Anspruch :=
  match gueterstand besondereUebereinkunft, eheBesteht with
  | .getrennt, true => .keiner
  | _, _ => .nichtErfasst

/-- **Befund (§ 1237):** Ohne besondere Übereinkunft gilt die Gütertrennung. -/
theorem ohne_uebereinkunft_getrennt : gueterstand false = .getrennt := by decide

/-- **Beispiel (§ 1237, alle Ausgänge):** Ohne Übereinkunft und bei bestehender Ehe kein Anspruch; nach dem Ende der Ehe oder mit Übereinkunft trifft § 1237 keine Aussage. -/
theorem anspruch_beispiele :
    anspruchAufErwerb false true = .keiner ∧ anspruchAufErwerb false false = .nichtErfasst ∧
    anspruchAufErwerb true true = .nichtErfasst ∧ anspruchAufErwerb true false = .nichtErfasst := by
  decide

/-! ## Schenkungen unter Ehegatten (§ 1246 ABGB) -/

/-- Lesarten: allein der Wortlaut des § 1246 oder der Wortlaut mit RS0022300 (Widerruf analog § 1266). -/
inductive Lesart where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Der Wortlaut mit dem genannten Rechtssatz. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Ob ein Widerruf wegen der Scheidung möglich ist. -/
inductive Widerruf where
  /-- Möglich (RS0022300). -/
  | moeglich
  /-- Nicht vorgesehen. -/
  | nichtVorgesehen
  /-- Es hängt an der offenen Wertung (Zweck wie bei Ehepakten). -/
  | offen
  deriving DecidableEq, Repr

/-- § 1246 mit RS0022300: Der an der Scheidung schuldlose oder gleichschuldige Teil kann die Schenkung widerrufen, wenn ihr Zweck dem von Ehepakten vergleichbar war und ihr die Erwartung des Bestands der Ehe zugrunde lag. Nach dem Wortlaut allein gilt nur das allgemeine Schenkungsrecht, das diesen Widerruf nicht kennt. -/
def widerrufNachScheidung (les : Lesart) (scheidung schuldlosOderGleichschuldig : Bool) (zweckWieEhepakt : Wertung) : Widerruf :=
  match les with
  | .wortlaut => .nichtVorgesehen
  | .mitRechtsprechung =>
    if scheidung = false ∨ schuldlosOderGleichschuldig = false then .nichtVorgesehen
    else match zweckWieEhepakt with
      | .ja => .moeglich
      | .nein => .nichtVorgesehen
      | .offen => .offen

/-- RS0134709: Das Recht zum Widerruf einer Schenkung nach § 1266 analog verjährt in 30 Jahren (Jahre). -/
def verjaehrungJahre : Nat := 30

/-- **Befund (Spannung zu § 1246):** Nach dem Wortlaut allein gibt es keinen Widerruf wegen der Scheidung, nach der Rechtsprechung unter den Voraussetzungen des Rechtssatzes. Fehlt eine Voraussetzung, bleibt es dabei: keine Scheidung, Mehrschuld, Zweck nicht wie bei Ehepakten; ist der Zweck offen, bleibt der Widerruf offen. -/
theorem widerruf_lesarten :
    widerrufNachScheidung .wortlaut true true .ja = .nichtVorgesehen ∧
    widerrufNachScheidung .mitRechtsprechung true true .ja = .moeglich ∧
    widerrufNachScheidung .mitRechtsprechung false true .ja = .nichtVorgesehen ∧
    widerrufNachScheidung .mitRechtsprechung true false .ja = .nichtVorgesehen ∧
    widerrufNachScheidung .mitRechtsprechung true true .nein = .nichtVorgesehen ∧
    widerrufNachScheidung .mitRechtsprechung true true .offen = .offen := by
  decide

/-- **Befund (RS0134709):** Die Frist für den Widerruf nach § 1266 analog beträgt 30 Jahre, nicht 3 Jahre. -/
theorem verjaehrung_dreissig : verjaehrungJahre = 30 ∧ verjaehrungJahre ≠ 3 := by
  decide

/-! ## Schmuck und Verlobungsgeschenke (§ 1247 ABGB) -/

/-- Rechtsnatur der Überlassung von Schmuck. -/
inductive Rechtsnatur where
  /-- Geschenkt. -/
  | geschenkt
  /-- Geliehen. -/
  | geliehen
  /-- § 1247 Satz 1 gilt nicht (nicht vom Mann an die Ehegattin zum Putze). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Vereinbarung der Parteien über die Rechtsnatur. -/
inductive Vereinbarung where
  /-- Geschenkt. -/
  | geschenkt
  /-- Geliehen. -/
  | geliehen
  deriving DecidableEq, Repr

/-- § 1247 Satz 1: Was ein Mann seiner Ehegattin an Schmuck, Edelsteinen und anderen Kostbarkeiten zum Putze gegeben hat, gilt im Zweifel als geschenkt, nicht als geliehen. Steht eine Vereinbarung fest, geht sie vor (`vereinbart`). -/
def schmuckNatur (vomMannAnEhegattin zumPutze : Bool) (vereinbart : Option Vereinbarung) : Rechtsnatur :=
  if vomMannAnEhegattin = false ∨ zumPutze = false then .nichtErfasst
  else match vereinbart with
    | some .geschenkt => .geschenkt
    | some .geliehen => .geliehen
    | none => .geschenkt

/-- **Befund (§ 1247 Satz 1):** Im Zweifel, also ohne feststehende Vereinbarung, gilt der Schmuck als geschenkt. -/
theorem im_zweifel_geschenkt : schmuckNatur true true none = .geschenkt := by decide

/-- **Befund (§ 1247 Satz 1):** Eine feststehende Vereinbarung geht der Zweifelsregel vor: Ausdrücklich Geliehenes bleibt geliehen. Außerhalb von Mann, Ehegattin und Putz gilt die Regel nicht. -/
theorem vereinbarung_geht_vor :
    schmuckNatur true true (some .geliehen) = .geliehen ∧ schmuckNatur true true (some .geschenkt) = .geschenkt ∧
    schmuckNatur false true none = .nichtErfasst ∧ schmuckNatur true false none = .nichtErfasst := by
  decide

/-- Die Zuwendung in Rücksicht auf die künftige Ehe. Keine Voreinstellungen. -/
structure Zuwendung where
  /-- Zugesichert oder geschenkt in Rücksicht auf die künftige Ehe, von einem Verlobten oder einem Dritten (§ 1247 Satz 2). -/
  inRuecksichtAufEhe : Bool
  /-- Die Ehe ist erfolgt. -/
  eheErfolgt : Bool
  /-- Den Geschenkgeber trifft ein Verschulden am Unterbleiben der Ehe. -/
  verschuldenDesGeschenkgebers : Bool
  /-- Den Beschenkten trifft ein Verschulden am Unterbleiben der Ehe (RS0025629: ohne Bedeutung). -/
  verschuldenDesBeschenkten : Bool
  /-- Auf den Widerruf ist vorab verzichtet worden (RS0018870: gültig). -/
  vorausverzicht : Bool
  deriving DecidableEq, Repr

/-- § 1247 Satz 2 mit RS0018870: Die Schenkung kann widerrufen werden, wenn sie in Rücksicht auf die künftige Ehe gemacht wurde, die Ehe nicht erfolgt, den Geschenkgeber kein Verschulden trifft und nicht vorab auf den Widerruf verzichtet wurde. -/
def widerruflich (z : Zuwendung) : Bool :=
  z.inRuecksichtAufEhe && !z.eheErfolgt && !z.verschuldenDesGeschenkgebers && !z.vorausverzicht

/-- **Beispiel (§ 1247 Satz 2, jede Bedingung einzeln verletzt):** Mit allen Voraussetzungen widerruflich; fehlt eine (keine Rücksicht auf die Ehe, Ehe erfolgt, Verschulden des Geschenkgebers, Vorausverzicht), nicht. -/
theorem widerruflich_beispiele :
    widerruflich ⟨true, false, false, false, false⟩ = true ∧ widerruflich ⟨false, false, false, false, false⟩ = false ∧
    widerruflich ⟨true, true, false, false, false⟩ = false ∧ widerruflich ⟨true, false, true, false, false⟩ = false ∧
    widerruflich ⟨true, false, false, false, true⟩ = false := by
  decide

/-- **Befund (RS0025629):** Das Verschulden des Beschenkten ändert am Widerruf nichts, auch nicht ein größeres. -/
theorem beschenkter_verschulden_egal (z : Zuwendung) (a b : Bool) :
    widerruflich { z with verschuldenDesBeschenkten := a } = widerruflich { z with verschuldenDesBeschenkten := b } := by
  rfl

/-- **Befund (RS0018870):** Ein Vorausverzicht schließt den Widerruf aus, gleich wie die übrigen Umstände stehen. -/
theorem verzicht_schliesst_aus (z : Zuwendung) : widerruflich { z with vorausverzicht := true } = false := by
  simp [widerruflich]

/-- **Befund (§ 1247 Satz 2):** Widerruflich ist nur, wo die Ehe nicht erfolgt ist. -/
theorem widerruflich_nur_ohne_ehe (z : Zuwendung) (h : widerruflich z = true) : z.eheErfolgt = false := by
  cases hz : z.eheErfolgt <;> simp_all [widerruflich]

end AustrianLawLean.ABGB.EhegattenVermoegen
