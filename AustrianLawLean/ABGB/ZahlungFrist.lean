import AustrianLawLean.Grundlagen.Wertung

/-!
# Zahlungsfrist, Alimente und Gläubigerverzug (§§ 1417 bis 1420 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1417 (`NOR40148660`), § 1418 (`NOR12019164`), § 1419 (`NOR12019165`), § 1420 (`NOR40162144`). Die Erfüllungszeit und der Erfüllungsort nach den §§ 904 und 905 stehen in `ABGB.ErfuellungZeitOrt`, die Wahlschuld in `ABGB.Wahlschuld`; die Zahlung durch Dritte und an Dritte (§§ 1421 bis 1424) steht in `ABGB.ZahlungPerson`.

Zitate:
* **§ 1417 ABGB (wann):** „Wenn die Zahlungsfrist auf keine Art bestimmt ist; so tritt die Verbindlichkeit, die Schuld zu zahlen, erst mit dem Tage ein, an welchem die Einmahnung geschehen ist (§. 904). Für die Zahlungsfrist bei Erfüllung einer Geldschuld durch Banküberweisung gilt § 907a Abs. 2.“
* **§ 1418 ABGB:** „In gewissen Fällen wird die Zahlungsfrist durch die Natur der Sache bestimmt. Alimente werden wenigstens auf einen Monath voraus bezahlt. Stirbt der Verpflegte während dieser Zeit; so sind dessen Erben nicht schuldig, etwas von der Vorausbezahlung zurück zu geben.“
* **§ 1419 ABGB:** „Hat der Gläubiger gezögert, die Zahlung anzunehmen; so fallen die widrigen Folgen auf ihn.“
* **§ 1420 ABGB:** „Wenn der Ort und die Art der Leistung nicht bestimmt sind, so müssen die oben (§ 905 Abs. 1 und 2, § 906, § 907a Abs. 1, § 907b) aufgestellten Vorschriften angewendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1417"` (21 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1418"` (52 Treffer, die ersten zehn gelesen), `"ABGB §1419"` (78 Treffer, die ersten zehn gelesen), `"ABGB §1420"` (kein Treffer). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1417, OGH RS0033283** (`ECLI:AT:OGH0002:1983:RS0033283`, 12 Entscheidungen, zuletzt 2024): »Unter Stundung ist die nachträgliche Hinausschiebung des Fälligkeitszeitpunktes durch Vereinbarung zwischen Gläubiger und Schuldner zu verstehen. Stundung hat somit den Eintritt der Fälligkeit und damit Schuldnerverzug zur Voraussetzung.« **RS0017554** (`ECLI:AT:OGH0002:1973:RS0017554`, zuletzt 2026): In aller Regel schiebe die Stundung »nur die Geltendmachung nicht die Fälligkeit einer Forderung hinaus«. **RS0031962** (`ECLI:AT:OGH0002:1967:RS0031962`, zuletzt 2026): »Durch Stundung wird die frühere Fälligkeit nicht beseitigt«. Stundung ist nicht modelliert.
* **§ 1417, OGH RS0014556** (`ECLI:AT:OGH0002:1989:RS0014556`, 2 Entscheidungen, zuletzt 2006): Überziehungskreditbeträge ohne vereinbarte Befristung seien »gemäß § 904 ABGB sofort fällig und gemäß § 1417 ABGB nach erfolgter Mahnung jederzeit zurückforderbar«. Das ist die Zusammenschau beider Normen, siehe Spannungen. **RS0033305** (`ECLI:AT:OGH0002:1984:RS0033305`): Der vom Prozessgericht bestellte Abwesenheitskurator sei auch zur Empfangnahme der in der Klage gelegenen Mahnung berechtigt. **RS0107114** (`ECLI:AT:OGH0002:1996:RS0107114`): Eine nicht auf Vereinbarung beruhende Setzung eines Zahlungszieles in einer Rechnung sei eine »reine Stundung«. Nicht modelliert.
* **§ 1417, OGH RS0047086, RS0019276, RS0026491, RS0104498** (je gelesen): Wiederaufleben der Unterhaltspflicht erst mit der Einmahnung (RS0047086), Aufwertung einer Schadenersatzrente (RS0019276), Klage nach § 25 WEG 1975 ersetzt die Mahnung (RS0026491), Akkreditivklausel (RS0104498). Nicht modelliert.
* **§ 1418, OGH RS0123392** (`ECLI:AT:OGH0002:2008:RS0123392`, 5 Entscheidungen, zuletzt 2025): »Die Fälligkeit richtet sich primär nach (ausdrücklicher oder konkludenter) Vereinbarung, wobei der Vertragszweck eine maßgebende Rolle spielt, und nach Gesetz, subsidiär auch nach der Natur der Leistung. Erst bei Versagen dieser Bestimmungsgründe ist ‚ohne unnötigen Aufschub‘ zu leisten«. **RS0017598** (`ECLI:AT:OGH0002:1974:RS0017598`, 5 Entscheidungen, zuletzt 2025): Die in einem Vertrag nicht bestimmte Leistungsfrist sei »nicht nach § 904 Satz 3 ABGB sondern nach § 1418 Abs 1 ABGB zu beurteilen; danach muß die Frist zunächst aus der Natur der Sache zu bestimmen getrachtet werden«. Siehe Spannungen.
* **§ 1418, OGH RS0114142** (`ECLI:AT:OGH0002:2000:RS0114142`, 7 Entscheidungen, zuletzt 2025): »Der Verzug des Unterhaltspflichtigen ist Anspruchsvoraussetzung des Unterhalts für die Vergangenheit.« **RS0020019** (`ECLI:AT:OGH0002:1988:RS0020019`, zuletzt 2025): Leistet ein Dritter den gesetzlichen Unterhalt in der Erwartung des Ersatzes, sei die Unterhaltsverpflichtung im Umfang der Leistung erloschen. **RS0053297, RS0006261, RS0022404, RS0053283, RS0033335, RS0047516** (je gelesen): Unterhalt für die Vergangenheit, Behauptungslast, Geldablöse des Ausgedinges, Zwangsvollstreckung für künftige Unterhaltsleistungen, Sonderbedarf. Nicht modelliert (Unterhaltsrecht).
* **§ 1419, OGH RS0033402** (`ECLI:AT:OGH0002:1978:RS0033402`, 4 Entscheidungen, zuletzt 2025): »Der Gläubigerverzug befreit den Schuldner grundsätzlich nicht von seiner Leistungsverpflichtung, sondern bringt für ihn nur gewisse Entlastungen.« **RS0108203** (`ECLI:AT:OGH0002:1997:RS0108203`, 3 Entscheidungen, zuletzt 2019): »Voraussetzung des Annahmeverzugs des Gläubigers ist auch bei der Holschuld zumindest Leistungsbereitschaft und Leistungsfähigkeit des Schuldners.« Das Modell führt beides (`Verzugslage.verzug`, `verzug_benoetigt_alle_drei`, `verzug_befreit_nicht`).
* **§ 1419, OGH RS0018270** (`ECLI:AT:OGH0002:1953:RS0018270`, 5 Entscheidungen, zuletzt 2025): »Dem Verkäufer steht bei Annahmeverzug des Käufers kein Rücktrittsrecht vom Vertrage zu. § 918 ABGB ist auf den reinen Gläubigerverzug nicht anwendbar.« **RS0020232** (`ECLI:AT:OGH0002:1938:RS0020232`): »Durch den Annahmeverzug des Käufers wird der Kaufvertrag nicht aufgehoben.« Das Modell führt es als Folge (`verzug_kein_ruecktritt`).
* **§ 1419, OGH RS0018326, RS0131860, RS0131861, RS0019999, RS0021637, RS0020810** (je gelesen): Rücktrittserklärung beinhaltet Annahmeverweigerung (RS0018326), Aufbewahrungsschwierigkeiten (RS0131860), Verzug trotz Hinterlegung (RS0131861), Einrede des nicht erfüllten Vertrages (RS0019999, RS0021637), Rückstellung des Bestandgegenstandes (RS0020810). Nicht modelliert.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1417 sagt, ohne bestimmte Zahlungsfrist trete die Verbindlichkeit „erst mit dem Tage ein, an welchem die Einmahnung geschehen ist (§. 904)“; § 904 Satz 1 sagt dagegen für den Vertrag ohne bestimmte Erfüllungszeit, sie könne „sogleich“ gefordert werden. Wie sich beide verhalten (Fälligkeit sofort, Verzug erst mit Mahnung, oder Verbindlichkeit erst mit Mahnung), sagt der Wortlaut nicht; RS0014556 nennt beide Normen nebeneinander (sofort fällig, nach Mahnung rückforderbar). Das Modell führt nur den Eintritt der Verbindlichkeit zu zahlen nach § 1417 (`zahlungspflicht`), nicht die Fälligkeit nach § 904.
* § 1417 und § 1418 Satz 1: § 1418 sagt, in gewissen Fällen werde die Zahlungsfrist „durch die Natur der Sache bestimmt“; nach RS0017598 ist eine nicht bestimmte Leistungsfrist zunächst so zu bestimmen. Ob die Frist dann „auf keine Art bestimmt“ im Sinn des § 1417 ist, sagt der Wortlaut nicht. Das Modell nimmt die Bestimmtheit der Frist als Tatsache (`Zahlungslage.fristBestimmt`), wobei die Bestimmung durch die Natur der Sache dazuzählt.
* § 1417 sagt „mit dem Tage ein, an welchem die Einmahnung geschehen ist“; ob die Verbindlichkeit am Tag der Mahnung selbst eintritt, sagt der Text nicht ausdrücklich; das Modell nimmt den Tag der Mahnung als ersten Tag (`einmahnung_am_stichtag`, Grenze beidseitig).
* § 1418 Satz 3 sagt „Stirbt der Verpflegte während dieser Zeit“; „dieser Zeit“ kann sich auf den einen Monat der Mindestvorauszahlung (Satz 2) oder auf den tatsächlich vorausbezahlten Zeitraum beziehen. Das Modell führt beide Lesarten (`Lesart1418`), sie weichen genau dann ab, wenn mehr als ein Monat vorausbezahlt wurde und der Tod nach dem ersten Monat, aber im vorausbezahlten Zeitraum eintritt (`lesarten_1418_weichen_ab_gdw`).
* § 1420 sagt „Wenn der Ort und die Art der Leistung nicht bestimmt sind“; ob die Verweisung nur gilt, wenn beides unbestimmt ist, oder für jedes Unbestimmte einzeln, sagt der Wortlaut nicht. Das Modell führt beide Lesarten (`Lesart1420`, `lesarten_1420_weichen_ab_gdw`).
* § 1419 sagt „die widrigen Folgen“ ohne sie zu nennen; RS0033402 spricht von ‚gewisse Entlastungen‘. Welche das sind, ist nicht modelliert; das Modell führt nur, dass die Leistungspflicht bleibt und kein Rücktrittsrecht entsteht.

## Befunde

* **§ 1417: Ist die Zahlungsfrist nicht bestimmt, tritt die Verbindlichkeit zu zahlen am Tag der Einmahnung ein, nicht davor (`einmahnung_am_stichtag`, `ohne_einmahnung_keine_pflicht`); bei bestimmter Frist trifft § 1417 keine Aussage (`bestimmte_frist_nicht_erfasst`).**
* **§ 1418: Alimente werden mindestens einen Monat voraus bezahlt (`vorausbezahlung_genuegt`); bei Tod im ersten Monat müssen die Erben nichts zurückgeben, bei längerer Vorauszahlung und Tod danach gehen die Lesarten auseinander (`todesfall_im_ersten_monat`, `lesarten_1418_weichen_ab_gdw`).**
* **§ 1419: Gezögert, bereit und fähig, dann fallen die widrigen Folgen auf den Gläubiger (`verzug_benoetigt_alle_drei`); der Schuldner bleibt verpflichtet, ein Rücktrittsrecht entsteht nicht (`verzug_befreit_nicht`, `verzug_kein_ruecktritt`).**
* **§ 1420: Die Verweisung gilt je nach Lesart nur bei beidem unbestimmt oder für jedes Unbestimmte (`lesarten_1420_weichen_ab_gdw`, `verweisung_beispiele`).**
* **Nicht-Leerheit:** `zahlungsfrist_beispiele` erreicht jeden Ausgang von `zahlungspflicht` und `rueckgabe`.

**Annahmen:** (1) Alle Tatsachen sind Eingaben (Bestimmtheit der Frist, Tag der Mahnung, vorausbezahlte Monate, Todesmonat, Verhalten des Gläubigers, Bereitschaft und Fähigkeit des Schuldners, Bestimmtheit von Ort und Art). (2) Tage sind Zahlen; die Zählung des Fristendes steht nicht in § 1417. (3) Der Todesmonat zählt vom ersten Tag der Vorausbezahlung an (1 ist der erste Monat). (4) Der Verweis auf § 907a Abs. 2 (Banküberweisung) ist nicht modelliert; die Bestimmung steht nicht im Auftrag dieses Moduls. (5) „Nicht erfasst“ heißt nur: Die Vorschrift trifft keine Aussage, nicht „keine Pflicht“.

## Nicht modelliert

* § 1417: Die Zahlungsfrist bei Banküberweisung (§ 907a Abs 2), Stundung (RS0033283, RS0017554, RS0031962, RS0107114), die Mahnung durch den Abwesenheitskurator (RS0033305), Überziehungskredit (RS0014556), die übrigen 11 nicht abgefragten Treffer.
* § 1418: Fälligkeit nach der Natur der Sache im Einzelnen (RS0123392, RS0017598), Unterhalt für die Vergangenheit (RS0114142, RS0053297, RS0053283), Drittzahlung des Unterhalts (RS0020019), die übrigen 42 nicht abgefragten Treffer.
* § 1419: Welche Entlastungen der Gläubigerverzug bringt, Einrede des nicht erfüllten Vertrages (RS0019999, RS0021637), Rückstellung im Bestandvertrag (RS0020810), die übrigen 68 nicht abgefragten Treffer.
* § 1420: Der Inhalt der verwiesenen Vorschriften (§ 905 Abs 1 und 2, § 906, § 907a Abs 1, § 907b; zum Teil in `ABGB.ErfuellungZeitOrt` und `ABGB.Wahlschuld`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1417–1420 ABGB, OGH RS0033283, RS0017554, RS0031962, RS0014556 | `einmahnung_am_stichtag`, `ohne_einmahnung_keine_pflicht`, `bestimmte_frist_nicht_erfasst`, `vorausbezahlung_genuegt`

namespace AustrianLawLean.ABGB.ZahlungFrist

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Die Verbindlichkeit zu zahlen ohne bestimmte Frist (§ 1417 ABGB) -/

/-- Die Lage nach § 1417. Keine Voreinstellungen. -/
structure Zahlungslage where
  /-- Die Zahlungsfrist ist auf irgendeine Art bestimmt (Vereinbarung, Gesetz, Natur der Sache). -/
  fristBestimmt : Bool
  /-- Der Tag, an dem eingemahnt wurde (`none`: nicht eingemahnt). -/
  einmahnungTag : Option Nat
  /-- Der Tag, für den gefragt wird. -/
  stichtag : Nat
  deriving DecidableEq, Repr

/-- Ausgang nach § 1417. -/
inductive Zahlungspflicht where
  /-- Die Verbindlichkeit, die Schuld zu zahlen, ist eingetreten. -/
  | eingetreten
  /-- Sie ist noch nicht eingetreten (keine Mahnung oder Mahnung erst später). -/
  | nochNicht
  /-- Die Zahlungsfrist ist bestimmt: § 1417 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1417 Satz 1: „Wenn die Zahlungsfrist auf keine Art bestimmt ist; so tritt die Verbindlichkeit, die Schuld zu zahlen, erst mit dem Tage ein, an welchem die Einmahnung geschehen ist.“ Der Tag der Mahnung ist der erste Tag. -/
def zahlungspflicht (l : Zahlungslage) : Zahlungspflicht :=
  if l.fristBestimmt then .nichtErfasst
  else match l.einmahnungTag with
    | none => .nochNicht
    | some t => if t ≤ l.stichtag then .eingetreten else .nochNicht

/-- **Befund (§ 1417):** Am Tag der Einmahnung und danach ist die Verbindlichkeit eingetreten, am Tag davor nicht (Grenze beidseitig). -/
theorem einmahnung_am_stichtag (t : Nat) :
    zahlungspflicht ⟨false, some t, t⟩ = .eingetreten ∧ zahlungspflicht ⟨false, some (t + 1), t⟩ = .nochNicht ∧
    zahlungspflicht ⟨false, some t, t + 1⟩ = .eingetreten := by
  simp [zahlungspflicht]

/-- **Befund (§ 1417):** Ohne Einmahnung tritt die Verbindlichkeit nie ein, an keinem Stichtag. -/
theorem ohne_einmahnung_keine_pflicht (s : Nat) : zahlungspflicht ⟨false, none, s⟩ = .nochNicht := by
  simp [zahlungspflicht]

/-- **Befund (§ 1417):** Ist die Zahlungsfrist bestimmt, trifft § 1417 keine Aussage, ob eingemahnt wurde oder nicht. -/
theorem bestimmte_frist_nicht_erfasst (e : Option Nat) (s : Nat) : zahlungspflicht ⟨true, e, s⟩ = .nichtErfasst := by
  simp [zahlungspflicht]

/-! ## Alimente (§ 1418 ABGB) -/

/-- § 1418 Satz 2: „Alimente werden wenigstens auf einen Monath voraus bezahlt.“ Genügt die Vorausbezahlung von `vorausMonate` Monaten? -/
def vorausbezahlungGenuegt (vorausMonate : Nat) : Bool := 1 ≤ vorausMonate

/-- **Befund (§ 1418 Satz 2):** Ein Monat genügt, kein Monat nicht (Grenze beidseitig). -/
theorem vorausbezahlung_genuegt : vorausbezahlungGenuegt 1 = true ∧ vorausbezahlungGenuegt 0 = false ∧ vorausbezahlungGenuegt 2 = true := by
  decide

/-- Wie „während dieser Zeit“ in Satz 3 gelesen wird. -/
inductive Lesart1418 where
  /-- Der eine Monat der Mindestvorauszahlung (Satz 2). -/
  | ersterMonat
  /-- Der tatsächlich vorausbezahlte Zeitraum. -/
  | vorausbezahlterZeitraum
  deriving DecidableEq, Repr

/-- Ausgang nach § 1418 Satz 3. -/
inductive Rueckgabe where
  /-- Die Erben sind nicht schuldig, etwas von der Vorausbezahlung zurückzugeben. -/
  | keine
  /-- § 1418 Satz 3 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1418 Satz 3: „Stirbt der Verpflegte während dieser Zeit; so sind dessen Erben nicht schuldig, etwas von der Vorausbezahlung zurück zu geben.“ `vorausMonate`: Zahl der vorausbezahlten Monate, `todMonat`: Monat der Vorausbezahlung, in dem der Verpflegte stirbt (1 ist der erste). -/
def rueckgabe (l : Lesart1418) (vorausMonate todMonat : Nat) : Rueckgabe :=
  if vorausbezahlungGenuegt vorausMonate then
    match l with
    | .ersterMonat => if todMonat ≤ 1 then .keine else .nichtErfasst
    | .vorausbezahlterZeitraum => if todMonat ≤ vorausMonate then .keine else .nichtErfasst
  else .nichtErfasst

/-- **Befund (§ 1418 Satz 3):** Stirbt der Verpflegte im ersten Monat der Vorausbezahlung, müssen die Erben nach beiden Lesarten nichts zurückgeben. -/
theorem todesfall_im_ersten_monat (l : Lesart1418) (v : Nat) (h : 1 ≤ v) : rueckgabe l v 1 = .keine := by
  cases l <;> simp [rueckgabe, vorausbezahlungGenuegt, h]

/-- **Befund (Lesarten zu § 1418):** Die Lesarten gehen genau dann verschieden aus, wenn der Tod nach dem ersten Monat, aber noch im vorausbezahlten Zeitraum eintritt. -/
theorem lesarten_1418_weichen_ab_gdw (v t : Nat) :
    rueckgabe .ersterMonat v t ≠ rueckgabe .vorausbezahlterZeitraum v t ↔ 2 ≤ t ∧ t ≤ v := by
  unfold rueckgabe vorausbezahlungGenuegt
  by_cases h1 : 1 ≤ v <;> by_cases h2 : t ≤ 1 <;> by_cases h3 : t ≤ v <;> simp [h1, h2, h3] <;> omega

/-! ## Gläubigerverzug (§ 1419 ABGB) -/

/-- Die Lage des Gläubigerverzugs. Keine Voreinstellungen. -/
structure Verzugslage where
  /-- Der Gläubiger hat gezögert, die Zahlung anzunehmen. -/
  gezoegert : Bool
  /-- Der Schuldner ist leistungsbereit (RS0108203). -/
  leistungsbereit : Bool
  /-- Der Schuldner ist leistungsfähig (RS0108203). -/
  leistungsfaehig : Bool
  deriving DecidableEq, Repr

/-- Folgen des Annahmeverzugs. -/
structure Folgen where
  /-- Die widrigen Folgen fallen auf den Gläubiger (§ 1419). -/
  nachteileAufGlaeubiger : Bool
  /-- Der Schuldner bleibt zur Leistung verpflichtet (RS0033402). -/
  schuldnerBleibtVerpflichtet : Bool
  /-- Der Schuldner darf zurücktreten (nicht beim reinen Gläubigerverzug, RS0018270). -/
  ruecktrittMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 1419 mit RS0108203: Gläubigerverzug setzt Zögern, Leistungsbereitschaft und Leistungsfähigkeit voraus. -/
def Verzugslage.verzug (l : Verzugslage) : Bool := l.gezoegert && l.leistungsbereit && l.leistungsfaehig

/-- § 1419 mit RS0033402 und RS0018270: Bei Verzug fallen die widrigen Folgen auf den Gläubiger; der Schuldner bleibt verpflichtet; ein Rücktritt entsteht nicht. -/
def Verzugslage.folgen (l : Verzugslage) : Folgen :=
  { nachteileAufGlaeubiger := l.verzug, schuldnerBleibtVerpflichtet := true, ruecktrittMoeglich := false }

/-- **Befund (§ 1419, RS0108203):** Gläubigerverzug liegt genau dann vor, wenn der Gläubiger gezögert hat und der Schuldner bereit und fähig ist; fehlt eines, fallen die Folgen nicht auf den Gläubiger. -/
theorem verzug_benoetigt_alle_drei (l : Verzugslage) :
    l.folgen.nachteileAufGlaeubiger = true ↔ (l.gezoegert = true ∧ l.leistungsbereit = true ∧ l.leistungsfaehig = true) := by
  cases l with
  | mk a b c => cases a <;> cases b <;> cases c <;> decide

/-- **Befund (RS0033402):** Der Annahmeverzug befreit den Schuldner nicht von der Leistungspflicht. -/
theorem verzug_befreit_nicht (l : Verzugslage) : l.folgen.schuldnerBleibtVerpflichtet = true := rfl

/-- **Befund (RS0018270, RS0020232):** Der reine Gläubigerverzug gibt kein Rücktrittsrecht. -/
theorem verzug_kein_ruecktritt (l : Verzugslage) : l.folgen.ruecktrittMoeglich = false := rfl

/-! ## Ort und Art der Leistung (§ 1420 ABGB) -/

/-- Wie „der Ort und die Art“ gelesen wird. -/
inductive Lesart1420 where
  /-- Die Verweisung gilt nur, wenn Ort und Art beide nicht bestimmt sind. -/
  | beideUnbestimmt
  /-- Die Verweisung gilt für jedes Unbestimmte einzeln. -/
  | jedesEinzeln
  deriving DecidableEq, Repr

/-- § 1420: Gelten die verwiesenen Vorschriften (§ 905 Abs 1 und 2, § 906, § 907a Abs 1, § 907b)? `ortBestimmt`, `artBestimmt`: Ort beziehungsweise Art der Leistung sind bestimmt. -/
def verweisungGilt (l : Lesart1420) (ortBestimmt artBestimmt : Bool) : Bool :=
  match l with
  | .beideUnbestimmt => !ortBestimmt && !artBestimmt
  | .jedesEinzeln => !ortBestimmt || !artBestimmt

/-- **Befund (Lesarten zu § 1420):** Die Lesarten gehen genau dann verschieden aus, wenn genau eines von beiden bestimmt ist. -/
theorem lesarten_1420_weichen_ab_gdw (o a : Bool) :
    verweisungGilt .beideUnbestimmt o a ≠ verweisungGilt .jedesEinzeln o a ↔ o ≠ a := by
  cases o <;> cases a <;> decide

/-- **Befund (§ 1420), Nicht-Leerheit:** Beides unbestimmt: nach beiden Lesarten; nur eines unbestimmt: nur nach der zweiten; beides bestimmt: nach keiner. -/
theorem verweisung_beispiele :
    verweisungGilt .beideUnbestimmt false false = true ∧ verweisungGilt .jedesEinzeln false false = true ∧
    verweisungGilt .beideUnbestimmt true false = false ∧ verweisungGilt .jedesEinzeln true false = true ∧
    verweisungGilt .beideUnbestimmt true true = false ∧ verweisungGilt .jedesEinzeln true true = false := by
  decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang der Entscheidungsfunktionen kommt vor. -/
theorem zahlungsfrist_beispiele :
    zahlungspflicht ⟨false, some 5, 5⟩ = .eingetreten ∧ zahlungspflicht ⟨false, some 6, 5⟩ = .nochNicht ∧
    zahlungspflicht ⟨true, none, 5⟩ = .nichtErfasst ∧
    rueckgabe .ersterMonat 1 1 = .keine ∧ rueckgabe .ersterMonat 3 2 = .nichtErfasst ∧
    rueckgabe .vorausbezahlterZeitraum 3 2 = .keine ∧ rueckgabe .vorausbezahlterZeitraum 3 4 = .nichtErfasst ∧
    rueckgabe .vorausbezahlterZeitraum 0 1 = .nichtErfasst ∧
    (Verzugslage.mk true true true).folgen.nachteileAufGlaeubiger = true ∧
    (Verzugslage.mk true false true).folgen.nachteileAufGlaeubiger = false := by
  decide

end AustrianLawLean.ABGB.ZahlungFrist
