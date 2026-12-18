import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Firmenbuch: Verlegung, Publizität, gerichtliche Feststellungen (§§ 13, 15, 16 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 13 (`NOR40069785`), § 15 (`NOR40248502`), § 16 (`NOR40069788`).

Zitate:
* **§ 13 UGB:**
  * § 13 Abs 1 Satz 1: „Wird die Hauptniederlassung oder der Sitz eines Rechtsträgers im Inland verlegt, so ist die Verlegung beim Gericht der bisherigen Hauptniederlassung oder des bisherigen Sitzes anzumelden.“
  * § 13 Abs 1 Satz 2: „Führt die Sitzverlegung zu einer Änderung der Zuständigkeit (§ 120 JN), so hat dies das Gericht der bisherigen Hauptniederlassung oder des bisherigen Sitzes dem Gericht der neuen Hauptniederlassung oder des neuen Sitzes mitzuteilen und diese Tatsache im Firmenbuch einzutragen.“
  * § 13 Abs 1 Satz 3: „Der Mitteilung sind die Anmeldung sowie die bei dem bisher zuständigen Gericht aufbewahrten Akten und Urkunden (Urkundensammlung) beizufügen.“
  * § 13 Abs 2 Satz 1: „Das Gericht der neuen Hauptniederlassung oder des neuen Sitzes hat zu prüfen, ob die Hauptniederlassung oder der Sitz ordnungsgemäß verlegt und § 29 beachtet ist.“
  * § 13 Abs 2 Satz 2: „Ist dies der Fall, so hat es die Verlegung sowie allenfalls mit der Anmeldung der Sitzverlegung verbundene weitere Anmeldungen einzutragen.“
* **§ 15 UGB:**
  * § 15 Abs 1: „Solange eine in das Firmenbuch einzutragende Tatsache nicht eingetragen ist, kann sie von demjenigen, in dessen Angelegenheiten sie einzutragen war, einem Dritten nicht entgegengesetzt werden, es sei denn, daß sie diesem bekannt war.“
  * § 15 Abs 2 Satz 1: „Ist die Tatsache eingetragen worden, so muß ein Dritter sie gegen sich gelten lassen.“
  * § 15 Abs 2 Satz 2: „Dies gilt nicht bei Rechtshandlungen, die innerhalb von 15 Tagen nach der Eintragung vorgenommen werden, sofern der Dritte beweist, daß er die Tatsache weder kannte noch kennen mußte.“
  * § 15 Abs 3: „Wer eine unrichtige Eintragung veranlasst oder eine, wenn auch nicht von ihm veranlasste, wohl aber von ihm als unrichtig erkannte oder für ihn als unrichtig erkennbare Eintragung aus Verschulden nicht löschen lässt, muss die unrichtige Eintragung dem Dritten gegenüber im Geschäftsverkehr gegen sich gelten lassen, sofern er nicht beweist, dass der Dritte nicht im Vertrauen auf die Eintragung gehandelt hat oder deren Unrichtigkeit kannte oder grob fahrlässig nicht kannte.“
  * § 15 Abs 4: „§ 3 bleibt unberührt.“
* **§ 16 UGB:**
  * § 16 Abs 1 Satz 1: „Ist durch eine rechtskräftige oder vollstreckbare Entscheidung des Prozeßgerichts die Verpflichtung zur Mitwirkung bei einer Anmeldung zum Firmenbuch oder ein Rechtsverhältnis, bezüglich dessen eine Eintragung zu erfolgen hat, gegen einen von mehreren bei der Vornahme der Anmeldung Beteiligten festgestellt, so genügt zur Eintragung die Anmeldung der übrigen Beteiligten.“
  * § 16 Abs 1 Satz 2: „Wird die Entscheidung, auf Grund deren die Eintragung erfolgt ist, aufgehoben, so ist dies auf Antrag eines der Beteiligten in das Firmenbuch einzutragen.“
  * § 16 Abs 2: „Ist durch eine rechtskräftige oder vollstreckbare Entscheidung des Prozeßgerichts die Vornahme einer Eintragung für unzulässig erklärt, so darf die Eintragung nicht gegen den Widerspruch desjenigen erfolgen, welcher die Entscheidung erwirkt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 13 (0 Treffer), § 15 (1 Treffer), § 16 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Alle drei Rechtssätze sind gelesen und eingeordnet:
* § 15, OGH **RS0114556** (`ECLI:AT:OGH0002:2000:RS0114556`, 1Ob137/00d; 6Ob224/07w; 6Ob43/09f; 2009-04-16): »Der Gesetzgeber erstrebt den Schutz des Rechtsverkehrs in dessen Vertrauen darauf, dass Rechtsgeschäfte, die mit der GmbH eingegangen werden, auch wirksam sind.« Der Rechtssatz nennt den Zweck des Vertrauensschutzes; er fügt dem Wortlaut des § 15 keine Rechenregel hinzu und ist nur als Auslegungshilfe für die Wertungen des Abs 3 genannt.
* § 16, OGH **RS0061858** (`ECLI:AT:OGH0002:1989:RS0061858`, 7Ob675/89; 6Ob4/94; 6Ob328/98y; 7Ob126/04m; 4Ob51/07i; 6Ob90/08s; 6Ob214/25a; 2026-02-24): »Ist ein Gesellschafter zur Unterfertigung einer Eingabe an das Handelsregister vertraglich verpflichtet, so kann er auch von einzelnen Mitgesellschaftern hiezu im Klagswege gezwungen werden.« Das betrifft die Klagebefugnis (Prozessrecht); die Anmeldung der übrigen nach § 16 Abs 1 Satz 1 ist davon getrennt (`anmeldungGenuegtBeiFeststellung`).
* § 16, OGH **RS0119012** (`ECLI:AT:OGH0002:2004:RS0119012`, 7Ob126/04m; 2Ob281/05w; 4Ob51/07i; 2007-05-22): »Bei einer Feststellungsklage nach § 16 Abs 1 HGB erfüllt bereits der materiellrechtliche Tatbestand (die Weigerung des zur Mitwirkung an der Anmeldung verpflichteten Gesellschafters) alle Voraussetzungen des § 228 ZPO.« Prozessrecht (Feststellungsinteresse); nicht modelliert.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 15 Abs 2 Satz 2 nennt 15 Tage nach der Eintragung und keine Regel für ein Ende an einem freien Tag. Das Modell rechnet das rechnerische Ende (Eintragungstag plus 15 Tage) und das nach `Fristende.Regel.zivilrecht` verschobene und gibt dazwischen `offen` (`innerhalb15Tagen`, `fristende_lesarten`). Die Lesarten bleiben, weil die Einordnung der Frist offen ist: Vom Gesetz her ist es ein Zeitraum, in dem eine Rechtsfolge gilt (Schutz des Dritten bei Rechtshandlungen; dann Zeitablauf, kein Rücken, Erläuternder Bericht zum EuFrÜb, Nr 30, siehe `Grundlagen.Fristende`); von der Rechtshandlung des Dritten her ist es eine Frist, innerhalb derer eine Handlung vorzunehmen ist (Art 5 EuFrÜb erfasst Fristen, vor deren Ende eine Handlung zu setzen ist; dann rückt das Ende). Eine Entscheidung dazu fand sich nicht. **Unterschied zu `Lagergeschaeft`:** Dort ist die Dreimonatsfrist des § 420 Abs 2 eine bloße Fälligkeitsgrenze, an die keine Handlung des Berechtigten anknüpft, darum `Regel.keine`; hier knüpft die Rechtsfolge gerade an eine Handlung innerhalb der Frist an, darum hält das Modell beide Enden offen, statt eine Einordnung zu wählen. Die Frist läuft vom Vollzugstag (§ 10 Abs 1 Satz 1: der Tag der Eintragung zählt als „Tag ihres Vollzugs“; der Beginn des Tages als Zeitpunkt der Bekanntmachung bleibt außer Betracht).
* § 15 Abs 3 verlangt Verschulden, Erkennen oder Erkennbarkeit der Unrichtigkeit und nennt die Gegenbeweise des Dritten (kein Vertrauen, Kenntnis oder grobe Fahrlässigkeit). „Grob fahrlässig“ und das Verschulden sind Wertungen; das Modell entscheidet sie nicht (`unrichtigeEintragung`).
* § 13 Abs 2 Satz 2 sagt, was bei ordnungsgemäßer Verlegung zu tun ist; was bei einem Mangel gilt (Beanstandung, Abweisung), steht nicht im Text. Das Modell gibt dort `keinAuftragNachAbs2`, nicht „darf nicht eintragen“.

## Befunde

* **Verlegung (§ 13; `verlegung_beispiele`):** Angemeldet wird beim Gericht der bisherigen Hauptniederlassung oder des bisherigen Sitzes, nicht beim neuen. Eine Mitteilung samt Eintragung der Tatsache ist nur bei geänderter Zuständigkeit nötig; ihr sind Anmeldung und Urkundensammlung beizufügen. Eingetragen wird nur, wenn ordnungsgemäß verlegt und § 29 beachtet ist.
* **Negative Publizität (§ 15 Abs 1; `publizitaet_beispiele`):** Eine nicht eingetragene Tatsache kann Dritten nicht entgegengesetzt werden, außer sie war ihm bekannt.
* **Positive Publizität (§ 15 Abs 2; `publizitaet_innerhalb_15_tage`, `fristende_lesarten`):** Eine eingetragene Tatsache gilt gegen den Dritten; innerhalb von 15 Tagen nur nicht, wenn der Dritte beweist, sie weder gekannt zu haben noch kennen zu müssen. Fehlt der Beweis, gilt sie auch innerhalb der 15 Tage (`nein`), steht er offen, bleibt es `offen` (`kleene_beweis_offen`).
* **Unrichtige Eintragung (§ 15 Abs 3; `unrichtig_beispiele`):** Pflicht zum Geltenlassen nur bei Veranlassen oder verschuldetem Nichtlöschen; jeder der drei Gegenbeweise entlastet.
* **Gerichtliche Feststellung (§ 16; `feststellung_beispiele`):** Die Anmeldung der übrigen genügt nur bei rechtskräftiger oder vollstreckbarer Entscheidung; die Aufhebung ist auf Antrag einzutragen; gegen den Widerspruch dessen, der die Unzulässigerklärung erwirkt hat, darf nicht eingetragen werden.

**Annahmen:**
* Gerichte sind Nummern (`Nat`); ob zwei Nummern dasselbe Gericht sind, entscheidet der Aufrufer nach § 120 JN (nicht gelesen).
* Tage nach `Grundlagen.Datum.toTag`; Kalender des Aufrufers.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 59 Mutanten, 56 gültig, 54 getötet, 2 überlebt, 3 ungültig (Fehler in einer Definition).
* Überlebende: `eingetragen` (`Wertung.und innerhalb beweis` zu `Wertung.und beweis innerhalb`) und `unrichtigeEintragung` (`Wertung.oder` mit vertauschten Argumenten): Vertauschen der Argumente eines kommutativen Operators ergibt dieselbe Funktion: gleichwertiger Mutant.
* Definition ohne gültigen Mutanten: `richtigesGerichtFuerAnmeldung` (Handmutant Ergebnis immer `true`: GETÖTET durch `verlegung_beispiele`). Handmutant für die neue Untergrenze in `innerhalb15Tagen` (Bedingung immer falsch): GETÖTET durch `publizitaet_innerhalb_15_tage`.

## Nicht modelliert

* @nicht-modelliert p15/abs4: Verweis „§ 3 bleibt unberührt“ (Unternehmer kraft Eintragung); die Wirkung steht in `AustrianLawLean.UGB.Unternehmer.grund`.
* Die Zuständigkeit nach § 120 JN und die Verfahrensdurchführung der Mitteilung (Aktenführung) sind nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 15, 16 UGB (Zuständigkeitsänderung, Publizität mit Frist von 15 Tagen in zwei Lesarten, unrichtige Eintragung), OGH RS0114556, RS0061858, RS0119012 | `verlegung_beispiele`, `publizitaet_beispiele`, `publizitaet_innerhalb_15_tage`, `kleene_beweis_offen`, `fristende_lesarten`, `unrichtig_beispiele`

namespace AustrianLawLean.UGB.FirmenbuchVerlegungPublizitaet

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.UGB.FirmenbuchFuehrung (endeBeiderLesarten)

/-! ## § 13: Verlegung -/

/-- § 13 Abs 1 Satz 1: Die Verlegung ist beim Gericht der bisherigen Hauptniederlassung oder des bisherigen Sitzes anzumelden (`bisher`); `gewaehlt` ist das Gericht,
    bei dem angemeldet wurde. Das Gericht der neuen Hauptniederlassung oder des neuen Sitzes ist es nicht (außer es ist dasselbe Gericht).
    @key p13/abs1/satz1 -/
def richtigesGerichtFuerAnmeldung (bisher gewaehlt : Nat) : Bool := decide (gewaehlt = bisher)

/-- Die Pflichten bei Änderung der Zuständigkeit (§ 13 Abs 1 Satz 2). -/
structure Pflichten where
  /-- Das bisherige Gericht teilt dem Gericht der neuen Hauptniederlassung oder des neuen Sitzes die Verlegung mit. -/
  mitteilung : Bool
  /-- Das bisherige Gericht trägt diese Tatsache im Firmenbuch ein. -/
  eintragung : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Satz 2: Führt die Sitzverlegung zu einer Änderung der Zuständigkeit (§ 120 JN), sind Mitteilung und Eintragung nötig; sonst entfällt die Pflicht
    nach Satz 2 (die Vorschrift sagt dazu nichts weiter).
    @key p13/abs1/satz2 -/
def pflichtenBeiZustaendigkeitsaenderung (zustaendigkeitAendertSich : Bool) : Pflichten :=
  ⟨zustaendigkeitAendertSich, zustaendigkeitAendertSich⟩

/-- Was der Mitteilung beizufügen ist (§ 13 Abs 1 Satz 3). -/
inductive Unterlage where
  /-- Die Anmeldung. -/
  | anmeldung
  /-- Die beim bisher zuständigen Gericht aufbewahrten Akten und Urkunden (Urkundensammlung). -/
  | aktenUndUrkundensammlung
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Satz 3: Der Mitteilung sind die Anmeldung und die Akten und Urkunden (Urkundensammlung) beizufügen.
    @key p13/abs1/satz3 -/
def beizufuegen : List Unterlage := [.anmeldung, .aktenUndUrkundensammlung]

/-- Prüfung beim Gericht der neuen Hauptniederlassung oder des neuen Sitzes (§ 13 Abs 2 Satz 1). -/
structure Pruefung where
  /-- Die Hauptniederlassung oder der Sitz wurde ordnungsgemäß verlegt. -/
  ordnungsgemaessVerlegt : Bool
  /-- § 29 (Unterscheidbarkeit der Firma) ist beachtet. -/
  paragraph29Beachtet : Bool
  deriving DecidableEq, Repr

/-- Folge der Prüfung. -/
inductive Folge where
  /-- § 13 Abs 2 Satz 2: Die Verlegung und die damit verbundenen weiteren Anmeldungen sind einzutragen. -/
  | eintragen
  /-- Die Prüfung ergab einen Mangel: § 13 Abs 2 sagt nicht, was dann gilt. -/
  | keinAuftragNachAbs2
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Satz 1 und 2: Das Gericht prüft, ob ordnungsgemäß verlegt und § 29 beachtet ist; ist dies der Fall, hat es einzutragen.
    @key p13/abs2/satz1
    @key p13/abs2/satz2 -/
def pruefungsfolge (p : Pruefung) : Folge :=
  if p.ordnungsgemaessVerlegt && p.paragraph29Beachtet then .eintragen else .keinAuftragNachAbs2

/-! ## § 15: Publizität -/

/-- Wirkung einer Tatsache oder Eintragung gegenüber einem Dritten. -/
inductive Wirkung where
  /-- Der Dritte muss die Tatsache gegen sich gelten lassen. -/
  | gegenDrittenWirksam
  /-- Die Tatsache kann dem Dritten nicht entgegengesetzt werden. -/
  | nichtEntgegenhaltbar
  /-- Das Ergebnis hängt von einer offenen Wertung oder einem offenen Beweis ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Solange eine einzutragende Tatsache nicht eingetragen ist, kann sie dem Dritten nicht entgegengesetzt werden, es sei denn, sie war ihm bekannt.
    @key p15/abs1 -/
def nichtEingetragen (dritterKannteDieTatsache : Bool) : Wirkung :=
  if dritterKannteDieTatsache then .gegenDrittenWirksam else .nichtEntgegenhaltbar

/-- § 15 Abs 2 Satz 2: Ob eine Rechtshandlung innerhalb von 15 Tagen nach der Eintragung vorgenommen wurde. Vor dem Eintragungstag liegt sie nicht „nach der Eintragung“ (`nein`; dann gilt Abs 1). `ja` bis zum rechnerischen Ende (Eintragungstag plus 15 Tage),
    `nein` nach dem spätesten verschobenen Ende (keine Regel der Norm), dazwischen `offen`. Ob die Frist eine Handlungsfrist (die Rechtshandlung des Dritten, Art 5 EuFrÜb) oder ein Zeitraum mit Rechtsfolge
    (Zeitablauf) ist, ist offen (siehe Dateikopf); wer die Verschiebung ablehnt, liest die untere, wer sie annimmt, die obere Grenze.
    @key p15/abs2/satz2 -/
def innerhalb15Tagen (k : Fristkalender) (eintragung rechtshandlung : Datum) : Wertung :=
  if Datum.lt rechtshandlung eintragung then .nein else
  (endeBeiderLesarten Regel.zivilrecht k (Datum.plusTage eintragung 15).toTag).rechtzeitig rechtshandlung.toTag

/-- § 15 Abs 2 Satz 1 und 2: Ist die Tatsache eingetragen, muss der Dritte sie gegen sich gelten lassen, außer bei Rechtshandlungen innerhalb von 15 Tagen, sofern er
    beweist, dass er sie weder kannte noch kennen musste (`beweis`; Wertung des Aufrufers). Beides muss zutreffen (Kleene-Und): ist eines `nein`, gilt die Tatsache.
    @key p15/abs2/satz1
    @key p15/abs2/satz2 -/
def eingetragen (innerhalb : Wertung) (beweis : Wertung) : Wirkung :=
  match Wertung.und innerhalb beweis with
  | .ja => .nichtEntgegenhaltbar
  | .nein => .gegenDrittenWirksam
  | .offen => .offen

/-- Eine unrichtige Eintragung (§ 15 Abs 3). -/
structure UnrichtigeEintragung where
  /-- Er hat die unrichtige Eintragung veranlasst. -/
  veranlasst : Bool
  /-- Er hat eine als unrichtig erkannte oder erkennbare Eintragung aus Verschulden nicht löschen lassen. -/
  nichtGeloeschtAusVerschulden : Bool
  /-- Beweis, dass der Dritte nicht im Vertrauen auf die Eintragung gehandelt hat. (Wertung.) -/
  keinVertrauen : Wertung := .offen
  /-- Beweis, dass der Dritte die Unrichtigkeit kannte oder grob fahrlässig nicht kannte. (Wertung.) -/
  kenntnisOderGrobeFahrlaessigkeit : Wertung := .offen

/-- Ergebnis zu Abs 3. -/
inductive Abs3 where
  /-- Er muss die unrichtige Eintragung dem Dritten gegenüber im Geschäftsverkehr gegen sich gelten lassen. -/
  | gegenSichGelten
  /-- Er beweist einen der Gegenumstände. -/
  | entlastet
  /-- Die Voraussetzungen des Abs 3 sind nicht erfüllt: die Vorschrift sagt nichts. -/
  | keineWirkungNachAbs3
  /-- Der Gegenbeweis ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 3: Wer die unrichtige Eintragung veranlasst oder aus Verschulden nicht löschen lässt, muss sie gegen sich gelten lassen, sofern er nicht beweist, dass der Dritte
    nicht im Vertrauen gehandelt hat oder die Unrichtigkeit kannte oder grob fahrlässig nicht kannte (Kleene-Oder der beiden Gegenbeweise).
    @key p15/abs3 -/
def unrichtigeEintragung (u : UnrichtigeEintragung) : Abs3 :=
  if !(u.veranlasst || u.nichtGeloeschtAusVerschulden) then .keineWirkungNachAbs3
  else match Wertung.oder u.keinVertrauen u.kenntnisOderGrobeFahrlaessigkeit with
    | .ja => .entlastet
    | .nein => .gegenSichGelten
    | .offen => .offen

/-! ## § 16: Gerichtliche Feststellungen -/

/-- § 16 Abs 1 Satz 1: Ist durch rechtskräftige oder vollstreckbare Entscheidung des Prozessgerichts die Mitwirkungspflicht oder das Rechtsverhältnis gegen einen von mehreren
    Beteiligten festgestellt, genügt zur Eintragung die Anmeldung der übrigen (`some true`); sonst sagt die Vorschrift nichts (`none`).
    @key p16/abs1/satz1 -/
def anmeldungGenuegtBeiFeststellung (rechtskraeftigOderVollstreckbar gegenEinenBeteiligtenFestgestellt uebrigeHabenAngemeldet : Bool) : Option Bool :=
  if rechtskraeftigOderVollstreckbar && gegenEinenBeteiligtenFestgestellt && uebrigeHabenAngemeldet then some true else none

/-- § 16 Abs 1 Satz 2: Wird die Entscheidung, auf Grund deren die Eintragung erfolgt ist, aufgehoben, ist dies auf Antrag eines der Beteiligten einzutragen (`some true`); sonst
    sagt die Vorschrift nichts (`none`).
    @key p16/abs1/satz2 -/
def aufhebungEinzutragen (entscheidungAufgehoben antragEinesBeteiligten : Bool) : Option Bool :=
  if entscheidungAufgehoben && antragEinesBeteiligten then some true else none

/-- § 16 Abs 2: Ist durch rechtskräftige oder vollstreckbare Entscheidung des Prozessgerichts die Eintragung für unzulässig erklärt, darf sie nicht gegen den Widerspruch
    dessen erfolgen, der die Entscheidung erwirkt hat (`some false`). Ohne Widerspruch oder ohne solche Entscheidung sagt die Vorschrift nichts (`none`).
    @key p16/abs2 -/
def eintragungGegenWiderspruchErlaubt (entscheidungUnzulaessig widerspruchDesErwirkenden : Bool) : Option Bool :=
  if entscheidungUnzulaessig && widerspruchDesErwirkenden then some false else none

/-! ## Sätze -/

/-- Verlegung: angemeldet wird beim bisherigen Gericht (Nummer 1 richtig, das neue 2 nicht); Mitteilung nur bei geänderter Zuständigkeit; der Mitteilung sind beide Unterlagen beizufügen;
    eingetragen wird nur, wenn beides stimmt. -/
theorem verlegung_beispiele :
    richtigesGerichtFuerAnmeldung 1 1 = true ∧ richtigesGerichtFuerAnmeldung 1 2 = false ∧
    pflichtenBeiZustaendigkeitsaenderung true = ⟨true, true⟩ ∧ pflichtenBeiZustaendigkeitsaenderung false = ⟨false, false⟩ ∧
    beizufuegen = [.anmeldung, .aktenUndUrkundensammlung] ∧
    pruefungsfolge ⟨true, true⟩ = .eintragen ∧ pruefungsfolge ⟨true, false⟩ = .keinAuftragNachAbs2 ∧
    pruefungsfolge ⟨false, true⟩ = .keinAuftragNachAbs2 ∧ pruefungsfolge ⟨false, false⟩ = .keinAuftragNachAbs2 := by decide

/-- Negative Publizität: Bekannte Tatsachen wirken gegen den Dritten, unbekannte nicht. -/
theorem publizitaet_beispiele :
    nichtEingetragen true = .gegenDrittenWirksam ∧ nichtEingetragen false = .nichtEntgegenhaltbar := by decide

/-- Positive Publizität: Innerhalb der 15 Tage schützt der Beweis (`ja`); ohne Beweis (`nein`) oder nach Ablauf (`nein`) gilt die Eintragung gegen den Dritten. -/
theorem publizitaet_innerhalb_15_tage :
    eingetragen .ja .ja = .nichtEntgegenhaltbar ∧ eingetragen .ja .nein = .gegenDrittenWirksam ∧
    eingetragen .nein .ja = .gegenDrittenWirksam ∧ eingetragen .nein .nein = .gegenDrittenWirksam ∧
    eingetragen .nein .offen = .gegenDrittenWirksam ∧ eingetragen .offen .nein = .gegenDrittenWirksam := by decide

/-- Offene Beweise bleiben offen, wo sie entscheiden können (Kleene): innerhalb der Frist mit offenem Beweis, offener Frist mit gelungenem Beweis. -/
theorem kleene_beweis_offen :
    eingetragen .ja .offen = .offen ∧ eingetragen .offen .ja = .offen ∧ eingetragen .offen .offen = .offen := by decide

/-- Die 15 Tage, beidseitig: Eintragung Donnerstag, 10. 12. 2026, rechnerisches Ende Freitag, 25. 12. 2026 (Feiertag); verschoben Montag, 28. 12. 2026 (Samstag, 26. 12. Feiertag, Sonntag).
    Am 25. 12. `ja`, 26. bis 28. 12. `offen`, am 29. 12. `nein`. Ohne Verschiebung (Eintragung Montag, 1. 12. 2026, Ende Dienstag, 16. 12.): 16. 12. `ja`, 17. 12. `nein`. -/
theorem fristende_lesarten :
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 10⟩ ⟨2026, 12, 25⟩ = .ja ∧
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 10⟩ ⟨2026, 12, 26⟩ = .offen ∧
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = .offen ∧
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = .nein ∧
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = .ja ∧
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 1⟩ ⟨2026, 12, 17⟩ = .nein ∧
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ = .nein ∧
    innerhalb15Tagen (Fristende.argKalender) ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ = .ja := by decide +kernel

/-- Unrichtige Eintragung: ohne Veranlassen und ohne verschuldetes Nichtlöschen keine Wirkung nach Abs 3; sonst Geltenlassen, wenn kein Gegenbeweis (`nein`, `nein`); jeder der
    beiden Gegenbeweise entlastet; offen, wenn keiner feststeht und einer offen ist. -/
theorem unrichtig_beispiele :
    unrichtigeEintragung ⟨false, false, .nein, .nein⟩ = .keineWirkungNachAbs3 ∧
    unrichtigeEintragung ⟨true, false, .nein, .nein⟩ = .gegenSichGelten ∧
    unrichtigeEintragung ⟨false, true, .nein, .nein⟩ = .gegenSichGelten ∧
    unrichtigeEintragung ⟨true, false, .ja, .nein⟩ = .entlastet ∧
    unrichtigeEintragung ⟨true, false, .nein, .ja⟩ = .entlastet ∧
    unrichtigeEintragung ⟨true, false, .offen, .nein⟩ = .offen ∧
    unrichtigeEintragung ⟨true, true, .offen, .ja⟩ = .entlastet := by decide

/-- Gerichtliche Feststellung: die Anmeldung der übrigen genügt nur bei Entscheidung, Feststellung gegen einen und Anmeldung der übrigen; Aufhebung nur auf Antrag; das Verbot
    der Eintragung nur bei Widerspruch des Erwirkenden. -/
theorem feststellung_beispiele :
    anmeldungGenuegtBeiFeststellung true true true = some true ∧ anmeldungGenuegtBeiFeststellung false true true = none ∧
    anmeldungGenuegtBeiFeststellung true false true = none ∧ anmeldungGenuegtBeiFeststellung true true false = none ∧
    aufhebungEinzutragen true true = some true ∧ aufhebungEinzutragen true false = none ∧ aufhebungEinzutragen false true = none ∧
    eintragungGegenWiderspruchErlaubt true true = some false ∧ eintragungGegenWiderspruchErlaubt true false = none ∧
    eintragungGegenWiderspruchErlaubt false true = none := by decide

end AustrianLawLean.UGB.FirmenbuchVerlegungPublizitaet
