import AustrianLawLean.Grundlagen.Wertung

/-!
# Kuratel (Fortsetzung, §§ 279–284): Auswahl, Mitteilung und Ablehnung, Haftung, Entschädigung, Übertragung und Ende (§§ 279–284 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Siebentes Hauptstück „Von der Kuratel“: § 279 (`NOR40193034`), § 280 (`NOR40193035`), § 281 (`NOR40193036`), § 282 (`NOR40193037`), § 283 (`NOR40204925`), § 284 (`NOR40193039`). Die Voraussetzungen der Kuratel (§ 277), der Wirkungsbereich (§ 278) und die Verweisziele (§§ 248, 258, 259, 178, 183) liegen außerhalb dieses Moduls; zum Erwachsenenschutz siehe `Erwachsenenschutz` und `ErwachsenenschutzBehandlung`, zur Obsorge anderer Personen (§ 205 mit ähnlicher Ausschlussregel) `ObsorgeAnderePerson`.

Zitate:
* **§ 279 ABGB:** „(1) Bei der Auswahl des Kurators ist auf die Interessen der vertretenen Person, die Eignung des Kurators und die zu besorgenden Angelegenheiten Bedacht zu nehmen. (2) Ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) ist vor allem dann zu bestellen, wenn die Besorgung der Angelegenheiten vorwiegend Rechtskenntnisse erfordert. (3) Mit der Kuratel dürfen solche Personen nicht betraut werden, die 1. schutzberechtigt im Sinn des § 21 Abs. 1 sind oder 2. eine förderliche Ausübung der Kuratel nicht erwarten lassen, etwa wegen einer strafgerichtlichen Verurteilung. (4) Zum Kurator kann auch eine juristische Person oder eine eingetragene Personengesellschaft bestellt werden. Sie hat dem Gericht bekanntzugeben, wer sie bei Ausübung der Kuratel vertritt.“
* **§ 280 ABGB:** „(1) Eine Person, die das Gericht zum Kurator bestellen will, hat alle Umstände, die sie dafür ungeeignet erscheinen lassen, dem Gericht unverzüglich mitzuteilen. Treten solche Umstände nach der Bestellung ein, so hat sie diese ebenso unverzüglich offen zu legen. Unterlässt sie diese Mitteilung schuldhaft, so haftet sie für alle der vertretenen Person daraus entstehenden Nachteile. (2) Eine Person darf nur so viele Kuratelen übernehmen, wie sie unter Bedachtnahme auf die damit verbundenen Pflichten ordnungsgemäß besorgen kann. (3) Die vom Gericht in Aussicht genommene Person kann die Übernahme der Kuratel ablehnen, soweit sie nicht durch besondere gesetzliche Bestimmungen zur Übernahme verpflichtet ist. Ein Notar oder Rechtsanwalt kann die Übernahme nur ablehnen, wenn ihm diese unter Berücksichtigung seiner persönlichen, familiären, beruflichen und sonstigen Verhältnisse nicht zugemutet werden kann. Dies wird bei mehr als fünf Kuratelen vermutet.“
* **§ 281 ABGB:** „(1) Der Kurator hat das Recht und die Pflicht, alle Tätigkeiten vorzunehmen, die zur Besorgung der übertragenen Angelegenheiten erforderlich sind. Der Kurator hat dabei die Interessen der vertretenen Person bestmöglich zu wahren. (2) Der Kurator kann sich bei der Besorgung der übertragenen Angelegenheiten vertreten lassen. (3) In Vermögensangelegenheiten gelten § 258 Abs. 3 und 4 sowie § 259 Abs. 2 und 4 sinngemäß.“
* **§ 282 ABGB:** „(1) Der Kurator ist, außer gegenüber dem Gericht, zur Verschwiegenheit über alle ihm in Ausübung seiner Funktion anvertrauten oder bekannt gewordenen Tatsachen verpflichtet. § 248 Abs. 2 und 3 gelten sinngemäß. (2) Der Kurator haftet der vertretenen Person für jeden durch sein Verschulden verursachten Schaden. Das Gericht kann die Ersatzpflicht insoweit mäßigen oder ganz erlassen, als sie den Kurator unter Berücksichtigung aller Umstände, insbesondere des Grades des Verschuldens oder seines besonderen Naheverhältnisses zur vertretenen Person, unbillig hart träfe.“
* **§ 283 ABGB:** „(1) Dem Kurator gebührt eine angemessene jährliche Entschädigung zuzüglich der allenfalls zu entrichtenden Umsatzsteuer. Die Entschädigung beträgt fünf Prozent des von der Kuratel erfassten Vermögens. Bei der Ermittlung des Wertes des Vermögens sind Verbindlichkeiten nicht zu berücksichtigen. Ist der Kurator kürzer als ein volles Jahr tätig, so vermindert sich der Anspruch auf Entschädigung entsprechend. (2) Das Gericht hat die so berechnete Entschädigung zu mindern, wenn es dies aus besonderen Gründen, insbesondere wenn die Tätigkeit nach Art oder Umfang mit einem bloß geringen Aufwand an Zeit und Mühe verbunden ist oder die vertretene Person ein besonders hohes Vermögen hat, für angemessen hält. Das Gericht kann die Entschädigung auch mit bis zu zehn Prozent des von der Kuratel erfassten Vermögens bemessen, wenn sich der Kurator um die Erhaltung oder Vermehrung des Vermögens besonders verdient gemacht oder er ausschließlich aufgrund der Art der ihm übertragenen Angelegenheit nur für eine besonders kurze Zeit tätig war und deshalb die nach Abs. 1 berechnete Entschädigung unangemessen niedrig ist. (3) Nützt der Kurator für Angelegenheiten, deren Besorgung sonst einem Dritten entgeltlich übertragen werden müsste, seine besonderen beruflichen Kenntnisse und Fähigkeiten, so hat er hiefür einen Anspruch auf angemessenes Entgelt. Dieser Anspruch besteht für die Kosten einer rechtsfreundlichen Vertretung jedoch nicht, soweit bei der Person, für die der Kurator bestellt wurde, die Voraussetzungen für die Bewilligung der Verfahrenshilfe gegeben sind oder diese Kosten nach gesetzlichen Vorschriften vom Gegner ersetzt werden. (4) Die zur zweckentsprechenden Ausübung der Kuratel notwendigen Barauslagen, die tatsächlichen Aufwendungen und die angemessenen Kosten einer zur Deckung der Haftung nach § 282 Abs. 2 abgeschlossenen Haftpflichtversicherung sind dem Kurator zu erstatten, soweit sie nach gesetzlichen Vorschriften nicht unmittelbar von Dritten getragen werden. Ist dem Kurator der einzelne Nachweis nicht zumutbar, so ist ein angemessener Pauschalbetrag zu erstatten.“
* **§ 284 ABGB:** „(1) Das Gericht hat die Kuratel auf Antrag des Kurators oder von Amts wegen einer anderen Person zu übertragen, wenn der Kurator stirbt, nicht die erforderliche Eignung aufweist oder durch die Kuratel unzumutbar belastet wird oder es sonst das Interesse der vertretenen Person aus anderen Gründen erfordert. § 178 Abs. 3 ist sinngemäß anzuwenden. (2) Das Gericht hat den Kurator auf Antrag oder von Amts wegen zu entheben, wenn die Voraussetzungen für seine Bestellung wegfallen; fallen diese Voraussetzungen nur für einen Teil der übertragenen Angelegenheiten weg, so ist der Wirkungskreis einzuschränken. Der Wirkungskreis ist erforderlichenfalls zu erweitern. Mit dem Tod der vertretenen Person erlischt die Kuratel. § 183 Abs. 2 ist sinngemäß anzuwenden. (3) Das Gericht hat in angemessenen Zeitabständen zu prüfen, ob die Kuratel zu ändern oder zu beenden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 279 (15 Treffer), § 280 (13), § 281 (27), § 282 (62), § 283 (20): je die ersten zehn gelesen; § 284 (3 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. **Fast alle gelesenen Rechtssätze betreffen nicht den Kurator der geltenden Fassung**, sondern den früheren Sachwalter (§§ 273 ff aF; die Normangaben im RIS nennen etwa „idF SWRÄG 2006“ oder „idF 2. ErwSchG“) oder das frühere Kuratelrecht (Rechtssätze zu Entscheidungen aus den 1950er bis 1980er Jahren); sie sind hier nicht als Beleg für die geltenden Absätze verwendet. Ob die frühere Rechtsprechung auf den heutigen Text übertragbar ist, ist nicht geprüft.
* **§ 283, OGH RS0143769** (`ECLI:AT:OGH0002:2026:RS0143769`, 2 Ob 50/26f, 28. 4. 2026): »Einem mit vorläufiger Verbindlichkeit bestellten Kurator steht – vergleichbar einem einstweiligen Erwachsenenvertreter – mit wirksamer Bestellung ein Anspruch auf Entschädigung für seine Tätigkeit unabhängig davon zu, ob der Bestellungsbeschluss letztlich bestätigt oder abgeändert wird.« Das ist der einzige gelesene Rechtssatz zum geltenden § 283 (`anspruchDemGrunde283`). Von einer Aufhebung des Beschlusses sagt der Rechtssatz nichts.
* **§ 284, OGH RS0049121** (frühere Fassung, Normangabe im RIS „ABGB §283“; 3 Ob 29/56 und weitere): »Der Tod des Kuranden (und seine Todeserklärung) beendet die Kuratel, ohne dass es einer gerichtlichen Aufhebung bedarf.« Das stimmt mit § 284 Abs 2 Satz 3 überein; als Beleg für den heutigen Text ist es nicht verwendet.
* **Frühere Rechtslage, nur als Hinweis:** RS0087131 (Ermessensspielraum des Gerichts beim Kreis der bestellbaren Personen, auch: Rechtsanwalt bei notwendigen Rechtskenntnissen), RS0049104 und RS0048982 (Vorrang naheststehender Personen, Wohl der Person, Interessenkollisionen), RS0123297 (Stufenbau bei der Auswahl), RS0126464 (Verein), RS0129830 (monatlicher persönlicher Kontakt). Alle zum Sachwalter, nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 279 Abs 2 sagt, ein Notar oder Rechtsanwalt sei „vor allem dann zu bestellen“, wenn die Besorgung vorwiegend Rechtskenntnisse erfordert. Ob das ein Ausschließlichkeitsgebot oder eine Regel mit Ausnahmen ist, sagt der Wortlaut nicht; das Modell enthält nichts dazu (Rechtsprechung zum geltenden Text nicht gefunden).
* § 279 Abs 3 Z 2 nennt als Beispiel „etwa wegen einer strafgerichtlichen Verurteilung“; die Verurteilung selbst genügt nach dem Wortlaut nicht, es geht um die zu erwartende förderliche Ausübung. Das Modell führt sie als Wertung (`Kandidat279`).
* § 280 Abs 3 Satz 3 sagt „Dies wird bei mehr als fünf Kuratelen vermutet“. Ob die Vermutung widerlegbar ist, sagt der Wortlaut nicht ausdrücklich. Das Modell führt beide Lesarten (`LesartVermutung280`, `lesarten_vermutung280_weichen_nur_ab`); eine Entscheidung dazu fand sich nicht.
* § 283 Abs 1 sagt „kürzer als ein volles Jahr“ und „vermindert sich der Anspruch auf Entschädigung entsprechend“, nennt aber weder die Einheit (Tage, Monate) noch die Rundung. Das Modell rechnet in Tagen eines Jahres mit 365 Tagen und rundet auf ganze Cent ab (Annahme, nicht im Gesetz).
* § 283 Abs 2 Satz 2 erlaubt „bis zu zehn Prozent des von der Kuratel erfassten Vermögens“, auch wenn der Kurator „nur für eine besonders kurze Zeit tätig war“. Ob die zehn Prozent dann ebenfalls anteilig für die kürzere Tätigkeit gelten, sagt der Wortlaut nicht; das Modell führt beide Lesarten (`LesartZehnProzent283`, `lesarten_zehnprozent283_weichen_nur_ab`).
* § 283 Abs 1 sagt, bei der Wertermittlung seien „Verbindlichkeiten nicht zu berücksichtigen“; ob das auch Pfandrechte und dingliche Lasten erfasst, sagt der Wortlaut nicht (das Modell nimmt das Vermögen als Eingabe).
* § 284 Abs 1 nennt als Grund für die Übertragung auch, dass „es sonst das Interesse der vertretenen Person aus anderen Gründen erfordert“. Das Modell führt es als Wertung (`uebertragen284`).

## Befunde

* **§ 279 Abs 3: Wer schutzberechtigt im Sinn des § 21 Abs 1 ist, darf nie betraut werden; steht fest, dass eine förderliche Ausübung nicht zu erwarten ist, ebenso nicht (`darfBetraut279_gdw`, `schutzberechtigter_nie279`, `ungeeignet_steht_fest279`). Juristische Personen und eingetragene Personengesellschaften unterliegen denselben Ausschlüssen und müssen den Vertreter benennen (`juristische_person_gleich279`, `vertreterBenennen279`).**
* **§ 280 Abs 1: Wer die Mitteilung ungeeignet machender Umstände schuldhaft unterlässt, haftet für die daraus entstehenden Nachteile (`haftet280_gdw`, `ohne_unterlassen_keine_haftung280`).**
* **§ 280 Abs 3: Ein Notar oder Rechtsanwalt kann nur bei Unzumutbarkeit ablehnen; mehr als fünf Kuratelen begründen die Vermutung (`ablehnung280_gdw`, `fuenf_noch_keine_vermutung280`, `sechs_vermutung280`); durch Gesetz Verpflichtete können nie ablehnen (`verpflichtete_nie_ablehnen280`).**
* **§ 282 Abs 2: Der Kurator ersetzt den verschuldeten Schaden, höchstens bis zur gerichtlich gemäßigten Höhe und nie mehr als den Schaden (`ersatz282_hoechstens_schaden`, `erlass_schlaegt_offen282`, `verschulden_offen_kein_ergebnis282`, `ohne_verschulden_kein_ersatz282`).**
* **§ 283 Abs 1 und 2: Die Entschädigung beträgt fünf Prozent des Vermögens, bei kürzerer Tätigkeit anteilig; mit besonderem Verdienst oder besonders kurzer Tätigkeit bis zu zehn Prozent (`regel283_beispiel`, `regel283_hoechstens_fuenf_prozent`, `regel283_monoton_tage`, `zulaessig283_gdw`, `ueber_regel_offen283`, `zehn_prozent_erst_mit_grund283`); die Lesarten der zehn Prozent weichen nur bei kürzerer Tätigkeit ab (`lesarten_zehnprozent283_weichen_nur_ab`).**
* **§ 283 Abs 3 und 4: Das Entgelt für berufliche Kenntnisse entfällt für die Kosten einer rechtsfreundlichen Vertretung, soweit Verfahrenshilfe möglich wäre oder der Gegner ersetzt (`entgelt283_gdw`); der Aufwandersatz mindert sich um das, was Dritte tragen (`erstattung283_hoechstens_aufwand`, `erstattung283_null`).**
* **§ 283, RS0143769: Der Anspruch auf Entschädigung besteht dem Grunde nach, ob der Bestellungsbeschluss bestätigt oder abgeändert wird; bei Aufhebung trifft der Rechtssatz keine Aussage (`anspruchDemGrunde283`, `anspruch283_bestaetigt_oder_geaendert`, `anspruch283_aufgehoben_offen`).**
* **§ 284: Das Gericht überträgt die Kuratel, wenn der Kurator stirbt, nicht geeignet ist, unzumutbar belastet wird oder das Interesse der vertretenen Person es erfordert (`uebertragen284_gdw`); mit dem Tod der vertretenen Person erlischt die Kuratel ohne weiteres, sonst folgt aus dem Wegfall der Voraussetzungen Enthebung oder Einschränkung (`folge284_tod`, `folge284_wegfall`).**

**Annahmen:** (1) Beträge sind ganze Cent, Tage sind Tage der Tätigkeit im Abrechnungsjahr, das Jahr hat 365 Tage; die Division rundet ab. (2) Ob jemand schutzberechtigt im Sinn des § 21 Abs 1 ist, ob der Kurator verpflichtet ist, und alle Wertungen (förderliche Ausübung, Verschulden, Unzumutbarkeit, Eignung, Interesse, besonderer Verdienst, Möglichkeit der Verfahrenshilfe) kommen als Eingabe. (3) „Darf nicht“, „kann nicht“ und „kein Anspruch“ in den Sätzen heißen: Der Tatbestand des Paragraphen erlaubt es nicht; sie sagen nichts über andere Vorschriften. (4) `offen` heißt: Das Modell weiß es nicht, es ist kein „nein“.

## Nicht modelliert

* § 279 Abs 1 (Interessen der vertretenen Person, Eignung, zu besorgende Angelegenheiten: Abwägung) und Abs 2 (Notar oder Rechtsanwalt „vor allem dann“: Soll-Regel, siehe Wortlautfrage).
* § 280 Abs 2 (nur so viele Kuratelen, wie ordnungsgemäß besorgt werden können: Wertung ohne Zahlengrenze); Abs 1 Satz 1 (Zeitpunkt „unverzüglich“).
* § 281 (Rechte und Pflichten des Kurators, Vertretung, Verweis auf § 258 Abs 3 und 4 und § 259 Abs 2 und 4): nur zitiert, weil Aufgaben- und Verweisvorschrift ohne Rechenregel; die Verweisziele stehen im Erwachsenenschutz.
* § 282 Abs 1 (Verschwiegenheit, Verweis auf § 248 Abs 2 und 3): nur zitiert; die Mäßigung im Abs 2 ist Ermessen des Gerichts und kommt als Eingabe.
* § 283 Abs 3 und 4 (Höhe des „angemessenen“ Entgelts, Pauschalbetrag bei unzumutbarem Einzelnachweis, Haftpflichtversicherung); die Zuständigkeit für die Bemessung.
* § 284 Abs 1 Satz 2 und Abs 2 Satz 4 (Verweise auf § 178 Abs 3 und § 183 Abs 2), Abs 3 (Prüfung „in angemessenen Zeitabständen“).
* Rechtsprechung zum früheren Sachwalter- und Kuratelrecht (siehe oben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 279–284 ABGB, OGH RS0143769 | `darfBetraut279_gdw`, `haftet280_gdw`, `lesarten_vermutung280_weichen_nur_ab`, `regel283_hoechstens_fuenf_prozent`, `lesarten_zehnprozent283_weichen_nur_ab`, `anspruch283_aufgehoben_offen`

namespace AustrianLawLean.ABGB.KuratelBesorgung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Auswahl (§ 279 ABGB) -/

/-- § 279 Abs 3 und 4: Eine Person, die zum Kurator bestellt werden soll. Keine Voreinstellungen. -/
structure Kandidat279 where
  /-- Die Person ist schutzberechtigt im Sinn des § 21 Abs 1 (Abs 3 Z 1). -/
  schutzberechtigt : Bool
  /-- Die Umstände lassen eine förderliche Ausübung der Kuratel durch die Person nicht erwarten, etwa wegen einer strafgerichtlichen Verurteilung
      (Abs 3 Z 2). Wertung. -/
  foerderlicheAusuebungNichtZuErwarten : Wertung
  /-- Die Person ist eine juristische Person oder eine eingetragene Personengesellschaft (Abs 4). -/
  juristischeOderGesellschaft : Bool
  deriving DecidableEq, Repr

/-- § 279 Abs 3: Darf die Person mit der Kuratel betraut werden? Nein, wenn sie schutzberechtigt ist (Z 1) oder eine förderliche
    Ausübung nicht zu erwarten ist (Z 2). -/
def Kandidat279.darfBetraut (k : Kandidat279) : Wertung :=
  und (ofBool (!k.schutzberechtigt)) (nicht k.foerderlicheAusuebungNichtZuErwarten)

theorem darfBetraut279_gdw (k : Kandidat279) :
    k.darfBetraut = ja ↔ k.schutzberechtigt = false ∧ k.foerderlicheAusuebungNichtZuErwarten = nein := by
  obtain ⟨s, w, _⟩ := k
  cases s <;> cases w <;> simp [Kandidat279.darfBetraut, und, nicht, ofBool]

/-- Eine schutzberechtigte Person darf nie betraut werden (Abs 3 Z 1), gleich wie die Wertung ausfällt. -/
theorem schutzberechtigter_nie279 (k : Kandidat279) (h : k.schutzberechtigt = true) : k.darfBetraut = nein := by
  obtain ⟨s, w, _⟩ := k
  cases w <;> simp_all [Kandidat279.darfBetraut, und, nicht, ofBool]

/-- Steht fest, dass eine förderliche Ausübung nicht zu erwarten ist, darf die Person nicht betraut werden (feststehend schlägt offen). -/
theorem ungeeignet_steht_fest279 (k : Kandidat279) (h : k.foerderlicheAusuebungNichtZuErwarten = ja) :
    k.darfBetraut = nein := by
  obtain ⟨s, w, _⟩ := k
  cases s <;> simp_all [Kandidat279.darfBetraut, und, nicht, ofBool]

/-- Offen bleibt die Betrauung nur, wenn die Person nicht schutzberechtigt und die Eignung offen ist. -/
theorem offen279_gdw (k : Kandidat279) :
    k.darfBetraut = offen ↔ k.schutzberechtigt = false ∧ k.foerderlicheAusuebungNichtZuErwarten = offen := by
  obtain ⟨s, w, _⟩ := k
  cases s <;> cases w <;> simp [Kandidat279.darfBetraut, und, nicht, ofBool]

/-- § 279 Abs 4: Eine juristische Person oder eingetragene Personengesellschaft unterliegt denselben Ausschlüssen wie jede andere Person. -/
theorem juristische_person_gleich279 (k : Kandidat279) :
    { k with juristischeOderGesellschaft := !k.juristischeOderGesellschaft }.darfBetraut = k.darfBetraut := rfl

/-- § 279 Abs 4 Satz 2: Eine juristische Person oder eingetragene Personengesellschaft hat dem Gericht bekanntzugeben, wer sie
    vertritt. -/
def vertreterBenennen279 (k : Kandidat279) : Bool := k.juristischeOderGesellschaft

theorem vertreterBenennen279_gdw (k : Kandidat279) : vertreterBenennen279 k = true ↔ k.juristischeOderGesellschaft = true := Iff.rfl

theorem natuerliche_person_keine_benennung279 (k : Kandidat279) (h : k.juristischeOderGesellschaft = false) :
    vertreterBenennen279 k = false := h

/-! ## Mitteilung und Ablehnung (§ 280 ABGB) -/

/-- § 280 Abs 1 Satz 3: Haftet die Person für alle der vertretenen Person entstehenden Nachteile? Wenn sie die Mitteilung der sie
    ungeeignet erscheinen lassenden Umstände unterlassen hat und das schuldhaft ist (Wertung). -/
def haftet280 (mitteilungUnterlassen : Bool) (schuldhaft : Wertung) : Wertung :=
  und (ofBool mitteilungUnterlassen) schuldhaft

theorem haftet280_gdw (m : Bool) (s : Wertung) : haftet280 m s = ja ↔ m = true ∧ s = ja := by
  cases m <;> cases s <;> simp [haftet280, und, ofBool]

theorem ohne_unterlassen_keine_haftung280 (s : Wertung) : haftet280 false s = nein := by
  cases s <;> simp [haftet280, und, ofBool]

/-- Wie die Vermutung des § 280 Abs 3 Satz 3 gelesen wird (siehe Spannungen). -/
inductive LesartVermutung280 where
  /-- „vermutet“ heißt: bis zum Gegenbeweis. -/
  | widerlegbar
  /-- Mehr als fünf Kuratelen machen die Übernahme stets unzumutbar. -/
  | unwiderlegbar
  deriving DecidableEq, Repr

/-- § 280 Abs 3 Satz 2 und 3: Ist einem Notar oder Rechtsanwalt die Übernahme unzumutbar? `nachweis` ist die Wertung der
    Unzumutbarkeit nach den persönlichen, familiären, beruflichen und sonstigen Verhältnissen; `nein` heißt: Es steht fest, dass die
    Übernahme zumutbar ist. Bei mehr als fünf Kuratelen wird die Unzumutbarkeit vermutet. -/
def unzumutbar280 (l : LesartVermutung280) (anzahlKuratelen : Nat) (nachweis : Wertung) : Wertung :=
  if 5 < anzahlKuratelen then
    match l with
    | .unwiderlegbar => ja
    | .widerlegbar => if nachweis = nein then nein else ja
  else nachweis

/-- § 280 Abs 3: Kann die in Aussicht genommene Person die Übernahme ablehnen? Nicht, wenn sie durch besondere gesetzliche
    Bestimmungen zur Übernahme verpflichtet ist; ein Notar oder Rechtsanwalt nur bei Unzumutbarkeit; jede andere Person ohne
    weitere Voraussetzung. -/
def ablehnung280 (l : LesartVermutung280) (kraftGesetzVerpflichtet notarOderRechtsanwalt : Bool) (anzahlKuratelen : Nat)
    (nachweis : Wertung) : Wertung :=
  if kraftGesetzVerpflichtet then nein
  else if notarOderRechtsanwalt then unzumutbar280 l anzahlKuratelen nachweis
  else ja

theorem verpflichtete_nie_ablehnen280 (l : LesartVermutung280) (n : Bool) (a : Nat) (w : Wertung) :
    ablehnung280 l true n a w = nein := by
  simp [ablehnung280]

theorem andere_person_kann_ablehnen280 (l : LesartVermutung280) (a : Nat) (w : Wertung) :
    ablehnung280 l false false a w = ja := by
  simp [ablehnung280]

/-- Bei höchstens fünf Kuratelen entscheidet allein die Unzumutbarkeit. -/
theorem fuenf_noch_keine_vermutung280 (l : LesartVermutung280) (a : Nat) (h : a ≤ 5) (w : Wertung) :
    ablehnung280 l false true a w = w := by
  have : ¬ 5 < a := by omega
  simp [ablehnung280, unzumutbar280, this]

/-- Bei mehr als fünf Kuratelen wird die Unzumutbarkeit vermutet, solange nicht feststeht, dass die Übernahme zumutbar ist. -/
theorem sechs_vermutung280 (a : Nat) (h : 6 ≤ a) :
    ablehnung280 .widerlegbar false true a offen = ja ∧ ablehnung280 .widerlegbar false true a nein = nein ∧
    ablehnung280 .widerlegbar false true a ja = ja := by
  have : 5 < a := by omega
  simp [ablehnung280, unzumutbar280, this]

theorem ablehnung280_gdw (l : LesartVermutung280) (a : Nat) (w : Wertung) (h : 5 < a) :
    ablehnung280 l false true a w = ja ↔ (l = .unwiderlegbar ∨ w ≠ nein) := by
  cases l <;> cases w <;> simp [ablehnung280, unzumutbar280, h]

/-- Die Lesarten der Vermutung weichen nur ab, wenn eine Person ohne gesetzliche Pflicht, Notar oder Rechtsanwalt, mehr als fünf
    Kuratelen führt und feststeht, dass ihr die Übernahme zumutbar ist. -/
theorem lesarten_vermutung280_weichen_nur_ab (k n : Bool) (a : Nat) (w : Wertung)
    (h : ablehnung280 .widerlegbar k n a w ≠ ablehnung280 .unwiderlegbar k n a w) :
    k = false ∧ n = true ∧ 5 < a ∧ w = nein := by
  by_cases h5 : 5 < a <;> cases k <;> cases n <;> cases w <;> simp_all [ablehnung280, unzumutbar280]

theorem lesarten_vermutung280_beispiel :
    ablehnung280 .widerlegbar false true 6 nein = nein ∧ ablehnung280 .unwiderlegbar false true 6 nein = ja := by
  decide

/-! ## Haftung (§ 282 Abs 2 ABGB) -/

/-- § 282 Abs 2: Der Ersatz des Kurators in Cent. `schaden`: der verursachte Schaden; `verschuldet`: Verschulden (Wertung);
    `gerichtlichFestgesetzt`: der vom Gericht nach Satz 2 gemäßigte Betrag (`some 0` bei Erlass), `none` ohne Mäßigung.
    `none` im Ergebnis heißt: Das Modell weiß es nicht. -/
def ersatz282 (schaden : Nat) (verschuldet : Wertung) (gerichtlichFestgesetzt : Option Nat) : Option Nat :=
  match verschuldet, gerichtlichFestgesetzt with
  | nein, _ => some 0
  | offen, some 0 => some 0
  | offen, _ => none
  | ja, none => some schaden
  | ja, some e => some (min e schaden)

theorem ohne_verschulden_kein_ersatz282 (s : Nat) (g : Option Nat) : ersatz282 s nein g = some 0 := by
  simp [ersatz282]

theorem ersatz282_hoechstens_schaden (s : Nat) (v : Wertung) (g : Option Nat) (e : Nat) (h : ersatz282 s v g = some e) :
    e ≤ s := by
  unfold ersatz282 at h
  split at h <;> simp at h <;> omega

/-- Erlässt das Gericht die Ersatzpflicht ganz, ist der Ersatz null, auch wenn das Verschulden offen ist (feststehend schlägt offen). -/
theorem erlass_schlaegt_offen282 (s : Nat) (v : Wertung) : ersatz282 s v (some 0) = some 0 := by
  cases v <;> simp [ersatz282]

/-- Ist das Verschulden offen und die Ersatzpflicht nicht ganz erlassen, weiß das Modell den Ersatz nicht (`none`), es setzt ihn weder auf null noch auf den Schaden. -/
theorem verschulden_offen_kein_ergebnis282 (s : Nat) (g : Option Nat) (h : g ≠ some 0) : ersatz282 s offen g = none := by
  cases g with
  | none => rfl
  | some e => cases e with
    | zero => exact absurd rfl h
    | succ n => rfl

/-- Mit Verschulden und ohne Mäßigung ersetzt der Kurator den ganzen Schaden. -/
theorem ersatz282_voll (s : Nat) : ersatz282 s ja none = some s := rfl

/-- Eine Mäßigung kann den Ersatz nur senken. -/
theorem maessigung_senkt282 (s e : Nat) : ersatz282 s ja (some e) = some (min e s) := rfl

/-! ## Entschädigung, Entgelt und Aufwandersatz (§ 283 ABGB) -/

/-- § 283 Abs 1: Die Regelentschädigung in Cent: fünf Prozent des von der Kuratel erfassten Vermögens (ohne Abzug von
    Verbindlichkeiten), bei kürzerer Tätigkeit als ein volles Jahr anteilig. `tage`: Tage der Tätigkeit im Jahr, ein volles Jahr hat
    365 Tage (Annahme), Abrunden auf ganze Cent (Annahme). -/
def regel283 (vermoegenCent tage : Nat) : Nat :=
  vermoegenCent * 5 * min tage 365 / (100 * 365)

/-- Wie die zehn Prozent des Abs 2 Satz 2 bei kürzerer Tätigkeit gelesen werden (siehe Spannungen). -/
inductive LesartZehnProzent283 where
  /-- Auch die zehn Prozent mindern sich anteilig für die kürzere Tätigkeit. -/
  | anteilig
  /-- Die zehn Prozent sind ein Höchstsatz des Vermögens ohne Kürzung. -/
  | ungekuerzt
  deriving DecidableEq, Repr

/-- § 283 Abs 2 Satz 2: Die Entschädigung darf bis zu zehn Prozent betragen. -/
def zehnProzent283 (l : LesartZehnProzent283) (vermoegenCent tage : Nat) : Nat :=
  match l with
  | .anteilig => vermoegenCent * 10 * min tage 365 / (100 * 365)
  | .ungekuerzt => vermoegenCent * 10 / 100

/-- § 283 Abs 2 Satz 2: Ist die Erhöhung auf bis zu zehn Prozent eröffnet? Wenn sich der Kurator um die Erhaltung oder Vermehrung
    des Vermögens besonders verdient gemacht hat oder (ausschließlich aufgrund der Art der Angelegenheit nur besonders kurz tätig und
    deshalb die Entschädigung nach Abs 1 unangemessen niedrig). Beide Voraussetzungen sind Wertungen. -/
def erhoehung283 (besondersVerdient kurzUndUnangemessenNiedrig : Wertung) : Wertung :=
  oder besondersVerdient kurzUndUnangemessenNiedrig

/-- Die Obergrenze der Entschädigung in Cent: nach Erhöhung zehn Prozent, sonst die Regelentschädigung (Abs 2 Satz 1 erlaubt nur
    Minderung). `none`: Ob die Erhöhung eröffnet ist, ist offen. -/
def obergrenze283 (l : LesartZehnProzent283) (vermoegenCent tage : Nat) (erhoehung : Wertung) : Option Nat :=
  match erhoehung with
  | ja => some (zehnProzent283 l vermoegenCent tage)
  | nein => some (regel283 vermoegenCent tage)
  | offen => none

/-- Ist die festgesetzte Entschädigung zulässig? Höchstens die Obergrenze. Ist die Erhöhung offen, steht Zulässigkeit nur fest, wenn
    der Betrag schon die Regelentschädigung nicht übersteigt (feststehend schlägt offen). -/
def zulaessig283 (l : LesartZehnProzent283) (vermoegenCent tage : Nat) (erhoehung : Wertung) (festgesetzt : Nat) : Wertung :=
  match obergrenze283 l vermoegenCent tage erhoehung with
  | some o => if festgesetzt ≤ o then ja else nein
  | none => if festgesetzt ≤ regel283 vermoegenCent tage then ja else offen

/-- Fünf Prozent von 100 000 Cent bei einem vollen Jahr. -/
theorem regel283_beispiel : regel283 100000 365 = 5000 := by decide

/-- Bei einem halben Jahr (Tage 182 von 365) die Hälfte, abgerundet. -/
theorem regel283_halbjahr : regel283 100000 182 = 2493 := by decide

theorem regel283_hoechstens_fuenf_prozent (v t : Nat) : regel283 v t ≤ v * 5 / 100 := by
  unfold regel283
  calc v * 5 * min t 365 / (100 * 365) ≤ v * 5 * 365 / (100 * 365) :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))
    _ = v * 5 / 100 := Nat.mul_div_mul_right _ _ (by decide)

theorem regel283_monoton_tage (v t t' : Nat) (h : t ≤ t') : regel283 v t ≤ regel283 v t' := by
  unfold regel283
  apply Nat.div_le_div_right
  have : min t 365 ≤ min t' 365 := by omega
  exact Nat.mul_le_mul_left _ this

/-- Die Regelentschädigung entfällt ohne Tätigkeit. -/
theorem regel283_null (v : Nat) : regel283 v 0 = 0 := by
  simp [regel283]

/-- Die Erhöhung ist eröffnet, wenn eine der beiden Voraussetzungen feststeht. -/
theorem erhoehung283_gdw (a b : Wertung) : erhoehung283 a b = ja ↔ (a = ja ∨ b = ja) := by
  cases a <;> cases b <;> simp [erhoehung283, oder]

/-- Zehn Prozent sind nur mit einem der Gründe zulässig: ohne Erhöhung ist jeder Betrag über der Regelentschädigung unzulässig. -/
theorem zehn_prozent_erst_mit_grund283 (l : LesartZehnProzent283) (v t f : Nat) (h : regel283 v t < f) :
    zulaessig283 l v t nein f = nein := by
  have : ¬ f ≤ regel283 v t := by omega
  simp [zulaessig283, obergrenze283, this]

theorem zulaessig283_gdw (l : LesartZehnProzent283) (v t f : Nat) (e : Wertung) (h : e ≠ offen) :
    zulaessig283 l v t e f = ja ↔ (e = ja ∧ f ≤ zehnProzent283 l v t) ∨ (e = nein ∧ f ≤ regel283 v t) := by
  cases e <;> simp_all [zulaessig283, obergrenze283] <;> split <;> simp_all

/-- Ist die Erhöhung offen, ist eine Minderung unter die Regelentschädigung dennoch zulässig. -/
theorem minderung_offen_zulaessig283 (l : LesartZehnProzent283) (v t f : Nat) (h : f ≤ regel283 v t) :
    zulaessig283 l v t offen f = ja := by
  simp [zulaessig283, obergrenze283, h]

/-- Ist die Erhöhung offen und übersteigt der Betrag die Regelentschädigung, ist die Zulässigkeit offen, nicht verneint. -/
theorem ueber_regel_offen283 (l : LesartZehnProzent283) (v t f : Nat) (h : regel283 v t < f) :
    zulaessig283 l v t offen f = offen := by
  have : ¬ f ≤ regel283 v t := by omega
  simp [zulaessig283, obergrenze283, this]

theorem zehnProzent283_beispiel :
    zehnProzent283 .ungekuerzt 100000 30 = 10000 ∧ zehnProzent283 .anteilig 100000 30 = 821 := by decide

/-- Die Lesarten der zehn Prozent weichen nur ab, wenn die Tätigkeit kürzer als ein Jahr war (und das Vermögen mindestens
    100 Cent hat). -/
theorem lesarten_zehnprozent283_weichen_nur_ab (v t : Nat)
    (h : zehnProzent283 .anteilig v t ≠ zehnProzent283 .ungekuerzt v t) : t < 365 ∧ 10 ≤ v := by
  by_cases ht : t < 365
  · refine ⟨ht, ?_⟩
    by_cases hv : 10 ≤ v
    · exact hv
    exfalso
    have hv' : v < 10 := by omega
    apply h
    simp only [zehnProzent283]
    have h1 : v * 10 * min t 365 / (100 * 365) = 0 := by
      apply Nat.div_eq_of_lt
      have h3 : min t 365 ≤ 365 := Nat.min_le_right _ _
      have h4 : v * 10 * min t 365 ≤ 9 * 10 * 365 := Nat.mul_le_mul (Nat.mul_le_mul (by omega) (by omega)) h3
      omega
    have h2 : v * 10 / 100 = 0 := by omega
    rw [h1, h2]
  · exfalso
    apply h
    have h5 : min t 365 = 365 := by omega
    simp only [zehnProzent283, h5]
    exact Nat.mul_div_mul_right _ _ (by decide)

/-- § 283 Abs 3: Hat der Kurator Anspruch auf angemessenes Entgelt? Er nützt für Angelegenheiten, deren Besorgung sonst einem
    Dritten entgeltlich übertragen werden müsste, seine besonderen beruflichen Kenntnisse (Voraussetzung); für die Kosten einer
    rechtsfreundlichen Vertretung besteht der Anspruch nicht, soweit die Voraussetzungen der Verfahrenshilfe gegeben sind (Wertung)
    oder diese Kosten vom Gegner ersetzt werden. -/
def entgelt283 (nuetztBerufskenntnisse rechtsfreundlicheVertretung vomGegnerErsetzt : Bool) (verfahrenshilfe : Wertung) : Wertung :=
  if nuetztBerufskenntnisse then
    if rechtsfreundlicheVertretung then
      und (nicht verfahrenshilfe) (ofBool (!vomGegnerErsetzt))
    else ja
  else nein

theorem entgelt283_gdw (b r g : Bool) (v : Wertung) :
    entgelt283 b r g v = ja ↔ b = true ∧ (r = false ∨ (v = nein ∧ g = false)) := by
  cases b <;> cases r <;> cases g <;> cases v <;> simp [entgelt283, und, nicht, ofBool]

theorem vertretung_ersetzt_kein_entgelt283 (v : Wertung) : entgelt283 true true true v = nein := by
  cases v <;> simp [entgelt283, und, nicht, ofBool]

/-- § 283 Abs 4: Die zu erstattenden Barauslagen und Aufwendungen in Cent: der Aufwand, soweit ihn nicht Dritte unmittelbar tragen. -/
def erstattung283 (aufwand vonDrittenGetragen : Nat) : Nat := aufwand - vonDrittenGetragen

theorem erstattung283_hoechstens_aufwand (a d : Nat) : erstattung283 a d ≤ a := by
  unfold erstattung283; omega

theorem erstattung283_null (a d : Nat) (h : a ≤ d) : erstattung283 a d = 0 := by
  unfold erstattung283; omega

theorem erstattung283_voll (a : Nat) : erstattung283 a 0 = a := by
  unfold erstattung283; omega

/-- Der Ausgang des Verfahrens über den Bestellungsbeschluss (RS0143769). -/
inductive Beschlussausgang where
  | bestaetigt
  | abgeaendert
  | aufgehoben
  deriving DecidableEq, Repr

/-- § 283, RS0143769: Besteht der Anspruch auf Entschädigung dem Grunde nach, wenn der Kurator mit vorläufiger Verbindlichkeit
    wirksam bestellt wurde? Bei Bestätigung oder Abänderung: ja; bei Aufhebung sagt der Rechtssatz nichts (`none`). Höhe und
    Bemessung sind nicht Teil des Satzes. -/
def anspruchDemGrunde283 (wirksamBestellt : Bool) (ausgang : Beschlussausgang) : Option Bool :=
  if wirksamBestellt then
    match ausgang with
    | .bestaetigt => some true
    | .abgeaendert => some true
    | .aufgehoben => none
  else none

theorem anspruch283_bestaetigt_oder_geaendert (a : Beschlussausgang) (h : a ≠ .aufgehoben) :
    anspruchDemGrunde283 true a = some true := by
  cases a <;> simp_all [anspruchDemGrunde283]

theorem anspruch283_aufgehoben_offen : anspruchDemGrunde283 true .aufgehoben = none := rfl

theorem anspruch283_unwirksam_offen (a : Beschlussausgang) : anspruchDemGrunde283 false a = none := by
  cases a <;> rfl

/-! ## Übertragung und Ende (§ 284 ABGB) -/

/-- § 284 Abs 1 Satz 1: Muss das Gericht die Kuratel einer anderen Person übertragen? Wenn der Kurator stirbt, nicht die
    erforderliche Eignung aufweist (`eignung`), durch die Kuratel unzumutbar belastet wird oder das Interesse der vertretenen Person
    es aus anderen Gründen erfordert (Wertungen). -/
def uebertragen284 (kuratorGestorben : Bool) (eignung unzumutbareBelastung interesse : Wertung) : Wertung :=
  oder (ofBool kuratorGestorben) (oder (nicht eignung) (oder unzumutbareBelastung interesse))

theorem uebertragen284_gdw (t : Bool) (e u i : Wertung) :
    uebertragen284 t e u i = ja ↔ (t = true ∨ e = nein ∨ u = ja ∨ i = ja) := by
  cases t <;> cases e <;> cases u <;> cases i <;> simp [uebertragen284, oder, nicht, ofBool]

theorem tod_des_kurators_uebertragung284 (e u i : Wertung) : uebertragen284 true e u i = ja := by
  cases e <;> cases u <;> cases i <;> simp [uebertragen284, oder, nicht, ofBool]

/-- Kein Grund liegt vor: geeigneter Kurator, keine Belastung, kein anderes Interesse. -/
theorem kein_grund_keine_uebertragung284 : uebertragen284 false ja nein nein = nein := rfl

/-- Wie es mit den Voraussetzungen der Bestellung steht (§ 284 Abs 2). -/
inductive Voraussetzungen284 where
  | bestehenAlle
  | nurTeilWeggefallen
  | alleWeggefallen
  deriving DecidableEq, Repr

/-- Die Folge für die Kuratel (§ 284 Abs 2). -/
inductive Folge284 where
  /-- „Mit dem Tod der vertretenen Person erlischt die Kuratel.“ -/
  | erloschen
  /-- Der Kurator ist zu entheben. -/
  | enthebung
  /-- „so ist der Wirkungskreis einzuschränken“. -/
  | einschraenkung
  /-- Aus diesem Absatz folgt nichts. -/
  | unveraendert
  deriving DecidableEq, Repr

/-- § 284 Abs 2: Der Tod der vertretenen Person lässt die Kuratel erlöschen; sonst ist der Kurator zu entheben, wenn die
    Voraussetzungen wegfallen, und der Wirkungskreis einzuschränken, wenn sie nur für einen Teil wegfallen. -/
def folge284 (vertretenePersonTot : Bool) (v : Voraussetzungen284) : Folge284 :=
  if vertretenePersonTot then .erloschen
  else
    match v with
    | .bestehenAlle => .unveraendert
    | .nurTeilWeggefallen => .einschraenkung
    | .alleWeggefallen => .enthebung

theorem folge284_tod (v : Voraussetzungen284) : folge284 true v = .erloschen := by
  cases v <;> rfl

theorem folge284_wegfall :
    folge284 false .alleWeggefallen = .enthebung ∧ folge284 false .nurTeilWeggefallen = .einschraenkung ∧
    folge284 false .bestehenAlle = .unveraendert := ⟨rfl, rfl, rfl⟩

/-- Nur der Tod macht die Kuratel ohne gerichtlichen Ausspruch erlöschen: ohne Tod ist die Folge nie `erloschen`. -/
theorem erloschen284_gdw (t : Bool) (v : Voraussetzungen284) : folge284 t v = .erloschen ↔ t = true := by
  cases t <;> cases v <;> simp [folge284]

end AustrianLawLean.ABGB.KuratelBesorgung
