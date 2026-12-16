import AustrianLawLean.UGB.FirmaAnmeldungUnterscheidbarkeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Firmenbuch: Genehmigungsvorbehalt, juristische Personen, Ehepakte, unbefugter Firmengebrauch (§§ 32 bis 37 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 32 (`NOR40263726`), § 33 (`NOR40069802`), § 34 (`NOR40120174`), § 35 (`NOR40069804`), § 36 (`NOR40069805`), § 37 (`NOR40069806`).

Zitate:
* **§ 32 UGB:**
  * § 32 Abs 1 Satz 1: „Ist für einen in das Firmenbuch eingetragenen Einzelunternehmer oder einen vertretungsbefugten Gesellschafter einer offenen Gesellschaft oder Kommanditgesellschaft ein Genehmigungsvorbehalt (§ 242 Abs. 2 ABGB) angeordnet, der die Führung eines Unternehmens oder die Ausübung von Gesellschafterrechten ganz oder teilweise umfasst, so ist dieser unter Angabe des bestellten Erwachsenenvertreters von Amts wegen in das Firmenbuch einzutragen.“
  * § 32 Abs 1 Satz 2: „§ 15 ist nicht anzuwenden.“
  * § 32 Abs 2: „Stirbt ein im Firmenbuch eingetragener Einzelunternehmer oder ein vertretungsbefugter Gesellschafter einer offenen Gesellschaft oder Kommanditgesellschaft, so ist auf Antrag einzutragen, wer berechtigt ist, die Verlassenschaft zu vertreten.“
  * § 32 Abs 3: „Für die nach den vorstehenden Absätzen einzutragenden Personen gilt § 31 Abs. 3 sinngemäß.“
* **§ 33 UGB:**
  * § 33 Abs 1: „Soll eine juristische Person in das Firmenbuch eingetragen werden, ist sie von sämtlichen vertretungsbefugten Organwaltern (Vorstand) zur Eintragung anzumelden.“
  * § 33 Abs 2 Satz 1: „Der Anmeldung sind die Satzung der juristischen Person und die Urkunden über die Bestellung des Vorstandes in Urschrift oder in öffentlich beglaubigter Abschrift beizufügen.“
  * § 33 Abs 2 Satz 2: „Bei der Eintragung sind die Firma und der Sitz der juristischen Person, und die Mitglieder des Vorstandes anzugeben.“
  * § 33 Abs 2 Satz 3: „Besondere Bestimmungen der Satzung über die Befugnis des Vorstandes zur Vertretung der juristischen Person oder über die Zeitdauer des Unternehmens sind gleichfalls einzutragen.“
  * § 33 Abs 3: „Die Errichtung einer Zweigniederlassung ist durch den Vorstand unter Beifügung einer öffentlich beglaubigten Abschrift der Satzung anzumelden.“
  * § 33 Abs 4: „Die Abs. 1 bis 3 finden keine Anwendung, soweit Sondervorschriften bestehen.“
* **§ 34 UGB:**
  * § 34 Abs 1: „Jede Änderung der nach § 33 Abs. 2 einzutragenden Tatsachen oder der Satzung, die Auflösung der juristischen Person, falls sie nicht die Folge der Eröffnung des Konkursverfahrens ist, sowie die Personen der Liquidatoren und die besonderen Bestimmungen über ihre Vertretungsbefugnis sind zur Eintragung in das Firmenbuch anzumelden.“
  * § 34 Abs 2: „Bei der Eintragung einer Änderung der Satzung genügt, soweit nicht die Änderung die im § 33 Abs. 2 bezeichneten Angaben betrifft, die Bezugnahme auf die bei dem Gericht eingereichten Urkunden über die Änderung.“
  * § 34 Abs 3: „Die Anmeldung hat durch den Vorstand oder, sofern die Eintragung erst nach der Anmeldung der ersten Liquidatoren geschehen soll, durch die Liquidatoren zu erfolgen.“
  * § 34 Abs 4: „Die Eintragung gerichtlich bestellter Vorstandsmitglieder oder Liquidatoren geschieht von Amtswegen.“
  * § 34 Abs 5: „Im Falle eines Insolvenzverfahrens finden die Vorschriften des § 31 Anwendung.“
* **§ 35 UGB:**
  * § 35: „Die Mitglieder des Vorstandes und die Liquidatoren einer juristischen Person haben ihre Unterschrift zur Aufbewahrung bei dem Gerichte zu zeichnen.“
* **§ 36 UGB:**
  * § 36 Abs 1 Satz 1: „Die dem Ehegatten eines Unternehmers, dessen Firma im Firmenbuch eingetragen ist, durch Ehepakte eingeräumten Vermögensrechte können, um den Unternehmensgläubigern gegenüber wirksam zu sein, in das Firmenbuch eingetragen werden, die Ehepakte mögen schon vor oder erst nach der Eintragung der Firma geschlossen worden sein.“
  * § 36 Abs 1 Satz 2: „Jeder der Ehegatten kann die Ehepakte zur Eintragung in das Firmenbuch anmelden.“
  * § 36 Abs 2: „In das Firmenbuch sind nur das Datum der eingereichten Ehepakte oder ihrer Änderungen sowie der Name und das Geburtsdatum des Ehegatten einzutragen.“
  * § 36 Abs 3: „Aus Ehepakten gegen einen Unternehmer entspringende Rechte sind einem Unternehmensgläubiger gegenüber unwirksam, wenn dessen Forderung vor Eintragung der Ehepakte in das Firmenbuch entstanden ist.“
  * § 36 Abs 4: „Abs. 3 gilt nicht, soweit die aus Ehepakten entspringenden Rechte dem Gläubiger vor Entstehung der Forderung bekannt waren oder soweit es sich um Rechte aus Ehepakten handelt, die schon vor Entstehung der Forderung in einem öffentlichen Buch eingetragen waren.“
  * § 36 Abs 5: „Abs. 1 bis 4 gelten auch für die unbeschränkt haftenden Gesellschafter einer offenen Gesellschaft oder Kommanditgesellschaft.“
* **§ 37 UGB:**
  * § 37 Satz 1: „Wer in seinen Rechten dadurch verletzt wird, daß ein anderer eine Firma unbefugt gebraucht, kann von diesem die Unterlassung des Gebrauchs der Firma verlangen.“
  * § 37 Satz 2: „Ein nach sonstigen Vorschriften begründeter Anspruch auf Schadensersatz bleibt unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 32 (1 Treffer), § 33 (0 Treffer), § 34 (1 Treffer), § 35 (0 Treffer), § 36 (0 Treffer), § 37 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 32, OGH **RS0142799** (`ECLI:AT:OGH0002:2026:RS0142799`, 6Ob214/25a; 2026-02-24): »Die Einstellung des Geschäftsbetriebs führt keinesfalls zur Beendigung einer eingetragenen Personengesellschaft.« Der Rechtssatz betrifft die Beendigung einer Personengesellschaft, nicht die Eintragung des Genehmigungsvorbehalts oder des Verlassenschaftsvertreters; nicht modelliert.
* Gestrichen: § 34, OGH **RS0128765** (Erlöschen einer ausländischen Gesellschaft; betrifft § 30 Abs 2 und ist im Modul `FirmaAnmeldungUnterscheidbarkeit` eingeordnet).

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 36 Abs 3 knüpft an „vor Eintragung der Ehepakte in das Firmenbuch entstanden“ an. Ob die Vorschrift greift, wenn die Ehepakte nie eingetragen wird, und wie ein Entstehen am Tag der Eintragung selbst zu behandeln ist, sagt der Text nicht. Das Modell gibt in beiden Fällen `offen`
  (`ehepaktWirkung`, `ehepakt_beispiele`).
* § 34 Abs 1 spricht von der „Eröffnung des Konkursverfahrens“; seit der Insolvenzordnung heißt das Verfahren Insolvenzverfahren (§ 34 Abs 5 spricht von „Insolvenzverfahren“). Das Modell liest beide als dasselbe Ereignis (`Ereignis.aufloesung`).
* § 32 Abs 1 Satz 1 verlangt die Eintragung „von Amts wegen“ und nennt keine Frist; das Modell rechnet daher keine Frist.

## Befunde

* **Genehmigungsvorbehalt und Verlassenschaft (§ 32; `genehmigungsvorbehalt_beispiele`, `verlassenschaft_beispiele`):** Der Genehmigungsvorbehalt wird von Amts wegen eingetragen, aber nur wenn er die Führung des Unternehmens oder Gesellschafterrechte ganz oder teilweise umfasst, und nur für den Einzelunternehmer oder den vertretungsbefugten Gesellschafter einer OG oder KG; § 15 gilt dann nicht (`paragraph15_nicht_anzuwenden`). Der Verlassenschaftsvertreter wird auf Antrag eingetragen.
* **Juristische Person (§ 33; `anmeldung_juristische_person_beispiele`, `einzutragende_angaben_beispiele`):** Alle vertretungsbefugten Organwalter melden an; Satzung und Bestellungsurkunden in Urschrift oder öffentlich beglaubigter Abschrift; Firma, Sitz und Vorstandsmitglieder sind einzutragen, besondere Vertretungsbestimmungen und die Zeitdauer zusätzlich, wo es sie gibt; Abs 1 bis 3 entfallen bei Sondervorschriften.
* **Änderungen (§ 34; `paragraph34_aenderung_beispiele`, `anmelder_beispiele`):** Anmeldepflichtig sind Änderungen der Angaben und der Satzung, die Auflösung (nicht als Folge der Konkurseröffnung) und die Liquidatoren; bei Satzungsänderungen genügt die Bezugnahme, soweit sie die Angaben des § 33 Abs 2 nicht betrifft.
* **Unterschrift (§ 35; `paragraph35_unterschrift_beispiele`):** Vorstandsmitglieder und Liquidatoren zeichnen ihre Unterschrift zur Aufbewahrung bei Gericht.
* **Ehepakte (§ 36; `ehepakt_beispiele`, `ehepakt_angaben_beispiele`):** Die Forderung, die vor der Eintragung entstanden ist, geht dem Recht aus den Ehepakten vor, außer es war ihr bekannt oder in einem öffentlichen Buch eingetragen; nur Datum, Name und Geburtsdatum des Ehegatten werden eingetragen; für unbeschränkt haftende Gesellschafter gilt dasselbe.
* **Unbefugter Firmengebrauch (§ 37; `unterlassung_beispiele`):** Unterlassung kann verlangen, wer durch unbefugten Gebrauch in seinen Rechten verletzt wird; beide Merkmale sind Wertungen, ein feststehendes Fehlen schlägt Offenes.

**Annahmen:**
* Tage sind Tagesnummern (`Nat`), Zahlen von Organwaltern sind Listen (`Bool` je Organwalter: hat angemeldet).
* Ob eine „Sondervorschrift“ im Sinn des § 33 Abs 4 besteht, ist eine Wertung des Aufrufers.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 100 Mutanten, 94 gültig, 93 getötet, 1 überlebt, 6 ungültig (Fehler in einer Definition).
* Überlebender: `unterlassungsanspruch` mit vertauschten Argumenten von `Wertung.und`: Vertauschen der Argumente eines kommutativen Operators ergibt dieselbe Funktion: gleichwertiger Mutant.
* Definition ohne gültigen Mutanten: `absaetze1Bis3Anwendbar` (Handmutant Ergebnis gleich der Sondervorschrift statt ihrer Verneinung: GETÖTET durch `anmeldung_juristische_person_beispiele`).

## Nicht modelliert

* @nicht-modelliert p34/abs5: Verweisnorm auf § 31 (Insolvenzverfahren); die Regel steht in `FirmaAnmeldungUnterscheidbarkeit.paragraphen10Und15` und den Abs 1 bis 3 des § 31.
* @nicht-modelliert p37/t1/satz2: Unberührtheitsklausel („ein nach sonstigen Vorschriften begründeter Anspruch auf Schadensersatz bleibt unberührt“) ohne eigene Rechtsfolge.
* Das Verfahren der Eintragung von Amts wegen und der Prüfung durch das Gericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32 bis 37 UGB (juristische Personen, Anmelder, Zweigniederlassung, Ehepakte) | `genehmigungsvorbehalt_beispiele`, `paragraph15_nicht_anzuwenden`, `verlassenschaft_beispiele`, `anmeldung_juristische_person_beispiele`, `einzutragende_angaben_beispiele`, `paragraph34_aenderung_beispiele`

namespace AustrianLawLean.UGB.FirmenbuchJuristischePersonenEhepakte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## § 32: Genehmigungsvorbehalt und Verlassenschaft -/

/-- Wer vom Genehmigungsvorbehalt oder Tod betroffen ist. -/
inductive Betroffener where
  /-- Eingetragener Einzelunternehmer. -/
  | einzelunternehmer
  /-- Vertretungsbefugter Gesellschafter einer OG oder KG. -/
  | vertretungsbefugterGesellschafter
  /-- Jeder andere (etwa Kommanditist, Gesellschafter einer anderen Gesellschaft). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 32 Abs 1 Satz 1: Ist für einen eingetragenen Einzelunternehmer oder vertretungsbefugten Gesellschafter einer OG oder KG ein Genehmigungsvorbehalt (§ 242 Abs 2 ABGB) angeordnet, der
    die Führung des Unternehmens oder die Ausübung von Gesellschafterrechten ganz oder teilweise umfasst, ist er unter Angabe des bestellten Erwachsenenvertreters von Amts wegen einzutragen
    (`some true`). Sonst sagt die Vorschrift nichts (`none`).
    @key p32/abs1/satz1 -/
def genehmigungsvorbehaltEinzutragen (b : Betroffener) (angeordnet umfasstUnternehmensfuehrungOderGesellschafterrechte : Bool) : Option Bool :=
  if b ≠ .sonstiger && angeordnet && umfasstUnternehmensfuehrungOderGesellschafterrechte then some true else none

/-- § 32 Abs 1 Satz 2: § 15 ist nicht anzuwenden (bei einer Eintragung nach Abs 1; sonst keine Aussage).
    @key p32/abs1/satz2 -/
def paragraph15Anzuwenden (eintragungNachAbs1 : Bool) : Option Bool := if eintragungNachAbs1 then some false else none

/-- § 32 Abs 2: Stirbt ein eingetragener Einzelunternehmer oder vertretungsbefugter Gesellschafter einer OG oder KG, ist auf Antrag einzutragen, wer berechtigt ist, die Verlassenschaft zu vertreten
    (`some true`). Ohne Tod oder Antrag oder für andere Personen sagt die Vorschrift nichts (`none`).
    @key p32/abs2 -/
def verlassenschaftsvertreterEinzutragen (b : Betroffener) (verstorben antrag : Bool) : Option Bool :=
  if b ≠ .sonstiger && verstorben && antrag then some true else none

/-- § 32 Abs 3: § 31 Abs 3 gilt sinngemäß für die nach Abs 1 und 2 einzutragenden Personen: Ihre Unterschrift ist zur Aufbewahrung bei Gericht zu zeichnen, persönlich, beglaubigt oder durch Hinweis auf eine hinterlegte
    beglaubigte Zeichnung (`some true`); sonst sagt die Vorschrift nichts (`none`). `eintragungNachAbs1Oder2`: Die Person wird nach Abs 1 oder 2 eingetragen (`genehmigungsvorbehaltEinzutragen`,
    `verlassenschaftsvertreterEinzutragen`). Die Regel ist die des § 31 Abs 3 (`FirmaAnmeldungUnterscheidbarkeit.unterschriftGenuegt`), hier für die Personen des § 32 angewendet.
    @key p32/abs3 -/
def unterschriftNachParagraph32 (eintragungNachAbs1Oder2 : Bool) (z : FirmaAnmeldungUnterscheidbarkeit.Zeichnung) : Option Bool :=
  FirmaAnmeldungUnterscheidbarkeit.unterschriftGenuegt eintragungNachAbs1Oder2 z

/-! ## § 33: Anmeldung einer juristischen Person -/

/-- § 33 Abs 1: Eine juristische Person ist von sämtlichen vertretungsbefugten Organwaltern (Vorstand) anzumelden. Jeder Eintrag der Liste ist ein vertretungsbefugter Organwalter und sagt, ob er
    angemeldet hat; ohne Organwalter ist die Anmeldung nicht erfolgt.
    @key p33/abs1 -/
def angemeldetVonAllen (organwalterHabenAngemeldet : List Bool) : Bool :=
  !organwalterHabenAngemeldet.isEmpty && organwalterHabenAngemeldet.all id

/-- Form einer beizufügenden Urkunde. -/
inductive Urkundenform where
  /-- Urschrift. -/
  | urschrift
  /-- Öffentlich beglaubigte Abschrift. -/
  | oeffentlichBeglaubigteAbschrift
  /-- Jede andere Form (etwa einfache Kopie). -/
  | andere
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Satz 1: Satzung und Urkunden über die Bestellung des Vorstandes sind in Urschrift oder öffentlich beglaubigter Abschrift beizufügen (andere Formen genügen nicht).
    @key p33/abs2/satz1 -/
def urkundeGenuegt (f : Urkundenform) : Bool :=
  match f with
  | .urschrift => true
  | .oeffentlichBeglaubigteAbschrift => true
  | .andere => false

/-- Angaben, die bei einer juristischen Person einzutragen sind (§ 33 Abs 2). -/
inductive Angabe where
  | firma
  | sitz
  | mitgliederDesVorstandes
  /-- Besondere Satzungsbestimmung über die Befugnis des Vorstandes zur Vertretung (Satz 3). -/
  | besondereVertretungsbestimmung
  /-- Besondere Satzungsbestimmung über die Zeitdauer des Unternehmens (Satz 3). -/
  | zeitdauer
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Satz 2 und 3: Firma, Sitz und Mitglieder des Vorstandes sind einzutragen, ebenso besondere Satzungsbestimmungen über die Vertretungsbefugnis oder die Zeitdauer des Unternehmens, wo es sie gibt.
    @key p33/abs2/satz2
    @key p33/abs2/satz3 -/
def einzutragendeAngaben (besondereVertretung zeitdauerBestimmt : Bool) : List Angabe :=
  [.firma, .sitz, .mitgliederDesVorstandes] ++ (if besondereVertretung then [.besondereVertretungsbestimmung] else []) ++ (if zeitdauerBestimmt then [.zeitdauer] else [])

/-- § 33 Abs 3: Die Errichtung einer Zweigniederlassung ist durch den Vorstand unter Beifügung einer öffentlich beglaubigten Abschrift der Satzung anzumelden. `true`: Anmeldung entspricht dem Abs 3.
    @key p33/abs3 -/
def zweigniederlassungAnmeldungEntspricht (durchVorstand : Bool) (satzung : Urkundenform) : Bool :=
  durchVorstand && decide (satzung = .oeffentlichBeglaubigteAbschrift)

/-- § 33 Abs 4: Die Abs 1 bis 3 finden keine Anwendung, soweit Sondervorschriften bestehen: `ja` bei bestehender Sondervorschrift heißt `nein` zur Anwendung (Kleene-Verneinung).
    @key p33/abs4 -/
def absaetze1Bis3Anwendbar (sondervorschrift : Wertung) : Wertung := Wertung.nicht sondervorschrift

/-! ## § 34: Änderungen -/

/-- Ereignisse, die nach § 34 Abs 1 zur Eintragung anzumelden sind. -/
inductive Ereignis where
  /-- Änderung der nach § 33 Abs 2 einzutragenden Tatsachen. -/
  | aenderungEinzutragenderTatsachen
  /-- Änderung der Satzung. -/
  | satzungsaenderung
  /-- Auflösung der juristischen Person. -/
  | aufloesung
  /-- Die Personen der Liquidatoren und besondere Bestimmungen über ihre Vertretungsbefugnis. -/
  | liquidatoren
  /-- Jedes andere Ereignis. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 34 Abs 1: Die genannten Änderungen sind zur Eintragung anzumelden (`some true`); die Auflösung nicht, wenn sie die Folge der Eröffnung des Konkursverfahrens ist (`some false`); für anderes sagt die Vorschrift
    nichts (`none`).
    @key p34/abs1 -/
def anmeldepflichtig (e : Ereignis) (folgeDerKonkurseroeffnung : Bool) : Option Bool :=
  match e with
  | .aufloesung => some !folgeDerKonkurseroeffnung
  | .sonstiges => none
  | _ => some true

/-- § 34 Abs 2: Bei der Eintragung einer Änderung der Satzung genügt die Bezugnahme auf die eingereichten Urkunden, soweit die Änderung nicht die Angaben nach § 33 Abs 2 betrifft (`some true`); sonst sagt die Vorschrift nichts (`none`).
    @key p34/abs2 -/
def bezugnahmeGenuegt (betrifftAngabenNach33Abs2 : Bool) : Option Bool :=
  if betrifftAngabenNach33Abs2 then none else some true

/-- Wer anmeldet. -/
inductive Anmelder where
  | vorstand
  | liquidatoren
  deriving DecidableEq, Repr

/-- § 34 Abs 3: Die Anmeldung hat durch den Vorstand zu erfolgen, oder, wenn die Eintragung erst nach der Anmeldung der ersten Liquidatoren geschehen soll, durch die Liquidatoren.
    @key p34/abs3 -/
def anmelder (erstNachAnmeldungDerErstenLiquidatoren : Bool) : Anmelder :=
  if erstNachAnmeldungDerErstenLiquidatoren then .liquidatoren else .vorstand

/-- § 34 Abs 4: Die Eintragung gerichtlich bestellter Vorstandsmitglieder oder Liquidatoren geschieht von Amts wegen (`some true`); für andere sagt die Vorschrift nichts (`none`).
    @key p34/abs4 -/
def vonAmtsWegen (gerichtlichBestellt : Bool) : Option Bool := if gerichtlichBestellt then some true else none

/-! ## § 35: Unterschriftenzeichnung -/

/-- Rolle in der juristischen Person. -/
inductive Rolle where
  | vorstandsmitglied
  | liquidator
  | sonstige
  deriving DecidableEq, Repr

/-- § 35: Mitglieder des Vorstandes und Liquidatoren haben ihre Unterschrift zur Aufbewahrung bei Gericht zu zeichnen (`some true`); für andere sagt die Vorschrift nichts.
    @key p35/t1 -/
def unterschriftZuZeichnen : Rolle → Option Bool
  | .vorstandsmitglied => some true
  | .liquidator => some true
  | .sonstige => none

/-! ## § 36: Ehepakte -/

/-- Wer betroffen ist (§ 36 Abs 1 bis 5). -/
inductive Traeger where
  /-- Einzelunternehmer (Abs 1 bis 4). -/
  | einzelunternehmer
  /-- Unbeschränkt haftender Gesellschafter einer OG oder KG (Abs 5). -/
  | unbeschraenktHaftenderGesellschafter
  /-- Andere (Kommanditist, Kapitalgesellschaft): § 36 sagt nichts. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Folge für Rechte aus Ehepakten gegenüber einem Unternehmensgläubiger. -/
inductive Folge where
  /-- Die Rechte sind dem Unternehmensgläubiger gegenüber unwirksam (Abs 3). -/
  | unwirksam
  /-- Abs 3 gilt nicht (Forderung nach der Eintragung entstanden, Kenntnis oder öffentliches Buch, Abs 4). -/
  | absatz3GiltNicht
  /-- Der Text entscheidet es nicht (keine Eintragung oder Entstehen am Tag der Eintragung). -/
  | offen
  deriving DecidableEq, Repr

/-- § 36 Abs 3 bis 5: Rechte aus Ehepakten gegen einen Unternehmer sind einem Unternehmensgläubiger gegenüber unwirksam, wenn dessen Forderung vor Eintragung der Ehepakte entstanden ist. Abs 4: Das
    gilt nicht, wenn die Rechte dem Gläubiger vor Entstehung der Forderung bekannt waren oder schon vor Entstehung in einem öffentlichen Buch eingetragen waren (feststehend schlägt offen). Abs 5: auch für
    unbeschränkt haftende Gesellschafter; für andere Personen sagt § 36 nichts (`none`). `eintragung`: Tag der Eintragung (`none`: nicht eingetragen); `forderung`: Tag der Entstehung.
    @key p36/abs3
    @key p36/abs4
    @key p36/abs5 -/
def ehepaktWirkung (u : Traeger) (eintragung : Option Tag) (forderung : Tag) (bekannt eingetragenInOeffentlichemBuch : Bool) : Option Folge :=
  if u = .sonstiger then none
  else if bekannt || eingetragenInOeffentlichemBuch then some .absatz3GiltNicht
  else match eintragung with
    | none => some .offen
    | some e => if forderung < e then some .unwirksam else if forderung = e then some .offen else some .absatz3GiltNicht

/-- Wer die Ehepakte zur Eintragung anmelden kann (§ 36 Abs 1 Satz 2): jeder der Ehegatten. -/
inductive Anmeldender where
  | ehegatte
  | dritter
  deriving DecidableEq, Repr

/-- § 36 Abs 1 Satz 1 und 2: Die Vermögensrechte aus Ehepakten können, um Unternehmensgläubigern gegenüber wirksam zu sein, eingetragen werden (ob vor oder nach der Eintragung der Firma geschlossen), und
    jeder der Ehegatten kann sie anmelden (`some true`); für Dritte sagt die Vorschrift nichts (`none`).
    @key p36/abs1/satz1
    @key p36/abs1/satz2 -/
def ehepaktAnmeldbar (a : Anmeldender) : Option Bool :=
  match a with
  | .ehegatte => some true
  | .dritter => none

/-- Angaben, die bei Ehepakten einzutragen sind (§ 36 Abs 2). -/
inductive EhepaktAngabe where
  | datumDerEhepakteOderAenderungen
  | nameDesEhegatten
  | geburtsdatumDesEhegatten
  deriving DecidableEq, Repr

/-- § 36 Abs 2: Nur das Datum der Ehepakte oder ihrer Änderungen und Name und Geburtsdatum des Ehegatten sind einzutragen.
    @key p36/abs2 -/
def ehepaktAngaben : List EhepaktAngabe := [.datumDerEhepakteOderAenderungen, .nameDesEhegatten, .geburtsdatumDesEhegatten]

/-! ## § 37: Unbefugter Firmengebrauch -/

/-- § 37 Satz 1: Wer in seinen Rechten dadurch verletzt wird, dass ein anderer eine Firma unbefugt gebraucht, kann von diesem die Unterlassung verlangen. Beide Merkmale sind Wertungen; `ja` bei beiden gibt den Anspruch,
    ein feststehendes Fehlen eines Merkmals schlägt Offenes (Kleene-Und).
    @key p37/t1/satz1 -/
def unterlassungsanspruch (inRechtenVerletzt unbefugterGebrauch : Wertung) : Wertung := Wertung.und inRechtenVerletzt unbefugterGebrauch

/-! ## Sätze -/

/-- Genehmigungsvorbehalt: nur bei Einzelunternehmer oder vertretungsbefugtem Gesellschafter, angeordnet und bezogen auf Unternehmensführung oder Gesellschafterrechte. -/
theorem genehmigungsvorbehalt_beispiele :
    genehmigungsvorbehaltEinzutragen .einzelunternehmer true true = some true ∧
    genehmigungsvorbehaltEinzutragen .vertretungsbefugterGesellschafter true true = some true ∧
    genehmigungsvorbehaltEinzutragen .sonstiger true true = none ∧
    genehmigungsvorbehaltEinzutragen .einzelunternehmer false true = none ∧
    genehmigungsvorbehaltEinzutragen .einzelunternehmer true false = none := by decide

/-- Bei einer Eintragung nach Abs 1 ist § 15 nicht anzuwenden; sonst keine Aussage. -/
theorem paragraph15_nicht_anzuwenden : paragraph15Anzuwenden true = some false ∧ paragraph15Anzuwenden false = none := by decide

/-- Verlassenschaftsvertreter: bei Tod und Antrag, für Einzelunternehmer und vertretungsbefugte Gesellschafter. -/
theorem verlassenschaft_beispiele :
    verlassenschaftsvertreterEinzutragen .einzelunternehmer true true = some true ∧
    verlassenschaftsvertreterEinzutragen .vertretungsbefugterGesellschafter true true = some true ∧
    verlassenschaftsvertreterEinzutragen .einzelunternehmer true false = none ∧
    verlassenschaftsvertreterEinzutragen .einzelunternehmer false true = none ∧
    verlassenschaftsvertreterEinzutragen .sonstiger true true = none := by decide

/-- Anmeldung: alle Organwalter müssen angemeldet haben; ohne Organwalter keine Anmeldung. Urschrift und beglaubigte Abschrift genügen, andere Formen nicht. -/
theorem anmeldung_juristische_person_beispiele :
    angemeldetVonAllen [true, true] = true ∧ angemeldetVonAllen [true, false] = false ∧ angemeldetVonAllen [] = false ∧
    angemeldetVonAllen [true] = true ∧
    urkundeGenuegt .urschrift = true ∧ urkundeGenuegt .oeffentlichBeglaubigteAbschrift = true ∧ urkundeGenuegt .andere = false ∧
    zweigniederlassungAnmeldungEntspricht true .oeffentlichBeglaubigteAbschrift = true ∧
    zweigniederlassungAnmeldungEntspricht false .oeffentlichBeglaubigteAbschrift = false ∧
    zweigniederlassungAnmeldungEntspricht true .urschrift = false ∧
    absaetze1Bis3Anwendbar .ja = .nein ∧ absaetze1Bis3Anwendbar .nein = .ja ∧ absaetze1Bis3Anwendbar .offen = .offen := by decide

/-- Einzutragende Angaben: immer Firma, Sitz und Vorstandsmitglieder; besondere Vertretungsbestimmungen und Zeitdauer nur, wenn es sie gibt. -/
theorem einzutragende_angaben_beispiele :
    einzutragendeAngaben false false = [.firma, .sitz, .mitgliederDesVorstandes] ∧
    einzutragendeAngaben true false = [.firma, .sitz, .mitgliederDesVorstandes, .besondereVertretungsbestimmung] ∧
    einzutragendeAngaben false true = [.firma, .sitz, .mitgliederDesVorstandes, .zeitdauer] ∧
    einzutragendeAngaben true true = [.firma, .sitz, .mitgliederDesVorstandes, .besondereVertretungsbestimmung, .zeitdauer] := by decide

/-- Änderungen: anzumelden sind die genannten; die Auflösung nicht, wenn sie Folge der Konkurseröffnung ist; Bezugnahme genügt, soweit § 33 Abs 2 nicht betroffen ist. -/
theorem paragraph34_aenderung_beispiele :
    anmeldepflichtig .aenderungEinzutragenderTatsachen false = some true ∧ anmeldepflichtig .satzungsaenderung false = some true ∧
    anmeldepflichtig .aufloesung false = some true ∧ anmeldepflichtig .aufloesung true = some false ∧
    anmeldepflichtig .liquidatoren false = some true ∧ anmeldepflichtig .sonstiges false = none ∧
    bezugnahmeGenuegt false = some true ∧ bezugnahmeGenuegt true = none := by decide

/-- Anmelder: der Vorstand, nach der Anmeldung der ersten Liquidatoren die Liquidatoren; gerichtlich bestellte Personen werden von Amts wegen eingetragen. -/
theorem anmelder_beispiele :
    anmelder false = .vorstand ∧ anmelder true = .liquidatoren ∧ vonAmtsWegen true = some true ∧ vonAmtsWegen false = none := by decide

/-- § 32 Abs 3: Für die nach Abs 1 und 2 einzutragenden Personen gilt § 31 Abs 3 sinngemäß; für andere Personen sagt § 32 nichts. -/
theorem paragraph32_unterschrift :
    unterschriftNachParagraph32 true .persoenlich = some true ∧ unterschriftNachParagraph32 true .beglaubigtEingereicht = some true ∧
    unterschriftNachParagraph32 true .andere = none ∧ unterschriftNachParagraph32 false .persoenlich = none := by decide

/-- Unterschrift: Vorstandsmitglieder und Liquidatoren zeichnen; für andere schweigt § 35. -/
theorem paragraph35_unterschrift_beispiele :
    unterschriftZuZeichnen .vorstandsmitglied = some true ∧ unterschriftZuZeichnen .liquidator = some true ∧
    unterschriftZuZeichnen .sonstige = none := by decide

/-- Ehepakte, beidseitig: Forderung am 99. Tag, Eintragung am 100.: unwirksam; am 100. Tag selbst: offen; am 101.: Abs 3 gilt nicht. Kenntnis oder Eintragung in einem öffentlichen Buch beseitigt die
    Unwirksamkeit (feststehend schlägt offen: auch ohne Eintragung); ohne Eintragung sonst offen; für Gesellschafter wie für Einzelunternehmer; für Sonstige nichts. -/
theorem ehepakt_beispiele :
    ehepaktWirkung .einzelunternehmer (some 100) 99 false false = some .unwirksam ∧
    ehepaktWirkung .einzelunternehmer (some 100) 100 false false = some .offen ∧
    ehepaktWirkung .einzelunternehmer (some 100) 101 false false = some .absatz3GiltNicht ∧
    ehepaktWirkung .einzelunternehmer (some 100) 99 true false = some .absatz3GiltNicht ∧
    ehepaktWirkung .einzelunternehmer (some 100) 99 false true = some .absatz3GiltNicht ∧
    ehepaktWirkung .einzelunternehmer none 99 true false = some .absatz3GiltNicht ∧
    ehepaktWirkung .einzelunternehmer none 99 false false = some .offen ∧
    ehepaktWirkung .unbeschraenktHaftenderGesellschafter (some 100) 99 false false = some .unwirksam ∧
    ehepaktWirkung .sonstiger (some 100) 99 false false = none := by decide

/-- Ehepakte: Anmelden kann jeder Ehegatte; eingetragen werden nur Datum, Name und Geburtsdatum. -/
theorem ehepakt_angaben_beispiele :
    ehepaktAnmeldbar .ehegatte = some true ∧ ehepaktAnmeldbar .dritter = none ∧
    ehepaktAngaben = [.datumDerEhepakteOderAenderungen, .nameDesEhegatten, .geburtsdatumDesEhegatten] := by decide

/-- Unterlassung: beide Merkmale `ja` gibt den Anspruch; ein feststehendes `nein` schlägt Offenes; offen bleibt offen. -/
theorem unterlassung_beispiele :
    unterlassungsanspruch .ja .ja = .ja ∧ unterlassungsanspruch .ja .nein = .nein ∧ unterlassungsanspruch .nein .offen = .nein ∧
    unterlassungsanspruch .ja .offen = .offen ∧ unterlassungsanspruch .offen .offen = .offen := by decide

end AustrianLawLean.UGB.FirmenbuchJuristischePersonenEhepakte
