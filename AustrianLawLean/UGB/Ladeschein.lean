import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Frachtgeschaeft
import AustrianLawLean.UGB.VerfuegungsrechtEmpfaenger

/-!
# Ladeschein: Ausstellung, Inhalt, Wirkung, Legitimation und Ablieferung gegen Rückgabe (§§ 444 bis 449 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 444 (`NOR40070068`), § 445 (`NOR40070069`), § 446 (`NOR40070070`), § 447 (`NOR40070071`), § 448 (`NOR40070072`), § 449 (`NOR40070073`).

Viertes Buch, Sechster Abschnitt „Frachtgeschäft“, sechster Teil. Modelliert ist, dass der Frachtführer über die Verpflichtung zur Auslieferung des Gutes einen Ladeschein ausstellen kann (§ 444); was der Ladeschein enthalten soll (sieben Angaben, mit der Regel, dass bei einem nur an Order gestellten Ladeschein der Absender als Empfänger gilt), die Unterzeichnung durch den Frachtführer und die Abschrift des Absenders (§ 445); dass der Ladeschein im Verhältnis zum Empfänger entscheidet, im Verhältnis zum Absender der Frachtvertrag (§ 446); wer zum Empfang legitimiert ist, dass er schon vor der Ankunft die Verfügungsrechte hat und dass der Frachtführer Anweisungen des Absenders nur gegen Rückgabe des Ladescheins befolgen darf (§ 447); dass der Frachtführer zur Ablieferung nur gegen Rückgabe des Ladescheins mit bescheinigter Ablieferung verpflichtet ist (§ 448); und dass der nachfolgende Frachtführer, der das Gut aufgrund des Ladescheins übernimmt, nach Maßgabe des Scheins verpflichtet wird (§ 449). Der Frachtbrief (§ 426) steht in `Frachtgeschaeft`, die Verfügungsrechte des Absenders in `VerfuegungsrechtEmpfaenger` (dessen `Weisung` hier wiederverwendet wird), die Kette der Frachtführer in `HaftungGehilfenFolgefrachtfuehrer`. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung der Vorschrift fehlt feststehend.

Zitate:
* **§ 444 UGB:**
  * § 444: „Über die Verpflichtung zur Auslieferung des Gutes kann von dem Frachtführer ein Ladeschein ausgestellt werden.“
* **§ 445 UGB:**
  * § 445 Abs 1 Satz 1: „Der Ladeschein soll enthalten:“
  * § 445 Abs 1 Z 1: „den Ort und den Tag der Ausstellung;“
  * § 445 Abs 1 Z 2: „den Namen und den Wohnort des Frachtführers;“
  * § 445 Abs 1 Z 3: „den Namen des Absenders;“
  * § 445 Abs 1 Z 4: „den Namen desjenigen, an welchen oder an dessen Order das Gut abgeliefert werden soll; als solcher gilt der Absender, wenn der Ladeschein nur an Order gestellt ist;“
  * § 445 Abs 1 Z 5: „den Ort der Ablieferung;“
  * § 445 Abs 1 Z 6: „die Bezeichnung des Gutes nach Beschaffenheit, Menge und Merkzeichen;“
  * § 445 Abs 1 Z 7: „die Bestimmung über die Fracht und über die auf dem Gute haftenden Nachnahmen sowie im Falle der Vorausbezahlung der Fracht einen Vermerk über die Vorausbezahlung.“
  * § 445 Abs 2: „Der Ladeschein muß von dem Frachtführer unterzeichnet sein.“
  * § 445 Abs 3: „Der Absender hat dem Frachtführer auf Verlangen eine von ihm unterschriebene Abschrift des Ladescheins auszuhändigen.“
* **§ 446 UGB:**
  * § 446 Abs 1: „Der Ladeschein entscheidet für das Rechtsverhältnis zwischen dem Frachtführer und dem Empfänger des Gutes; die nicht in den Ladeschein aufgenommenen Bestimmungen des Frachtvertrags sind dem Empfänger gegenüber unwirksam, sofern nicht der Ladeschein ausdrücklich auf sie Bezug nimmt.“
  * § 446 Abs 2: „Für das Rechtsverhältnis zwischen dem Frachtführer und dem Absender bleiben die Bestimmungen des Frachtvertrags maßgebend.“
* **§ 447 UGB:**
  * § 447 Abs 1: „Zum Empfange des Gutes legitimiert ist derjenige, an welchen das Gut nach dem Ladeschein abgeliefert werden soll oder auf welchen der Ladeschein, wenn er an Order lautet, durch Indossament übertragen ist.“
  * § 447 Abs 2: „Der zum Empfange Legitimierte hat schon vor der Ankunft des Gutes am Ablieferungsorte die Rechte, welche dem Absender in Ansehung der Verfügung über das Gut zustehen, wenn ein Ladeschein nicht ausgestellt ist.“
  * § 447 Abs 3: „Der Frachtführer darf einer Anweisung des Absenders, das Gut anzuhalten, zurückzugeben oder an einen anderen als den durch den Ladeschein legitimierten Empfänger auszuliefern, nur Folge leisten, wenn ihm der Ladeschein zurückgegeben wird; verletzt er diese Verpflichtung, so ist er dem rechtmäßigen Besitzer des Ladescheins für das Gut verhaftet.“
* **§ 448 UGB:**
  * § 448: „Der Frachtführer ist zur Ablieferung des Gutes nur gegen Rückgabe des Ladescheins, auf dem die Ablieferung des Gutes bescheinigt ist, verpflichtet.“
* **§ 449 UGB:**
  * § 449: „Im Falle des § 432 Abs. 1 wird der nachfolgende Frachtführer, der das Gut auf Grund des Ladescheins übernimmt, nach Maßgabe des Scheines verpflichtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 444 bis § 449 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu den §§ 444 bis 449 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §444“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 444 sagt, der Frachtführer „kann“ einen Ladeschein ausstellen: eine Befugnis des Frachtführers (`ja`); ob auch andere Personen einen ausstellen können, sagt der Text nicht (`offen`).
* § 445 Abs 1 sagt, der Ladeschein „soll“ die sieben Angaben enthalten; die Rechtsfolge fehlender Angaben nennt der Text nicht (das Modell zeigt nur, welche fehlen: `fehlendeAngaben`). Nach Z 4 gilt der Absender als der Empfänger, „wenn der Ladeschein nur an Order gestellt ist“: dann zählt die Angabe als vorhanden und der Absender als Empfänger (`empfaengerLautLadeschein`).
* § 445 Abs 2 sagt, der Ladeschein „muß“ vom Frachtführer unterzeichnet sein; die Rechtsfolge fehlender Unterzeichnung (Unwirksamkeit des Ladescheins) nennt der Text nicht. Ob eine mechanisch vervielfältigte Unterschrift genügt (beim Frachtbrief erlaubt § 426 Abs 2 Z 9 es für den Absender ausdrücklich), sagt § 445 nicht (`offen`).
* § 445 Abs 3 verpflichtet den Absender, dem Frachtführer „auf Verlangen“ eine „unterschriebene“ Abschrift auszuhändigen: eigenhändig oder mechanisch ist offen (wie bei Abs 2).
* § 446 Abs 1 sagt, die nicht in den Ladeschein aufgenommenen Bestimmungen des Frachtvertrags seien dem Empfänger gegenüber „unwirksam, sofern nicht der Ladeschein ausdrücklich auf sie Bezug nimmt“: nicht aufgenommene Bestimmungen ohne ausdrücklichen Bezug sind unwirksam (`nein` zur Wirksamkeit nach Abs 1). Für aufgenommene Bestimmungen sagt der Satz nichts (andere Unwirksamkeitsgründe bleiben möglich): `offen`, nicht `ja` (kein Umkehrschluss); bei ausdrücklichem Bezug entfällt die Unwirksamkeit, ob die Bestimmung dem Empfänger gegenüber damit wirksam ist, sagt der Satz nicht (`offen`; `bestimmungWirksamNachAbs1`).
* § 447 Abs 1 nennt als Legitimierte denjenigen, an den das Gut nach dem Ladeschein abgeliefert werden soll, und bei Orderladeschein den, auf den er durch Indossament übertragen ist: Ob noch andere (etwa Bevollmächtigte) legitimiert sein können, sagt der Text nicht (`offen`).
* § 447 Abs 2 nennt die Rechte, „welche dem Absender in Ansehung der Verfügung über das Gut zustehen, wenn ein Ladeschein nicht ausgestellt ist“; das Modell liest das als: der Legitimierte hat die Verfügungsrechte, die der Absender ohne Ladeschein nach § 433 hätte, und zwar schon vor der Ankunft (die Ankunft ändert daran nichts).
* § 447 Abs 3: Der Frachtführer darf der Anweisung „nur Folge leisten, wenn ihm der Ladeschein zurückgegeben wird“: notwendige Bedingung (ohne Rückgabe `nein`, mit Rückgabe sagt der Text nicht, dass er befolgen muss: `offen`). Die Verhaftung gegenüber dem rechtmäßigen Besitzer des Ladescheins „für das Gut“ nennt keine Höhe (nur dem Grunde nach) und folgt aus der Verletzung der Pflicht („verletzt er diese Verpflichtung, so ist er … verhaftet“, hinreichende Bedingung): Ohne Befolgung ohne Rückgabe sagt der Satz nichts über eine Verhaftung aus anderem Grund (`offen`, `verhaftetNachAbs3`).
* § 448 sagt, der Frachtführer sei „nur gegen Rückgabe des Ladescheins, auf dem die Ablieferung des Gutes bescheinigt ist“ zur Ablieferung verpflichtet: notwendige Bedingung, ohne Rückgabe oder ohne bescheinigte Ablieferung ist er nicht verpflichtet (`nein`), sonst folgt aus dem Satz allein keine Pflicht (`offen`). Dass Rückgabe und Ablieferung Zug um Zug geschehen, sagt der Text nicht.
* § 449 verpflichtet den nachfolgenden Frachtführer „nach Maßgabe des Scheines“: Das Modell sagt nur, dass der Schein, nicht der Frachtbrief, der Maßstab ist (`massgeblicheUrkunde`); den Umfang im Einzelnen nicht.

## Befunde

* **Ausstellung und Inhalt (`ausstellung_beispiele`, `inhalt_vollstaendig`, `inhalt_beispiele`, `empfaenger_beispiele`, `unterschrift_beispiele`, `abschrift_beispiele`):** Der Frachtführer kann einen Ladeschein ausstellen; fehlende Angaben des Soll-Inhalts werden aufgezeigt, bei reinem Orderladeschein gilt der Absender als Empfänger; die Unterschrift des Frachtführers ist erforderlich, mechanische ist offen.
* **Wirkung (`wirkung_beispiele`, `quelle_beispiele`):** Zwischen Frachtführer und Empfänger entscheidet der Ladeschein, zwischen Frachtführer und Absender der Frachtvertrag; nicht aufgenommene Bestimmungen wirken dem Empfänger gegenüber nicht, außer bei ausdrücklichem Bezug (offen); für aufgenommene sagt § 446 Abs 1 nichts (`offen`).
* **Legitimation (`legitimation_beispiele`, `verfuegung_beispiele`, `ankunft_unerheblich`, `weisung_beispiele`, `verhaftung_beispiele`):** Legitimiert ist der Genannte oder der durch Indossament Berechtigte; der Legitimierte hat die Verfügungsrechte schon vor der Ankunft; der Frachtführer darf Weisungen des Absenders nur gegen Rückgabe des Ladescheins befolgen und haftet sonst dem rechtmäßigen Besitzer (ohne Verstoß sagt der Satz nichts: `offen`).
* **Ablieferung (`ablieferung_beispiele`, `nachfolger_beispiele`):** Ablieferung nur gegen Rückgabe des Ladescheins mit bescheinigter Ablieferung; der Nachfolger, der aufgrund des Ladescheins übernimmt, ist nach dem Schein verpflichtet.

**Annahmen:**
* „Verlangen“, „Ausstellung“, „Rückgabe“, „Indossament“ und „bescheinigt“ sind Eingaben (Bool); ob eine Person „rechtmäßiger Besitzer“ ist, wird nicht geprüft.

## Nicht modelliert

* Die Wirkung des Indossaments im Einzelnen (Form, Übertragung, Gutglaubensschutz), die Form und Prüfung der Unterschrift, die Rechte des Inhabers eines Ladescheins gegenüber dem Frachtführer über die genannten hinaus und die Rechtsfolgen fehlender Angaben oder Unterschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 444 bis 449 UGB (Ladeschein: Ausstellung, Soll-Inhalt mit Order-Regel, Unterschrift, Wirkung gegenüber Empfänger und Absender, Legitimation und Verfügung, Ablieferung gegen Rückgabe, Nachfolger) | `ausstellung_beispiele`, `inhalt_beispiele`, `empfaenger_beispiele`, `unterschrift_beispiele`, `wirkung_beispiele`, `legitimation_beispiele`, `weisung_beispiele`, `ablieferung_beispiele`, `nachfolger_beispiele`

namespace AustrianLawLean.UGB.Ladeschein

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Frachtgeschaeft (Beteiligter Unterschrift)
open AustrianLawLean.UGB.VerfuegungsrechtEmpfaenger (Weisung)

/-! ## § 444: Ausstellung -/

/-- § 444: Über die Verpflichtung zur Auslieferung des Gutes kann von dem Frachtführer ein Ladeschein ausgestellt werden: der Frachtführer kann (`ja`); für Absender und Empfänger sagt der Text nichts (`offen`).
    @key p444/t1 -/
def ladescheinAusstellbarDurch : Beteiligter → Wertung
  | .frachtfuehrer => .ja
  | _ => .offen

theorem ausstellung_beispiele :
    ladescheinAusstellbarDurch .frachtfuehrer = .ja ∧ ladescheinAusstellbarDurch .absender = .offen ∧ ladescheinAusstellbarDurch .empfaenger = .offen := by decide

/-! ## § 445: Inhalt des Ladescheins -/

/-- Die sieben Angaben, die der Ladeschein enthalten soll (§ 445 Abs 1 Z 1 bis 7). -/
inductive Ladescheinangabe where
  /-- Z 1: Ort und Tag der Ausstellung. -/
  | ortUndTagDerAusstellung
  /-- Z 2: Name und Wohnort des Frachtführers. -/
  | frachtfuehrerNameUndWohnort
  /-- Z 3: Name des Absenders. -/
  | absenderName
  /-- Z 4: Name desjenigen, an den oder an dessen Order das Gut abgeliefert werden soll. -/
  | empfaengerName
  /-- Z 5: Ort der Ablieferung. -/
  | ortDerAblieferung
  /-- Z 6: Bezeichnung des Gutes nach Beschaffenheit, Menge und Merkzeichen. -/
  | gutBezeichnung
  /-- Z 7: Bestimmung über Fracht und Nachnahmen, bei Vorausbezahlung ein Vermerk. -/
  | frachtNachnahmenUndVorausbezahlung
  deriving DecidableEq, Repr

/-- Alle sieben Angaben des § 445 Abs 1.
    @key p445/abs1/satz1, p445/abs1/z1, p445/abs1/z2, p445/abs1/z3, p445/abs1/z5, p445/abs1/z6, p445/abs1/z7 -/
def sollInhalt : List Ladescheinangabe :=
  [.ortUndTagDerAusstellung, .frachtfuehrerNameUndWohnort, .absenderName, .empfaengerName, .ortDerAblieferung, .gutBezeichnung,
   .frachtNachnahmenUndVorausbezahlung]

/-- § 445 Abs 1 Z 4: Wer als Empfänger gilt: der im Ladeschein Genannte; ist der Ladeschein nur an Order gestellt (und niemand namentlich genannt), gilt der Absender als solcher; sonst ist niemand bestimmt (`none`).
    @key p445/abs1/z4 -/
def empfaengerLautLadeschein (namentlichGenannt nurAnOrderGestellt : Bool) : Option Beteiligter :=
  if namentlichGenannt then some .empfaenger else if nurAnOrderGestellt then some .absender else none

/-- § 445 Abs 1 Satz 1 und Z 4: Welche der Angaben, die der Ladeschein enthalten „soll“, fehlen? Die Angabe des Empfängers (Z 4) gilt bei einem nur an Order gestellten Ladeschein als vorhanden (der Absender gilt als Empfänger). Die Rechtsfolge einer fehlenden Angabe sagt der Text nicht; das Modell zeigt nur, was fehlt.
    @key p445/abs1/satz1, p445/abs1/z4 -/
def fehlendeAngaben (vorhanden : List Ladescheinangabe) (nurAnOrderGestellt : Bool) : List Ladescheinangabe :=
  sollInhalt.filter fun a => !(vorhanden.contains a || (a == .empfaengerName && nurAnOrderGestellt))

/-- § 445 Abs 2: Der Ladeschein muss von dem Frachtführer unterzeichnet sein: eigenhändig `ja`, ohne Unterschrift `nein`; ob eine mechanisch vervielfältigte genügt, sagt § 445 nicht (`offen`).
    @key p445/abs2 -/
def unterzeichnet : Unterschrift → Wertung
  | .eigenhaendig => .ja
  | .mechanischVervielfaeltigt => .offen
  | .fehlt => .nein

/-- § 445 Abs 3: Der Absender hat dem Frachtführer auf Verlangen eine von ihm unterschriebene Abschrift des Ladescheins auszuhändigen: die Pflicht besteht, wenn der Frachtführer es verlangt (`ja`), sonst nicht (`nein`).
    @key p445/abs3 -/
def abschriftPflicht (frachtfuehrerVerlangt : Bool) : Wertung := Wertung.ofBool frachtfuehrerVerlangt

/-- § 445 Abs 3: Ist die Abschrift „unterschrieben“? Wie bei Abs 2 (eigenhändig `ja`, mechanisch `offen`, ohne Unterschrift `nein`).
    @key p445/abs3 -/
def abschriftUnterschrieben (u : Unterschrift) : Wertung := unterzeichnet u

/-- Jede der sieben Angaben steht im Soll-Inhalt, und jede genau einmal. -/
theorem inhalt_vollstaendig (a : Ladescheinangabe) : sollInhalt.count a = 1 := by
  cases a <;> decide

theorem inhalt_beispiele :
    sollInhalt.length = 7 ∧ fehlendeAngaben sollInhalt false = [] ∧ fehlendeAngaben [] false = sollInhalt ∧ (fehlendeAngaben [] true).length = 6 ∧
    fehlendeAngaben (sollInhalt.filter fun a => a != .gutBezeichnung) false = [.gutBezeichnung] ∧
    fehlendeAngaben (sollInhalt.filter fun a => a != .empfaengerName) false = [.empfaengerName] ∧
    fehlendeAngaben (sollInhalt.filter fun a => a != .empfaengerName) true = [] ∧
    fehlendeAngaben (sollInhalt.filter fun a => a != .absenderName) true = [.absenderName] := by decide

theorem empfaenger_beispiele :
    empfaengerLautLadeschein true false = some .empfaenger ∧ empfaengerLautLadeschein true true = some .empfaenger ∧
    empfaengerLautLadeschein false true = some .absender ∧ empfaengerLautLadeschein false false = none := by decide

theorem unterschrift_beispiele :
    unterzeichnet .eigenhaendig = .ja ∧ unterzeichnet .mechanischVervielfaeltigt = .offen ∧ unterzeichnet .fehlt = .nein := by decide

theorem abschrift_beispiele :
    abschriftPflicht true = .ja ∧ abschriftPflicht false = .nein ∧ abschriftUnterschrieben .eigenhaendig = .ja ∧
    abschriftUnterschrieben .mechanischVervielfaeltigt = .offen ∧ abschriftUnterschrieben .fehlt = .nein := by decide

/-! ## § 446: Wirkung des Ladescheins -/

/-- Die Rechtsverhältnisse, die § 446 unterscheidet. -/
inductive Verhaeltnis where
  /-- Das Verhältnis zwischen dem Frachtführer und dem Empfänger des Gutes (Abs 1). -/
  | frachtfuehrerEmpfaenger
  /-- Das Verhältnis zwischen dem Frachtführer und dem Absender (Abs 2). -/
  | frachtfuehrerAbsender
  deriving DecidableEq, Repr

/-- Was für ein Rechtsverhältnis maßgebend ist. -/
inductive Quelle where
  /-- Der Ladeschein. -/
  | ladeschein
  /-- Der Frachtvertrag. -/
  | frachtvertrag
  deriving DecidableEq, Repr

/-- § 446 Abs 1 und 2: Für das Verhältnis zwischen Frachtführer und Empfänger entscheidet der Ladeschein, für das zwischen Frachtführer und Absender bleibt der Frachtvertrag maßgebend; ist kein Ladeschein ausgestellt, sagt Abs 1 zum Empfänger nichts (`none`).
    @key p446/abs1, p446/abs2 -/
def massgeblicheQuelle (ladescheinAusgestellt : Bool) : Verhaeltnis → Option Quelle
  | .frachtfuehrerEmpfaenger => if ladescheinAusgestellt then some .ladeschein else none
  | .frachtfuehrerAbsender => some .frachtvertrag

/-- § 446 Abs 1 Halbsatz 2: Die nicht in den Ladeschein aufgenommenen Bestimmungen des Frachtvertrags sind dem Empfänger gegenüber unwirksam, sofern nicht der Ladeschein ausdrücklich auf sie Bezug nimmt. Ist die Bestimmung nicht aufgenommen und fehlt der ausdrückliche Bezug, ist sie nach Abs 1 unwirksam (`nein` zur Wirksamkeit); für aufgenommene Bestimmungen sagt Abs 1 nichts (andere Unwirksamkeitsgründe bleiben unberührt: `offen`, nicht `ja`); bei ausdrücklichem Bezug entfällt die Unwirksamkeit nach Abs 1, ob die Bestimmung damit wirksam ist, sagt der Text nicht (`offen`).
    @key p446/abs1 -/
def bestimmungWirksamNachAbs1 (imLadescheinAufgenommen ausdruecklichBezugGenommen : Bool) : Wertung :=
  if imLadescheinAufgenommen || ausdruecklichBezugGenommen then .offen else .nein

theorem wirkung_beispiele :
    bestimmungWirksamNachAbs1 true false = .offen ∧ bestimmungWirksamNachAbs1 true true = .offen ∧
    bestimmungWirksamNachAbs1 false true = .offen ∧ bestimmungWirksamNachAbs1 false false = .nein := by decide

theorem quelle_beispiele :
    massgeblicheQuelle true .frachtfuehrerEmpfaenger = some .ladeschein ∧ massgeblicheQuelle false .frachtfuehrerEmpfaenger = none ∧
    massgeblicheQuelle true .frachtfuehrerAbsender = some .frachtvertrag ∧ massgeblicheQuelle false .frachtfuehrerAbsender = some .frachtvertrag := by decide

/-! ## § 447: Legitimation und Verfügung -/

/-- § 447 Abs 1: Zum Empfang des Gutes legitimiert ist derjenige, an den das Gut nach dem Ladeschein abgeliefert werden soll, oder auf den der Ladeschein, wenn er an Order lautet, durch Indossament übertragen ist (`ja`); für andere Personen sagt der Text nichts (`offen`).
    @key p447/abs1 -/
def legitimiert (nachLadescheinGenannt lautetAnOrder durchIndossamentUebertragen : Bool) : Wertung :=
  if nachLadescheinGenannt || (lautetAnOrder && durchIndossamentUebertragen) then .ja else .offen

/-- § 447 Abs 2: Der zum Empfang Legitimierte hat schon vor der Ankunft des Gutes am Ablieferungsort die Rechte, die dem Absender in Ansehung der Verfügung über das Gut zustehen: bei ausgestelltem Ladeschein folgt das Ergebnis der Legitimation (`ja`, `offen`; `legitimiert` ergibt nie `nein`), ohne Ladeschein sagt die Vorschrift nichts (`offen`), die Ankunft des Gutes ist ohne Wirkung (`ankunft_unerheblich`).
    @key p447/abs2 -/
def inhaberHatVerfuegungsrechte (ladescheinAusgestellt : Bool) (legitimiert : Wertung) (_gutAngekommen : Bool) : Wertung :=
  if ladescheinAusgestellt then legitimiert else .offen

/-- § 447 Abs 3 (Satz, erster Teil): Der Frachtführer darf einer Anweisung des Absenders, das Gut anzuhalten, zurückzugeben oder an einen anderen als den durch den Ladeschein legitimierten Empfänger auszuliefern, nur Folge leisten, wenn ihm der Ladeschein zurückgegeben wird: ohne Rückgabe `nein`, mit Rückgabe `offen` (der Text sagt nicht, dass er befolgen muss); für andere Weisungen sagt der Satz nichts (`offen`).
    @key p447/abs3 -/
def darfAnweisungBefolgen (w : Weisung) (ladescheinZurueckgegeben : Bool) : Wertung :=
  match w with
  | .andere => .offen
  | _ => if ladescheinZurueckgegeben then .offen else .nein

/-- § 447 Abs 3 (Satz, zweiter Teil): Verletzt der Frachtführer diese Verpflichtung, so ist er dem rechtmäßigen Besitzer des Ladescheins für das Gut verhaftet (dem Grunde nach): bei einer der drei Weisungen, die ohne Rückgabe des Ladescheins befolgt wurde, `ja`; sonst sagt der Satz nichts (`offen`, nicht `nein`: die Verletzung ist hinreichender Grund, ob er aus anderem Grund verhaftet ist, sagt der Text nicht); für andere Weisungen `offen`.
    @key p447/abs3 -/
def verhaftetNachAbs3 (w : Weisung) (ohneRueckgabeBefolgt : Bool) : Wertung :=
  match w with
  | .andere => .offen
  | _ => if ohneRueckgabeBefolgt then .ja else .offen

theorem legitimation_beispiele :
    legitimiert true false false = .ja ∧ legitimiert false true true = .ja ∧ legitimiert false true false = .offen ∧
    legitimiert false false true = .offen ∧ legitimiert true true true = .ja := by decide

/-- Mit ausgestelltem Ladeschein folgt das Ergebnis der Legitimation (`legitimiert`), ohne Ladeschein ist es `offen`: Beispiele mit den Werten, die `legitimiert` tatsächlich ergibt. -/
theorem verfuegung_beispiele :
    inhaberHatVerfuegungsrechte true (legitimiert true false false) false = .ja ∧ inhaberHatVerfuegungsrechte true (legitimiert false true true) true = .ja ∧
    inhaberHatVerfuegungsrechte true (legitimiert false true false) false = .offen ∧ inhaberHatVerfuegungsrechte true (legitimiert false false false) true = .offen ∧
    inhaberHatVerfuegungsrechte false (legitimiert true false false) false = .offen := by decide

/-- Die Ankunft des Gutes ändert an den Verfügungsrechten des Legitimierten nichts (§ 447 Abs 2: „schon vor der Ankunft“; ausgewiesen: `rfl`, der Parameter wird nicht gelesen). -/
theorem ankunft_unerheblich (a : Bool) (l : Wertung) (x y : Bool) : inhaberHatVerfuegungsrechte a l x = inhaberHatVerfuegungsrechte a l y := rfl

theorem weisung_beispiele :
    darfAnweisungBefolgen .anhalten false = .nein ∧ darfAnweisungBefolgen .anhalten true = .offen ∧
    darfAnweisungBefolgen .zurueckgeben false = .nein ∧ darfAnweisungBefolgen .andererEmpfaenger false = .nein ∧
    darfAnweisungBefolgen .andererEmpfaenger true = .offen ∧ darfAnweisungBefolgen .andere false = .offen ∧ darfAnweisungBefolgen .andere true = .offen := by decide

theorem verhaftung_beispiele :
    verhaftetNachAbs3 .anhalten true = .ja ∧ verhaftetNachAbs3 .anhalten false = .offen ∧ verhaftetNachAbs3 .zurueckgeben true = .ja ∧
    verhaftetNachAbs3 .zurueckgeben false = .offen ∧ verhaftetNachAbs3 .andererEmpfaenger true = .ja ∧ verhaftetNachAbs3 .andererEmpfaenger false = .offen ∧
    verhaftetNachAbs3 .andere true = .offen ∧ verhaftetNachAbs3 .andere false = .offen := by decide

/-! ## §§ 448 und 449: Ablieferung gegen Rückgabe, Nachfolger -/

/-- § 448: Der Frachtführer ist zur Ablieferung des Gutes nur gegen Rückgabe des Ladescheins, auf dem die Ablieferung des Gutes bescheinigt ist, verpflichtet: ohne Rückgabe oder ohne bescheinigte Ablieferung ist er nicht verpflichtet (`nein`); sonst folgt aus dem Satz allein keine Pflicht (`offen`).
    @key p448/t1 -/
def ablieferungspflichtig (ladescheinZurueckgegeben ablieferungAufLadescheinBescheinigt : Bool) : Wertung :=
  if ladescheinZurueckgegeben && ablieferungAufLadescheinBescheinigt then .offen else .nein

/-- § 449 (erster Teil): Im Fall des § 432 Abs 1 wird der nachfolgende Frachtführer, der das Gut aufgrund des Ladescheins übernimmt, nach Maßgabe des Scheins verpflichtet: beides vorausgesetzt `ja`; sonst sagt der Satz nichts (`offen`).
    @key p449/t1 -/
def nachfolgerVerpflichtet (uebergabeNachPara432Abs1 uebernimmtAufGrundLadescheins : Bool) : Wertung :=
  if uebergabeNachPara432Abs1 && uebernimmtAufGrundLadescheins then .ja else .offen

/-- § 449 (zweiter Teil, „nach Maßgabe des Scheines“): Maßgebend für die Verpflichtung des Nachfolgers ist der Ladeschein, nicht der ursprüngliche Frachtbrief (anders § 432 Abs 2, wenn er mit dem Frachtbrief übernimmt); ohne Übernahme aufgrund des Ladescheins ist keine Urkunde bestimmt (`none`).
    @key p449/t1 -/
def massgeblicheUrkunde (uebergabeNachPara432Abs1 uebernimmtAufGrundLadescheins : Bool) : Option Quelle :=
  if uebergabeNachPara432Abs1 && uebernimmtAufGrundLadescheins then some .ladeschein else none

theorem ablieferung_beispiele :
    ablieferungspflichtig true true = .offen ∧ ablieferungspflichtig true false = .nein ∧ ablieferungspflichtig false true = .nein ∧
    ablieferungspflichtig false false = .nein := by decide

theorem nachfolger_beispiele :
    nachfolgerVerpflichtet true true = .ja ∧ nachfolgerVerpflichtet true false = .offen ∧ nachfolgerVerpflichtet false true = .offen ∧
    massgeblicheUrkunde true true = some .ladeschein ∧ massgeblicheUrkunde true false = none ∧ massgeblicheUrkunde false true = none := by decide

end AustrianLawLean.UGB.Ladeschein
