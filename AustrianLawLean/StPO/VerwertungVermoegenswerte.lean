import AustrianLawLean.StPO.Beschlagnahme

/-!
# Verwertung von Vermögenswerten: Edikt, Beschluss, Vollstreckung und Veräußerung (§§ 115b, 115c, 115d, 115e StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 115b (`NOR40105993`), § 115c (`NOR40105994`), § 115d (`NOR40123713`), § 115e (`NOR40267183`).

Das Modul rechnet, **was das Edikt zur Verwertung enthalten muss und wie es bekannt gemacht wird** (§ 115b), **wie der Beschluss auf Verwertung bekannt gemacht und angefochten wird** (§ 115c), **wie er vollstreckt wird** (§ 115d) und **wann das Gericht verderbliche oder kostspielig aufzubewahrende Gegenstände veräußern kann** (§ 115e). Die Voraussetzungen der Verwertung (§ 115a) stehen in `StPO.Beschlagnahme`.

Zitate:
* **§ 115b StPO:**
  * § 115b Abs 1 Satz 1: „Eine Verwertung hat das Gericht durch Edikt anzukündigen, das zu enthalten hat:“
  * § 115b Abs 1 Z 1: „die Bezeichnung des Drittschuldners,“
  * § 115b Abs 1 Z 2: „eine Beschreibung oder Bezeichnung des Vermögenswerts (§ 115a Abs. 1) nach Art, Umfang und Höhe,“
  * § 115b Abs 1 Z 3: „die Mitteilung, dass der Vermögenswert (§ 115a Abs. 1) nach Ablauf eines Jahres verwertet werde, sofern nicht bis dahin die Aufhebung der Sicherstellung oder Beschlagnahme beantragt werde.“
  * § 115b Abs 2 Satz 1: „Das Edikt ist durch Aufnahme in die Ediktsdatei (§ 89j GOG) öffentlich bekannt zu machen.“
  * § 115b Abs 2 Satz 2: „Eine schriftliche Ausfertigung ist der Staatsanwaltschaft, gegebenenfalls dem von der Anordnung Betroffenen sowie dem Drittschuldner zuzustellen, der zu verpflichten ist, alle Tatsachen, die einer Verwertung entgegenstehen könnten, dem Gericht unverzüglich mitzuteilen.“
  * § 115b Abs 2 Satz 3: „Dabei entstehende angemessene und ortsübliche Kosten sind zu ersetzen (§ 111 Abs. 3).“
* **§ 115c StPO:**
  * § 115c Abs 1 Satz 1: „Ein Beschluss auf Verwertung ist durch Aufnahme in die Ediktsdatei (§ 89j GOG) öffentlich bekannt zu machen.“
  * § 115c Abs 1 Satz 2: „Die Zustellung gilt dadurch als bewirkt.“
  * § 115c Abs 1 Satz 3: „Dieses Edikt hat zumindest dreißig Jahre lang in der Ediktsdatei abfragbar zu bleiben.“
  * § 115c Abs 2: „Eine rechtzeitig eingebrachte Beschwerde hat aufschiebende Wirkung.“
* **§ 115d StPO:**
  * § 115d Abs 1 Satz 1: „Ein rechtskräftiger Beschluss auf Verwertung ist in sinngemäßer Anwendung des § 408 zu vollstrecken.“
  * § 115d Abs 1 Satz 2: „In der Aufforderung nach § 408 Abs. 1 ist dem betroffenen Schuldner aufzutragen, dem Gericht alle den Vermögenswert (§ 115a Abs. 1) betreffenden Unterlagen vorzulegen.“
  * § 115d Abs 2 Satz 1: „Kann nach Rechtskraft des Beschlusses auf Verwertung über den Verfall oder den erweiterten Verfall entschieden werden, so ist nach den §§ 443 bis 446 vorzugehen.“
  * § 115d Abs 2 Satz 2: „Im Übrigen gilt § 444 Abs. 2 sinngemäß.“
  * § 115d Abs 3 Satz 1: „Ein Ersatz für zu Gunsten des Bundes verwertete Vermögenswerte (§ 115a Abs. 1) ist nur in Geld zu leisten.“
  * § 115d Abs 3 Satz 2: „Der Bund ist dabei wie ein redlicher Besitzer zu behandeln (§ 330 ABGB).“
* **§ 115e StPO:**
  * § 115e Abs 1 Satz 1: „Unterliegen sichergestellte (§ 110 Abs. 1 Z 3) oder beschlagnahmte (§ 115 Abs. 1 Z 3) Gegenstände oder Vermögenswerte einem raschen Verderben, einer erheblichen Wertminderung oder Wertschwankung oder lassen sie sich nur mit unverhältnismäßigen Kosten aufbewahren, so kann das Gericht diese auf Antrag der Staatsanwaltschaft auf die im § 377 angeordnete Weise veräußern.“
  * § 115e Abs 1 Satz 2: „Die Verwertung hat jedoch solange zu unterbleiben, als die Gegenstände für Beweiszwecke benötigt werden (§ 110 Abs. 4).“
  * § 115e Abs 2 Satz 1: „Personen, die von der Veräußerung betroffen sind, sind vor der Verwertung, gegebenenfalls unter sinngemäßer Anwendung des § 83 Abs. 5 zu verständigen.“
  * § 115e Abs 2 Satz 2: „Der Erlös tritt an die Stelle der veräußerten Gegenstände und Vermögenswerte.“
  * § 115e Abs 2 Satz 3: „Die Verwertung wegen unverhältnismäßiger Aufbewahrungskosten unterbleibt, wenn rechtzeitig ein zur Deckung dieser Kosten ausreichender Betrag erlegt wird.“
  * § 115e Abs 3: „Über die Verwertung hat das Gericht auf Antrag der Staatsanwaltschaft, gegebenenfalls zugleich mit der Beschlagnahme zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 115b (0 Treffer), § 115c (0 Treffer), § 115d (0 Treffer), § 115e (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen verzeichnet das RIS unter dieser Zitierweise keinen Rechtssatz (nicht geprüft, ob es Rechtsprechung mit anderer Zitierweise gibt).


## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nach Ablauf eines Jahres‘ (§ 115b Abs 1 Z 3) und ‚mindestens ein Jahr‘ (§ 115a Abs 1 Z 2):** Der Text sagt nicht, ob das Jahr am Jahrestag der Bekanntmachung vollendet ist oder erst am Tag danach; das Modell rechnet es als vollendet, wenn der Jahrestag erreicht ist (`ediktJahrVollendet`; § 115a Abs 1 Z 2 rechnet dasselbe in `Beschlagnahme.verwertungsgrundZ2`, ohne dass hier ein eigener Satz es verbindet).
* **‚Zumindest dreißig Jahre lang‘ (§ 115c Abs 1 Satz 3):** Das Modell rechnet die Pflicht bis zum Tag vor dem dreißigsten Jahrestag der Aufnahme (`abfragbarkeitspflicht`); ob der Jahrestag selbst noch dazugehört, sagt der Text nicht.
* **‚Rechtzeitig eingebrachte Beschwerde‘ (§ 115c Abs 2):** Das Modell rechnet die Beschwerdefrist von vierzehn Tagen nach § 88 Abs 1 Satz 2 ab der Aufnahme in die Ediktsdatei, weil § 115c Abs 1 Satz 2 die Zustellung mit der Aufnahme als bewirkt ansieht; der Text nennt den Beginn der Frist nicht ausdrücklich. Ob § 84 Abs 1 Z 5 das Ende der Frist auf den nächsten Werktag rückt, entscheidet der Text von § 115c nicht (die Frist ist die des § 88 Abs 1 Satz 2, `Beschluesse.beschwerdefristEnde`, die mit Verschiebung rechnet): Das Modell führt hier beide Enden (`beschwerdefristEndeParagraph115c`, `endeMitOderOhneVerschiebung`); bei einem Eingang zwischen beiden Enden ist die Rechtzeitigkeit `offen`.
* **‚Im Übrigen‘ (§ 115d Abs 2 Satz 2):** Das Modell liest es nach dem vorangehenden Satz: Wenn über den Verfall nicht entschieden werden kann, gilt § 444 Abs 2 sinngemäß (`vorgehenNachRechtskraft`); ist offen, ob entschieden werden kann, ist auch das Vorgehen offen.
* **‚Rechtzeitig erlegt‘ (§ 115e Abs 2 Satz 3):** Der Text sagt nicht, bis wann der Betrag zu erlegen ist; das Modell nimmt es als Tatsache der Eingabe (vor der Verwertung).
* **‚Soweit‘ und ‚sofern‘ ohne ‚nur‘ (§ 115b Abs 2 Satz 3, § 115e):** Wo der Text keine Ausschließlichkeit ausdrückt, ist die Bedingung hinreichend: Fehlt sie, sagt der Satz nichts (`nichtGeregelt`), er schließt nichts aus (`ausgeschlossen` nur bei ausdrücklichem Verbot wie ‚hat zu unterbleiben‘ oder ‚unterbleibt‘ oder ‚nur in Geld‘).
* **‚Sinngemäß‘ (§ 115d Abs 1 Satz 1, Abs 2 Satz 2, § 115e Abs 2 Satz 1):** Was von § 408, § 444 Abs 2 und § 83 Abs 5 übertragbar ist, regeln diese Bestimmungen; das Modell rechnet nur, dass sie sinngemäß gelten.

## Befunde

* **Edikt (`vermoegensverwertung_edikt_beispiele`):** Das Edikt hat drei Angaben; fehlt eine, ist das ein Mangel, eine Rechtsfolge nennt § 115b nicht. Das Jahr bis zur Verwertung rechnet wie in § 115a Abs 1 Z 2 (Jahrestag).
* **Beschluss (`beschluss_bekanntmachung_beispiele`):** Die Aufnahme in die Ediktsdatei bewirkt die Zustellung und löst die vierzehntägige Beschwerdefrist aus (Ende mit und ohne Verschiebung nach § 84 Abs 1 Z 5); eine rechtzeitige Beschwerde hat aufschiebende Wirkung (eine ausdrückliche Anordnung im Sinn von § 87 Abs 3).
* **Vollstreckung (`vermoegensverwertung_vollstreckung_beispiele`):** Rechtskräftig nach § 408 sinngemäß; Ersatz nur in Geld; der Bund wie ein redlicher Besitzer.
* **Veräußerung (`vermoegensverwertung_veraeusserung_beispiele`, `verbot_beweiszwecke_schlaegt_grund`):** Befugnis des Gerichts auf Antrag der Staatsanwaltschaft bei einem der drei Gründe; solange die Gegenstände für Beweiszwecke benötigt werden, unterbleibt sie (feststehendes Verbot schlägt Befugnis); sie unterbleibt auch bei rechtzeitigem Erlag der Aufbewahrungskosten.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`). Jahre sind Mindestdauern (Zeitablauf) und rücken nicht nach § 84 Abs 1 Z 5; dreißig Jahre ebenso. Der Ersatz für verwertete Vermögenswerte (§ 115d Abs 3) ist hier nur nach Form und Rechtsstellung des Bundes gerechnet, nicht nach Höhe.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 58 Mutanten, 55 gültig, 54 getötet, 1 überlebt, 3 ungültig. Der Überlebende vertauscht die Operanden von `Wertung.oder` (gleichwertig). Satz ohne brechenden Mutanten: `verbot_beweiszwecke_schlaegt_grund` (Allsatz; die Konstruktoren von `Ausgang` ändert der Mutator nicht). Handmutant: Ersetzt `veraeusserungsergebnis` ein feststehendes Verbot durch `nichtGeregelt`, bricht der Satz (und das Beispiel `vermoegensverwertung_veraeusserung_beispiele`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* Die Einzelheiten der Veräußerung nach § 377 (‚auf die in § 377 angeordnete Weise‘) und der Vollstreckung nach § 408 (§ 115d Abs 1, § 115e Abs 1): Das Modell rechnet nur, dass sie anzuwenden sind.
* Die Höhe des Ersatzes und die Behandlung als redlicher Besitzer im Einzelnen (§ 115d Abs 3, § 330 ABGB).
* ‚Unverzüglich‘ bei der Mitteilung des Drittschuldners (§ 115b Abs 2 Satz 2): ohne Zahl.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 115b, 115c, 115d, 115e StPO | `vermoegensverwertung_edikt_beispiele`, `beschluss_bekanntmachung_beispiele`, `vermoegensverwertung_vollstreckung_beispiele`, `vermoegensverwertung_veraeusserung_beispiele`, `verbot_beweiszwecke_schlaegt_grund`, `abs3_wie_115a_abs3`

namespace AustrianLawLean.StPO.VerwertungVermoegenswerte

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung vonWertungVerbot)
open AustrianLawLean.StPO.Beschlagnahme (verwertungErgebnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 115b: Edikt über die bevorstehende Verwertung -/

/-- Was das Edikt enthält (Abs 1 Z 1 bis 3): jede Angabe ist eine Tatsache der Eingabe, keine Voreinstellung. -/
structure Edikt where
  /-- Z 1: die Bezeichnung des Drittschuldners. -/
  drittschuldnerBezeichnet : Bool
  /-- Z 2: eine Beschreibung oder Bezeichnung des Vermögenswerts nach Art, Umfang und Höhe. -/
  vermoegenswertNachArtUmfangHoeheBeschrieben : Bool
  /-- Z 3: die Mitteilung, dass der Vermögenswert nach Ablauf eines Jahres verwertet werde, sofern nicht bis dahin die Aufhebung der Sicherstellung oder Beschlagnahme beantragt werde. -/
  verwertungNachEinemJahrMitgeteilt : Bool
  deriving DecidableEq, Repr

/-- Woran ein Edikt scheitert. -/
inductive Ediktmangel where
  | drittschuldnerFehlt
  | vermoegenswertFehlt
  | jahresmitteilungFehlt
  deriving DecidableEq, Repr

/-- § 115b Abs 1 Z 1 bis 3: Das Edikt hat die drei Angaben „zu enthalten“; jede fehlende Angabe ist ein Mangel. Der Text nennt keine Rechtsfolge eines Mangels (eine Ordnungsvorschrift): Das Modell zählt nur die Mängel auf und sagt nichts über Unwirksamkeit.
    * @key p115b/abs1/satz1
    * @key p115b/abs1/z1
    * @key p115b/abs1/z2
    * @key p115b/abs1/z3 -/
def ediktmaengel (e : Edikt) : List Ediktmangel :=
  (if e.drittschuldnerBezeichnet then [] else [.drittschuldnerFehlt]) ++
  (if e.vermoegenswertNachArtUmfangHoeheBeschrieben then [] else [.vermoegenswertFehlt]) ++
  (if e.verwertungNachEinemJahrMitgeteilt then [] else [.jahresmitteilungFehlt])

/-- Ein vollständiges Edikt: alle drei Angaben. -/
def Edikt.vollstaendig : Edikt := ⟨true, true, true⟩

/-- Frühestens nach einem Jahr kann verwertet werden, wenn das Edikt am Tag `bekannt` bekannt gemacht wurde: Das Jahr ist vollendet, wenn der Tag ein Jahr danach erreicht ist (Mindestdauer, Lesart: Jahrestag; kein Verschieben nach § 84 Abs 1 Z 5).
    Dieselbe Rechnung wie in § 115a Abs 1 Z 2 (`Beschlagnahme.verwertungsgrundZ2`).
    * @key p115b/abs1/z3 -/
def ediktJahrVollendet (bekannt heute : { d : Datum // d.gueltig = true }) : Bool := (bekannt.val.plusJahre 1).le heute.val

/-- § 115b Abs 2 Satz 1: Das Edikt ist durch Aufnahme in die Ediktsdatei (§ 89j GOG) öffentlich bekannt zu machen: Die Aufnahme bewirkt die öffentliche Bekanntmachung (`besteht`); ohne Aufnahme sagt der Satz nichts (`nichtGeregelt`).
    * @key p115b/abs2/satz1 -/
def ediktBekanntgemacht (inEdiktsdateiAufgenommen : Bool) : Ausgang := if inEdiktsdateiAufgenommen then .besteht else .nichtGeregelt

/-- Wer die schriftliche Ausfertigung des Edikts erhält. -/
inductive Empfaenger where
  | staatsanwaltschaft
  | vonDerAnordnungBetroffener
  | drittschuldner
  deriving DecidableEq, Repr

/-- § 115b Abs 2 Satz 2: Eine schriftliche Ausfertigung ist der Staatsanwaltschaft, „gegebenenfalls“ dem von der Anordnung Betroffenen sowie dem Drittschuldner zuzustellen: Die Staatsanwaltschaft immer, der Betroffene und der Drittschuldner, soweit es sie gibt.
    * @key p115b/abs2/satz2 -/
def ausfertigungEmpfaenger (betroffenerVorhanden drittschuldnerVorhanden : Bool) : List Empfaenger :=
  [.staatsanwaltschaft] ++ (if betroffenerVorhanden then [.vonDerAnordnungBetroffener] else []) ++ (if drittschuldnerVorhanden then [.drittschuldner] else [])

/-- § 115b Abs 2 Satz 2 zweiter Teil: Der Drittschuldner ist zu verpflichten, alle Tatsachen, die einer Verwertung entgegenstehen könnten, dem Gericht unverzüglich mitzuteilen (`besteht` für den Drittschuldner, dem die Ausfertigung zugestellt wurde); sonst nichts geregelt.
    * @key p115b/abs2/satz2 -/
def mitteilungspflichtDesDrittschuldners (ausfertigungZugestellt : Bool) : Ausgang := if ausfertigungZugestellt then .besteht else .nichtGeregelt

/-- § 115b Abs 2 Satz 3: Dabei entstehende angemessene und ortsübliche Kosten sind zu ersetzen (§ 111 Abs 3): Der Ersatz besteht, soweit die Kosten angemessen und ortsüblich sind (`ja`); sind sie es nicht, sagt der Satz nichts (`nichtGeregelt`).
    * @key p115b/abs2/satz3 -/
def kostenersatz (angemessenUndOrtsueblich : Wertung) : Ausgang := vonWertungHinreichend angemessenUndOrtsueblich

/-- Beispiele zu § 115b: Ein vollständiges Edikt hat keinen Mangel, jede fehlende Angabe ist ein eigener Mangel; das Jahr ist am Jahrestag vollendet (Edikt vom 10. Dezember 2025: am 10. Dezember 2026 ja, am 9. Dezember 2026 nicht); die Ausfertigung geht immer an die Staatsanwaltschaft und je nach Vorhandensein an Betroffenen und Drittschuldner;
    Kosten nur, wenn angemessen und ortsüblich. -/
theorem vermoegensverwertung_edikt_beispiele :
    ediktmaengel Edikt.vollstaendig = [] ∧ ediktmaengel ⟨false, true, true⟩ = [.drittschuldnerFehlt] ∧ ediktmaengel ⟨true, false, true⟩ = [.vermoegenswertFehlt] ∧
    ediktmaengel ⟨true, true, false⟩ = [.jahresmitteilungFehlt] ∧ ediktmaengel ⟨false, false, false⟩ = [.drittschuldnerFehlt, .vermoegenswertFehlt, .jahresmitteilungFehlt] ∧
    ediktJahrVollendet ⟨⟨2025, 12, 10⟩, by decide⟩ ⟨⟨2026, 12, 10⟩, by decide⟩ = true ∧ ediktJahrVollendet ⟨⟨2025, 12, 10⟩, by decide⟩ ⟨⟨2026, 12, 9⟩, by decide⟩ = false ∧
    ediktBekanntgemacht true = .besteht ∧ ediktBekanntgemacht false = .nichtGeregelt ∧
    ausfertigungEmpfaenger false false = [.staatsanwaltschaft] ∧ ausfertigungEmpfaenger true true = [.staatsanwaltschaft, .vonDerAnordnungBetroffener, .drittschuldner] ∧
    ausfertigungEmpfaenger false true = [.staatsanwaltschaft, .drittschuldner] ∧
    mitteilungspflichtDesDrittschuldners true = .besteht ∧ mitteilungspflichtDesDrittschuldners false = .nichtGeregelt ∧
    kostenersatz .ja = .besteht ∧ kostenersatz .nein = .nichtGeregelt ∧ kostenersatz .offen = .offen := by
  decide +kernel

/-! ## § 115c: Beschluss auf Verwertung -/

/-- § 115c Abs 1 Satz 1 und 2: Ein Beschluss auf Verwertung ist durch Aufnahme in die Ediktsdatei öffentlich bekannt zu machen; die Zustellung gilt dadurch als bewirkt (`besteht`). Ohne Aufnahme sagen die Sätze nichts (`nichtGeregelt`).
    * @key p115c/abs1/satz1
    * @key p115c/abs1/satz2 -/
def beschlussBekanntgemachtUndZugestellt (inEdiktsdateiAufgenommen : Bool) : Ausgang := if inEdiktsdateiAufgenommen then .besteht else .nichtGeregelt

/-- § 115c Abs 1 Satz 3: Dieses Edikt hat „zumindest dreißig Jahre lang“ in der Ediktsdatei abfragbar zu bleiben: Bis dreißig Jahre nach der Aufnahme besteht die Pflicht (Zeitablauf, Lesart: Der Tag dreißig Jahre danach ist der erste ohne Pflicht, `Datum.plusJahre`); danach sagt der Satz nichts (`nichtGeregelt`).
    * @key p115c/abs1/satz3 -/
def abfragbarkeitspflicht (aufnahme heute : { d : Datum // d.gueltig = true }) : Ausgang :=
  if heute.val.lt (aufnahme.val.plusJahre 30) then .besteht else .nichtGeregelt

/-- Das Ende der Beschwerdefrist gegen den Beschluss auf Verwertung: Die Zustellung gilt mit der Aufnahme in die Ediktsdatei als bewirkt (Abs 1 Satz 2), die Frist beträgt vierzehn Tage ab Bekanntmachung (§ 88 Abs 1 Satz 2; der Tag der Aufnahme zählt nicht, § 84 Abs 1 Z 3). Ob § 84 Abs 1 Z 5 das Ende auf den nächsten Werktag rückt, sagt § 115c nicht: Das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`).
    * @key p115c/abs2 -/
def beschwerdefristEndeParagraph115c (k : Fristkalender) (aufnahme : Tag) : Ende := endeMitOderOhneVerschiebung k (aufnahme + 14)

/-- Ob eine Beschwerde gegen den Beschluss auf Verwertung rechtzeitig eingebracht ist: `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen Ende, dazwischen `offen`.
    * @key p115c/abs2 -/
def beschwerdeRechtzeitig (k : Fristkalender) (aufnahme eingang : Tag) : Wertung := (beschwerdefristEndeParagraph115c k aufnahme).rechtzeitig eingang

/-- § 115c Abs 2: Eine rechtzeitig eingebrachte Beschwerde hat aufschiebende Wirkung (`besteht`); eine verspätete sagt der Absatz nichts (`nichtGeregelt`; sie ist nach § 89 zurückzuweisen); bei offener Rechtzeitigkeit ist auch die Wirkung `offen`.
    * @key p115c/abs2 -/
def aufschiebendeWirkung (k : Fristkalender) (aufnahme eingang : Tag) : Ausgang := vonWertungHinreichend (beschwerdeRechtzeitig k aufnahme eingang)

/-- Beispiele zu § 115c: Bekanntmachung bewirkt die Zustellung; Abfragbarkeit dreißig Jahre (Aufnahme 10. Dezember 2026: am 9. Dezember 2056 noch, am 10. Dezember 2056 nicht mehr); Beschwerde: Aufnahme am Donnerstag, dem 3. Dezember 2026, Frist bis Donnerstag, den 17. Dezember 2026, einen Tag später zu spät; Aufnahme am Samstag, dem 5. Dezember: rechnerisch Samstag, der 19. Dezember, verschoben Montag, der 21. Dezember 2026: bis zum 19. Dezember `besteht`, am 20. und 21. Dezember `offen`, am 22. Dezember `nichtGeregelt`. -/
theorem beschluss_bekanntmachung_beispiele :
    beschlussBekanntgemachtUndZugestellt true = .besteht ∧ beschlussBekanntgemachtUndZugestellt false = .nichtGeregelt ∧
    abfragbarkeitspflicht ⟨⟨2026, 12, 10⟩, by decide⟩ ⟨⟨2056, 12, 9⟩, by decide⟩ = .besteht ∧ abfragbarkeitspflicht ⟨⟨2026, 12, 10⟩, by decide⟩ ⟨⟨2056, 12, 10⟩, by decide⟩ = .nichtGeregelt ∧
    aufschiebendeWirkung (argKalender .offen) (tagNr 2026 12 3) (tagNr 2026 12 17) = .besteht ∧ aufschiebendeWirkung (argKalender .offen) (tagNr 2026 12 3) (tagNr 2026 12 18) = .nichtGeregelt ∧
    beschwerdefristEndeParagraph115c (argKalender .offen) (tagNr 2026 12 3) = .am (tagNr 2026 12 17) ∧
    beschwerdefristEndeParagraph115c (argKalender .offen) (tagNr 2026 12 5) = .offen (tagNr 2026 12 19) (tagNr 2026 12 21) ∧
    aufschiebendeWirkung (argKalender .offen) (tagNr 2026 12 5) (tagNr 2026 12 19) = .besteht ∧ aufschiebendeWirkung (argKalender .offen) (tagNr 2026 12 5) (tagNr 2026 12 20) = .offen ∧
    aufschiebendeWirkung (argKalender .offen) (tagNr 2026 12 5) (tagNr 2026 12 21) = .offen ∧ aufschiebendeWirkung (argKalender .offen) (tagNr 2026 12 5) (tagNr 2026 12 22) = .nichtGeregelt := by
  decide +kernel

/-! ## § 115d: Vollstreckung des Beschlusses -/

/-- § 115d Abs 1 Satz 1: Ein rechtskräftiger Beschluss auf Verwertung ist in sinngemäßer Anwendung des § 408 zu vollstrecken (`besteht`); ein noch nicht rechtskräftiger wird nach dem Satz nicht vollstreckt (der Satz nennt nur den rechtskräftigen: `nichtGeregelt`, kein Umkehrschluss).
    * @key p115d/abs1/satz1 -/
def vollstreckungNachParagraph408 (rechtskraeftig : Bool) : Ausgang := if rechtskraeftig then .besteht else .nichtGeregelt

/-- § 115d Abs 1 Satz 2: In der Aufforderung nach § 408 Abs 1 ist dem betroffenen Schuldner aufzutragen, dem Gericht alle den Vermögenswert betreffenden Unterlagen vorzulegen (`besteht`, wenn eine Aufforderung ergeht); sonst nichts geregelt.
    * @key p115d/abs1/satz2 -/
def auftragVorlageDerUnterlagen (aufforderungNachParagraph408Abs1 : Bool) : Ausgang := if aufforderungNachParagraph408Abs1 then .besteht else .nichtGeregelt

/-- Das Verfahren nach Rechtskraft des Beschlusses (Abs 2). -/
inductive Vorgehen where
  /-- Satz 1: nach den §§ 443 bis 446 vorgehen. -/
  | paragraphen443Bis446
  /-- Satz 2: im Übrigen gilt § 444 Abs 2 sinngemäß. -/
  | paragraph444Abs2Sinngemaess
  | offen
  deriving DecidableEq, Repr

/-- § 115d Abs 2: Kann nach Rechtskraft des Beschlusses über den Verfall oder den erweiterten Verfall entschieden werden, so ist nach den §§ 443 bis 446 vorzugehen (Satz 1); im Übrigen, also wenn nicht, gilt § 444 Abs 2 sinngemäß (Satz 2: „Im Übrigen“ wird nach dem vorangehenden Satz gerechnet).
    * @key p115d/abs2/satz1
    * @key p115d/abs2/satz2 -/
def vorgehenNachRechtskraft (verfallEntscheidbar : Wertung) : Vorgehen :=
  match verfallEntscheidbar with
  | .ja => .paragraphen443Bis446
  | .nein => .paragraph444Abs2Sinngemaess
  | .offen => .offen

/-- § 115d Abs 3 Satz 1: Ein Ersatz für zu Gunsten des Bundes verwertete Vermögenswerte ist „nur in Geld“ zu leisten: In einer anderen Form ist der Ersatz `ausgeschlossen`; in Geld sagt der Satz nichts zur Ersatzpflicht selbst (`nichtGeregelt`).
    * @key p115d/abs3/satz1 -/
def ersatzLeistung (inGeld : Bool) : Ausgang := if inGeld then .nichtGeregelt else .ausgeschlossen

/-- § 115d Abs 3 Satz 2: Der Bund ist dabei wie ein redlicher Besitzer zu behandeln (§ 330 ABGB), wenn es um den Ersatz für zu seinen Gunsten verwertete Vermögenswerte geht (`besteht`); sonst nichts geregelt.
    * @key p115d/abs3/satz2 -/
def bundWieRedlicherBesitzer (ersatzFuerZuGunstenDesBundesVerwertetes : Bool) : Ausgang := if ersatzFuerZuGunstenDesBundesVerwertetes then .besteht else .nichtGeregelt

/-- Beispiele zu § 115d: Vollstreckung nur nach Rechtskraft geregelt; Vorgehen nach Rechtskraft nach der Entscheidbarkeit; Ersatz nur in Geld. -/
theorem vermoegensverwertung_vollstreckung_beispiele :
    vollstreckungNachParagraph408 true = .besteht ∧ vollstreckungNachParagraph408 false = .nichtGeregelt ∧
    auftragVorlageDerUnterlagen true = .besteht ∧ auftragVorlageDerUnterlagen false = .nichtGeregelt ∧
    vorgehenNachRechtskraft .ja = .paragraphen443Bis446 ∧ vorgehenNachRechtskraft .nein = .paragraph444Abs2Sinngemaess ∧ vorgehenNachRechtskraft .offen = .offen ∧
    ersatzLeistung true = .nichtGeregelt ∧ ersatzLeistung false = .ausgeschlossen ∧
    bundWieRedlicherBesitzer true = .besteht ∧ bundWieRedlicherBesitzer false = .nichtGeregelt := by
  decide

/-! ## § 115e: Veräußerung verderblicher oder kostspielig aufzubewahrender Gegenstände -/

/-- Der Grund der Veräußerung (Abs 1 Satz 1): rasches Verderben, erhebliche Wertminderung oder Wertschwankung, oder nur mit unverhältnismäßigen Kosten aufzubewahren. Jeder genügt (Kleene-`oder`; ‚oder‘ im Text). -/
def veraeusserungsgrund (raschesVerderben erheblicheWertminderungOderSchwankung nurMitUnverhaeltnismaessigenKostenAufbewahrbar : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder raschesVerderben erheblicheWertminderungOderSchwankung) nurMitUnverhaeltnismaessigenKostenAufbewahrbar

/-- § 115e Abs 1 Satz 1: Unterliegen sichergestellte (§ 110 Abs 1 Z 3) oder beschlagnahmte (§ 115 Abs 1 Z 3) Gegenstände oder Vermögenswerte einem der Gründe, „kann“ das Gericht sie auf Antrag der Staatsanwaltschaft auf die in § 377 angeordnete Weise veräußern: Befugnis bei Antrag und Grund (`besteht`); ohne Antrag oder bei einem Gegenstand,
    der nicht unter § 110 Abs 1 Z 3 oder § 115 Abs 1 Z 3 fällt, sagt der Satz nichts (`nichtGeregelt`).
    * @key p115e/abs1/satz1 -/
def veraeusserungsbefugnis (gegenstandNachZ3 antragDerStaatsanwaltschaft : Bool) (grund : Wertung) : Ausgang :=
  if gegenstandNachZ3 && antragDerStaatsanwaltschaft then vonWertungHinreichend grund else .nichtGeregelt

/-- § 115e Abs 1 Satz 2: Die Verwertung hat „solange“ zu unterbleiben, als die Gegenstände für Beweiszwecke benötigt werden (§ 110 Abs 4): Werden sie benötigt (`ja`), ist die Veräußerung `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p115e/abs1/satz2 -/
def veraeusserungUnterbleibtFuerBeweiszwecke (fuerBeweiszweckeBenoetigt : Wertung) : Ausgang := vonWertungVerbot fuerBeweiszweckeBenoetigt

/-- Das Ergebnis der Prüfung der Veräußerung: Ein feststehendes Verbot nach Satz 2 geht vor, sonst gilt Satz 1 (`Beschlagnahme.verwertungErgebnis`).
    * @key p115e/abs1/satz1
    * @key p115e/abs1/satz2 -/
def veraeusserungsergebnis (befugnis verbot : Ausgang) : Ausgang := verwertungErgebnis befugnis verbot

/-- Befund: Ein feststehendes Verbot wegen Beweiszwecken schlägt jede Befugnis, auch bei feststehendem Grund. -/
theorem verbot_beweiszwecke_schlaegt_grund (g : Wertung) :
    veraeusserungsergebnis (veraeusserungsbefugnis true true g) (veraeusserungUnterbleibtFuerBeweiszwecke .ja) = .ausgeschlossen := by
  simp [veraeusserungsergebnis, AustrianLawLean.StPO.Beschlagnahme.verwertungErgebnis, veraeusserungUnterbleibtFuerBeweiszwecke, vonWertungVerbot]

/-- § 115e Abs 2 Satz 1: Personen, die von der Veräußerung betroffen sind, sind vor der Verwertung zu verständigen (`besteht`), gegebenenfalls unter sinngemäßer Anwendung des § 83 Abs 5 (Zustellung, wenn der Aufenthalt nicht bekannt ist); ist niemand betroffen, nichts geregelt.
    * @key p115e/abs2/satz1 -/
def verstaendigungVorVerwertung (personenBetroffen : Bool) : Ausgang := if personenBetroffen then .besteht else .nichtGeregelt

/-- § 115e Abs 2 Satz 2: Der Erlös tritt an die Stelle der veräußerten Gegenstände und Vermögenswerte (`besteht`, wenn veräußert wurde).
    * @key p115e/abs2/satz2 -/
def erloesTrittAnDieStelle (veraeussert : Bool) : Ausgang := if veraeussert then .besteht else .nichtGeregelt

/-- § 115e Abs 2 Satz 3: Die Verwertung wegen unverhältnismäßiger Aufbewahrungskosten unterbleibt (`ausgeschlossen`), wenn rechtzeitig ein zur Deckung dieser Kosten ausreichender Betrag erlegt wird; ‚rechtzeitig‘ ist eine Tatsache der Eingabe (vor der Verwertung). Bei anderen Gründen oder ohne Erlag sagt der Satz nichts (`nichtGeregelt`).
    * @key p115e/abs2/satz3 -/
def verwertungUnterbleibtWegenErlag (wegenUnverhaeltnismaessigerKosten rechtzeitigAusreichenderBetragErlegt : Bool) : Ausgang :=
  if wegenUnverhaeltnismaessigerKosten && rechtzeitigAusreichenderBetragErlegt then .ausgeschlossen else .nichtGeregelt

/-- § 115e Abs 3: Über die Verwertung entscheidet das Gericht auf Antrag der Staatsanwaltschaft, gegebenenfalls zugleich mit der Beschlagnahme (wie § 115a Abs 3: `Beschlagnahme.gerichtEntscheidetUeberVerwertung`).
    * @key p115e/abs3 -/
def gerichtEntscheidetUeberVeraeusserung (antragDerStaatsanwaltschaft : Bool) : Ausgang := if antragDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- Brücke: Abs 3 stimmt mit § 115a Abs 3 überein. -/
theorem abs3_wie_115a_abs3 (a : Bool) :
    gerichtEntscheidetUeberVeraeusserung a = AustrianLawLean.StPO.Beschlagnahme.gerichtEntscheidetUeberVerwertung a := by
  cases a <;> rfl

/-- Beispiele zu § 115e: Jeder der drei Gründe genügt (feststehend schlägt offen); Befugnis nur mit Antrag und Gegenstand nach Z 3; das Verbot wegen Beweiszwecken schlägt jede Befugnis (Ergebnis `ausgeschlossen`), ein offenes Verbot macht auch eine feststehende Befugnis `offen`, ohne Verbot gilt die Befugnis; Verständigung; Erlag. -/
theorem vermoegensverwertung_veraeusserung_beispiele :
    veraeusserungsgrund .ja .nein .nein = .ja ∧ veraeusserungsgrund .nein .nein .ja = .ja ∧ veraeusserungsgrund .nein .nein .nein = .nein ∧
    veraeusserungsgrund .nein .offen .nein = .offen ∧ veraeusserungsgrund .ja .offen .nein = .ja ∧
    veraeusserungsbefugnis true true .ja = .besteht ∧ veraeusserungsbefugnis true true .nein = .nichtGeregelt ∧ veraeusserungsbefugnis true false .ja = .nichtGeregelt ∧
    veraeusserungsbefugnis false true .ja = .nichtGeregelt ∧ veraeusserungsbefugnis true true .offen = .offen ∧
    veraeusserungUnterbleibtFuerBeweiszwecke .ja = .ausgeschlossen ∧ veraeusserungUnterbleibtFuerBeweiszwecke .nein = .nichtGeregelt ∧
    veraeusserungsergebnis .besteht .ausgeschlossen = .ausgeschlossen ∧ veraeusserungsergebnis .besteht .nichtGeregelt = .besteht ∧
    verstaendigungVorVerwertung true = .besteht ∧ verstaendigungVorVerwertung false = .nichtGeregelt ∧
    erloesTrittAnDieStelle true = .besteht ∧ erloesTrittAnDieStelle false = .nichtGeregelt ∧
    verwertungUnterbleibtWegenErlag true true = .ausgeschlossen ∧ verwertungUnterbleibtWegenErlag true false = .nichtGeregelt ∧ verwertungUnterbleibtWegenErlag false true = .nichtGeregelt ∧
    gerichtEntscheidetUeberVeraeusserung true = .besteht ∧ gerichtEntscheidetUeberVeraeusserung false = .nichtGeregelt ∧
    veraeusserungsergebnis (veraeusserungsbefugnis true true .ja) (veraeusserungUnterbleibtFuerBeweiszwecke .ja) = .ausgeschlossen ∧
    veraeusserungsergebnis (veraeusserungsbefugnis true true .ja) (veraeusserungUnterbleibtFuerBeweiszwecke .nein) = .besteht ∧
    veraeusserungsergebnis (veraeusserungsbefugnis true true .ja) (veraeusserungUnterbleibtFuerBeweiszwecke .offen) = .offen ∧
    veraeusserungsergebnis (veraeusserungsbefugnis true true .nein) (veraeusserungUnterbleibtFuerBeweiszwecke .nein) = .nichtGeregelt ∧
    veraeusserungsergebnis (veraeusserungsbefugnis true true .nein) (veraeusserungUnterbleibtFuerBeweiszwecke .ja) = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.VerwertungVermoegenswerte
