import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Verhandlungsgrundsätze: Öffentlichkeit, Unmittelbarkeit, Beweiswürdigung und Vorfragen (§§ 11 bis 15 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 11 (`NOR40050470`), § 12 (`NOR40050471`), § 13 (`NOR40050472`), § 14 (`NOR40050473`), § 15 (`NOR40050474`).

Das Modul rechnet die Öffentlichkeit je Verfahrensabschnitt (§ 12), die Voraussetzungen der Beweisaufnahme im Ermittlungsverfahren und der
Unmittelbarkeit (§ 13), die Feststellung im Zweifel (§ 14) und die Behandlung von Vorfragen (§ 15). Die Zusammensetzung des Gerichts (§ 11) regeln die
§§ 31 ff (nicht Teil dieses Pakets).

Zitate:
* **§ 11 StPO:**
  * § 11 Abs 1: „In den in diesem Gesetz vorgesehenen Fällen wirken Geschworene oder Schöffen an Hauptverhandlung und Urteilsfindung mit.“
  * § 11 Abs 2: „Geschworene und Schöffen sind über ihre Aufgaben und Befugnisse sowie über den Ablauf des Verfahrens zu informieren.“
* **§ 12 StPO:**
  * § 12 Abs 1 Satz 1: „Gerichtliche Verhandlungen im Haupt- und Rechtsmittelverfahren werden mündlich und öffentlich durchgeführt.“
  * § 12 Abs 1 Satz 2: „Das Ermittlungsverfahren ist nicht öffentlich.“
  * § 12 Abs 2: „Das Gericht hat bei der Urteilsfällung nur auf das Rücksicht zu nehmen, was in der Hauptverhandlung vorgekommen ist.“
* **§ 13 StPO:**
  * § 13 Abs 1 Satz 1: „Die Hauptverhandlung bildet den Schwerpunkt des Verfahrens.“
  * § 13 Abs 1 Satz 2: „In ihr sind die Beweise aufzunehmen, auf Grund deren das Urteil zu fällen ist.“
  * § 13 Abs 2: „Im Ermittlungsverfahren sind die Beweise aufzunehmen, die für die Entscheidung über die Erhebung der Anklage unerlässlich sind oder deren Aufnahme in der Hauptverhandlung aus tatsächlichen oder rechtlichen Gründen voraussichtlich nicht möglich sein wird.“
  * § 13 Abs 3 Satz 1: „Soweit ein Beweis unmittelbar aufgenommen werden kann, darf er nicht durch einen mittelbaren ersetzt werden.“
  * § 13 Abs 3 Satz 2: „Der Inhalt von Akten und anderen Schriftstücken darf nur soweit als Beweis verwertet werden, als er in einer nach diesem Gesetz zulässigen Weise wiedergegeben wird.“
* **§ 14 StPO:**
  * § 14: „Ob Tatsachen als erwiesen festzustellen sind, hat das Gericht auf Grund der Beweise nach freier Überzeugung zu entscheiden; im Zweifel stets zu Gunsten des Angeklagten oder sonst in seinen Rechten Betroffenen.“
* **§ 15 StPO:**
  * § 15 Satz 1: „Vorfragen sind im Strafverfahren selbstständig zu beurteilen.“
  * § 15 Satz 2: „Entscheidungen zuständiger Behörden können jedoch abgewartet werden, wenn mit ihnen in absehbarer Zeit zu rechnen ist.“
  * § 15 Satz 3: „An die rechtsgestaltenden Wirkungen von Entscheidungen der Zivilgerichte und anderer Behörden sind die Strafgerichte jedoch gebunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 11: 3, § 12: 13, § 13: 28, § 14: 12, § 15: 39 Treffer; § 12 bis § 15 je 10 gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen, weil sie zur früheren Fassung vor dem Strafprozessreformgesetz (Ratskammer, Untersuchungsrichter, Dreirichtersenat, Aufsicht des Oberlandesgerichts) oder zu anderen Gegenständen (Nichtigkeitsgründe, Mediengerichtsbarkeit, Schriftführer, Haftfrist) ergingen: § 11 alle drei (RS0115281, RS0096115, RS0096126); § 12 RKL0000017, RS0087394, RS0087317, RS0072491, RS0096115, RS0096126, RS0096149, RS0096154; § 13 RS0096198, RS0096295, RS0091398, RS0096178, RS0096215, RS0096298, RS0096227, RS0110292, RS0108340, RS0102163; § 14 RS0117445 und RS0102162 (Zweifelsgrundsatz ist kein Nichtigkeitsgrund nach Z 5 und 5a), RS0099455, RS0123504, RS0123503 (Mediengerichtsbarkeit), RS0124583 (Strengbeweis); § 15 RS0059242, RS0131470 (ausländisches Recht), RS0096493, RS0107057, RS0096407, RS0059300, RS0117632, RS0096488, RS0096448, RS0096540 (Aufsichtsrecht der Gerichtshöfe zweiter Instanz nach dem früheren § 15 und Rechtsmittel dagegen).

* **OGH RS0128658** (`ECLI:AT:OGH0002:2013:RS0128658`): »Dass das Ermittlungsverfahren nach § 12 Abs 1 zweiter Satz StPO „nicht öffentlich“ ist, bedeutet keineswegs, dass es „geheim“ abzulaufen hätte.« Nicht öffentlich ist keine Geheimhaltung; die Information durch Medienstellen der Justiz bleibt möglich. Das Modell rechnet nur die Öffentlichkeit der Verhandlung (`oeffentlichkeit`).
* **OLG Linz RL0000199** (`ECLI:AT:OLG0459:2019:RL0000199`, Gericht zweiter Instanz, nicht OGH): »Die Veröffentlichung des Vor- und Familiennamens des in Untersuchungshaft angehaltenen Beschuldigten ist in §169 Abs 1a StPO nicht vorgesehen.« Eine entsprechende Anordnung der Staatsanwaltschaft verletze nach dem Rechtssatz das subjektive Recht auf nichtöffentliche Führung des Ermittlungsverfahrens (§§ 12 Abs 1 zweiter Satz, 169 Abs 1a StPO). Nicht modelliert (Haft und Öffentlichkeitsfahndung stehen in `StPO.Haft`).
* **OGH RS0132076** (`ECLI:AT:OGH0002:2018:RS0132076`): »Der Zweifelsgrundsatz gilt auch hinsichtlich der Feststellung für die Strafbemessung maßgebender entscheidender Tatsachen.« Das Modell setzt Milderungsgründe als begünstigende Tatsachen an (`feststellungImZweifel` mit `Wirkung.beguenstigend`, Satz `zweifel_beguenstigend`).
* **OGH RS0131758** (`ECLI:AT:OGH0002:2017:RS0131758`): »Ist die Tatzeit im rechtlich relevanten Umfang (vgl RIS-Justiz RS0098557 [insbesondere T10, T11; T14; T16]) nicht exakt feststellbar, ist auf der Feststellungsebene der Tatzeitraum einzugrenzen und der Entscheidung sodann jener Zeitpunkt zugrunde zu legen, der für den Angeklagten in concreto am günstigsten ist.« Nicht modelliert (die Tatzeit ist eine Datumsfrage mit eigenem Verfahrensstand).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Öffentlich‘ in § 12 Abs 1 Satz 1 und die Ausschlussgründe:** Der Satz sagt, die Verhandlungen im Haupt- und Rechtsmittelverfahren würden mündlich und öffentlich durchgeführt, und nennt keine Ausschlussgründe; die Ausschließung der Öffentlichkeit steht in anderen Vorschriften (nicht Teil dieses Pakets). Das Modell rechnet nur den Grundsatz je Abschnitt (`oeffentlichkeit`); ein Ausschluss im Einzelfall ist nicht modelliert und wird nicht als Eingabe geführt.
* **‚Soweit … unmittelbar aufgenommen werden kann‘ (§ 13 Abs 3 Satz 1):** Der Text knüpft das Verbot der Ersetzung an die Möglichkeit der unmittelbaren Aufnahme; wann sie möglich ist, entscheidet sich nach den Vorschriften der Beweisaufnahme (nicht Teil dieses Pakets) und ist hier Eingabe.
* **‚in absehbarer Zeit‘ (§ 15 Satz 2):** Der Text nennt keine Dauer; ob mit der Entscheidung in absehbarer Zeit zu rechnen ist, ist eine Wertung (`vorfrage`).

## Befunde

* **Öffentlichkeit (`oeffentlichkeit_je_abschnitt`):** Haupt- und Rechtsmittelverfahren sind Verhandlungen öffentlich, das Ermittlungsverfahren nicht öffentlich.
* **Beweisaufnahme (`urteilsgrundlage_notwendig`, `ermittlungsbeweis_beispiele`, `unmittelbarkeit_ersetzung`):** Beweise im Ermittlungsverfahren sind aufzunehmen, wenn sie für die Anklage unerlässlich oder in der Hauptverhandlung voraussichtlich nicht möglich sind; ein unmittelbarer Beweis darf, soweit er aufnehmbar ist, nicht ersetzt werden.
* **Zweifel (`zweifel_belastend`, `zweifel_beguenstigend`):** Im Zweifel gilt eine belastende Tatsache als nicht erwiesen, eine begünstigende als erwiesen.
* **Vorfragen (`vorfrage_beispiele`, `vorfrage_bindung_schlaegt_offen`):** Eine rechtsgestaltende Entscheidung bindet; sonst wird selbständig beurteilt, und das Abwarten hängt an der absehbaren Entscheidung.

**Annahmen:** Die Zweifelsregel gilt je Tatsache; ob eine Tatsache belastend oder begünstigend wirkt, ist Eingabe. Eine Entscheidung ist ‚rechtsgestaltend‘, wenn sie die Rechtslage ändert (Eingabe).

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01x/`, Stand nach dem Fix vom 19. Dezember 2026): 21 Mutanten, 21 gültig, 21 getötet, 0 überlebt, 0 ungültig.

Satz ohne brechenden Mutanten: `ueberzeugung_unabhaengig_von_wirkung` (Unabhängigkeitssatz; die Wirkung ist ein Parameter, der im Zweifelsfall wirkt; der Handmutant, der die Überzeugung von der Wirkung abhängig macht, wird von `ueberzeugung_ergebnis` getötet). Der Duplikatsatz ‚milderungsgrund_im_zweifel_angenommen‘ ist gestrichen.

## Nicht modelliert

* @nicht-modelliert p11/abs1: Verweis auf die Fälle der Mitwirkung von Geschworenen und Schöffen ohne eigene Voraussetzung; die Fälle regeln die §§ 31 ff (nicht Teil dieses Pakets, im Arbeitsverzeichnis nicht vorhanden).
* @nicht-modelliert p11/abs2: Informationspflicht gegenüber Geschworenen und Schöffen: Verhaltenspflicht ohne Zahl, Frist, Ausnahme oder Rechtsfolge im Text.
* @nicht-modelliert p13/abs1/satz1: Die Hauptverhandlung als Schwerpunkt des Verfahrens ist eine Leitaussage ohne Zahl, Frist, Ausnahme oder Rechtsfolge; die Folge steht in Satz 2 (`urteilsgrundlage_notwendig` für § 12 Abs 2 und `beweisInHauptverhandlung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 bis 15 StPO, OGH RS0128658, RS0132076 | `oeffentlichkeit_je_abschnitt`, `zweifel_belastend`, `unmittelbarkeit_ersetzung`, `vorfrage_bindung_schlaegt_offen`

namespace AustrianLawLean.StPO.Verhandlungsgrundsaetze

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 12: Mündlichkeit und Öffentlichkeit -/

/-- Ob eine Verhandlung oder ein Verfahrensabschnitt öffentlich ist. -/
inductive Oeffentlichkeit where
  | oeffentlich
  | nichtOeffentlich
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Gerichtliche Verhandlungen im Haupt- und Rechtsmittelverfahren werden mündlich und öffentlich durchgeführt (Satz 1); das
    Ermittlungsverfahren ist nicht öffentlich (Satz 2). Der Grundsatz gilt vorbehaltlich anderer Vorschriften, die die Öffentlichkeit ausschließen
    (Annahme, siehe Spannungen).
    * @key p12/abs1/satz1
    * @key p12/abs1/satz2 -/
def oeffentlichkeit (ab : Verfahrensabschnitt) : Oeffentlichkeit :=
  match ab with
  | .ermittlungsverfahren => .nichtOeffentlich
  | .hauptverfahren => .oeffentlich
  | .rechtsmittelverfahren => .oeffentlich

/-- Haupt- und Rechtsmittelverfahren öffentlich, Ermittlungsverfahren nicht. -/
theorem oeffentlichkeit_je_abschnitt :
    oeffentlichkeit .hauptverfahren = .oeffentlich ∧ oeffentlichkeit .rechtsmittelverfahren = .oeffentlich ∧
    oeffentlichkeit .ermittlungsverfahren = .nichtOeffentlich := by
  decide

/-- § 12 Abs 2: Das Gericht hat bei der Urteilsfällung nur auf das Rücksicht zu nehmen, was in der Hauptverhandlung vorgekommen ist. Was dort nicht
    vorgekommen ist, darf nicht berücksichtigt werden (ausgeschlossen); was vorgekommen ist, ist damit nicht schon verwertbar (nicht geregelt: andere
    Vorschriften, etwa über Beweisverbote, entscheiden).
    * @key p12/abs2 -/
def urteilsgrundlageZulaessig (inHauptverhandlungVorgekommen : Bool) : Ausgang :=
  if inHauptverhandlungVorgekommen then .nichtGeregelt else .ausgeschlossen

/-- Nur was in der Hauptverhandlung vorgekommen ist, kommt als Urteilsgrundlage in Betracht; das genügt allein nicht. -/
theorem urteilsgrundlage_notwendig :
    urteilsgrundlageZulaessig false = .ausgeschlossen ∧ urteilsgrundlageZulaessig true = .nichtGeregelt := by
  decide

/-! ## § 13: Unmittelbarkeit -/

/-- § 13 Abs 1 Satz 2: In der Hauptverhandlung sind die Beweise aufzunehmen, auf Grund deren das Urteil zu fällen ist. Dient der Beweis dem Urteil, ist er in
    der Hauptverhandlung aufzunehmen (besteht); sonst sagt Satz 2 nichts (nicht geregelt).
    * @key p13/abs1/satz2 -/
def beweisInHauptverhandlung (dientDemUrteil : Bool) : Ausgang :=
  if dientDemUrteil then .besteht else .nichtGeregelt

/-- § 13 Abs 2: Im Ermittlungsverfahren sind die Beweise aufzunehmen, die für die Entscheidung über die Erhebung der Anklage unerlässlich sind oder deren
    Aufnahme in der Hauptverhandlung aus tatsächlichen oder rechtlichen Gründen voraussichtlich nicht möglich sein wird. Trifft eines zu, besteht die
    Pflicht; trifft keines zu, sagt Abs 2 nichts (nicht geregelt).
    * @key p13/abs2 -/
def beweisImErmittlungsverfahren (unerlaesslichFuerAnklage inHauptverhandlungVoraussichtlichNichtMoeglich : Bool) : Ausgang :=
  if unerlaesslichFuerAnklage || inHauptverhandlungVoraussichtlichNichtMoeglich then .besteht else .nichtGeregelt

/-- Grenzfälle: ein Grund genügt, keiner entscheidet nichts. -/
theorem ermittlungsbeweis_beispiele :
    beweisImErmittlungsverfahren true false = .besteht ∧ beweisImErmittlungsverfahren false true = .besteht ∧
    beweisImErmittlungsverfahren false false = .nichtGeregelt ∧ beweisInHauptverhandlung true = .besteht := by
  decide

/-- § 13 Abs 3 Satz 1: Soweit ein Beweis unmittelbar aufgenommen werden kann, darf er nicht durch einen mittelbaren ersetzt werden. Ist die
    unmittelbare Aufnahme möglich, ist die Ersetzung ausgeschlossen; ist sie nicht möglich, entfällt das Verbot und der Satz sagt nichts weiter (nicht
    geregelt).
    * @key p13/abs3/satz1 -/
def ersetzungDurchMittelbarenBeweis (unmittelbarAufnehmbar : Bool) : Ausgang :=
  if unmittelbarAufnehmbar then .ausgeschlossen else .nichtGeregelt

/-- § 13 Abs 3 Satz 2: Der Inhalt von Akten und anderen Schriftstücken darf nur soweit als Beweis verwertet werden, als er in einer nach diesem Gesetz
    zulässigen Weise wiedergegeben wird. Ist die Wiedergabe nicht zulässig, ist die Verwertung ausgeschlossen; ist sie zulässig, folgt daraus allein nichts
    (nicht geregelt).
    * @key p13/abs3/satz2 -/
def aktenverwertung (wiedergabeZulaessig : Bool) : Ausgang :=
  if wiedergabeZulaessig then .nichtGeregelt else .ausgeschlossen

/-- Unmittelbarkeit: Wo unmittelbar aufgenommen werden kann, ist der mittelbare Beweis ausgeschlossen; Akteninhalt nur bei zulässiger Wiedergabe. -/
theorem unmittelbarkeit_ersetzung :
    ersetzungDurchMittelbarenBeweis true = .ausgeschlossen ∧ ersetzungDurchMittelbarenBeweis false = .nichtGeregelt ∧
    aktenverwertung false = .ausgeschlossen ∧ aktenverwertung true = .nichtGeregelt := by
  decide

/-! ## § 14: Freie Beweiswürdigung -/

/-- Wie sich eine Tatsache auf den Angeklagten auswirkt. -/
inductive Wirkung where
  /-- Zu seinen Lasten (Tatbestand, Straferhöhung). -/
  | belastend
  /-- Zu seinen Gunsten (Rechtfertigung, Schuldausschluss, Milderungsgrund). -/
  | beguenstigend
  deriving DecidableEq, Repr

/-- Die Überzeugung des Gerichts über eine Tatsache. -/
inductive Ueberzeugung where
  | ueberzeugtVonTatsache
  | zweifel
  | ueberzeugtVomGegenteil
  deriving DecidableEq, Repr

/-- Die Feststellung. -/
inductive Feststellung where
  | erwiesen
  | nichtErwiesen
  deriving DecidableEq, Repr

/-- § 14: Ob Tatsachen als erwiesen festzustellen sind, entscheidet das Gericht auf Grund der Beweise nach freier Überzeugung; im Zweifel stets zu Gunsten des
    Angeklagten oder sonst in seinen Rechten Betroffenen. Besteht Zweifel, gilt eine belastende Tatsache als nicht erwiesen und eine begünstigende als erwiesen.
    * @key p14/t1 -/
def feststellungImZweifel (w : Wirkung) (u : Ueberzeugung) : Feststellung :=
  match u with
  | .ueberzeugtVonTatsache => .erwiesen
  | .ueberzeugtVomGegenteil => .nichtErwiesen
  | .zweifel =>
    match w with
    | .belastend => .nichtErwiesen
    | .beguenstigend => .erwiesen

/-- Im Zweifel gilt eine belastende Tatsache als nicht erwiesen. -/
theorem zweifel_belastend : feststellungImZweifel .belastend .zweifel = .nichtErwiesen := rfl

/-- Im Zweifel gilt eine begünstigende Tatsache als erwiesen (entfaltet die Definition). Nach RS0132076 gilt der Zweifelsgrundsatz auch für Tatsachen der
    Strafbemessung; ein Milderungsgrund ist eine begünstigende Tatsache, ob alle seine Merkmale erfüllt sind, wird im Zweifel angenommen. Das Modell hat dafür
    keinen eigenen Satz: Der Milderungsgrund ist ein Anwendungsfall von `Wirkung.beguenstigend`.
    * Rechtsprechung zu § 14; geht über den Wortlaut („Tatsachen“, ‚Angeklagten oder sonst in seinen Rechten Betroffenen‘) nur durch die Anwendung auf die Strafbemessung hinaus. -/
theorem zweifel_beguenstigend : feststellungImZweifel .beguenstigend .zweifel = .erwiesen := rfl

/-- Steht die Überzeugung fest, entscheidet sie: Wer von der Tatsache überzeugt ist, hält sie für erwiesen, wer vom Gegenteil überzeugt ist, nicht. -/
theorem ueberzeugung_ergebnis (w : Wirkung) :
    feststellungImZweifel w .ueberzeugtVonTatsache = .erwiesen ∧ feststellungImZweifel w .ueberzeugtVomGegenteil = .nichtErwiesen := by
  cases w <;> exact ⟨rfl, rfl⟩

/-- Steht die Überzeugung fest, ändert die Wirkung nichts. -/
theorem ueberzeugung_unabhaengig_von_wirkung (w w' : Wirkung) :
    feststellungImZweifel w .ueberzeugtVonTatsache = feststellungImZweifel w' .ueberzeugtVonTatsache ∧
    feststellungImZweifel w .ueberzeugtVomGegenteil = feststellungImZweifel w' .ueberzeugtVomGegenteil := ⟨rfl, rfl⟩

/-! ## § 15: Vorfragen -/

/-- Ergebnis der Prüfung einer Vorfrage. -/
structure Vorgehen where
  /-- Bindung an die rechtsgestaltende Wirkung einer Entscheidung (Satz 3). -/
  bindung : Ausgang
  /-- Befugnis, die Entscheidung der zuständigen Behörde abzuwarten (Satz 2). -/
  abwarten : Ausgang
  deriving DecidableEq, Repr

/-- § 15: Vorfragen sind im Strafverfahren selbständig zu beurteilen (Satz 1). Entscheidungen zuständiger Behörden können jedoch abgewartet werden,
    wenn mit ihnen in absehbarer Zeit zu rechnen ist (Satz 2): ‚in absehbarer Zeit‘ ist eine Wertung; ohne sie ist das Abwarten ausgeschlossen. An die
    rechtsgestaltenden Wirkungen von Entscheidungen der Zivilgerichte und anderer Behörden sind die Strafgerichte gebunden (Satz 3): Liegt eine solche
    Entscheidung vor, besteht die Bindung; sonst sagt Satz 3 nichts (nicht geregelt).
    * @key p15/t1/satz1
    * @key p15/t1/satz2
    * @key p15/t1/satz3 -/
def vorfrage (rechtsgestaltendeEntscheidungLiegtVor : Bool) (entscheidungInAbsehbarerZeit : Wertung) : Vorgehen :=
  { bindung := if rechtsgestaltendeEntscheidungLiegtVor then .besteht else .nichtGeregelt
    abwarten := vonWertungAusloesend entscheidungInAbsehbarerZeit }

/-- Beispiele zu § 15: gebunden, abwarten möglich, abwarten ausgeschlossen, offen. -/
theorem vorfrage_beispiele :
    vorfrage true .ja = ⟨.besteht, .besteht⟩ ∧ vorfrage false .nein = ⟨.nichtGeregelt, .ausgeschlossen⟩ ∧
    vorfrage false .offen = ⟨.nichtGeregelt, .offen⟩ := by
  decide

/-- Die Bindung hängt nicht an der offenen Wertung zur Wartezeit: Liegt eine rechtsgestaltende Entscheidung vor, besteht die Bindung, gleich wie die
    Wertung ausgeht. -/
theorem vorfrage_bindung_schlaegt_offen (w : Wertung) :
    (vorfrage true w).bindung = .besteht := by
  cases w <;> rfl

end AustrianLawLean.StPO.Verhandlungsgrundsaetze
