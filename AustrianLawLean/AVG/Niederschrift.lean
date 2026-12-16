import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Niederschriften, Beweiskraft und Aktenvermerke (§§ 14, 15, 16 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 14 (`NOR40280796`), § 15 (`NOR12063002`), § 16 (`NOR40280797`).

Zitate:
* **§ 14 AVG:**
  * § 14 Abs 1 Satz 1: „Mündliche Anbringen von Beteiligten sind erforderlichenfalls ihrem wesentlichen Inhalt nach in einer Niederschrift festzuhalten.“
  * § 14 Abs 1 Satz 2: „Niederschriften über Verhandlungen (Verhandlungsschriften) sind derart abzufassen, daß bei Weglassung alles nicht zur Sache Gehörigen der Verlauf und Inhalt der Verhandlung richtig und verständlich wiedergegeben wird.“
  * § 14 Abs 2 Satz 1: „Jede Niederschrift hat außerdem zu enthalten:“
  * § 14 Abs 2 Z 1: „Ort, Zeit und Gegenstand der Amtshandlung und, wenn schon frühere darauf bezügliche Amtshandlungen vorliegen, erforderlichenfalls eine kurze Darstellung des Standes der Sache;“
  * § 14 Abs 2 Z 2 Satz 1: „die Bezeichnung der Behörde und die Namen des Leiters der Amtshandlung und der sonst mitwirkenden amtlichen Organe, der anwesenden Beteiligten und ihrer Vertreter sowie der etwa vernommenen Zeugen und Sachverständigen.“
  * § 14 Abs 3 Satz 1: „Die Niederschrift ist den vernommenen oder sonst beigezogenen Personen, wenn sie nicht darauf verzichten, zur Durchsicht vorzulegen oder vorzulesen; wenn ein Schallträger verwendet (Abs. 7) oder die Niederschrift elektronisch erstellt wird, kann ihr Inhalt auch auf andere Weise wiedergegeben werden.“
  * § 14 Abs 3 Satz 2: „Der Leiter der Amtshandlung kann auch ohne Verzicht von einer Wiedergabe absehen; die beigezogenen Personen können diesfalls bis zum Schluß der Amtshandlung die Zustellung einer Ausfertigung verlangen und binnen zwei Wochen ab Zustellung Einwendungen wegen behaupteter Unvollständigkeit oder Unrichtigkeit der Niederschrift erheben.“
  * § 14 Abs 4 Satz 1: „In dem einmal Niedergeschriebenen darf nichts Erhebliches ausgelöscht, zugesetzt oder verändert werden.“
  * § 14 Abs 4 Satz 2: „Durchgestrichene Stellen sollen noch lesbar bleiben.“
  * § 14 Abs 4 Satz 3: „Erhebliche Zusätze oder Einwendungen der beigezogenen Personen wegen behaupteter Unvollständigkeit oder Unrichtigkeit der Niederschrift sind in einen Nachtrag aufzunehmen und gesondert zu unterfertigen.“
  * § 14 Abs 5 Satz 1: „Die Niederschrift ist vom Leiter der Amtshandlung und den beigezogenen Personen zu unterschreiben; bei Amtshandlungen, denen mehr als drei Beteiligte beigezogen wurden, genügt es jedoch, wenn die Niederschrift von der Partei, die den verfahrenseinleitenden Antrag gestellt hat, und zwei weiteren Beteiligten, in Abwesenheit dieser Partei von mindestens drei Beteiligten, sowie von den sonstigen beigezogenen Personen unterschrieben wird.“
  * § 14 Abs 5 Satz 2: „Kann dem nicht entsprochen werden, so sind die dafür maßgeblichen Gründe in der Niederschrift festzuhalten.“
  * § 14 Abs 5 Satz 3: „Wird die Niederschrift elektronisch erstellt, so kann an die Stelle der Unterschriften des Leiters der Amtshandlung und der beigezogenen Personen ein Verfahren zum Nachweis der Identität (§ 2 Z 1 des E-Government-Gesetzes – E-GovG, BGBl. I Nr. 10/2004) des Leiters der Amtshandlung und der Authentizität (§ 2 Z 5 E-GovG) der Niederschrift treten.“
  * § 14 Abs 6: „Den beigezogenen Personen ist auf Verlangen eine Ausfertigung der Niederschrift auszufolgen oder zuzustellen.“
  * § 14 Abs 7 Satz 1: „Die Niederschrift oder Teile davon können unter Verwendung eines Schallträgers oder in Kurzschrift aufgenommen werden.“
  * § 14 Abs 7 Satz 2: „Die Angaben gemäß Abs. 2, die Feststellung, daß für die übrigen Teile der Niederschrift ein Schallträger verwendet wird, und die Tatsache der Verkündung eines mündlichen Bescheides sind in Vollschrift festzuhalten.“
  * § 14 Abs 7 Satz 3: „Die Aufzeichnung und die in Kurzschrift aufgenommenen Teile der Niederschrift sind unverzüglich in Vollschrift zu übertragen.“
  * § 14 Abs 7 Satz 4: „Die beigezogenen Personen können bis zum Schluß der Amtshandlung die Zustellung einer Ausfertigung der Übertragung verlangen und binnen zwei Wochen ab Zustellung Einwendungen wegen behaupteter Unvollständigkeit oder Unrichtigkeit der Übertragung erheben.“
  * § 14 Abs 7 Satz 5: „Wird eine solche Zustellung beantragt, so darf die Aufzeichnung frühestens einen Monat nach Ablauf der Einwendungsfrist, ansonsten frühestens einen Monat nach erfolgter Übertragung gelöscht werden.“
* **§ 15 AVG:**
  * § 15 Satz 1: „Soweit nicht Einwendungen erhoben wurden, liefert eine gemäß § 14 aufgenommene Niederschrift über den Verlauf und den Gegenstand der betreffenden Amtshandlung vollen Beweis.“
  * § 15 Satz 2: „Der Gegenbeweis der Unrichtigkeit des bezeugten Vorganges bleibt zulässig.“
* **§ 16 AVG:**
  * § 16 Abs 1: „Amtliche Wahrnehmungen, mündliche oder telefonische Anbringen oder sonstige Mitteilungen an die Behörde, mündliche oder telefonische Belehrungen, Aufforderungen, Anordnungen und sonstige Äußerungen, schließlich Umstände, die nur für den inneren Dienst der Behörde in Betracht kommen, sind, wenn nicht anderes bestimmt ist und kein Anlass zur Aufnahme einer Niederschrift besteht, erforderlichenfalls in einem Aktenvermerk kurz festzuhalten.“
  * § 16 Abs 2: „Der Aktenvermerk ist vom Amtsorgan unter Beisetzung des Datums zu unterschreiben; wurde der Aktenvermerk elektronisch erstellt, kann an die Stelle dieser Unterschrift ein Verfahren zum Nachweis der Identität (§ 2 Z 1 E-GovG) des Amtsorgans und der Authentizität (§ 2 Z 5 E-GovG) des Aktenvermerks treten.“
  * § 16 Abs 3 Satz 1: „Bei Anbringen im elektronischen Verkehr über ein automatisiertes Dialogsystem und bei Rechtsbelehrungen gemäß § 13a hat die Behörde den gesamten Inhalt des elektronischen Verkehrs in einem Verfahren zum Nachweis der Authentizität (§ 2 Z 5 E-GovG) dieses Inhalts zu speichern.“
  * § 16 Abs 3 Satz 2: „Die gespeicherten Daten gelten als Aktenvermerk gemäß Abs. 2.“
  * § 16 Abs 3 Satz 3: „Das Anbringen und die gespeicherten Daten sind dem Einschreiter unverzüglich zu übermitteln oder im elektronischen Verkehr zugänglich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 14 (1 Treffer), § 15 (0), § 16 (1). VwGH: `ris.py judikatur "AVG §14" --gericht Vwgh --text` (192 Treffer) und
`"AVG §15"`, je die ersten zehn gelesen; zu § 16 beim VwGH nicht abgefragt (ein Rechtssatz aus der Abfrage zu § 14 betrifft ihn). VfGH: nicht abgefragt.
* § 14, OGH **RS0082354** (`ECLI:AT:OGH0002:1995:RS0082354`, 1Ob8/95; 1995-10-17): »Wird § 14 AVG nicht eingehalten, muß die Behörde - oder das beliehene Unternehmen - durch geeignete Ermittlungen von Amts wegen den Beweis für den Inhalt der Verhandlung aufnehmen.« Einordnung: Anwendung von § 14 (Beweis von Amts wegen, wenn die Niederschrift fehlt oder mangelhaft ist); im Modell `ersatzbeweis`.
* § 16, OGH **RS0049596** (`ECLI:AT:OGH0002:1993:RS0049596`, 14Os125/92; 1993-10-12): »Ein Aktenvermerk (§ 16 Abs 1 letzter Fall AVG) über Umstände, die (vorerst nur) für den inneren Dienst der Behörde in Betracht kommen, ist ein Amtsgeschäft in der Bedeutung des § 302 Abs 1 StGB, weil dies zur unmittelbaren Erfüllung der in den Bereich der Hoheitsverwaltung fallenden Vollzugsaufgaben (hier des Staatspolizeilichen Dienstes als Sicherheitsbehörde) und damit zum eigentlichen Gegenstand des Amtsbetriebes gehört und für die Erreichung der amtsspezifischen Vollzugsziele sachbezogen relevant ist. Nach § 16 Abs 2 AVG ist der Inhalt eines Amtsvermerks vom Amtsorgan durch Beisetzung von Datum und Unterschrift zu bestätigen. Daraus ergibt sich mit Eindeutigkeit, daß der Bestätigungsvermerk das Datum der Errichtung der Urkunde zu tragen hat, weil ein schriftliches Festhalten von Umständen erst durch Erfüllung dieser Formalvoraussetzungen zum beweiskräftigen Aktenvermerk wird, sein Inhalt sohin vor seiner Herstellung gar nicht bestätigt werden kann. Demzufolge liegt in der "bewußt falschen" Datierung des Aktenvermerks ein wissentlicher Befugnismißbrauch.« Einordnung: Strafrecht (Amtsgeschäft, Befugnismissbrauch); soweit die Entscheidung zu § 16 Abs 2 sagt, dass der Bestätigungsvermerk das Datum der Errichtung trägt, bestätigt sie das Merkmal `datum` der Form (`aktenvermerkFormerfuellt`).
* **VwGH Ra 2020/22/0144** (3. April 2024, ECLI:AT:VWGH:2024:RA2020220144.L03): »Ein Aktenvermerk im Sinn des § 16 AVG macht weder von vornherein Zeugeneinvernahmen entbehrlich, noch liefert er gemäß § 15 AVG "vollen Beweis" wie eine gemäß § 14 AVG aufgenommene Niederschrift« Im Modell: Ein Aktenvermerk hat nicht die Beweiskraft des § 15 (`beweiskraft` mit `gemaess14 = false`).
* **VwGH Ra 2024/02/0082** (23. April 2026, ECLI:AT:VWGH:2026:RA2024020082.L09): »Bei einem Unfallbericht handelt es sich nicht um eine Niederschrift nach § 14 Abs. 1 AVG, wenn er erst am nächsten Tag und nicht in Anwesenheit der befragten Fahrzeuglenker erstellt wurde« Ob eine Niederschrift „gemäß § 14“ aufgenommen ist, setzt im Modell der Aufrufer (`gemaess14`).
* **VwGH Ra 2020/05/0133** (2. September 2020, ECLI:AT:VWGH:2020:RA2020050133.L01): »Gemäß § 14 Abs. 6 AVG ist den beigezogenen Personen auf Verlangen eine Ausfertigung der Niederschrift auszufolgen oder zuzustellen.« Das ist der Wortlaut; die Entscheidung wendet ihn auf Verwaltungsgerichte an (§ 17 VwGVG 2014), im Modell `ausfertigungspflicht`.
* **VwGH Ra 2019/02/0245** (13. Februar 2020, ECLI:AT:VWGH:2020:RA2019020245.L01): »Wenn jemand ein Schriftstück unterschreibt, so ist davon auszugehen, dass er bzw. sie seinen Inhalt kennt und das Schriftstück vor Unterfertigung gelesen hat« Beweisregel zur Unterschrift unter einer Niederschrift; nicht modelliert.
* **VwGH Ra 2022/01/0297** (29. März 2023, ECLI:AT:VWGH:2023:RA2022010297.L15, Stammrechtssatz): »Bei schriftlich einzubringenden Anbringen sind die Behörden nicht verpflichtet, dementgegen mündlich erhobene Eingaben niederschriftlich aufzunehmen« Das ist die Grenze von Abs 1 Satz 1 (Niederschriftspflicht): `niederschriftsPflicht` mit `schriftformErforderlich = true` liefert `nichtVerpflichtet`.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **Niederschriftspflicht (`niederschriftsPflicht_beispiele`):** Ein mündliches Anbringen ist nur erforderlichenfalls festzuhalten, und nicht, wenn es schriftlich einzubringen wäre (VwGH Ra 2022/01/0297).
* **Fehlende Angaben (`fehlend_beispiele`):** Das Modell zählt auf, welche der neun Angaben des Abs 2 fehlen; sie ist leer genau dann, wenn nichts Erforderliches fehlt (`vollstaendig_gdw_keine_fehlt`).
* **Unterschriften (`unterschriften_beispiele`):** Bei bis zu drei Beteiligten müssen alle unterschreiben, bei mehr als drei der Antragsteller und zwei weitere (mindestens drei, wenn er abwesend ist); sonst sind die Gründe festzuhalten (Abs 5 Satz 2). Das elektronische Verfahren ersetzt die Unterschriften des Leiters und der beigezogenen Personen (Satz 3).
* **Einwendungsfrist (`einwendungen_grenzfaelle`):** Zwei Wochen ab Zustellung, mit Verschiebung nach § 33 Abs 2 AVG (`AVG.Fristen`).
* **Löschung der Aufzeichnung (`loeschung_grenzfaelle`):** Frühestens nach einem Monat, gerechnet ab Ablauf der Einwendungsfrist (bei beantragter Zustellung) oder ab der Übertragung.
* **Beweiskraft (`beweiskraft_beispiele`):** Volle Beweiskraft nur für eine Niederschrift gemäß § 14, soweit keine Einwendungen erhoben sind; der Gegenbeweis bleibt zulässig (`gegenbeweis_bei_voller_beweiskraft`). Für erhobene Einwendungen trifft Satz 1 keine Aussage (`einwendungen_nichtErfasst`).

**Annahmen:** Die Unterschriftenlage muss stimmig sein (die Zahl der Unterschriften übersteigt nicht die der Beteiligten; haben alle unterschrieben, so auch der anwesende Antragsteller); sonst ist das Ergebnis `eingabeUnstimmig`. Zeitpunkte sind Tage (`AVG.Fristen.Tag`); die Löschung „frühestens einen Monat nach“ ist so gelesen, dass die Monatsfrist nach § 32 Abs 2 AVG am Ende des Einwendungs- oder Übertragungstags beginnt und die Löschung ab dem Folgetag des Fristendes zulässig ist (eine andere Lesart, die den Fristendtag selbst zulässt, ist nicht belegt). Ob eine Änderung „erheblich“ ist, ob ein Anbringen zu protokollieren „erforderlich“ ist und der Anlass für eine Niederschrift sind Wertungen. Die Beteiligten sind als Zahl modelliert.

## Nicht modelliert

* Das Verhandlungsprotokoll im Einzelnen (§ 44 AVG, anderes Paket), die Beweiswürdigung bei erhobenen Einwendungen und die Beweisregel der Unterschrift (VwGH Ra 2019/02/0245).
* Die Darstellung des Standes der Sache bei früheren Amtshandlungen (§ 14 Abs 2 Z 1 zweiter Halbsatz) und die Namen der Beteiligten im Einzelnen: das Modell fragt nur, ob jede Angabe enthalten ist.
* @nicht-modelliert p14/abs1/satz2: Qualitätsmaßstab (richtig und verständlich unter Weglassung alles nicht zur Sache Gehörigen); er ist eine Wertung ohne Rechenschritt.
* @nicht-modelliert p14/abs2/z2/satz2: Anmerkung („Z 3 aufgehoben durch BGBl. I Nr. 5/2008“), keine Rechtsvorschrift.
* @nicht-modelliert p14/abs4/satz2: Sollvorschrift („Durchgestrichene Stellen sollen noch lesbar bleiben“) ohne Rechtsfolge, die das Modell berechnen könnte.
* @nicht-modelliert p14/abs7/satz6: Anmerkung („Abs. 8 aufgehoben durch BGBl. I Nr. 10/2004“), keine Rechtsvorschrift.
* @nicht-modelliert p16/abs1: Die Wahl zwischen Niederschrift und Aktenvermerk ist als `festhalten` modelliert; der Gegenstand des Aktenvermerks (Wahrnehmungen, Anbringen, Belehrungen, innere Dienstumstände) ist eine Aufzählung ohne eigene Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 16 AVG (Niederschrift, Beweiskraft, Aktenvermerk) | `vollstaendig_gdw_keine_fehlt`, `loeschung_grenzfaelle`, `gegenbeweis_bei_voller_beweiskraft`, `niederschriftsPflicht_monoton`

namespace AustrianLawLean.AVG.Niederschrift

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen fristEndeMonate kalender2026 tagNr)

/-- Eine Pflicht der Behörde, oder was das Gesetz dazu sagt. -/
inductive Pflicht where
  | verpflichtet
  /-- Das Gesetz sagt ausdrücklich oder durch die Rechtsprechung: nicht verpflichtet. -/
  | nichtVerpflichtet
  /-- Die Vorschrift sagt dazu nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Pflicht := Verfeinerbar.flach Pflicht.offen

/-! ## Niederschrift über mündliche Anbringen (§ 14 Abs 1 Satz 1) -/

/-- § 14 Abs 1 Satz 1 AVG: Mündliche Anbringen von Beteiligten sind erforderlichenfalls (`erforderlich`, Wertung) ihrem wesentlichen Inhalt nach in einer Niederschrift festzuhalten; nicht, wenn das Anbringen schriftlich
    einzubringen wäre (VwGH Ra 2022/01/0297, `schriftformErforderlich`).
    @key p14/abs1/satz1 -/
def niederschriftsPflicht (schriftformErforderlich : Bool) (erforderlich : Wertung) : Pflicht :=
  if schriftformErforderlich then .nichtVerpflichtet
  else
    match erforderlich with
    | .ja => .verpflichtet
    | .nein => .nichtVerpflichtet
    | .offen => .offen

/-- **Satz (§ 14 Abs 1 Satz 1, Grenzfälle):** Mündliche Anbringen werden erforderlichenfalls festgehalten; bei Schriftformerfordernis nie, auch wenn es sonst erforderlich wäre; bei offener Erforderlichkeit offen. -/
theorem niederschriftsPflicht_beispiele :
    niederschriftsPflicht false .ja = .verpflichtet ∧ niederschriftsPflicht false .nein = .nichtVerpflichtet ∧
    niederschriftsPflicht false .offen = .offen ∧ niederschriftsPflicht true .ja = .nichtVerpflichtet := by
  decide

/-- **Satz (Monotonie):** Wer die Erforderlichkeit entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem niederschriftsPflicht_monoton (s : Bool) : Monoton (niederschriftsPflicht s) := by
  intro a b h
  show niederschriftsPflicht s a = .offen ∨ niederschriftsPflicht s a = niederschriftsPflicht s b
  rcases h with rfl | rfl
  · cases s <;> simp [niederschriftsPflicht]
  · exact Or.inr rfl

/-! ## Inhalt der Niederschrift (§ 14 Abs 2) -/

/-- Die Angaben, die jede Niederschrift enthalten muss. -/
inductive Angabe where
  | ort
  | zeit
  | gegenstand
  | behoerde
  | leiter
  | organe
  | beteiligte
  | vertreter
  | zeugenSachverstaendige
  deriving DecidableEq, Repr

/-- Alle Angaben des Abs 2. -/
def alleAngaben : List Angabe :=
  [.ort, .zeit, .gegenstand, .behoerde, .leiter, .organe, .beteiligte, .vertreter, .zeugenSachverstaendige]

/-- **Satz (Abs 2):** Es sind neun Angaben. -/
theorem alleAngaben_laenge : alleAngaben.length = 9 := by
  decide

/-- § 14 Abs 2 AVG: Jede Niederschrift hat außerdem Ort, Zeit und Gegenstand (Z 1), die Bezeichnung der Behörde und die Namen des Leiters, der mitwirkenden Organe, der anwesenden Beteiligten und ihrer Vertreter sowie der
    vernommenen Zeugen und Sachverständigen zu enthalten (Z 2). `erforderlich a` sagt, ob die Angabe im Fall vorkommt (etwa gibt es keine Zeugen), `enthalten a`, ob sie in der Niederschrift steht. Ergebnis: die fehlenden Angaben.
    @key p14/abs2/satz1
    @key p14/abs2/z1
    @key p14/abs2/z2/satz1 -/
def fehlend (erforderlich enthalten : Angabe → Bool) : List Angabe :=
  alleAngaben.filter (fun a => erforderlich a && !enthalten a)

/-- **Satz (Abs 2):** Die Niederschrift ist vollständig genau dann, wenn keine erforderliche Angabe fehlt. -/
theorem vollstaendig_gdw_keine_fehlt (erforderlich enthalten : Angabe → Bool) :
    fehlend erforderlich enthalten = [] ↔ ∀ a, a ∈ alleAngaben → erforderlich a = true → enthalten a = true := by
  unfold fehlend
  rw [List.filter_eq_nil_iff]
  constructor
  · intro h a ha he
    have := h a ha
    cases hb : enthalten a
    · simp [he, hb] at this
    · rfl
  · intro h a ha
    cases he : erforderlich a
    · simp
    · simp [h a ha he]

/-- **Satz (Abs 2, Grenzfälle):** Es fehlt genau, was erforderlich ist und nicht enthalten: Zeugen sind nur dann zu nennen, wenn es welche gibt; Ort und Zeit immer. -/
theorem fehlend_beispiele :
    fehlend (fun _ => true) (fun _ => true) = [] ∧
    fehlend (fun _ => true) (fun a => a != .ort) = [.ort] ∧
    fehlend (fun a => a != .zeugenSachverstaendige) (fun _ => false) =
      [.ort, .zeit, .gegenstand, .behoerde, .leiter, .organe, .beteiligte, .vertreter] ∧
    fehlend (fun a => a != .zeugenSachverstaendige) (fun a => a == .ort) =
      [.zeit, .gegenstand, .behoerde, .leiter, .organe, .beteiligte, .vertreter] := by
  decide

/-! ## Vorlage, Einwendungen, Änderungen (§ 14 Abs 3, 4) -/

/-- Wie der Inhalt den beigezogenen Personen zur Kenntnis gebracht wird. -/
inductive Wiedergabe where
  /-- Satz 1: Vorlage zur Durchsicht oder Vorlesen. -/
  | vorlegenOderVorlesen
  /-- Satz 1 zweiter Halbsatz: Bei Schallträger oder elektronischer Erstellung kann der Inhalt auch auf andere Weise wiedergegeben werden. -/
  | vorlegenOderVorlesenAuchAnders
  /-- Satz 1: Die Personen verzichten. -/
  | verzicht
  /-- Satz 2: Der Leiter sieht ab; die Personen können die Zustellung einer Ausfertigung verlangen und Einwendungen erheben. -/
  | abgesehenMitZustellungsrecht
  deriving DecidableEq, Repr

/-- § 14 Abs 3 AVG: Die Niederschrift ist den beigezogenen Personen, wenn sie nicht verzichten, zur Durchsicht vorzulegen oder vorzulesen (bei Schallträger oder elektronischer Erstellung auch auf andere Weise); der Leiter kann auch ohne
    Verzicht von der Wiedergabe absehen.
    @key p14/abs3/satz1
    @key p14/abs3/satz2 -/
def wiedergabe (verzicht leiterSiehtAb schalltraegerOderElektronisch : Bool) : Wiedergabe :=
  if leiterSiehtAb then .abgesehenMitZustellungsrecht
  else if verzicht then .verzicht
  else if schalltraegerOderElektronisch then .vorlegenOderVorlesenAuchAnders
  else .vorlegenOderVorlesen

/-- **Satz (Abs 3, alle Ausgänge):** Ohne Verzicht und ohne Absehen wird vorgelegt; der Verzicht entfällt die Wiedergabe; das Absehen des Leiters schlägt den Verzicht und behält das Zustellungsrecht. -/
theorem wiedergabe_beispiele :
    wiedergabe false false false = .vorlegenOderVorlesen ∧ wiedergabe false false true = .vorlegenOderVorlesenAuchAnders ∧
    wiedergabe true false false = .verzicht ∧ wiedergabe false true false = .abgesehenMitZustellungsrecht ∧
    wiedergabe true true false = .abgesehenMitZustellungsrecht := by
  decide

/-- § 14 Abs 3 Satz 2 und Abs 7 Satz 4 AVG: Einwendungen wegen behaupteter Unvollständigkeit oder Unrichtigkeit sind binnen zwei Wochen ab Zustellung zu erheben; ob die Einwendung am Tag `einwendung` rechtzeitig war, wenn am Tag
    `zustellung` zugestellt wurde (Frist nach § 32 Abs 2 und § 33 Abs 2 AVG).
    @key p14/abs7/satz4 -/
def einwendungenRechtzeitig (k : Kalender) (zustellung einwendung : Tag) : Bool :=
  decide (einwendung ≤ fristEndeWochen k zustellung 2)

/-- **Satz (Frist, beidseitig):** Zugestellt am Freitag, dem 4. 12. 2026 (Tag `tagNr 2026 12 4`): rechtzeitig bis einschließlich Freitag, den 18. 12.; am 19. 12. (Samstag) nicht, auch wenn die Frist am Samstag nicht endet. -/
theorem einwendungen_grenzfaelle :
    einwendungenRechtzeitig kalender2026 (tagNr 2026 12 4) (tagNr 2026 12 18) = true ∧
    einwendungenRechtzeitig kalender2026 (tagNr 2026 12 4) (tagNr 2026 12 19) = false ∧
    einwendungenRechtzeitig kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) = true ∧
    einwendungenRechtzeitig kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) = false := by
  decide +kernel

/-- Was mit einer Änderung der Niederschrift ist. -/
inductive Aenderung where
  /-- Satz 1: Nichts Erhebliches darf ausgelöscht, zugesetzt oder verändert werden. -/
  | unzulaessig
  /-- Satz 1 sagt über Unerhebliches nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Aenderung := Verfeinerbar.flach Aenderung.offen

/-- § 14 Abs 4 Satz 1 AVG: In dem einmal Niedergeschriebenen darf nichts Erhebliches (`erheblich`, Wertung) ausgelöscht, zugesetzt oder verändert werden; über Unerhebliches sagt der Satz nichts.
    @key p14/abs4/satz1 -/
def textaenderung (erheblich : Wertung) : Aenderung :=
  match erheblich with
  | .ja => .unzulaessig
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **Satz (Abs 4 Satz 1, alle Ausgänge).** -/
theorem textaenderung_beispiele :
    textaenderung .ja = .unzulaessig ∧ textaenderung .nein = .nichtGeregelt ∧ textaenderung .offen = .offen := by
  decide

/-- § 14 Abs 4 Satz 3 AVG: Erhebliche Zusätze oder Einwendungen der beigezogenen Personen wegen behaupteter Unvollständigkeit oder Unrichtigkeit sind in einen Nachtrag aufzunehmen und gesondert zu unterfertigen.
    @key p14/abs4/satz3 -/
def nachtragErforderlich (erheblich : Wertung) : Pflicht :=
  match erheblich with
  | .ja => .verpflichtet
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **Satz (Abs 4 Satz 3, alle Ausgänge):** Unerhebliche Zusätze löst die Nachtragspflicht nicht aus, aber der Satz sagt auch nicht „verboten“. -/
theorem nachtrag_beispiele :
    nachtragErforderlich .ja = .verpflichtet ∧ nachtragErforderlich .nein = .nichtGeregelt ∧ nachtragErforderlich .offen = .offen := by
  decide

/-! ## Unterschriften (§ 14 Abs 5) -/

/-- Die Tatsachen zu den Unterschriften. Keine Voreinstellung. -/
structure Unterschriftenlage where
  /-- Zahl der beigezogenen Beteiligten. -/
  beteiligte : Nat
  /-- Zahl der Beteiligten, die unterschrieben haben (einschließlich des Antragstellers, wenn er unterschrieben hat). -/
  unterschrieben : Nat
  /-- Die Partei, die den verfahrenseinleitenden Antrag gestellt hat, war anwesend. -/
  antragstellerAnwesend : Bool
  /-- Sie hat unterschrieben. -/
  antragstellerUnterschrieben : Bool
  /-- Die sonstigen beigezogenen Personen haben alle unterschrieben. -/
  sonstigeUnterschrieben : Bool
  /-- Der Leiter der Amtshandlung hat unterschrieben. -/
  leiterUnterschrieben : Bool
  /-- Die Niederschrift wurde elektronisch erstellt. -/
  elektronischErstellt : Bool
  /-- Ein Verfahren zum Nachweis der Identität des Leiters und der Authentizität der Niederschrift ist verwendet. -/
  nachweisverfahren : Bool

/-- Ergebnis der Prüfung der Unterschriften. -/
inductive Unterschrift where
  /-- Die Eingabe ist unstimmig (mehr Unterschriften als Beteiligte, oder alle haben unterschrieben, aber der anwesende Antragsteller nicht): Das Modell entscheidet nicht. -/
  | eingabeUnstimmig
  | genuegt
  /-- Satz 2: Kann dem nicht entsprochen werden, sind die dafür maßgeblichen Gründe in der Niederschrift festzuhalten. -/
  | gruendeFestzuhalten
  deriving DecidableEq, Repr

/-- § 14 Abs 5 AVG: Unterschreiben müssen der Leiter und die beigezogenen Personen; bei mehr als drei Beteiligten genügen der Antragsteller und zwei weitere (in seiner Abwesenheit mindestens drei) und die
    sonstigen beigezogenen Personen; bei elektronischer Erstellung kann ein Nachweisverfahren an die Stelle der Unterschriften des Leiters und der beigezogenen Personen treten; sonst sind die Gründe festzuhalten.
    @key p14/abs5/satz1
    @key p14/abs5/satz2
    @key p14/abs5/satz3 -/
def unterschriften (l : Unterschriftenlage) : Unterschrift :=
  if l.beteiligte < l.unterschrieben || (l.antragstellerAnwesend && !l.antragstellerUnterschrieben && l.unterschrieben = l.beteiligte) ||
     (l.antragstellerUnterschrieben && l.unterschrieben = 0) then .eingabeUnstimmig else
  let beteiligteGenuegen : Bool :=
    if l.beteiligte ≤ 3 then decide (l.unterschrieben = l.beteiligte)
    else if l.antragstellerAnwesend then l.antragstellerUnterschrieben && decide (3 ≤ l.unterschrieben)
    else decide (3 ≤ l.unterschrieben)
  if (l.elektronischErstellt && l.nachweisverfahren) || (l.leiterUnterschrieben && beteiligteGenuegen && l.sonstigeUnterschrieben)
  then .genuegt else .gruendeFestzuhalten

/-- Eine Lage mit zwei Beteiligten, alle haben unterschrieben. -/
def unterschriftenBasis : Unterschriftenlage :=
  { beteiligte := 2, unterschrieben := 2, antragstellerAnwesend := true, antragstellerUnterschrieben := true, sonstigeUnterschrieben := true,
    leiterUnterschrieben := true, elektronischErstellt := false, nachweisverfahren := false }

/-- **Satz (Abs 5, beidseitig):** Bis drei Beteiligte müssen alle unterschreiben; bei vier genügen drei samt Antragsteller, nicht aber zwei; ohne den anwesenden Antragsteller reichen drei nicht; der abwesende Antragsteller wird durch drei andere ersetzt;
    ohne Leiter oder ohne die sonstigen beigezogenen Personen genügt es nicht; das Nachweisverfahren ersetzt die Unterschriften nur bei elektronischer Erstellung. -/
theorem unterschriften_beispiele :
    unterschriften unterschriftenBasis = .genuegt ∧
    unterschriften { unterschriftenBasis with unterschrieben := 1 } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with beteiligte := 3, unterschrieben := 3 } = .genuegt ∧
    unterschriften { unterschriftenBasis with beteiligte := 4, unterschrieben := 3 } = .genuegt ∧
    unterschriften { unterschriftenBasis with beteiligte := 4, unterschrieben := 2 } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with beteiligte := 4, unterschrieben := 3, antragstellerUnterschrieben := false } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with beteiligte := 4, unterschrieben := 3, antragstellerAnwesend := false, antragstellerUnterschrieben := false } = .genuegt ∧
    unterschriften { unterschriftenBasis with beteiligte := 4, unterschrieben := 2, antragstellerAnwesend := false, antragstellerUnterschrieben := false } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with leiterUnterschrieben := false } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with sonstigeUnterschrieben := false } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with leiterUnterschrieben := false, elektronischErstellt := true, nachweisverfahren := true } = .genuegt ∧
    unterschriften { unterschriftenBasis with leiterUnterschrieben := false, elektronischErstellt := false, nachweisverfahren := true } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with leiterUnterschrieben := false, elektronischErstellt := true, nachweisverfahren := false } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with leiterUnterschrieben := false, nachweisverfahren := true } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with leiterUnterschrieben := false, elektronischErstellt := true } = .gruendeFestzuhalten ∧
    unterschriften { unterschriftenBasis with beteiligte := 3, unterschrieben := 4 } = .eingabeUnstimmig ∧
    unterschriften { unterschriftenBasis with beteiligte := 3, unterschrieben := 3, antragstellerUnterschrieben := false } = .eingabeUnstimmig := by
  decide

/-! ## Ausfertigung, Schallträger und Kurzschrift (§ 14 Abs 6, 7) -/

/-- § 14 Abs 6 AVG: Den beigezogenen Personen ist auf Verlangen eine Ausfertigung der Niederschrift auszufolgen oder zuzustellen; ohne Verlangen oder für nicht beigezogene Personen sagt die Vorschrift nichts.
    @key p14/abs6 -/
def ausfertigungspflicht (beigezogen verlangt : Bool) : Pflicht :=
  if beigezogen && verlangt then .verpflichtet else .nichtGeregelt

/-- **Satz (Abs 6, beidseitig).** -/
theorem ausfertigung_beispiele :
    ausfertigungspflicht true true = .verpflichtet ∧ ausfertigungspflicht true false = .nichtGeregelt ∧
    ausfertigungspflicht false true = .nichtGeregelt := by
  decide

/-- Die Teile einer Niederschrift für Abs 7 Satz 2. -/
inductive Teil where
  /-- Die Angaben nach Abs 2. -/
  | angabenAbs2
  /-- Die Feststellung, dass für die übrigen Teile ein Schallträger verwendet wird. -/
  | feststellungSchalltraeger
  /-- Die Tatsache der Verkündung eines mündlichen Bescheids. -/
  | verkuendungBescheid
  /-- Alle übrigen Teile. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Wie ein Teil aufzunehmen ist. -/
inductive Aufnahme where
  | vollschriftPflicht
  | schalltraegerOderKurzschriftZulaessig
  deriving DecidableEq, Repr

/-- § 14 Abs 7 Satz 1 und 2 AVG: Die Niederschrift oder Teile davon können unter Verwendung eines Schallträgers oder in Kurzschrift aufgenommen werden; die Angaben nach Abs 2, die Feststellung der Verwendung eines
    Schallträgers und die Verkündung eines mündlichen Bescheids sind in Vollschrift festzuhalten.
    @key p14/abs7/satz1
    @key p14/abs7/satz2 -/
def aufnahme (t : Teil) : Aufnahme :=
  match t with
  | .uebrige => .schalltraegerOderKurzschriftZulaessig
  | _ => .vollschriftPflicht

/-- **Satz (Abs 7 Satz 2, beidseitig):** Drei Teile in Vollschrift, die übrigen auch auf Schallträger oder in Kurzschrift. -/
theorem aufnahme_beispiele :
    aufnahme .angabenAbs2 = .vollschriftPflicht ∧ aufnahme .feststellungSchalltraeger = .vollschriftPflicht ∧
    aufnahme .verkuendungBescheid = .vollschriftPflicht ∧ aufnahme .uebrige = .schalltraegerOderKurzschriftZulaessig := by
  decide

/-- § 14 Abs 7 Satz 3 AVG: Die Aufzeichnung und die in Kurzschrift aufgenommenen Teile sind unverzüglich in Vollschrift zu übertragen; das Modell sagt, ob eine Übertragung nötig ist.
    @key p14/abs7/satz3 -/
def uebertragungNoetig (t : Teil) : Bool :=
  decide (aufnahme t = .schalltraegerOderKurzschriftZulaessig)

/-- **Satz (Abs 7 Satz 3):** Übertragen wird, was nicht schon in Vollschrift steht. -/
theorem uebertragung_beispiele : uebertragungNoetig .uebrige = true ∧ uebertragungNoetig .angabenAbs2 = false := by
  decide

/-- § 14 Abs 7 Satz 5 AVG: Wird die Zustellung beantragt, darf die Aufzeichnung frühestens einen Monat nach Ablauf der Einwendungsfrist, sonst frühestens einen Monat nach der Übertragung gelöscht werden. Ergebnis ist der
    früheste Tag der Löschung (Folgetag des Fristendes, siehe Annahmen).
    @key p14/abs7/satz5 -/
def fruehesteLoeschung (k : Kalender) (zustellungBeantragt : Bool) (zustellung uebertragung : Tag) : Tag :=
  if zustellungBeantragt then
    fristEndeMonate k (Grundlagen.Datum.ofTag (fristEndeWochen k zustellung 2)) 1 + 1
  else fristEndeMonate k (Grundlagen.Datum.ofTag uebertragung) 1 + 1

/-- **Satz (Abs 7 Satz 5, beidseitig):** Ohne Antrag: ein Monat nach der Übertragung (Übertragung am 7. 12. 2026: Monatsfrist bis zum 7. 1. 2027, frühestens der 8. 1.); mit Antrag: ein Monat nach Ablauf der Einwendungsfrist
    (Zustellung am 4. 12. 2026, Frist bis zum 18. 12., Monatsfrist bis zum 18. 1. 2027 ohne Verschiebung, frühestens der 19. 1.); Monatsende: Übertragung am 30. oder 31. 1. 2026, die Monatsfrist endet am 28. 2. 2026 (kürzerer Monat), einem Samstag, wird auf Montag, den 2. 3., verschoben, frühestens der 3. 3. -/
theorem loeschung_grenzfaelle :
    fruehesteLoeschung kalender2026 false (tagNr 2026 12 4) (tagNr 2026 12 7) = tagNr 2027 1 8 ∧
    fruehesteLoeschung kalender2026 true (tagNr 2026 12 4) (tagNr 2026 12 7) = tagNr 2027 1 19 ∧
    fruehesteLoeschung kalender2026 false (tagNr 2026 1 5) (tagNr 2026 1 30) = tagNr 2026 3 3 ∧
    fruehesteLoeschung kalender2026 false (tagNr 2026 1 5) (tagNr 2026 1 31) = tagNr 2026 3 3 := by
  decide +kernel

/-! ## Beweiskraft (§ 15) -/

/-- Die Beweiskraft einer Niederschrift. -/
inductive Beweiskraft where
  /-- Satz 1: voller Beweis über Verlauf und Gegenstand der Amtshandlung. -/
  | voll
  /-- Satz 1 gilt „soweit nicht Einwendungen erhoben wurden“: für diese Teile sagt Satz 1 nichts. -/
  | einwendungenNichtErfasst
  /-- Es ist keine Niederschrift gemäß § 14 (etwa ein Aktenvermerk): § 15 gilt nicht (VwGH Ra 2020/22/0144). -/
  | nichtGemaess14
  deriving DecidableEq, Repr

/-- § 15 Satz 1 AVG: Soweit nicht Einwendungen erhoben wurden, liefert eine gemäß § 14 aufgenommene Niederschrift über den Verlauf und den Gegenstand der Amtshandlung vollen Beweis.
    @key p15/t1/satz1 -/
def beweiskraft (gemaess14 einwendungen : Bool) : Beweiskraft :=
  if !gemaess14 then .nichtGemaess14
  else if einwendungen then .einwendungenNichtErfasst
  else .voll

/-- § 15 Satz 2 AVG: Der Gegenbeweis der Unrichtigkeit des bezeugten Vorganges bleibt zulässig; das gilt für den Beweis nach Satz 1, sonst sagt der Satz nichts.
    @key p15/t1/satz2 -/
def gegenbeweis (b : Beweiskraft) : Option Bool :=
  match b with
  | .voll => some true
  | _ => none

/-- **Satz (Beweiskraft, alle Ausgänge).** -/
theorem beweiskraft_beispiele :
    beweiskraft true false = .voll ∧ beweiskraft true true = .einwendungenNichtErfasst ∧
    beweiskraft false false = .nichtGemaess14 ∧ beweiskraft false true = .nichtGemaess14 := by
  decide

/-- **Satz (§ 15 Satz 1):** Erhobene Einwendungen nehmen die volle Beweiskraft; Satz 1 sagt dann nichts, folgert also kein Gegenteil. -/
theorem einwendungen_nichtErfasst : beweiskraft true true ≠ .voll := by
  decide

/-- **Satz (§ 15 Satz 2):** Bei voller Beweiskraft ist der Gegenbeweis zulässig; sonst ungeregelt (nicht „unzulässig“). -/
theorem gegenbeweis_bei_voller_beweiskraft :
    gegenbeweis (beweiskraft true false) = some true ∧ gegenbeweis (beweiskraft true true) = none ∧
    gegenbeweis (beweiskraft false false) = none := by
  decide

/-- RS0082354: Wird § 14 nicht eingehalten, muss die Behörde durch geeignete Ermittlungen von Amts wegen den Beweis für den Inhalt der Verhandlung aufnehmen; hält sie ihn ein, sagt der Rechtssatz nichts (`none`). -/
def ersatzbeweis (paragraf14Eingehalten : Bool) : Option Bool :=
  if paragraf14Eingehalten then none else some true

/-- **Satz (RS0082354):** Nur bei Verstoß gegen § 14 ist von Amts wegen Beweis aufzunehmen. -/
theorem ersatzbeweis_beispiele : ersatzbeweis false = some true ∧ ersatzbeweis true = none := by
  decide

/-! ## Aktenvermerke (§ 16) -/

/-- Wie die Behörde Anbringen, Wahrnehmungen und Belehrungen festhält. -/
inductive Festhalten where
  /-- Es besteht Anlass zur Aufnahme einer Niederschrift. -/
  | niederschrift
  /-- Kein Anlass zur Niederschrift: erforderlichenfalls ein kurzer Aktenvermerk. -/
  | aktenvermerk
  /-- Die Verwaltungsvorschriften bestimmen anderes. -/
  | nachSondervorschrift
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Festhalten := Verfeinerbar.flach Festhalten.offen

/-- § 16 Abs 1 AVG: Wahrnehmungen, mündliche oder telefonische Anbringen, Belehrungen und Umstände des inneren Dienstes sind, wenn nicht anderes bestimmt ist (`sondervorschrift`) und kein Anlass zur Aufnahme einer Niederschrift
    besteht (`anlassNiederschrift`, Wertung), erforderlichenfalls in einem Aktenvermerk kurz festzuhalten.
    @key p16/abs1 -/
def festhalten (sondervorschrift : Bool) (anlassNiederschrift : Wertung) : Festhalten :=
  if sondervorschrift then .nachSondervorschrift
  else
    match anlassNiederschrift with
    | .ja => .niederschrift
    | .nein => .aktenvermerk
    | .offen => .offen

/-- **Satz (Abs 1, alle Ausgänge).** -/
theorem festhalten_beispiele :
    festhalten false .ja = .niederschrift ∧ festhalten false .nein = .aktenvermerk ∧ festhalten false .offen = .offen ∧
    festhalten true .ja = .nachSondervorschrift := by
  decide

/-- **Satz (Monotonie):** Wer den Anlass entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem festhalten_monoton (s : Bool) : Monoton (festhalten s) := by
  intro a b h
  show festhalten s a = .offen ∨ festhalten s a = festhalten s b
  rcases h with rfl | rfl
  · cases s <;> simp [festhalten]
  · exact Or.inr rfl

/-- § 16 Abs 2 AVG: Der Aktenvermerk ist vom Amtsorgan unter Beisetzung des Datums zu unterschreiben; bei elektronischer Erstellung kann an die Stelle der Unterschrift ein Verfahren zum Nachweis der Identität des
    Amtsorgans und der Authentizität des Aktenvermerks treten.
    @key p16/abs2 -/
def aktenvermerkFormerfuellt (datum unterschrift elektronischErstellt nachweisverfahren : Bool) : Bool :=
  datum && (unterschrift || (elektronischErstellt && nachweisverfahren))

/-- **Satz (Abs 2, beidseitig):** Ohne Datum nie; mit Datum genügt die Unterschrift oder bei elektronischer Erstellung das Nachweisverfahren, das Nachweisverfahren allein nicht ohne elektronische Erstellung. -/
theorem aktenvermerk_beispiele :
    aktenvermerkFormerfuellt true true false false = true ∧ aktenvermerkFormerfuellt false true false false = false ∧
    aktenvermerkFormerfuellt true false true true = true ∧ aktenvermerkFormerfuellt true false false true = false ∧
    aktenvermerkFormerfuellt true false true false = false := by
  decide

/-- § 16 Abs 3 Satz 1 und 3 AVG: Bei Anbringen im elektronischen Verkehr über ein automatisiertes Dialogsystem und bei Rechtsbelehrungen nach § 13a hat die Behörde den gesamten Inhalt in einem Verfahren zum Nachweis der
    Authentizität zu speichern; das Anbringen und die gespeicherten Daten sind dem Einschreiter unverzüglich zu übermitteln oder zugänglich zu machen. Sonst sagt die Vorschrift nichts.
    @key p16/abs3/satz1
    @key p16/abs3/satz3 -/
def speicherpflicht (dialogsystemAnbringen belehrungNach13a : Bool) : Pflicht :=
  if dialogsystemAnbringen || belehrungNach13a then .verpflichtet else .nichtGeregelt

/-- **Satz (Abs 3):** Jeder der beiden Fälle löst die Pflicht aus; ohne einen bleibt es ungeregelt. -/
theorem speicherpflicht_beispiele :
    speicherpflicht true false = .verpflichtet ∧ speicherpflicht false true = .verpflichtet ∧ speicherpflicht false false = .nichtGeregelt := by
  decide

/-- § 16 Abs 3 Satz 2 AVG: Die gespeicherten Daten gelten als Aktenvermerk nach Abs 2; ohne Speicherung im Nachweisverfahren sagt der Satz nichts.
    @key p16/abs3/satz2 -/
def gespeichertGiltAlsAktenvermerk (gespeichertMitAuthentizitaet : Bool) : Option Bool :=
  if gespeichertMitAuthentizitaet then some true else none

/-- **Satz (Abs 3 Satz 2).** -/
theorem gespeichert_beispiele : gespeichertGiltAlsAktenvermerk true = some true ∧ gespeichertGiltAlsAktenvermerk false = none := by
  decide

end AustrianLawLean.AVG.Niederschrift

