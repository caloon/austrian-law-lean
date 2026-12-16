import AustrianLawLean.ABGB.Erbantritt

/-!
# Bindung an Ausschlagung und Erbantrittserklärung, Inventar, Berufung auf das Gesetz, Übertragung des Erbrechts (§§ 806 bis 809 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Fünfzehntes Hauptstück „Von der Erbfolge“ (Abschnitt Erbantritt): § 806 (`NOR40173017`), § 807 (`NOR40173018`), § 808 (`NOR40173019`), § 809 (`NOR40173020`, „Übertragung des Erbrechts“). Die Erbantrittserklärung, ihre Arten und die Haftung (§§ 797 bis 805) enthält `ABGB.Erbantritt`; sie wird hier wiederverwendet (`Erbantritt.Art`, `Erbantritt.Entscheidung`, `Erbantritt.eigenesVermoegen`).

Zitate:
* **§ 806 ABGB:** „Der Erbe kann weder die Ausschlagung noch seine Erbantrittserklärung widerrufen noch seine unbedingte in eine bedingte Erbantrittserklärung ändern und sich die Errichtung des Inventars vorbehalten.“
* **§ 807 ABGB:** „Wenn auch nur ein Miterbe eine bedingte Erbantrittserklärung abgibt, so ist ein Inventar zu errichten, das der Verlassenschaftsabhandlung zu Grunde zu legen ist. Nach Errichtung eines Inventars genießt auch ein Erbe, der eine unbedingte Erbantrittserklärung abgegeben hat, die damit verbundene Haftungsbeschränkung.“
* **§ 808 Abs 1 ABGB:** „Wird eine Person zum Erben eingesetzt, der auch ohne letztwillige Verfügung das Erbrecht ganz oder zum Teil gebührt hätte, so ist sie nicht befugt, sich auf die gesetzliche Erbfolge zu berufen, wenn dadurch vom Verstorbenen getroffene Anordnungen unausgeführt blieben. In einem solchen Fall muss sie die Erbschaft entweder aus dem letzten Willen antreten oder sie zur Gänze ausschlagen.“ **Abs 2:** „Eine pflichtteilsberechtigte Person kann die Erbschaft nicht unter dem Vorbehalt ihres Pflichtteiles ausschlagen.“
* **§ 809 ABGB:** „Stirbt der Erbe, bevor er die angefallene Erbschaft angetreten oder ausgeschlagen hat, so treten seine Erben in das Recht, die Erbschaft anzunehmen oder auszuschlagen, ein (§ 537).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 806 (21 Treffer, die ersten zehn gelesen, elf nicht abgefragt), § 807 (5 Treffer, alle gelesen), § 808 (7 Treffer, alle gelesen), § 809 (5 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze sprechen noch von der „Erbserklärung“ (Recht vor dem ErbRÄG 2015; RS0015492 von 1936, RS0014958 von 1968, RS0015494 von 1957, RS0013035 von 1975 sind nicht zum heutigen Wortlaut ergangen, der Wortlaut des damaligen Paragraphen wurde nicht verglichen; `Lesart.rechtsprechung` in § 808 und `uebergang809` sind daher Übertragungen; `Handlungsweise.ausschlagenTeilweise` ist schon vom Wortlaut „zur Gänze ausschlagen“ (§ 808 Abs 1 Satz 2) gedeckt und von RS0015494 nur bestätigt); die Bindungswirkung ist ihrem Inhalt nach auf die Erbantrittserklärung übertragbar, wo ausdrücklich angemerkt.
* **§ 806, OGH RS0015492** (`ECLI:AT:OGH0002:1936:RS0015492`, 1Ob25/36, 15. 1. 1936, zuletzt 6Ob142/13w): »Die Erbserklärung kann selbst dann, wenn sie vom Gerichte noch nicht angenommen wurde, nicht mehr widerrufen werden.« **RS0013043** (`ECLI:AT:OGH0002:1949:RS0013043`, 2Ob361/48, zuletzt 2Ob24/24d, 21. 3. 2024): »Die Erklärung, eine Erbschaft auszuschlagen, kann ebensowenig wie eine Erbserklärung (§ 806 ABGB) widerrufen werden.« Das Modell führt beides (`aenderung806`), es deckt sich mit dem Wortlaut.
* **§ 806, OGH RS0015100** (`ECLI:AT:OGH0002:1994:RS0015100`, 5Ob533/93, 25. 1. 1994): »Bedingte Erbserklärungen können noch vor der Inventarisierung in unbedingte umgewandelt werden; dies gilt jedoch nicht für bereits unbedingt abgegebene Erbserklärungen.« Das Modell führt die Unzulässigkeit der Änderung von unbedingt auf bedingt (`aenderung806`); die Umwandlung bedingt in unbedingt sagt § 806 selbst nicht, das Modell gibt dafür keine Aussage. **RS0015099** (`ECLI:AT:OGH0002:1994:RS0015099`, 5Ob533/93, zuletzt 1Ob279/06w): Die Errichtung eines Inventars komme ‚aus welchem Grunde immer‘ auch den unbedingt erbserklärten Erben zugute (§ 807). Das Modell führt es (`wirksameHaftungsart807` hängt nur davon ab, ob ein Inventar errichtet wurde).
* **§ 806, OGH RS0116138** (`ECLI:AT:OGH0002:2002:RS0116138`, 4Ob33/02k, 12. 2. 2002): »Da die Erbserklärung unwiderruflich ist (§806 ABGB), kann sie nur beschränkt geändert werden. Bis zur Rechtskraft der Einantwortung kann der Titel geändert werden; die nachträgliche Änderung der in Anspruch genommenen Erbquote wird (zumindest dann) als zulässig angesehen, wenn sie auf Änderungen im Verlassenschaftsverfahren zurückzuführen ist.« Das Modell gibt für eine Änderung von Titel oder Quote keine Aussage (`Wunsch.titelOderQuote`).
* **§ 806, übrige gelesene Rechtssätze** (RS0113461, RS0008006, RS0013014, RS0132335, RS0005936, RS0015381): Anfechtung der Erbserklärung nach §§ 869 ff (prozessuale Erklärung), Anerkenntnis eines besseren Erbrechts, Form der Ausschlagung vor dem Gerichtskommissär, Rücknahme eines Antrags der Finanzprokuratur, Wirksamkeit mit Unterschrift, sozinische Kautel. Nicht modelliert.
* **§ 807, OGH RS0111972** (`ECLI:AT:OGH0002:1963:RS0111972`, 7Ob329/63, 11. 12. 1963, zuletzt 1Ob279/06w): »Durch § 807 ABGB wird die Rechtswohltat des Inventars auch dem unbedingt erbserklärten Erben unbegrenzt eingeräumt, wenn das Inventar (hier: wegen minderjähriger Erben) vor der Einantwortung errichtet wurde.« Das Modell führt es (`wirksameHaftungsart807`). **RS0006042**, **RS0007893** (je gelesen): Inhalt der Einantwortungsurkunde und Verhältnis zur Annahme des Vermögensbekenntnisses; nicht modelliert.
* **§ 808, OGH RS0013035** (`ECLI:AT:OGH0002:1975:RS0013035`, 7Ob202/75, 13. 11. 1975, zuletzt 3Ob141/12z): »Der Zweck des § 808 ABGB besteht nicht darin, dem gesetzlichen Erben die Bestreitung der Gültigkeit der letztwilligen Verfügung unmöglich zu machen. Die Gesetzesstelle schützt nur gültige letztwillige Anordnungen.« Das Modell führt es (`Lesart.rechtsprechung`), siehe Spannungen. **RS0015494** (`ECLI:AT:OGH0002:1957:RS0015494`, 1Ob494/57, 30. 10. 1957, zuletzt 1Ob167/67): »§ 808 ABGB findet auch bei der nur teilweisen Ausschlagung der Erbschaft durch den Testamentserben Anwendung.« Das Modell führt es (`Handlungsweise.ausschlagenTeilweise`).
* **§ 808, übrige gelesene Rechtssätze** (RS0110911, RS0105265, RS0110913, RS0007936, RS0007977): Sie betreffen die Annahme des zugedachten Vermögenswerts bei Geltendmachung des Pflichtteils, die Auslegung von Erbrechtsentschlagung und Pflichtteilsgeltendmachung, das Recht der gesetzlichen Erben, die Gültigkeit des Testaments zu bestreiten, und die Behandlung einer § 808 widersprechenden Erbserklärung durch das Gericht (nach altem Recht). Nicht modelliert.
* **§ 809, OGH RS0014958** (`ECLI:AT:OGH0002:1968:RS0014958`, 5Ob280/68, 16. 10. 1968): »Die Transmission im engeren Sinn setzt voraus, daß der Erbe stirbt bevor er die angefallene Erbschaft angetreten oder ausgeschlagen hat. Hat der Erbe eine Erbserklärung bereits abgegeben, dann ist der Erbeserbe daran gebunden.« Das Modell führt es (`uebergang809`). **RS0014960**, **RS0014961** (je gelesen): Vorrang des Ersatzerben und des fideikommissarischen Substituten vor dem Transmissär; nicht modelliert. **RS0099155**, **RS0012253** (je gelesen): Antritt durch die ruhende Verlassenschaft des Erben; nicht modelliert.

## Spannungen

### § 808 Abs 1: Schützt die Bindung an das Testament auch ungültige Anordnungen?
**Art:** Einschränkung

**Wortlaut:** § 808 Abs 1 „sich auf die gesetzliche Erbfolge zu berufen, wenn dadurch vom Verstorbenen getroffene Anordnungen unausgeführt blieben“ (`NOR40173019`)

**Rechtsprechung:** OGH RS0013035 (7Ob202/75, 13. 11. 1975): »Der Zweck des § 808 ABGB besteht nicht darin, dem gesetzlichen Erben die Bestreitung der Gültigkeit der letztwilligen Verfügung unmöglich zu machen. Die Gesetzesstelle schützt nur gültige letztwillige Anordnungen.«

**Modell:** Der Wortlaut nennt die Gültigkeit der Anordnung nicht; `Lesart.wortlaut` spricht dem eingesetzten gesetzlichen Erben die Befugnis ab, sobald Anordnungen unausgeführt blieben (`some false`). `Lesart.rechtsprechung` tut das nur bei gültigen Anordnungen, bei ungültigen gibt sie keine Aussage. Die Lesarten gehen genau bei einer ungültigen Anordnung auseinander (`lesarten_weichen_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 806 nennt den Widerruf der Ausschlagung, den Widerruf der Erbantrittserklärung und die Änderung von unbedingt auf bedingt; die Änderung von bedingt auf unbedingt und die Änderung von Titel oder Quote (RS0116138) nennt er nicht. Das Modell gibt dafür keine Aussage.
* § 806 sagt „kann weder … widerrufen“; ob ein Widerruf aus anderem Grund (Irrtum, List, Zwang) wirkt, sagt er nicht (RS0113461, RS0013043 betreffen den streitigen Weg). Das Modell sagt nur, dass der Erbe nicht einseitig widerrufen kann.
* § 807 Satz 1 nennt die bedingte Erbantrittserklärung eines Miterben als Anlass für das Inventar; andere Anlässe (etwa minderjährige Erben, RS0111972) nennt er nicht. Das Modell gibt ohne bedingte Erklärung keine Aussage (`none`), nicht „kein Inventar“.
* § 807 Satz 2 sagt „die damit verbundene Haftungsbeschränkung“; es sagt nicht, dass ein Erbe ohne Inventar unbeschränkt haftet (das folgt aus § 801, siehe `ABGB.Erbantritt`). Das Modell nimmt es von dort.
* § 808 Abs 1 Satz 1 sagt „ganz oder zum Teil“ gebührt; welcher Teil unausgeführt bleiben darf, sagt er nicht. Das Modell nimmt Anordnungen blieben unausgeführt als Eingabe.
* § 808 Abs 1 Satz 2 sagt „zur Gänze ausschlagen“; die teilweise Ausschlagung nennt er nicht, RS0015494 wendet die Bestimmung auch dort an. Das Modell lässt sie nicht zu (`some false`), wie „entweder … oder“ es nahelegt.
* § 809 sagt „angefallene Erbschaft“; ob der Anfall schon eingetreten ist, ist Eingabe. Was für Erben des Erben gilt (Transmission, § 537), sagt § 809 nicht, das Modell nur den Übergang des Rechts.

## Befunde

* **§ 806: Ausschlagung und Erbantrittserklärung sind unwiderruflich, die unbedingte kann nicht in eine bedingte geändert werden; sonstige Änderungen und der noch nicht erklärende Erbe: keine Aussage (`aenderung806_tabelle`).**
* **§ 807: Gibt ein Miterbe eine bedingte Erklärung ab, ist ein Inventar zu errichten (`inventar807_tabelle`); mit Inventar haftet der unbedingt erklärende Erbe wie ein bedingt erklärender, nie aus eigenem Vermögen (`inventar_beschraenkt_haftung`), ohne Inventar haftet er mit eigenem Vermögen (`ohne_inventar_haftet_unbedingt`).**
* **§ 808: Der eingesetzte gesetzliche Erbe darf sich nicht auf das Gesetz berufen, wenn Anordnungen unausgeführt blieben; nach der Rechtsprechung nur bei gültigen Anordnungen (`lesarten_weichen_ab`); er muss aus dem letzten Willen antreten oder ganz ausschlagen (`wahl808_tabelle`); der Pflichtteilsberechtigte kann nicht unter Vorbehalt des Pflichtteils ausschlagen (`pflichtteilsvorbehalt808`).**
* **§ 809: Stirbt der Erbe ohne Erklärung, geht das Recht über; nach einer Erklärung nicht (`uebergang809_tabelle`).**
* **Nicht-Leerheit:** `beispiele_806`, `beispiele_807`, `beispiele_808`, `beispiele_809` erreichen jeden Ausgang.

**Annahmen:** (1) Die Erklärung des Erben ist `Erbantritt.Entscheidung`: antreten (unbedingt oder bedingt), ausschlagen oder noch keine Erklärung. (2) Beträge sind ganze Cent. (3) Das Modell sagt nur, ob die jeweilige Norm eine Handlung verbietet oder ein Recht gibt; die Form und die Wirksamkeit der Erklärung (§ 799, AußStrG) prüft es nicht.

## Nicht modelliert

* § 806: die Anfechtung der Erklärung (RS0113461), Form und Wirksamkeit der Ausschlagung und Erbantrittserklärung, die Zulässigkeit der Änderung von Titel und Quote im Einzelnen, das sozinische Kautel.
* § 807: der Inhalt und die Errichtung des Inventars (§ 804, AußStrG), die Grundlegung der Abhandlung, die Rechtsfolgen im Einzelnen.
* § 808 Abs 1 Satz 2: `wahl808` setzt „in einem solchen Fall“ (Satz 1) voraus, ohne ihn zu prüfen; der Aufrufer wendet es nur dann an. Außerhalb dieses Falls sagt Satz 2 nichts.
* § 808: die Bestimmung, wer „auch ohne letztwillige Verfügung“ erbberechtigt wäre (Erbfolge, siehe `ABGB.Erbrecht`), die Bewertung des Pflichtteils bei Ausschlagung.
* § 809: die Rechtsstellung der Erben des Erben (Transmission), der Vorrang eines Ersatzerben, die Verweisung auf § 537.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 806 bis 809 ABGB (Bindung an Erbantrittserklärung und Ausschlagung, Inventar, Berufung auf das Gesetz, Übertragung des Erbrechts), OGH RS0013035, RS0015100 | `aenderung806_tabelle`, `inventar807_tabelle`, `inventar_beschraenkt_haftung`, `lesarten_weichen_ab`, `wahl808_tabelle`, `uebergang809_tabelle`

namespace AustrianLawLean.ABGB.ErbantrittBindungInventar

open AustrianLawLean.ABGB.Erbantritt (Art Entscheidung eigenesVermoegen)

/-! ## § 806: Bindung -/

/-- Was der Erbe ändern möchte (§ 806). -/
inductive Wunsch where
  /-- Die Ausschlagung widerrufen. -/
  | ausschlagungWiderrufen
  /-- Die Erbantrittserklärung widerrufen. -/
  | erbantrittWiderrufen
  /-- Die unbedingte in eine bedingte Erbantrittserklärung ändern. -/
  | unbedingtInBedingt
  /-- Den Titel oder die Quote der Erbantrittserklärung ändern (RS0116138). -/
  | titelOderQuote
  deriving DecidableEq, Repr

/-- § 806: Kann der Erbe die Änderung vornehmen? `some false`: nein, § 806 verbietet sie; `none`: keine Aussage von § 806 (die Änderung ist nicht verboten genannt oder der Zustand liegt nicht vor). -/
def aenderung806 : Entscheidung → Wunsch → Option Bool
  | .ausschlagen, .ausschlagungWiderrufen => some false
  | .antreten _, .erbantrittWiderrufen => some false
  | .antreten .unbedingt, .unbedingtInBedingt => some false
  | _, _ => none

/-- **Befund (§ 806):** Ausschlagung und Erbantrittserklärung sind unwiderruflich, die unbedingte kann nicht in eine bedingte geändert werden; sonst keine Aussage. -/
theorem aenderung806_tabelle :
    aenderung806 .ausschlagen .ausschlagungWiderrufen = some false ∧
    aenderung806 (.antreten .unbedingt) .erbantrittWiderrufen = some false ∧
    aenderung806 (.antreten .bedingt) .erbantrittWiderrufen = some false ∧
    aenderung806 (.antreten .unbedingt) .unbedingtInBedingt = some false ∧
    aenderung806 (.antreten .bedingt) .unbedingtInBedingt = none ∧
    aenderung806 (.antreten .unbedingt) .titelOderQuote = none ∧
    aenderung806 .keineErklaerung .erbantrittWiderrufen = none ∧
    aenderung806 .keineErklaerung .ausschlagungWiderrufen = none ∧
    aenderung806 .ausschlagen .erbantrittWiderrufen = none ∧
    aenderung806 (.antreten .bedingt) .ausschlagungWiderrufen = none := by
  decide

/-- **Beispiele (§ 806, jeder Ausgang):** Verboten und keine Aussage. -/
theorem beispiele_806 :
    aenderung806 .ausschlagen .ausschlagungWiderrufen = some false ∧
    aenderung806 (.antreten .bedingt) .unbedingtInBedingt = none := by
  decide

/-! ## § 807: Inventar -/

/-- § 807 Satz 1: Ist ein Inventar zu errichten, weil auch nur ein Miterbe eine bedingte Erbantrittserklärung abgibt (`some true`)? Sonst trifft § 807 keine Aussage (`none`). -/
def inventar807 (erklaerungen : List Entscheidung) : Option Bool :=
  if erklaerungen.any (fun e => decide (e = .antreten .bedingt)) then some true else none

/-- § 807 Satz 2: Die Haftungsart, nach der der Erbe tatsächlich haftet: Nach Errichtung eines Inventars genießt auch der unbedingt Erklärende die Haftungsbeschränkung (haftet wie bei der bedingten Erklärung); sonst bleibt die erklärte Art (§§ 801, 802). -/
def wirksameHaftungsart807 (art : Art) (inventarErrichtet : Bool) : Art :=
  if art = .unbedingt && inventarErrichtet then .bedingt else art

/-- **Befund (§ 807 Satz 1, Grenze):** Ein einziger bedingter Miterbe löst die Inventarpflicht aus, auch unter vielen unbedingten; ohne ihn keine Aussage. -/
theorem inventar807_tabelle :
    inventar807 [.antreten .bedingt] = some true ∧
    inventar807 [.antreten .unbedingt, .antreten .unbedingt, .antreten .bedingt] = some true ∧
    inventar807 [.antreten .unbedingt, .ausschlagen, .keineErklaerung] = none ∧ inventar807 [] = none := by
  decide

/-- **Befund (§ 807 Satz 2):** Mit Inventar zahlt der unbedingt erklärende Erbe nie aus eigenem Vermögen. -/
theorem inventar_beschraenkt_haftung (aktiven verbindlichkeiten : Nat) :
    eigenesVermoegen (wirksameHaftungsart807 .unbedingt true) aktiven verbindlichkeiten = 0 := by
  rfl

/-- **Befund (§ 807 Satz 2, §§ 801, 802):** Ohne Inventar haftet der unbedingt erklärende Erbe mit eigenem Vermögen, soweit der Nachlass nicht reicht (hier 30 000 Cent Schulden bei 10 000 Cent Nachlass: 20 000 Cent); der bedingt erklärende nicht. -/
theorem ohne_inventar_haftet_unbedingt :
    eigenesVermoegen (wirksameHaftungsart807 .unbedingt false) 10000 30000 = 20000 ∧
    eigenesVermoegen (wirksameHaftungsart807 .unbedingt true) 10000 30000 = 0 ∧
    eigenesVermoegen (wirksameHaftungsart807 .bedingt false) 10000 30000 = 0 := by
  decide

/-- **Beispiele (§ 807, jeder Ausgang):** Inventarpflicht, keine Aussage, Haftungsarten. -/
theorem beispiele_807 :
    inventar807 [.antreten .bedingt, .antreten .unbedingt] = some true ∧ inventar807 [.antreten .unbedingt] = none ∧
    wirksameHaftungsart807 .unbedingt true = .bedingt ∧ wirksameHaftungsart807 .unbedingt false = .unbedingt ∧
    wirksameHaftungsart807 .bedingt true = .bedingt := by
  decide

/-! ## § 808: Berufung auf die gesetzliche Erbfolge -/

/-- Lesarten von § 808 Abs 1: Wortlaut oder Rechtsprechung (RS0013035). -/
inductive Lesart where
  /-- Der Wortlaut „getroffene Anordnungen“. -/
  | wortlaut
  /-- Die Rechtsprechung RS0013035: nur gültige Anordnungen. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 808 Abs 1 Satz 1: Ist die zum Erben eingesetzte Person, der auch ohne letztwillige Verfügung das Erbrecht ganz oder zum Teil gebührt hätte (`gesetzlicherErbe`), befugt, sich auf die gesetzliche Erbfolge zu berufen? `some false`: nein, sie ist nicht befugt, wenn dadurch Anordnungen unausgeführt blieben (nach der Rechtsprechung nur gültige). Sonst keine Aussage (`none`). -/
def berufungAufGesetz808 (l : Lesart) (eingesetzt gesetzlicherErbe anordnungenUnausgefuehrt anordnungenGueltig : Bool) :
    Option Bool :=
  if eingesetzt && gesetzlicherErbe && anordnungenUnausgefuehrt &&
      (match l with | .wortlaut => true | .rechtsprechung => anordnungenGueltig) then some false
  else none

/-- **Befund (Spannung, RS0013035):** Bei ungültigen Anordnungen verneint der Wortlaut die Befugnis, die Rechtsprechung gibt keine Aussage; bei gültigen stimmen sie überein; ohne eine Voraussetzung keine Aussage. -/
theorem lesarten_weichen_ab :
    berufungAufGesetz808 .wortlaut true true true false = some false ∧
    berufungAufGesetz808 .rechtsprechung true true true false = none ∧
    berufungAufGesetz808 .wortlaut true true true true = some false ∧
    berufungAufGesetz808 .rechtsprechung true true true true = some false ∧
    berufungAufGesetz808 .rechtsprechung false true true true = none ∧
    berufungAufGesetz808 .rechtsprechung true false true true = none ∧
    berufungAufGesetz808 .rechtsprechung true true false true = none := by
  decide

/-- Wie sich der Berufene erklärt (§ 808 Abs 1 Satz 2). -/
inductive Handlungsweise where
  /-- Antreten aus dem letzten Willen. -/
  | antretenAusLetztemWillen
  /-- Antreten aus dem Gesetz. -/
  | antretenAusGesetz
  /-- Zur Gänze ausschlagen. -/
  | ausschlagenGanz
  /-- Teilweise ausschlagen (RS0015494). -/
  | ausschlagenTeilweise
  deriving DecidableEq, Repr

/-- § 808 Abs 1 Satz 2: In dem Fall des Satzes 1 muss die Person die Erbschaft entweder aus dem letzten Willen antreten oder zur Gänze ausschlagen: diese beiden sind möglich (`some true`), jede andere Weise nicht (`some false`). -/
def wahl808 : Handlungsweise → Option Bool
  | .antretenAusLetztemWillen => some true
  | .ausschlagenGanz => some true
  | .antretenAusGesetz => some false
  | .ausschlagenTeilweise => some false

/-- § 808 Abs 2: Eine pflichtteilsberechtigte Person kann die Erbschaft nicht unter dem Vorbehalt ihres Pflichtteils ausschlagen (`some false`); ist sie nicht pflichtteilsberechtigt, trifft die Norm keine Aussage (`none`). -/
def ausschlagungMitPflichtteilsvorbehalt808 (pflichtteilsberechtigt : Bool) : Option Bool :=
  if pflichtteilsberechtigt then some false else none

/-- **Befund (§ 808 Abs 1 Satz 2):** Nur Antreten aus dem letzten Willen und ganze Ausschlagung. -/
theorem wahl808_tabelle :
    wahl808 .antretenAusLetztemWillen = some true ∧ wahl808 .ausschlagenGanz = some true ∧
    wahl808 .antretenAusGesetz = some false ∧ wahl808 .ausschlagenTeilweise = some false := by
  decide

/-- **Befund (§ 808 Abs 2):** Pflichtteilsberechtigt: kein Vorbehalt; sonst keine Aussage. -/
theorem pflichtteilsvorbehalt808 :
    ausschlagungMitPflichtteilsvorbehalt808 true = some false ∧ ausschlagungMitPflichtteilsvorbehalt808 false = none := by
  decide

/-- **Beispiele (§ 808, jeder Ausgang):** Nicht befugt, keine Aussage, Wahl und Pflichtteilsvorbehalt. -/
theorem beispiele_808 :
    berufungAufGesetz808 .rechtsprechung true true true true = some false ∧
    berufungAufGesetz808 .rechtsprechung true true false true = none ∧
    wahl808 .antretenAusGesetz = some false ∧ wahl808 .ausschlagenGanz = some true ∧
    ausschlagungMitPflichtteilsvorbehalt808 true = some false ∧ ausschlagungMitPflichtteilsvorbehalt808 false = none := by
  decide

/-! ## § 809: Übertragung des Erbrechts -/

/-- § 809: Treten die Erben des Erben in das Recht ein, die Erbschaft anzunehmen oder auszuschlagen? Ja (`some true`), wenn die Erbschaft angefallen ist, der Erbe stirbt und er sie noch weder angetreten noch ausgeschlagen hat (`keineErklaerung`); sonst keine Aussage (`none`). -/
def uebergang809 (angefallen erbeGestorben : Bool) (erklaerung : Entscheidung) : Option Bool :=
  if angefallen && erbeGestorben && decide (erklaerung = .keineErklaerung) then some true else none

/-- **Befund (§ 809):** Nur ohne Erklärung des Erben geht das Recht über; nach Antritt oder Ausschlagung keine Aussage; ohne Anfall oder ohne Tod ebenso. -/
theorem uebergang809_tabelle :
    uebergang809 true true .keineErklaerung = some true ∧
    uebergang809 true true (.antreten .unbedingt) = none ∧ uebergang809 true true (.antreten .bedingt) = none ∧
    uebergang809 true true .ausschlagen = none ∧
    uebergang809 false true .keineErklaerung = none ∧ uebergang809 true false .keineErklaerung = none := by
  decide

/-- **Beispiele (§ 809, jeder Ausgang):** Übergang und keine Aussage. -/
theorem beispiele_809 :
    uebergang809 true true .keineErklaerung = some true ∧ uebergang809 true true .ausschlagen = none := by
  decide

end AustrianLawLean.ABGB.ErbantrittBindungInventar
