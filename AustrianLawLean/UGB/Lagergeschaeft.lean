import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.KommissionProvisionPfandrecht

/-!
# Lagergeschäft: Lagerhalter, Benachrichtigung, Besichtigung, Sammellagerung, Lagerkosten und Pfandrecht (§§ 416 bis 421 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 416 (`NOR40070040`), § 417 (`NOR40070041`), § 418 (`NOR40070042`), § 419 (`NOR40070043`), § 420 (`NOR40070044`), § 421 (`NOR40070045`).

Zum Fristende zusätzlich zitiert (RIS, nicht modelliert; Wortlaut nur in Begründungen): Art 5 Europäisches Übereinkommen über die Berechnung von Fristen (BGBl. Nr. 254/1983, `NOR12010626`), ABGB § 903 (`NOR12018627`).

Viertes Buch, Fünfter Abschnitt „Lagergeschäft“. Modelliert ist, wer Lagerhalter ist (§ 416), dass für Empfangnahme, Aufbewahrung und Versicherung die §§ 388 bis 390 gelten (§ 417 Abs 1), die Pflicht zur Benachrichtigung bei drohender Entwertung samt Schadenersatz mit beiden Lesarten zum Verschulden (§ 417 Abs 2), die Pflicht, Besichtigung, Probenentnahme und notwendige Erhaltungshandlungen während der Geschäftsstunden zu gestatten (§ 418), die Vermischung vertretbarer Sachen und ihre Folgen für Eigentum und Auslieferung sowie die Ausnahme der Hinterlegung mit Eigentumsübergang (§ 419), der Anspruch auf Lagergeld und Aufwendungsersatz, die Fälligkeit der baren Auslagen und der sonstigen Lagerkosten je drei Monate mit dem Fristende nach dem Kalender, die Teilrücknahme (§ 420) und das Pfandrecht wegen der Lagerkosten (§ 421). Der Verweis in § 417 Abs 1 auf die §§ 388 bis 390 führt in das Kommissionsrecht (`Kommissionsgeschaeft`); die Besitzformel des Pfandrechts ist die von § 397 (`KommissionProvisionPfandrecht.besitzOderVerfuegungsmacht`). Die Rücknahme des Gutes, die Verjährung und der Lagerschein (§§ 422 bis 424) stehen im Modul `RuecknahmeGutes`. Beträge sind ganze Cent. Wo der Text einen unbestimmten Begriff nennt („unverzüglich“, „befürchten lassen“, „erforderlich halten durfte“), ist es eine `Wertung`-Eingabe mit Kleene-Logik; wo er zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, der Tatbestand der Vorschrift ist feststehend nicht erfüllt.

Zitate:
* **§ 416 UGB:**
  * § 416: „Lagerhalter ist, wer die Lagerung und Aufbewahrung von Gütern übernimmt.“
* **§ 417 UGB:**
  * § 417 Abs 1: „Auf die Rechte und Pflichten des Lagerhalters in Ansehung der Empfangnahme, Aufbewahrung und Versicherung des Gutes finden die für den Kommissionär geltenden Vorschriften der §§ 388 bis 390 Anwendung.“
  * § 417 Abs 2 Satz 1: „Treten Veränderungen an dem Gute ein, welche dessen Entwertung befürchten lassen, so hat der Lagerhalter den Einlagerer hiervon unverzüglich zu benachrichtigen.“
  * § 417 Abs 2 Satz 2: „Versäumt er dies, so hat er den daraus entstehenden Schaden zu ersetzen.“
* **§ 418 UGB:**
  * § 418: „Der Lagerhalter hat dem Einlagerer die Besichtigung des Gutes, die Entnahme von Proben und die zur Erhaltung des Gutes notwendigen Handlungen während der Geschäftsstunden zu gestatten.“
* **§ 419 UGB:**
  * § 419 Abs 1: „Im Falle der Lagerung vertretbarer Sachen ist der Lagerhalter zu ihrer Vermischung mit anderen Sachen von gleicher Art und Güte nur befugt, wenn ihm dies ausdrücklich gestattet ist.“
  * § 419 Abs 2: „Der Lagerhalter erwirbt auch in diesem Falle nicht das Eigentum des Gutes; aus dem durch die Vermischung entstandenen Gesamtvorrate kann er jedem Einlagerer den ihm gebührenden Anteil ausliefern, ohne daß er hierzu der Genehmigung der übrigen Beteiligten bedarf.“
  * § 419 Abs 3: „Ist das Gut in der Art hinterlegt, daß das Eigentum auf den Lagerhalter übergehen und dieser verpflichtet sein soll, Sachen von gleicher Art, Güte und Menge zurückzugewähren, so finden die Vorschriften dieses Abschnitts keine Anwendung.“
* **§ 420 UGB:**
  * § 420 Abs 1: „Der Lagerhalter hat Anspruch auf das bedungene oder ortsübliche Lagergeld sowie auf Erstattung der Auslagen für Fracht und Zölle und der sonst für das Gut gemachten Aufwendungen, soweit er sie den Umständen nach für erforderlich halten durfte.“
  * § 420 Abs 2 Satz 1: „Von den hiernach dem Lagerhalter zukommenden Beträgen (Lagerkosten) sind die baren Auslagen sofort zu erstatten.“
  * § 420 Abs 2 Satz 2: „Die sonstigen Lagerkosten sind nach dem Ablaufe von je drei Monaten seit der Einlieferung oder, wenn das Gut in der Zwischenzeit zurückgenommen wird, bei der Rücknahme zu erstatten; wird das Gut teilweise zurückgenommen, so ist nur ein entsprechender Teil zu berichtigen, es sei denn, daß das auf dem Lager verbleibende Gut zur Sicherung des Lagerhalters nicht ausreicht.“
* **§ 421 UGB:**
  * § 421: „Der Lagerhalter hat wegen der Lagerkosten ein Pfandrecht an dem Gute, solange er es im Besitze hat, insbesondere mittels Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 416 bis § 421 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu den §§ 416 bis 421 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §416“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 417 Abs 2 Satz 2 nennt das Verschulden des Lagerhalters nicht („Versäumt er dies, so hat er den daraus entstehenden Schaden zu ersetzen“). Das Modell führt beide Lesarten (`Verschuldenslesart`): ohne Verschulden genügt das Versäumnis, mit Verschulden braucht es zusätzlich ein Verschulden; welche gilt, entscheidet das Modell nicht.
* § 419 Abs 1 sagt, der Lagerhalter sei zur Vermischung „nur“ befugt, „wenn“ ihm dies ausdrücklich gestattet ist: eine notwendige Bedingung. Ohne ausdrückliche Gestattung ist die Befugnis `nein`; mit Gestattung sagt § 419 Abs 1 nicht, dass alle anderen Schranken (etwa gegenüber anderen Einlagerern) entfallen: `offen` (`vermischungBefugt`).
* § 420 Abs 1 bindet den Aufwendungsersatz an das, was der Lagerhalter „den Umständen nach für erforderlich halten durfte“. Ob sich diese Einschränkung nur auf die „sonst für das Gut gemachten Aufwendungen“ bezieht oder auch auf die „Auslagen für Fracht und Zölle“, sagt der Satzbau nicht; das Modell führt beide Lesarten (`Reichweite`).
* § 420 Abs 1: Haben die Parteien ein Lagergeld bedungen und gibt es ein ortsübliches, nimmt das Modell das bedungene (der Vertrag geht vor); der Text sagt „bedungene oder ortsübliche“ (`lagergeldAnspruch`).
* § 420 Abs 2 Satz 2: Der „entsprechende Teil“ bei Teilrücknahme ist nach dem Wortlaut nicht nach Menge oder Wert bestimmt; das Modell rechnet mit einem Verhältnis, das der Aufrufer wählt (`entsprechenderTeil`). Ob die „Sicherung“ durch das verbleibende Gut „nicht ausreicht“, ist eine Wertung der Eingabe; ist sie `nein`, nennt der Text keinen Betrag, nur dass es nicht beim Teil bleibt (`teilbetragZuBerichtigen`: `none`).
* § 420 Abs 2 Satz 2: „nach dem Ablaufe von je drei Monaten seit der Einlieferung“ endet nach § 902 Abs 2 ABGB an dem Tag, der dem Einlieferungstag in der Zahl entspricht. **Einordnung (Entscheidung des Maintainers vom 18. 12. 2026 nach `reviews/2026-12-18-fristende-lager-recherche.md`):** Das ist eine Fälligkeitsfrist, bei der **nur der Zeitablauf** die Rechtsfolge hat; das Ende rückt nicht auf den nächsten Werktag (`Fristfunktion.zeitablauf`, siehe `Grundlagen.Fristende`). Die Gründe:
  * **Niemand muss vor dem Ende handeln.** Art 5 EuFrÜb verlängert eine Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“, und § 903 Satz 3 ABGB verschiebt den „für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag“. Hier schuldet der Einlagerer die Zahlung erst nach dem Ende, einen letzten Tag für sie nennt § 420 Abs 2 Satz 2 nicht. Das Ende ist die Stelle, ab der etwas verlangt werden darf, nicht die, bis zu der etwas zu tun ist.
  * **Der Erläuternde Bericht zum Übereinkommen** (ETS 76, Nr 30; er ist kein authentisches Auslegungsinstrument) nimmt Bestimmungen aus, nach denen ‚the mere passing of a certain period of time entails certain legal effects‘; Verträge auf bestimmte Dauer zählen nach Nr 9 bis 11 nicht zu den Fristen im Sinn des Übereinkommens.
  * **Der Zweck der Verschiebung** nach OGH 10 ObS 90/20p (1. 9. 2020), Rn 17: »Derjenige, der fristgebunden handeln muss, soll davor bewahrt werden, entweder an einem Ruhetag tätig werden zu müssen oder die Frist nicht vollständig ausnützen zu können«. Wer vor dem Ende nichts tun muss, braucht den Schutz nicht; eine Verschiebung würde die Fälligkeit hinausschieben, also die Sperre des Gläubigers (Lagerhalter) verlängern, und nützte dem Einlagerer, der vor dem Ende nicht handeln muss.
  * **Was diese Einordnung nicht trägt (ehrlich benannt):** Zu §§ 420 und 422 UGB gibt es **keine Entscheidung** (RIS „UGB §422“ und „HGB §422“: Rechtssätze wie RS0062432, auch unter HGB § 422, und zu HGB § 420 RS0029501 und RS0062440, keiner zum Fristende). Die Einordnung beruht auf dem Gesetzestext, dem Bericht und 10 ObS 90/20p und ist eine **Übertragung vom Bericht**: Er nennt Miet- und Dienstverträge, nicht den Lagervertrag. **OGH 10 ObS 160/20g** (26. 2. 2021) trägt sie nicht: Die Entscheidung sagt nur, dass eine Altersstufe keine ‚Frist‘ im Sinn des Übereinkommens ist (Rn 17 f), nichts zu Sperren, Mindestdauern oder Fälligkeitsfristen.
  * **Gegenansicht:** Man kann „nach dem Ablaufe“ als Zahlungstermin lesen und § 903 Satz 3 ABGB anwenden (so OLG Wien 15 R 157/24d, 11. 2. 2025, zweitinstanzlich, für Zinsen bis zum letzten Tag eines Monats, also für einen Zahlungstag mit ‚bis‘). Hier ist aber ein Fälligkeitsbeginn („nach dem Ablaufe“) bestimmt; eine Entscheidung zu ‚nach Ablauf fällig‘ wurde nicht gefunden. Das Modell führt diese Lesart nur als ausdrücklich gewählte Vergleichsrechnung (`Fristfunktion.zivilrecht`), nicht als Voreinstellung. Für sie lässt sich auch der Satz vor dem Zweck in OGH 10 ObS 90/20p, Rn 17, anführen: »Normiert wird eine Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen des Privatrechts«; er sagt aber nicht, dass jede vorwärts berechnete Zeitspanne eine Frist mit Handlung ist.

  Das Modell rechnet das Ende mit `Fristfunktion.zeitablauf` als Voreinstellung der Eingabe `f` (`zeitraumEnde`; das ist dieselbe Rechnung wie `Regel.keine`, siehe `Grundlagen.Fristende.zeitablauf_eq_keine`). Die Fristen mit Handlung dieses Pakets (Lieferfrist, Wochenfrist, Dreitagesfrist) rechnen dagegen mit `Regel.zivilrecht` (Art 5 EuFrÜb, Haralds Entscheidung Paket G). Die Sperre der Rücknahme (`RuecknahmeGutes`) ist wie dieser Zeitraum ein Zeitablauf; eine vereinbarte Rücknahme **bis zu einem Tag** ist dagegen ein Leistungstermin mit Handlung (`RuecknahmeGutes.ruecknahmeterminEnde`). Die Verjährung (`RuecknahmeGutes`, `Ablieferungshindernisse`) ist eine Frist, vor deren Ablauf zu klagen ist: Sie rückt wie beim Spediteur (`SpeditionFesteSpesenVerjaehrung`, `OGGesellschafterpflichten.verjaehrungsende`) nach `Regel.zivilrecht` (§ 903 Satz 3 ABGB, Art 5 EuFrÜb), offen bleibt nur ein Ende am Karfreitag.
* § 421 sagt, das Pfandrecht bestehe, „solange er es im Besitze hat, insbesondere mittels Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann“: Das Modell behandelt Besitz und Verfügung mittels eines der Papiere als die beiden Fälle (wie bei § 397); eine Verfügungsmacht auf andere Weise kennt es nicht, ohne beides besteht das Pfandrecht nicht.

## Befunde

* **Lagerhalter (`lagerhalter_beispiele`):** Lagerung und Aufbewahrung zusammen machen den Lagerhalter (`ja`), keines von beiden nicht (`nein`), eines allein lässt § 416 offen.
* **Verweis auf das Kommissionsrecht (`verweis_beispiele`):** Die §§ 388 bis 390 gelten für Empfangnahme, Aufbewahrung und Versicherung; andere Rechte und Pflichten des Lagerhalters regelt der Verweis nicht (`offen`).
* **Benachrichtigung und Schadenersatz (`benachrichtigung_beispiele`, `ersatz_lesarten`, `ohne_verschulden_unabhaengig`):** Ohne Veränderung am Gut besteht die Pflicht nicht; mit Veränderung folgt sie der Wertung, ob eine Entwertung zu befürchten ist. Ohne Verschuldenserfordernis genügt das Versäumnis (und ein Schaden), mit Verschuldenserfordernis nicht; die Wertung zum Verschulden spielt in der ersten Lesart keine Rolle.
* **Gestattungspflicht (`gestattung_beispiele`, `gestattung_ausserhalb_offen`):** Besichtigung und Probenentnahme sind während der Geschäftsstunden zu gestatten, Erhaltungshandlungen nur, wenn sie notwendig sind; außerhalb der Geschäftsstunden sagt § 418 nichts.
* **Sammellagerung (`vermischung_beispiele`, `eigentum_beispiele`, `auslieferung_grenzfall`):** Ohne Gestattung ist die Vermischung nicht befugt; auch bei zulässiger Vermischung erwirbt der Lagerhalter nicht das Eigentum und darf den gebührenden Anteil ohne Genehmigung der übrigen ausliefern (Menge höchstens der Anteil: ja; ein Stück mehr: `offen`). Bei Eigentumsübergang mit Rückgewährpflicht gilt der Abschnitt nicht.
* **Lagerkosten (`erstattung_beispiele`, `faelligkeit_beispiele`, `faelligkeit_wochenende`, `faelligkeit_karfreitag`, `teilbetrag_beispiele`):** Das bedungene Lagergeld geht dem ortsüblichen vor; Aufwendungen sind nach beiden Lesarten der Reichweite verschieden zu ersetzen; bare Auslagen sind ab ihrer Entstehung fällig, die sonstigen Lagerkosten am Tag nach Ablauf der Dreimonatsfrist (am Ende selbst nicht, am Tag danach ja; bei einem Ende an einem Samstag nach der Fristfunktion, Voreinstellung `Fristfunktion.zeitablauf`: schon am Tag danach, kein Rücken auf den nächsten Werktag), bei Rücknahme in der Zwischenzeit (auch am letzten Tag der Dreimonatsfrist) mit der Rücknahme.
* **Pfandrecht (`pfandrecht_beispiele`, `pfandrecht_ohne_besitz`):** Besitz oder Verfügung mittels Papier genügt für die Lagerkosten; ohne beides besteht es nicht; für andere Forderungen sagt § 421 nichts.

**Annahmen:**
* Geld in ganzen Cent; Tage sind Kalendertage; Fristen rechnen nach `Grundlagen.Datum` (Monatsfrist mit Klemmregel) und `Grundlagen.Fristende` (Art 5 EuFrÜb als Voreinstellung des Zivilrechts für Fristen mit Handlung, kein Rücken bei reinem Zeitablauf: `Fristfunktion.zeitablauf`).
* Der Zeitraum, in dem die Kosten entstanden sind (die wievielte Dreimonatsfrist), und die Menge oder der Wert der Teilrücknahme sind Eingaben.
* „Unverzüglich“ ist eine Wertung der Eingabe, nicht aus Tagen berechnet.

## Nicht modelliert

* Die Höhe des Schadenersatzes nach § 417 Abs 2 Satz 2 (nur dem Grunde nach) und der Inhalt der §§ 388 bis 390 selbst (Modul `Kommissionsgeschaeft`).
* Das Lagergeld nach Ortsübung ermittelt das Modell nicht; es ist als Betrag Eingabe.
* Die Verwertung des Pfandes nach § 421 (§ 466b ABGB) und der Rang mehrerer Pfandrechte (§ 443, Modul `PfandrechtFrachtfuehrer`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 416 bis 421 UGB (Lagerhalter, Benachrichtigung bei Entwertung mit Verschuldenslesarten, Gestattung, Sammellagerung, Lagerkosten mit Fälligkeit je drei Monate, Pfandrecht) | `lagerhalter_beispiele`, `ersatz_lesarten`, `gestattung_beispiele`, `vermischung_beispiele`, `faelligkeit_beispiele`, `faelligkeit_wochenende`, `teilbetrag_beispiele`, `pfandrecht_beispiele`

namespace AustrianLawLean.UGB.Lagergeschaeft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender Ende)

/-! ## Gemeinsame Bausteine: Lesarten zum Verschulden -/

/-- Die beiden Lesarten, wenn der Text eine Ersatzpflicht anordnet, ohne ein Verschulden zu nennen: Das Versäumnis genügt (`ohneVerschulden`), oder es braucht zusätzlich ein Verschulden (`mitVerschulden`). Das Modell entscheidet nicht, welche gilt. -/
inductive Verschuldenslesart where
  /-- Das Versäumnis genügt, ein Verschulden wird nicht geprüft. -/
  | ohneVerschulden
  /-- Zum Versäumnis muss ein Verschulden kommen. -/
  | mitVerschulden
  deriving DecidableEq, Repr

/-- Der Grund einer Ersatzpflicht unter der gewählten Lesart: ohne Verschuldenserfordernis der Grund allein, sonst der Grund und das Verschulden (Kleene-„und“). -/
def mitLesart (l : Verschuldenslesart) (grund verschulden : Wertung) : Wertung :=
  match l with
  | .ohneVerschulden => grund
  | .mitVerschulden => Wertung.und grund verschulden

/-- Die Ersatzpflicht dem Grunde nach: ohne entstandenen Schaden besteht sie nach dieser Vorschrift nicht (`nein`; andere Anspruchsgrundlagen bleiben unberührt), sonst folgt sie dem Grund unter der Lesart zum Verschulden. -/
def haftungDemGrunde (grund : Wertung) (schaden : Bool) (l : Verschuldenslesart) (verschulden : Wertung) : Wertung :=
  if schaden then mitLesart l grund verschulden else .nein

/-- Ohne Verschuldenserfordernis ist die Wertung zum Verschulden ohne Wirkung. -/
theorem ohne_verschulden_unabhaengig (g v v' : Wertung) :
    mitLesart .ohneVerschulden g v = mitLesart .ohneVerschulden g v' := rfl

/-- Die Lesarten gehen auseinander: Steht der Grund fest und das Verschulden nicht, ist die Ersatzpflicht in der ersten Lesart `ja`, in der zweiten `nein`. -/
theorem lesarten_gehen_auseinander :
    mitLesart .ohneVerschulden .ja .nein = .ja ∧ mitLesart .mitVerschulden .ja .nein = .nein ∧
    mitLesart .mitVerschulden .ja .offen = .offen := by decide

/-! ## § 416: Lagerhalter -/

/-- § 416: Lagerhalter ist, wer die Lagerung und Aufbewahrung von Gütern übernimmt: beides zusammen `ja`, keines von beiden `nein`; übernimmt jemand nur eines von beiden, sagt der Wortlaut („Lagerung und Aufbewahrung“) nicht, ob das genügt (`offen`).
    @key p416/t1 -/
def istLagerhalter (uebernimmtLagerung uebernimmtAufbewahrung : Bool) : Wertung :=
  if uebernimmtLagerung && uebernimmtAufbewahrung then .ja
  else if uebernimmtLagerung || uebernimmtAufbewahrung then .offen
  else .nein

theorem lagerhalter_beispiele :
    istLagerhalter true true = .ja ∧ istLagerhalter true false = .offen ∧ istLagerhalter false true = .offen ∧
    istLagerhalter false false = .nein := by decide

/-! ## § 417: Rechte und Pflichten -/

/-- Worauf sich die Rechte und Pflichten des Lagerhalters beziehen. -/
inductive Gegenstand where
  /-- Die Empfangnahme des Gutes. -/
  | empfangnahme
  /-- Die Aufbewahrung des Gutes. -/
  | aufbewahrung
  /-- Die Versicherung des Gutes. -/
  | versicherung
  /-- Ein anderes Recht oder eine andere Pflicht des Lagerhalters. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 417 Abs 1: Auf die Rechte und Pflichten des Lagerhalters in Ansehung der Empfangnahme, Aufbewahrung und Versicherung des Gutes finden die für den Kommissionär geltenden Vorschriften Anwendung (`ja`); für andere Rechte und Pflichten sagt der Verweis nichts (`offen`).
    @key p417/abs1 -/
def kommissionsvorschriftenAnwendbar : Gegenstand → Wertung
  | .sonstiges => .offen
  | _ => .ja

/-- § 417 Abs 1: Ist die Vorschrift eine der §§ 388 bis 390, auf die verwiesen wird? -/
def verwieseneVorschrift (paragraph : Nat) : Bool := decide (388 ≤ paragraph ∧ paragraph ≤ 390)

theorem verweis_beispiele :
    kommissionsvorschriftenAnwendbar .empfangnahme = .ja ∧ kommissionsvorschriftenAnwendbar .aufbewahrung = .ja ∧
    kommissionsvorschriftenAnwendbar .versicherung = .ja ∧ kommissionsvorschriftenAnwendbar .sonstiges = .offen ∧
    verwieseneVorschrift 387 = false ∧ verwieseneVorschrift 388 = true ∧ verwieseneVorschrift 390 = true ∧
    verwieseneVorschrift 391 = false := by decide

/-- § 417 Abs 2 Satz 1: Treten Veränderungen an dem Gute ein, welche dessen Entwertung befürchten lassen, hat der Lagerhalter den Einlagerer unverzüglich zu benachrichtigen: ohne Veränderung besteht die Pflicht nicht (`nein`), mit Veränderung folgt sie der Wertung, ob eine Entwertung zu befürchten ist.
    @key p417/abs2/satz1 -/
def benachrichtigungspflicht (veraenderungEingetreten : Bool) (entwertungBefuerchtet : Wertung) : Wertung :=
  if veraenderungEingetreten then entwertungBefuerchtet else .nein

/-- § 417 Abs 2 Satz 2 (Voraussetzung „versäumt er dies“): Die Pflicht besteht und der Einlagerer wurde nicht unverzüglich benachrichtigt.
    @key p417/abs2/satz2 -/
def benachrichtigungVersaeumt (veraenderungEingetreten : Bool) (entwertungBefuerchtet benachrichtigtUnverzueglich : Wertung) : Wertung :=
  Wertung.und (benachrichtigungspflicht veraenderungEingetreten entwertungBefuerchtet) (Wertung.nicht benachrichtigtUnverzueglich)

/-- § 417 Abs 2 Satz 2: Der Lagerhalter hat den daraus entstehenden Schaden zu ersetzen: dem Grunde nach, unter der gewählten Lesart zum Verschulden (der Text nennt es nicht); ohne einen aus dem Versäumnis entstandenen Schaden `nein`.
    @key p417/abs2/satz2 -/
def schadenersatzpflichtig (veraenderungEingetreten : Bool) (entwertungBefuerchtet benachrichtigtUnverzueglich : Wertung)
    (schadenAusDemVersaeumnis : Bool) (l : Verschuldenslesart) (verschuldenDesLagerhalters : Wertung) : Wertung :=
  haftungDemGrunde (benachrichtigungVersaeumt veraenderungEingetreten entwertungBefuerchtet benachrichtigtUnverzueglich) schadenAusDemVersaeumnis l verschuldenDesLagerhalters

theorem benachrichtigung_beispiele :
    benachrichtigungspflicht false .ja = .nein ∧ benachrichtigungspflicht true .ja = .ja ∧ benachrichtigungspflicht true .nein = .nein ∧
    benachrichtigungspflicht true .offen = .offen ∧
    benachrichtigungVersaeumt true .ja .nein = .ja ∧ benachrichtigungVersaeumt true .ja .ja = .nein ∧
    benachrichtigungVersaeumt true .ja .offen = .offen ∧ benachrichtigungVersaeumt false .ja .nein = .nein := by decide

/-- Beispiel: Veränderung, Entwertung zu befürchten, nicht unverzüglich benachrichtigt, Schaden entstanden: in der Lesart ohne Verschulden `ja`; fehlt das Verschulden, in der Lesart mit Verschulden `nein`; ist es offen, `offen`; ohne Schaden `nein` in beiden Lesarten. -/
theorem ersatz_lesarten :
    schadenersatzpflichtig true .ja .nein true .ohneVerschulden .nein = .ja ∧
    schadenersatzpflichtig true .ja .nein true .mitVerschulden .nein = .nein ∧
    schadenersatzpflichtig true .ja .nein true .mitVerschulden .offen = .offen ∧
    schadenersatzpflichtig true .ja .nein true .mitVerschulden .ja = .ja ∧
    schadenersatzpflichtig true .ja .nein false .ohneVerschulden .ja = .nein ∧
    schadenersatzpflichtig true .ja .ja true .ohneVerschulden .ja = .nein := by decide

/-! ## § 418: Besichtigung während der Geschäftszeit -/

/-- Was der Einlagerer vom Lagerhalter gestattet haben will. -/
inductive Handlung where
  /-- Die Besichtigung des Gutes. -/
  | besichtigung
  /-- Die Entnahme von Proben. -/
  | probenentnahme
  /-- Eine zur Erhaltung des Gutes behauptete Handlung. -/
  | erhaltung
  deriving DecidableEq, Repr

/-- § 418: Der Lagerhalter hat dem Einlagerer die Besichtigung, die Entnahme von Proben und die zur Erhaltung des Gutes notwendigen Handlungen während der Geschäftsstunden zu gestatten: Besichtigung und Probenentnahme `ja`, eine Erhaltungshandlung nur, wenn sie notwendig ist; außerhalb der Geschäftsstunden sagt § 418 nichts (`offen`).
    @key p418/t1 -/
def gestattungspflichtig (h : Handlung) (notwendig : Wertung) (waehrendGeschaeftsstunden : Bool) : Wertung :=
  if waehrendGeschaeftsstunden then
    match h with
    | .erhaltung => (match notwendig with | .ja => .ja | _ => .offen)
    | _ => .ja
  else .offen

theorem gestattung_beispiele :
    gestattungspflichtig .besichtigung .offen true = .ja ∧ gestattungspflichtig .probenentnahme .nein true = .ja ∧
    gestattungspflichtig .erhaltung .ja true = .ja ∧ gestattungspflichtig .erhaltung .nein true = .offen ∧
    gestattungspflichtig .erhaltung .offen true = .offen := by decide

/-- Außerhalb der Geschäftsstunden ist die Gestattung nicht geregelt, für jede Handlung und jede Wertung zur Notwendigkeit. -/
theorem gestattung_ausserhalb_offen (h : Handlung) (n : Wertung) : gestattungspflichtig h n false = .offen := by
  cases h <;> rfl

/-- Die Notwendigkeit spielt nur bei der Erhaltungshandlung eine Rolle. -/
theorem notwendigkeit_nur_bei_erhaltung (n n' : Wertung) :
    gestattungspflichtig .besichtigung n true = gestattungspflichtig .besichtigung n' true ∧
    gestattungspflichtig .probenentnahme n true = gestattungspflichtig .probenentnahme n' true := ⟨rfl, rfl⟩

/-! ## § 419: Sammellagerung -/

/-- § 419 Abs 1: Der Lagerhalter ist zur Vermischung vertretbarer Sachen mit anderen Sachen von gleicher Art und Güte „nur“ befugt, wenn ihm dies ausdrücklich gestattet ist: ohne ausdrückliche Gestattung `nein`; mit Gestattung `offen` (die Gestattung ist notwendig, nach dem Wortlaut nicht ausdrücklich hinreichend); sind die Sachen nicht vertretbar, regelt Abs 1 nichts (`offen`).
    @key p419/abs1 -/
def vermischungBefugt (vertretbareSachen ausdruecklichGestattet : Bool) : Wertung :=
  if vertretbareSachen then (if ausdruecklichGestattet then .offen else .nein) else .offen

theorem vermischung_beispiele :
    vermischungBefugt true false = .nein ∧ vermischungBefugt true true = .offen ∧ vermischungBefugt false false = .offen ∧
    vermischungBefugt false true = .offen := by decide

/-- § 419 Abs 2 (erster Halbsatz): Der Lagerhalter erwirbt auch bei zulässiger Vermischung nicht das Eigentum des Gutes (`nein`); bei einer Vermischung ohne Befugnis sagt der Text nichts (`offen`).
    @key p419/abs2 -/
def erwirbtEigentum (befugteVermischung : Bool) : Wertung := if befugteVermischung then .nein else .offen

/-- § 419 Abs 2 (zweiter Halbsatz): Aus dem durch die Vermischung entstandenen Gesamtvorrat kann der Lagerhalter jedem Einlagerer den ihm gebührenden Anteil ausliefern, ohne dass er der Genehmigung der übrigen Beteiligten bedarf: bei zulässiger Vermischung für eine Menge bis zum gebührenden Anteil (einschließlich) `ja`, für mehr sagt der Text nichts (`offen`).
    @key p419/abs2 -/
def anteilAuslieferbarOhneGenehmigung (befugteVermischung : Bool) (menge gebuehrenderAnteil : Nat) : Wertung :=
  if befugteVermischung && decide (menge ≤ gebuehrenderAnteil) then .ja else .offen

theorem eigentum_beispiele :
    erwirbtEigentum true = .nein ∧ erwirbtEigentum false = .offen ∧
    anteilAuslieferbarOhneGenehmigung true 40 40 = .ja ∧ anteilAuslieferbarOhneGenehmigung true 41 40 = .offen ∧
    anteilAuslieferbarOhneGenehmigung true 39 40 = .ja ∧ anteilAuslieferbarOhneGenehmigung false 40 40 = .offen := by decide

/-- Grenzfall der Auslieferung: bei zulässiger Vermischung genau am gebührenden Anteil `ja`, ein Stück mehr `offen`. -/
theorem auslieferung_grenzfall (anteil : Nat) :
    anteilAuslieferbarOhneGenehmigung true anteil anteil = .ja ∧ anteilAuslieferbarOhneGenehmigung true (anteil + 1) anteil = .offen := by
  simp [anteilAuslieferbarOhneGenehmigung]

/-- § 419 Abs 3: Ist das Gut in der Art hinterlegt, dass das Eigentum auf den Lagerhalter übergehen und dieser verpflichtet sein soll, Sachen von gleicher Art, Güte und Menge zurückzugewähren, finden die Vorschriften dieses Abschnitts keine Anwendung (`nein`); sonst folgt daraus nichts (`offen`, es gelten die übrigen Voraussetzungen, etwa § 416).
    @key p419/abs3 -/
def abschnittGilt (eigentumGehtUeber rueckgewaehrGleicherArtGueteMenge : Bool) : Wertung :=
  if eigentumGehtUeber && rueckgewaehrGleicherArtGueteMenge then .nein else .offen

theorem abschnitt_beispiele :
    abschnittGilt true true = .nein ∧ abschnittGilt true false = .offen ∧ abschnittGilt false true = .offen ∧
    abschnittGilt false false = .offen := by decide

/-! ## § 420: Lagerkosten -/

/-- § 420 Abs 1 („bedungene oder ortsübliche Lagergeld“): Das bedungene Lagergeld, sonst das ortsübliche (der Vertrag geht vor); gibt es keines von beiden, `none`.
    @key p420/abs1 -/
def lagergeldAnspruch (bedungen ortsueblich : Option Nat) : Option Nat :=
  match bedungen with
  | some b => some b
  | none => ortsueblich

/-- Die Aufwendungen des Lagerhalters in Cent: Auslagen für Fracht und Zölle und die sonst für das Gut gemachten. -/
structure Aufwendungen where
  /-- Die Auslagen für Fracht und Zölle. -/
  frachtUndZoelle : Nat
  /-- Die sonst für das Gut gemachten Aufwendungen. -/
  sonstige : Nat
  deriving DecidableEq, Repr

/-- Die beiden Lesarten zu „soweit er sie den Umständen nach für erforderlich halten durfte“: Die Einschränkung gilt nur für die sonstigen Aufwendungen, oder auch für die Auslagen für Fracht und Zölle. -/
inductive Reichweite where
  /-- Nur die sonst gemachten Aufwendungen müssen erforderlich sein. -/
  | nurSonstige
  /-- Auch die Auslagen für Fracht und Zölle müssen erforderlich sein. -/
  | auchFrachtUndZoelle
  deriving DecidableEq, Repr

/-- Der erstattbare Teil eines Betrags, soweit der Lagerhalter ihn für erforderlich halten durfte: ganz (`ja`), nichts (`nein`), unbestimmt (`offen`: `none`). -/
def soweitErforderlich (erforderlich : Wertung) (betrag : Nat) : Option Nat :=
  match erforderlich with
  | .ja => some betrag
  | .nein => some 0
  | .offen => none

/-- § 420 Abs 1: Der Lagerhalter hat Anspruch auf Erstattung der Auslagen für Fracht und Zölle und der sonst für das Gut gemachten Aufwendungen, soweit er sie den Umständen nach für erforderlich halten durfte; unter der Lesart `nurSonstige` gilt die Einschränkung nur für die sonstigen Aufwendungen. Ist die Erforderlichkeit offen, ist der Betrag nicht bestimmt (`none`).
    @key p420/abs1 -/
def aufwendungsersatz (r : Reichweite) (a : Aufwendungen) (erforderlichGehalten : Wertung) : Option Nat := do
  let sonst ← soweitErforderlich erforderlichGehalten a.sonstige
  let fracht ← (match r with
    | .nurSonstige => some a.frachtUndZoelle
    | .auchFrachtUndZoelle => soweitErforderlich erforderlichGehalten a.frachtUndZoelle)
  pure (fracht + sonst)

theorem erstattung_beispiele :
    lagergeldAnspruch (some 300) (some 250) = some 300 ∧ lagergeldAnspruch none (some 250) = some 250 ∧
    lagergeldAnspruch none none = none ∧
    aufwendungsersatz .nurSonstige ⟨100, 50⟩ .nein = some 100 ∧ aufwendungsersatz .auchFrachtUndZoelle ⟨100, 50⟩ .nein = some 0 ∧
    aufwendungsersatz .nurSonstige ⟨100, 50⟩ .ja = some 150 ∧ aufwendungsersatz .auchFrachtUndZoelle ⟨100, 50⟩ .ja = some 150 ∧
    aufwendungsersatz .nurSonstige ⟨100, 50⟩ .offen = none ∧ aufwendungsersatz .auchFrachtUndZoelle ⟨100, 50⟩ .offen = none := by decide

/-- Die Lesarten der Reichweite unterscheiden sich genau bei verneinter Erforderlichkeit und Auslagen für Fracht und Zölle. -/
theorem lesarten_reichweite_unterscheiden :
    aufwendungsersatz .nurSonstige ⟨100, 50⟩ .nein ≠ aufwendungsersatz .auchFrachtUndZoelle ⟨100, 50⟩ .nein := by decide

/-- § 420 Abs 2 Satz 1: Von den dem Lagerhalter zukommenden Beträgen (Lagerkosten) sind die baren Auslagen sofort zu erstatten: fällig mit ihrer Entstehung (der Text sagt „sofort“, nicht ab wann; das Modell nimmt den Tag, an dem der Lagerhalter sie macht): vor dem Entstehungstag `nein`, ab ihm `ja`.
    @key p420/abs2/satz1 -/
def barAuslagenFaellig (entstandenAm tag : Datum) : Wertung := Wertung.ofBool (Datum.le entstandenAm tag)

/-- Das rechnerische Ende der `k`-ten Dreimonatsfrist seit der Einlieferung: `3 * k` Monate nach dem Einlieferungstag (§ 902 Abs 2 ABGB, Klemmregel). -/
def dreimonatsEnde (einlieferung : Datum) (k : Nat) : Datum := Datum.plusMonate einlieferung (3 * k)

/-- Das Ende eines Zeitraums bis zur Fälligkeit nach der Fristfunktion `f` aus `Grundlagen.Fristende`, Voreinstellung `Fristfunktion.zeitablauf`: nur der Zeitablauf hat die Rechtsfolge, niemand muss vor dem Ende handeln (Art 5 EuFrÜb: Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“; Erläuternder Bericht zum EuFrÜb, Nr 9 bis 11 und Nr 30; OGH 10 ObS 90/20p Rn 17 zum Zweck der Verschiebung; keine Entscheidung zu §§ 420, 422 UGB, siehe Dateikopf), also kein Rücken auf den nächsten Werktag. Mit `Fristfunktion.zivilrecht` rückt ein Ende an einem freien Tag (Art 5 EuFrÜb, Karfreitag offen); das ist nur die Vergleichsrechnung, nicht die Annahme des Modells. -/
def zeitraumEnde (rechnerisch : Datum) (f : Fristfunktion := Fristfunktion.zeitablauf) : Ende :=
  f.ende (argKalender .offen) rechnerisch.toTag

/-- Ist der Zeitraum, der am rechnerischen Tag endet, am `tag` abgelaufen? `nein` bis zum Ende einschließlich, `ja` danach, bei offenem Karfreitag (nur mit einer Fristfunktion, die verschiebt) dazwischen `offen`. -/
def zeitraumAbgelaufen (rechnerisch tag : Datum) (f : Fristfunktion := Fristfunktion.zeitablauf) : Wertung :=
  Wertung.nicht ((zeitraumEnde rechnerisch f).rechtzeitig tag.toTag)

/-- § 420 Abs 2 Satz 2: Die sonstigen Lagerkosten des `k`-ten Zeitraums sind nach dem Ablauf von je drei Monaten seit der Einlieferung zu erstatten, oder, wenn das Gut in der Zwischenzeit zurückgenommen wird, bei der Rücknahme (ab dem Rücknahmetag fällig). „In der Zwischenzeit“ heißt: Der Zeitraum ist am Rücknahmetag noch nicht abgelaufen (`zeitraumAbgelaufen`), auch am letzten Tag des Zeitraums nicht; ist das wegen des offenen Karfreitags offen, ist die Fälligkeit vor dem Rücknahmetag `nein`, ab ihm `ja`, dazwischen `offen`.
    @key p420/abs2/satz2 -/
def sonstigeKostenFaellig (einlieferung : Datum) (k : Nat) (rueckgenommenAm : Option Datum) (tag : Datum) (f : Fristfunktion := Fristfunktion.zeitablauf) : Wertung :=
  let ende := dreimonatsEnde einlieferung k
  match rueckgenommenAm with
  | some rueck =>
    (match zeitraumAbgelaufen ende rueck f with
      | .nein => Wertung.ofBool (Datum.le rueck tag)
      | .ja => zeitraumAbgelaufen ende tag f
      | .offen =>
        if Datum.le rueck tag then .ja
        else (match zeitraumAbgelaufen ende tag f with | .nein => .nein | _ => .offen))
  | none => zeitraumAbgelaufen ende tag f

/-- Beispiel: Einlieferung am Freitag, 15. 1. 2027; erste Dreimonatsfrist endet am Donnerstag, 15. 4. 2027: am Ende selbst noch nicht fällig, am Tag danach fällig; bei Rücknahme am 10. 3. 2027 ab diesem Tag fällig; bei Rücknahme am letzten Tag der Frist (15. 4.) ist sie noch in der Zwischenzeit erfolgt, die Kosten sind schon an diesem Tag fällig (Grenze beidseitig: bei Rücknahme am 16. 4. und Stichtag 15. 4. nicht). -/
theorem faelligkeit_beispiele :
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 none ⟨2027, 4, 15⟩ = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 none ⟨2027, 4, 16⟩ = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 9⟩ = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 3, 10⟩) ⟨2027, 3, 10⟩ = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 4, 14⟩) ⟨2027, 4, 13⟩ = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 4, 14⟩) ⟨2027, 4, 14⟩ = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 4, 15⟩) ⟨2027, 4, 14⟩ = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 4, 15⟩) ⟨2027, 4, 15⟩ = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 4, 16⟩) ⟨2027, 4, 15⟩ = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 4, 16⟩) ⟨2027, 4, 16⟩ = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 1 (some ⟨2027, 5, 2⟩) ⟨2027, 4, 16⟩ = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 2 none ⟨2027, 7, 15⟩ = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 15⟩ 2 none ⟨2027, 7, 16⟩ = .ja ∧
    barAuslagenFaellig ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = .nein ∧ barAuslagenFaellig ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = .ja := by decide +kernel

/-- Beispiel (Ende an einem freien Tag, Zeitablauf ohne Verschiebung): Einlieferung am Sonntag, 17. 1. 2027; die Dreimonatsfrist endet rechnerisch am Samstag, 17. 4. 2027. Der Zeitraum rückt nicht (Voreinstellung `Fristfunktion.zeitablauf`): Am Samstag noch nicht fällig, ab Sonntag, 18. 4., fällig. Zum Vergleich nach `Fristfunktion.zivilrecht` (Art 5 EuFrÜb, wenn man die Regel für Handlungsfristen auch hier anwendete) rückt das Ende auf Montag, 19. 4.: bis Montag noch nicht fällig, ab Dienstag, 20. 4., fällig; bei Rücknahme am Montag, 19. 4., sind die Kosten noch in der Zwischenzeit mit der Rücknahme fällig, bei Rücknahme am 20. 4. erst ab diesem Tag. Ohne Verschiebung: Rücknahme am Sonntag, 18. 4. (der Zeitraum ist abgelaufen), keine Fälligkeit mit der Rücknahme, aber die Fälligkeit nach Ablauf besteht ab diesem Tag. -/
theorem faelligkeit_wochenende :
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 none ⟨2027, 4, 17⟩ = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 none ⟨2027, 4, 18⟩ = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 none ⟨2027, 4, 17⟩ Fristfunktion.zivilrecht = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 none ⟨2027, 4, 18⟩ Fristfunktion.zivilrecht = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 none ⟨2027, 4, 19⟩ Fristfunktion.zivilrecht = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 none ⟨2027, 4, 20⟩ Fristfunktion.zivilrecht = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 (some ⟨2027, 4, 19⟩) ⟨2027, 4, 19⟩ Fristfunktion.zivilrecht = .ja ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 (some ⟨2027, 4, 20⟩) ⟨2027, 4, 19⟩ Fristfunktion.zivilrecht = .nein ∧
    sonstigeKostenFaellig ⟨2027, 1, 17⟩ 1 (some ⟨2027, 4, 20⟩) ⟨2027, 4, 20⟩ Fristfunktion.zivilrecht = .ja := by decide +kernel

/-- Beispiel (Karfreitag, nur bei ausdrücklich gewählter Fristfunktion `Fristfunktion.zivilrecht`): Einlieferung am 26. 12. 2026; die Dreimonatsfrist endet rechnerisch am Karfreitag, 26. 3. 2027. Ob er als freier Tag gilt, ist offen (Issue #832): Am Karfreitag noch nicht fällig, vom Samstag bis Dienstag, 30. 3. (nach Ostermontag), `offen`, ab Mittwoch, 31. 3., fällig; bei Rücknahme am Samstag, 27. 3. (offen, ob in der Zwischenzeit) ist die Fälligkeit am Karfreitag `nein`, ab der Rücknahme `ja`, dazwischen `offen`. Mit der Voreinstellung `Fristfunktion.zeitablauf` ist ab Samstag, 27. 3., fällig. -/
theorem faelligkeit_karfreitag :
    sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 none ⟨2027, 3, 26⟩ Fristfunktion.zivilrecht = .nein ∧ sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 none ⟨2027, 3, 27⟩ Fristfunktion.zivilrecht = .offen ∧
    sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 none ⟨2027, 3, 30⟩ Fristfunktion.zivilrecht = .offen ∧ sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 none ⟨2027, 3, 31⟩ Fristfunktion.zivilrecht = .ja ∧
    sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 (some ⟨2027, 3, 29⟩) ⟨2027, 3, 26⟩ Fristfunktion.zivilrecht = .nein ∧
    sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 (some ⟨2027, 3, 29⟩) ⟨2027, 3, 27⟩ Fristfunktion.zivilrecht = .offen ∧
    sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 (some ⟨2027, 3, 29⟩) ⟨2027, 3, 29⟩ Fristfunktion.zivilrecht = .ja ∧
    sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 none ⟨2027, 3, 26⟩ = .nein ∧ sonstigeKostenFaellig ⟨2026, 12, 26⟩ 1 none ⟨2027, 3, 27⟩ = .ja := by decide +kernel

/-- § 420 Abs 2 Satz 2 (Teilrücknahme): Der zu berichtigende entsprechende Teil der Kosten nach einem Verhältnis `zaehler` zu `nenner` (Menge oder Wert; der Text bestimmt den Maßstab nicht, ihn wählt der Aufrufer).
    @key p420/abs2/satz2 -/
def entsprechenderTeil (kosten zaehler nenner : Nat) : Nat := kosten * zaehler / nenner

/-- § 420 Abs 2 Satz 2: Wird das Gut teilweise zurückgenommen, ist nur ein entsprechender Teil zu berichtigen (`some`), es sei denn, das auf dem Lager verbleibende Gut reicht zur Sicherung des Lagerhalters nicht aus (dann nicht auf den Teil beschränkt: `none`, ein Betrag steht im Text nicht; höchstens die gesamten Kosten); ist offen, ob die Sicherung ausreicht, ist es unbestimmt (`none`).
    @key p420/abs2/satz2 -/
def teilbetragZuBerichtigen (kosten zaehler nenner : Nat) (sicherungDurchVerbleibendesGutAusreichend : Wertung) : Option Nat :=
  match sicherungDurchVerbleibendesGutAusreichend with
  | .ja => some (entsprechenderTeil kosten zaehler nenner)
  | _ => none

theorem teilbetrag_beispiele :
    teilbetragZuBerichtigen 900 1 3 .ja = some 300 ∧ teilbetragZuBerichtigen 900 3 3 .ja = some 900 ∧
    teilbetragZuBerichtigen 900 1 3 .nein = none ∧ teilbetragZuBerichtigen 900 1 3 .offen = none ∧
    entsprechenderTeil 900 0 3 = 0 := by decide

/-- Der entsprechende Teil übersteigt die Kosten nie, wenn nicht mehr zurückgenommen wird als vorhanden war (`zaehler ≤ nenner`). -/
theorem teil_hoechstens_kosten (kosten zaehler nenner : Nat) (h : zaehler ≤ nenner) :
    entsprechenderTeil kosten zaehler nenner ≤ kosten := by
  unfold entsprechenderTeil
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm nenner kosten]
  exact Nat.mul_le_mul_left kosten h

/-! ## § 421: Gesetzliches Pfandrecht -/

/-- § 421: Der Lagerhalter hat wegen der Lagerkosten ein Pfandrecht an dem Gute, solange er es im Besitz hat, insbesondere mittels Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann (Besitzformel wie bei § 397): für die Lagerkosten mit Besitz oder Verfügung `ja`, ohne beides `nein`; für andere Forderungen sagt § 421 nichts (`offen`).
    @key p421/t1 -/
def pfandrechtWegenLagerkosten (imBesitz verfuegtMittelsPapier : Bool) (forderungSindLagerkosten : Bool) : Wertung :=
  if forderungSindLagerkosten then
    (if KommissionProvisionPfandrecht.besitzOderVerfuegungsmacht imBesitz verfuegtMittelsPapier then .ja else .nein)
  else .offen

theorem pfandrecht_beispiele :
    pfandrechtWegenLagerkosten true false true = .ja ∧ pfandrechtWegenLagerkosten false true true = .ja ∧
    pfandrechtWegenLagerkosten false false true = .nein ∧ pfandrechtWegenLagerkosten true true false = .offen := by decide

/-- Ohne Besitz und ohne Verfügung mittels Papier besteht das Pfandrecht wegen der Lagerkosten nicht. -/
theorem pfandrecht_ohne_besitz : pfandrechtWegenLagerkosten false false true = .nein := rfl

end AustrianLawLean.UGB.Lagergeschaeft
