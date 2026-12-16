import AustrianLawLean.Grundlagen.Wertung

/-!
# Erkenntnis, Beschluss ohne Verhandlung, Vorabentscheidung und einstweiliger Rechtsschutz (§§ 19, 19a, 20, 20a VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 19 (`NOR40189027`), § 19a (`NOR40147809`), § 20 (`NOR40254658`),
§ 20a (`NOR40166305`).

Das Modul erfasst, in welcher Form der Verfassungsgerichtshof entscheidet: Erkenntnisse nach öffentlicher mündlicher Verhandlung (§ 19 Abs 1) mit den Ausnahmen der Erkenntnisse nach
§ 10, § 36d, § 92 und § 93 in Verbindung mit § 92, Beschlüsse ohne Verhandlung in nichtöffentlicher Sitzung auf Antrag des Referenten (Abs 3 Z 1 bis 4) und das Absehen von der mündlichen
Verhandlung (Abs 4), dazu die Schranken nach einem Vorabentscheidungsersuchen (§ 19a), die Zuständigkeit für verfahrensleitende Anordnungen und für die Verfahrenshilfe (§ 20 Abs 1 und 2),
die Ausnahme von der Akteneinsicht (§ 20 Abs 4) und den einstweiligen Rechtsschutz nach Unionsrecht (§ 20a). Die Verfahrensabschnitte nach § 21 und die Kosten stehen in anderen Paketen.
Die Wertungen (Rechtsfrage genügend klargestellt, mündliche Erörterung lässt weitere Klärung nicht erwarten, „nach den Vorschriften des Unionsrechts erforderlich“) sind Eingaben mit offenem
Ausgang. Die Quoren der Beratung stehen in `AustrianLawLean.VfGG.Beschlussfaehigkeit`, die Enthebung (§ 10) in `AustrianLawLean.VfGG.Enthebung`.

Zitate:
* **§ 19 VfGG:**
  * § 19 Abs 1: „Die Erkenntnisse des Verfassungsgerichtshofes werden mit Ausnahme der Erkenntnisse nach § 10, § 36d, § 92 und § 93 in Verbindung mit § 92 nach einer öffentlichen mündlichen Verhandlung geschöpft, zu der der Antragsteller, die Gegenpartei und die etwa sonst Beteiligten zu laden sind.“
  * § 19 Abs 2: „Die Erkenntnisse werden im Namen der Republik verkündet und ausgefertigt.“
  * § 19 Abs 3 Satz 1: „Ohne weiteres Verfahren und ohne vorangegangene Verhandlung können in nichtöffentlicher Sitzung auf Antrag des Referenten beschlossen werden:“
  * § 19 Abs 3 Z 1: „die Ablehnung der Behandlung eines Antrages bzw. einer Beschwerde gemäß Art. 139 Abs. 1b B-VG, Art. 140 Abs. 1b B-VG und Art. 144 Abs. 2 B-VG;“
  * § 19 Abs 3 Z 2 Satz 1: „die Zurückweisung eines Antrages bzw. einer Beschwerde wegen“
  * § 19 Abs 3 Z 2 lit a: „offenbarer Nichtzuständigkeit des Verfassungsgerichtshofes,“
  * § 19 Abs 3 Z 2 lit b: „Versäumung einer gesetzlichen Frist,“
  * § 19 Abs 3 Z 2 lit c: „nicht behobenen Mangels der formellen Erfordernisse,“
  * § 19 Abs 3 Z 2 lit d: „rechtskräftig entschiedener Sache und“
  * § 19 Abs 3 Z 2 lit e: „Mangels der Legitimation;“
  * § 19 Abs 3 Z 3: „die Einstellung des Verfahrens wegen Zurücknahme des Antrages oder wegen Klaglosstellung (§ 86);“
  * § 19 Abs 3 Z 4: „die Entscheidung in Rechtssachen, in denen die Rechtsfrage durch die bisherige Rechtsprechung des Verfassungsgerichtshofes bereits genügend klargestellt ist.“
  * § 19 Abs 4 Satz 1: „Der Verfassungsgerichtshof kann von einer mündlichen Verhandlung absehen, wenn die Schriftsätze der Parteien des verfassungsgerichtlichen Verfahrens und die dem Verfassungsgerichtshof vorgelegten Akten erkennen lassen, dass die mündliche Erörterung eine weitere Klärung der Rechtssache nicht erwarten lässt.“
  * § 19 Abs 4 Satz 2: „Dies gilt nicht bei Anträgen auf Mandatsverlust gemäß Art. 141 Abs. 1 lit. c B-VG.“
  * § 19 Abs 4 Satz 3: „(Anm.: Abs. 5 aufgehoben durch BGBl. I Nr. 92/2014)“
* **§ 19a VfGG:**
  * § 19a Abs 1 Satz 1: „Beschlüsse des Verfassungsgerichtshofes, dem Gerichtshof der Europäischen Union eine Frage zur Vorabentscheidung nach Art. 267 des Vertrags über die Arbeitsweise der Europäischen Union vorzulegen, sind den Parteien zuzustellen.“
  * § 19a Abs 1 Satz 2: „Hat der Verfassungsgerichtshof einen solchen Beschluss gefasst, so darf er bis zum Einlangen der Vorabentscheidung nur solche Handlungen vornehmen und nur solche Anordnungen und Entscheidungen treffen, die durch die Vorabentscheidung nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 19a Abs 2: „Ist die beantragte Vorabentscheidung noch nicht ergangen und hat der Verfassungsgerichtshof die Bestimmung, die Gegenstand seines Vorabentscheidungsantrages war, nicht mehr anzuwenden, so hat er diesen unverzüglich zurückzuziehen.“
* **§ 20 VfGG:**
  * § 20 Abs 1: „Verfahrensleitende Anordnungen im Vorverfahren und verfahrensleitende Anordnungen, die nur zur Vorbereitung der Entscheidung dienen, trifft der Referent ohne Gerichtsbeschluss.“
  * § 20 Abs 2: „Entscheidungen über die Gewährung von Verfahrenshilfe einschließlich jener über den Ersatz von Barauslagen trifft der Referent, solche über die Ab- oder die Zurückweisung eines Antrages auf Verfahrenshilfe im Falle, dass der Verfassungsgerichtshof nicht versammelt ist, der Präsident auf Antrag des Referenten.“
  * § 20 Abs 3: „Insbesondere kann der Referent zur Vorbereitung der Entscheidung die Vernehmung von Beteiligten, Zeugen, Sachverständigen und Auskunftspersonen, die Vornahme eines Augenscheines, die Herbeischaffung von Urkunden sowie Amts- und Gerichtsakten anordnen sowie Auskünfte von Verwaltungsbehörden und Gerichten einholen.“
  * § 20 Abs 4 Satz 1: „Die Verwaltungsbehörden und Gerichte können anlässlich der Vorlage von Akten an den Verfassungsgerichtshof verlangen, dass bestimmte Akten oder Aktenbestandteile im öffentlichen Interesse von der Akteneinsicht ausgenommen werden.“
  * § 20 Abs 4 Satz 2: „Hält der Referent das Verlangen für zu weitgehend, hat er die Verwaltungsbehörde bzw. das Gericht über seine Bedenken zu hören und allenfalls einen in nichtöffentlicher Sitzung zu fassenden Beschluss des Gerichtshofes einzuholen.“
  * § 20 Abs 4 Satz 3: „In Aktenbestandteile, die im Verwaltungsverfahren oder im Verfahren vor dem Gericht von der Akteneinsicht ausgenommen waren, darf Akteneinsicht jedoch nicht gewährt werden.“
  * § 20 Abs 4 Satz 4: „Die Verwaltungsbehörde bzw. das Gericht hat die in Betracht kommenden Aktenbestandteile anlässlich der Vorlage der Akten zu bezeichnen.“
  * § 20 Abs 5: „Der Referent kann die vorbereitenden Erhebungen selbst durchführen oder die zuständige Verwaltungsbehörde oder das zuständige Gericht darum ersuchen.“
  * § 20 Abs 6: „Die schriftlichen Ausfertigungen der Erkenntnisse, Beschlüsse und sonstigen Erledigungen des Verfassungsgerichtshofes werden unter Wiedergabe der auf der Urschrift beigesetzten Fertigungen von der Kanzlei mit dem Vermerk „Für die Richtigkeit der Ausfertigung“ beglaubigt.“
* **§ 20a VfGG:**
  * § 20a: „Unbeschadet des § 85 kann der Verfassungsgerichtshof in bei ihm anhängigen Rechtssachen durch Beschluss einstweiligen Rechtsschutz zuerkennen, wenn dies nach den Vorschriften des Unionsrechts erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): § 19 VfGG ein Treffer, §§ 19a, 20 und 20a VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §n“ im
RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.

* **RS0120947** (`ECLI:AT:AUSL000:1996:RS0120947`, Rechtssatz der Europäischen Kommission für Menschenrechte, Bsw16717/90 und Bsw32636/96, 21. 3. 2002; unter den Normen des Rechtssatzes steht „VfGG §19 Abs4“): »Da der österreichiche VfGH mündliche Verhandlungen nur auf Antrag einer Partei durchführt, ist bei Fehlen eines solchen Antrages Verzicht der Partei auf die mündliche Verhandlung anzunehmen. Wenn im gegenständlichen Fall (Individualbeschwerde wegen Witwerpension) kein öffentliches Interesse an der Durchführung einer mündlichen Verhandlung besteht, verletzt die Unterlassung einer solchen nicht Art 6 Abs 1 MRK.«
  Eingeordnet: Der Rechtssatz beschreibt die Praxis des VfGH zum Absehen von der Verhandlung und beurteilt sie am Maßstab des Art 6 Abs 1 EMRK; er stammt nicht vom VfGH.
  Er geht über den Wortlaut des geltenden § 19 Abs 4 Satz 1 hinaus (kein Parteiantrag im Text). Ob § 19 Abs 4 zur Zeit der Entscheidung (2002) gleich lautete, wurde nicht geprüft.

## Spannungen

**Wortlaut und Rechtssatz (ohne belegtes Auseinandergehen):** RS0120947 geht davon aus, dass der VfGH mündliche Verhandlungen nur auf Antrag einer Partei durchführt und ein fehlender Antrag als Verzicht gilt. § 19 Abs 4
Satz 1 knüpft das Absehen von der Verhandlung an die Aktenlage (die Schriftsätze und Akten erkennen lassen, dass „die mündliche Erörterung eine weitere Klärung der Rechtssache nicht erwarten lässt“) und nennt keinen Parteiantrag. Das Modell
rechnet nach dem geltenden Wortlaut und führt den Parteiantrag nicht (`verhandlung`). Die Rechtsprechung des VfGH zum geltenden § 19 Abs 4 wurde **nicht abgefragt**; ob sie vom Wortlaut abweicht, ist offen.

**Wortlautfragen:**

* § 19 Abs 1 nimmt die Erkenntnisse nach „§ 10, § 36d, § 92 und § 93 in Verbindung mit § 92“ von der Verhandlung aus; ob § 93 für sich genommen ebenfalls ausgenommen ist, sagt der Text nicht (nur „in Verbindung mit § 92“). Das Modell
  führt § 93 nicht als eigenen Ausnahmefall.
* § 20 Abs 2 regelt die Ab- oder Zurückweisung eines Antrags auf Verfahrenshilfe nur für den Fall, dass der Gerichtshof nicht versammelt ist (Präsident auf Antrag des Referenten); für den versammelten Gerichtshof sagt der Satz
  nichts (`nichtGeregelt`), nicht: der Gerichtshof entscheidet.
* § 19 Abs 3 Z 2 lit a spricht von „offenbarer“ Nichtzuständigkeit; die Offenbarkeit ist eine Wertung der Entscheidung selbst und nicht Teil dieses Modells (die Zurückweisungsgründe sind als Entscheidungsgegenstand geführt).

## Befunde

* **Das Erkenntnis folgt in der Regel einer öffentlichen mündlichen Verhandlung (`verhandlung`):** Ausgenommen sind die Erkenntnisse nach § 10, § 36d und § 92; für Beschlüsse nach Abs 3 gilt die nichtöffentliche Sitzung ohne Verhandlung
  auf Antrag des Referenten (`ohneVerhandlungBeschliessbar`); beim Absehen nach Abs 4 steht es im Ermessen des Gerichtshofes (`imErmessen`), wenn die Aktenlage nichts mehr erwarten lässt.
* **Mandatsverlust verlangt immer die Verhandlung (`mandatsverlust_immer_verhandlung`):** Das Absehen nach Abs 4 gilt nicht bei Anträgen auf Mandatsverlust nach Art 141 Abs 1 lit c B-VG.
* **Die klargestellte Rechtsfrage ist eine Wertung (`beschlussOhneVerhandlung`):** Z 4 greift nur bei „ja“; „offen“ lässt die Form offen.
* **Die Schranke nach der Vorlage endet mit der Vorabentscheidung (`schrankeNachVorlage`):** Zwischen Vorlage und Vorabentscheidung dürfen nur Handlungen und Entscheidungen erfolgen, die durch die Vorabentscheidung nicht beeinflusst werden können,
  oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten; vor der Vorlage und nach der Vorabentscheidung gibt es diese Schranke nicht.
* **Zurückziehung (`zurueckziehenPflicht`):** Das Ersuchen ist zurückzuziehen, wenn die Vorabentscheidung noch nicht ergangen ist und der Gerichtshof die Bestimmung nicht mehr anwendet.
* **Zuständigkeit im Verfahren (`zustaendigFuer`):** Der Referent ordnet verfahrensleitend an und gewährt die Verfahrenshilfe; die Ab- oder Zurückweisung trifft, wenn der Gerichtshof nicht versammelt ist, der Präsident auf Antrag des Referenten.
* **Akteneinsicht (`akteneinsicht`):** Was schon im Verwaltungs- oder Gerichtsverfahren von der Einsicht ausgenommen war, darf nie eingesehen werden; was die Behörde im öffentlichen Interesse ausnimmt und der Referent nicht für zu
  weitgehend hält, bleibt gesperrt; hält der Referent das Verlangen für zu weitgehend, entscheidet der Gerichtshof.
* **Einstweiliger Rechtsschutz (`einstweiligerRechtsschutzMoeglich`):** nur in anhängigen Rechtssachen und wenn das Unionsrecht ihn erfordert (Wertung); ohne Anhängigkeit steht das Nein fest.

**Annahmen:**

* Die Erkenntnisse nach § 36d und § 92 sind hier als Gegenstände ohne Verhandlung geführt; ihren Inhalt behandeln andere Pakete.
* Die Wertung mündliche Erörterung lässt eine weitere Klärung nicht erwarten ist Eingabe des Aufrufers.

## Mutationstest

`tools/mutiere.py`: 43 Mutanten, 38 gültig, 36 getötet, 2 überlebt, 5 ungültig. Beide Überlebenden vertauschen Argumente von `Wertung.oder`/`Wertung.und` (gleichwertig).

## Nicht modelliert

* @nicht-modelliert p19/abs2: Formvorschrift (Verkündung und Ausfertigung „im Namen der Republik“) ohne prüfbare Voraussetzung oder Rechtsfolge.
* @nicht-modelliert p19/abs4/satz3: Anmerkung (Abs. 5 aufgehoben durch BGBl. I Nr. 92/2014), keine geltende Regel.
* @nicht-modelliert p19a/abs1/satz1: Zustellung des Vorlagebeschlusses an die Parteien: Pflicht ohne Frist und Rechtsfolge; die Zustellung selbst regelt das ZustG.
* @nicht-modelliert p20/abs3: Aufzählung der Beweisbefugnisse des Referenten (Vernehmung, Augenschein, Urkunden, Akten, Auskünfte) ohne Voraussetzung, Frist oder Grenze.
* @nicht-modelliert p20/abs5: Befugnis des Referenten, Erhebungen selbst durchzuführen oder darum zu ersuchen, ohne Voraussetzung oder messbare Größe.
* @nicht-modelliert p20/abs6: Beglaubigung der Ausfertigungen durch die Kanzlei mit dem Vermerk „Für die Richtigkeit der Ausfertigung“: Formvorschrift ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VfGG.Entscheidungsform

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Verhandlung und Beschluss ohne Verhandlung (§ 19) -/

/-- Der Gegenstand der Entscheidung (für § 19 Abs 1, 3 und 4). -/
inductive Gegenstand where
  /-- Erkenntnis über die Enthebung eines Mitgliedes (§ 10). -/
  | enthebungNach10
  /-- Erkenntnis nach § 36d. -/
  | erkenntnisNach36d
  /-- Erkenntnis nach § 92. -/
  | erkenntnisNach92
  /-- Ablehnung der Behandlung eines Antrags oder einer Beschwerde (Art 139 Abs 1b, 140 Abs 1b, 144 Abs 2 B-VG; Abs 3 Z 1). -/
  | ablehnungDerBehandlung
  /-- Zurückweisung wegen offenbarer Nichtzuständigkeit (lit a), Fristversäumung (lit b), nicht behobenen Mangels (lit c), entschiedener Sache (lit d) oder Mangels der Legitimation (lit e; Abs 3 Z 2). -/
  | zurueckweisung
  /-- Einstellung wegen Zurücknahme oder Klaglosstellung (§ 86; Abs 3 Z 3). -/
  | einstellung
  /-- Entscheidung in Rechtssachen, in denen die Rechtsfrage durch die bisherige Rechtsprechung genügend klargestellt ist (Abs 3 Z 4; Wertung). -/
  | klargestellteRechtsfrage (klargestellt : Wertung)
  /-- Antrag auf Mandatsverlust nach Art 141 Abs 1 lit c B-VG. -/
  | mandatsverlust
  /-- Jedes andere Erkenntnis. -/
  | sonstigesErkenntnis
  deriving DecidableEq, Repr

/-- **§ 19 Abs 3:** Ohne weiteres Verfahren und ohne vorangegangene Verhandlung können in nichtöffentlicher Sitzung auf Antrag des Referenten beschlossen werden: die Ablehnung der Behandlung (Z 1), die Zurückweisung aus den Gründen
der Z 2, die Einstellung (Z 3) und die Entscheidung bei klargestellter Rechtsfrage (Z 4, Wertung).
@key p19/abs3/satz1
@key p19/abs3/z1
@key p19/abs3/z2/satz1
@key p19/abs3/z2/lita
@key p19/abs3/z2/litb
@key p19/abs3/z2/litc
@key p19/abs3/z2/litd
@key p19/abs3/z2/lite
@key p19/abs3/z3
@key p19/abs3/z4 -/
def beschlussOhneVerhandlung : Gegenstand → Wertung
  | .ablehnungDerBehandlung => .ja
  | .zurueckweisung => .ja
  | .einstellung => .ja
  | .klargestellteRechtsfrage w => w
  | _ => .nein

/-- Ob ein Beschluss ohne Verhandlung auch tatsächlich ergehen darf: Voraussetzung ist der Antrag des Referenten (Abs 3 Satz 1). -/
def ohneVerhandlungBeschliessbar (g : Gegenstand) (antragReferent : Bool) : Wertung :=
  if antragReferent then beschlussOhneVerhandlung g else .nein

/-- Ob eine mündliche Verhandlung erforderlich ist. -/
inductive Verhandlung where
  /-- Eine öffentliche mündliche Verhandlung ist erforderlich (Abs 1). -/
  | erforderlich
  /-- Keine Verhandlung nötig (Ausnahme nach Abs 1 oder Beschluss nach Abs 3). -/
  | nichtErforderlich
  /-- Der Gerichtshof kann nach Abs 4 von der Verhandlung absehen (Ermessen). -/
  | imErmessen
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 19 Abs 1 und 4:** Erkenntnisse werden nach öffentlicher mündlicher Verhandlung geschöpft, ausgenommen die nach § 10, § 36d und § 92 (Abs 1) und die Beschlüsse nach Abs 3 (die nichtöffentlich ergehen, wenn der Referent
beantragt: eigene Prüfung). Der Gerichtshof kann von der mündlichen Verhandlung absehen, wenn die Schriftsätze und Akten erkennen lassen, dass die mündliche Erörterung eine weitere Klärung nicht erwarten lässt
(`aktenlageLaesstNichtsErwarten`, Wertung), außer bei Anträgen auf Mandatsverlust.
@key p19/abs1
@key p19/abs4/satz1
@key p19/abs4/satz2 -/
def verhandlung (g : Gegenstand) (aktenlageLaesstNichtsErwarten : Wertung) : Verhandlung :=
  match g with
  | .enthebungNach10 => .nichtErforderlich
  | .erkenntnisNach36d => .nichtErforderlich
  | .erkenntnisNach92 => .nichtErforderlich
  | .mandatsverlust => .erforderlich
  | _ =>
    match aktenlageLaesstNichtsErwarten with
    | .ja => .imErmessen
    | .nein => .erforderlich
    | .offen => .offen

/-! ## Vorabentscheidung (§ 19a) und einstweiliger Rechtsschutz (§ 20a) -/

/-- Die Schranke, die ein Vorabentscheidungsersuchen für das weitere Verfahren bedeutet. -/
inductive Schranke where
  /-- Es besteht keine Schranke (kein Ersuchen oder die Vorabentscheidung ist eingelangt). -/
  | keine
  /-- Die Handlung oder Entscheidung ist trotz der Schranke erlaubt. -/
  | erlaubt
  /-- Die Handlung oder Entscheidung ist untersagt. -/
  | untersagt
  /-- Die Antwort hängt von offenen Wertungen ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 19a Abs 1 Satz 2:** Hat der Gerichtshof beschlossen, dem Gerichtshof der Europäischen Union eine Frage vorzulegen, darf er bis zum Einlangen der Vorabentscheidung nur Handlungen, Anordnungen und Entscheidungen vornehmen, die durch die
Vorabentscheidung nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.
@key p19a/abs1/satz2 -/
def schrankeNachVorlage (vorlageBeschlossen vorabentscheidungEingelangt : Bool)
    (nichtBeeinflussbar nichtAbschliessend keinAufschub : Wertung) : Schranke :=
  if !vorlageBeschlossen || vorabentscheidungEingelangt then .keine
  else
    match Wertung.oder nichtBeeinflussbar (Wertung.und nichtAbschliessend keinAufschub) with
    | .ja => .erlaubt
    | .nein => .untersagt
    | .offen => .offen

/-- **§ 19a Abs 2:** Ist die beantragte Vorabentscheidung noch nicht ergangen und wendet der Gerichtshof die Bestimmung, die Gegenstand seines Ersuchens war, nicht mehr an, hat er das Ersuchen zurückzuziehen.
@key p19a/abs2 -/
def zurueckziehenPflicht (vorabentscheidungErgangen bestimmungNichtMehrAnzuwenden : Bool) : Bool :=
  !vorabentscheidungErgangen && bestimmungNichtMehrAnzuwenden

/-- **§ 20a:** Unbeschadet des § 85 kann der Gerichtshof in anhängigen Rechtssachen durch Beschluss einstweiligen Rechtsschutz zuerkennen, wenn dies nach den Vorschriften des Unionsrechts erforderlich ist: nur in
anhängigen Rechtssachen (`nein`, wenn nicht) und bei Erforderlichkeit (Wertung); ob er es tut, steht in seinem Ermessen.
@key p20a/t1 -/
def einstweiligerRechtsschutzMoeglich (anhaengig : Bool) (unionsrechtlichErforderlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool anhaengig) unionsrechtlichErforderlich

/-! ## Zuständigkeit im Verfahren und Akteneinsicht (§ 20) -/

/-- Eine Anordnung oder Entscheidung im Verfahren. -/
inductive Anordnung where
  /-- Verfahrensleitende Anordnung im Vorverfahren oder zur Vorbereitung der Entscheidung (Abs 1). -/
  | verfahrensleitend
  /-- Gewährung der Verfahrenshilfe einschließlich des Ersatzes von Barauslagen (Abs 2). -/
  | verfahrenshilfeGewaehren
  /-- Ab- oder Zurückweisung eines Antrags auf Verfahrenshilfe (Abs 2). -/
  | verfahrenshilfeAbweisen
  deriving DecidableEq, Repr

/-- Wer zuständig ist. -/
inductive Zustaendig where
  /-- Der Referent, ohne Gerichtsbeschluss. -/
  | referent
  /-- Der Präsident auf Antrag des Referenten. -/
  | praesidentAufAntragReferent
  /-- Der Text sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 20 Abs 1 und 2:** Verfahrensleitende Anordnungen und die Gewährung der Verfahrenshilfe trifft der Referent; die Ab- oder Zurückweisung des Antrags auf Verfahrenshilfe, wenn der Gerichtshof nicht versammelt ist, der Präsident
auf Antrag des Referenten. Ist der Gerichtshof versammelt, sagt der Absatz dazu nichts.
@key p20/abs1
@key p20/abs2 -/
def zustaendigFuer (a : Anordnung) (gerichtshofVersammelt : Bool) : Zustaendig :=
  match a with
  | .verfahrensleitend => .referent
  | .verfahrenshilfeGewaehren => .referent
  | .verfahrenshilfeAbweisen => if gerichtshofVersammelt then .nichtGeregelt else .praesidentAufAntragReferent

/-- Wie über das Verlangen auf Ausnahme von der Akteneinsicht entschieden wurde. -/
inductive Verlangen where
  /-- Es wurde keine Ausnahme verlangt. -/
  | keines
  /-- Ausnahme verlangt, der Referent hält sie nicht für zu weitgehend. -/
  | unbeanstandet
  /-- Ausnahme verlangt, der Referent hält sie für zu weitgehend; der Beschluss des Gerichtshofes ist noch nicht gefasst. -/
  | beschlussAusstehend
  /-- Der Gerichtshof hat die Ausnahme beschlossen (das Verlangen war nicht zu weitgehend). -/
  | ausnahmeBeschlossen
  /-- Der Gerichtshof hat das Verlangen für zu weitgehend erklärt. -/
  | zuWeitgehendBeschlossen
  deriving DecidableEq, Repr

/-- Der Zustand der Akteneinsicht. -/
inductive Einsicht where
  /-- Die Einsicht ist gesperrt. -/
  | gesperrt
  /-- § 20 sagt zur Einsicht nichts (Einsicht nach den allgemeinen Regeln). -/
  | nichtGeregelt
  /-- Der Beschluss des Gerichtshofes steht aus. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 20 Abs 4:** Behörden und Gerichte können verlangen, dass Aktenbestandteile im öffentlichen Interesse von der Einsicht ausgenommen werden; hält der Referent das Verlangen für zu weitgehend, ist ein Beschluss des Gerichtshofes in
nichtöffentlicher Sitzung einzuholen. In Bestandteile, die schon im Verwaltungs- oder Gerichtsverfahren ausgenommen waren, darf nie Einsicht gewährt werden.
@key p20/abs4/satz1
@key p20/abs4/satz2
@key p20/abs4/satz3
@key p20/abs4/satz4 -/
def akteneinsicht (vorherAusgenommen : Bool) (v : Verlangen) : Einsicht :=
  if vorherAusgenommen then .gesperrt
  else match v with
    | .keines => .nichtGeregelt
    | .unbeanstandet => .gesperrt
    | .beschlussAusstehend => .offen
    | .ausnahmeBeschlossen => .gesperrt
    | .zuWeitgehendBeschlossen => .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- Beschluss ohne Verhandlung: alle Gegenstände; nur die Z 4 hängt von der Wertung ab. -/
theorem beschluss_beispiele :
    beschlussOhneVerhandlung .ablehnungDerBehandlung = .ja ∧ beschlussOhneVerhandlung .zurueckweisung = .ja ∧
    beschlussOhneVerhandlung .einstellung = .ja ∧ beschlussOhneVerhandlung (.klargestellteRechtsfrage .ja) = .ja ∧
    beschlussOhneVerhandlung (.klargestellteRechtsfrage .nein) = .nein ∧ beschlussOhneVerhandlung (.klargestellteRechtsfrage .offen) = .offen ∧
    beschlussOhneVerhandlung .sonstigesErkenntnis = .nein ∧ beschlussOhneVerhandlung .mandatsverlust = .nein ∧
    beschlussOhneVerhandlung .enthebungNach10 = .nein ∧ beschlussOhneVerhandlung .erkenntnisNach36d = .nein ∧
    beschlussOhneVerhandlung .erkenntnisNach92 = .nein := by decide

/-- Ohne Antrag des Referenten kein Beschluss ohne Verhandlung. -/
theorem antrag_noetig (g : Gegenstand) : ohneVerhandlungBeschliessbar g false = .nein := rfl

/-- Mit Antrag gilt die Liste des Abs 3. -/
theorem antrag_beispiele :
    ohneVerhandlungBeschliessbar .zurueckweisung true = .ja ∧ ohneVerhandlungBeschliessbar .zurueckweisung false = .nein ∧
    ohneVerhandlungBeschliessbar .sonstigesErkenntnis true = .nein ∧ ohneVerhandlungBeschliessbar (.klargestellteRechtsfrage .offen) true = .offen := by decide

/-- Verhandlung: die Ausnahmen des Abs 1, das Absehen nach Abs 4 und der Mandatsverlust. -/
theorem verhandlung_beispiele :
    verhandlung .enthebungNach10 .nein = .nichtErforderlich ∧ verhandlung .erkenntnisNach36d .ja = .nichtErforderlich ∧
    verhandlung .erkenntnisNach92 .offen = .nichtErforderlich ∧ verhandlung .sonstigesErkenntnis .ja = .imErmessen ∧
    verhandlung .sonstigesErkenntnis .nein = .erforderlich ∧ verhandlung .sonstigesErkenntnis .offen = .offen ∧
    verhandlung .mandatsverlust .ja = .erforderlich ∧ verhandlung .mandatsverlust .nein = .erforderlich ∧
    verhandlung .mandatsverlust .offen = .erforderlich := by decide

/-- Beim Mandatsverlust gilt die Verhandlungspflicht ohne Rücksicht auf die Aktenlage. -/
theorem mandatsverlust_immer_verhandlung (w : Wertung) : verhandlung .mandatsverlust w = .erforderlich := rfl

/-- Schranke nach Vorlage: keine ohne Vorlage und nach Eingang der Vorabentscheidung; dazwischen erlaubt, untersagt oder offen je nach den Wertungen; „nicht beeinflussbar“ allein genügt;
die zweite Alternative verlangt beide Teile. -/
theorem schranke_beispiele :
    schrankeNachVorlage false false .nein .nein .nein = .keine ∧ schrankeNachVorlage true true .nein .nein .nein = .keine ∧
    schrankeNachVorlage true false .ja .nein .nein = .erlaubt ∧ schrankeNachVorlage true false .nein .ja .ja = .erlaubt ∧
    schrankeNachVorlage true false .nein .ja .nein = .untersagt ∧ schrankeNachVorlage true false .nein .nein .ja = .untersagt ∧
    schrankeNachVorlage true false .nein .nein .nein = .untersagt ∧ schrankeNachVorlage true false .offen .nein .nein = .offen ∧
    schrankeNachVorlage true false .offen .ja .ja = .erlaubt ∧ schrankeNachVorlage true false .nein .offen .ja = .offen ∧
    schrankeNachVorlage false true .ja .ja .ja = .keine := by decide

/-- Zurückziehen: nur wenn die Vorabentscheidung noch aussteht und die Bestimmung nicht mehr anzuwenden ist. -/
theorem zurueckziehen_beispiele :
    zurueckziehenPflicht false true = true ∧ zurueckziehenPflicht true true = false ∧ zurueckziehenPflicht false false = false ∧
    zurueckziehenPflicht true false = false := by decide

/-- Einstweiliger Rechtsschutz: nur anhängig und erforderlich; fehlende Anhängigkeit ist ein feststehendes Nein auch bei offener Erforderlichkeit. -/
theorem rechtsschutz_beispiele :
    einstweiligerRechtsschutzMoeglich true .ja = .ja ∧ einstweiligerRechtsschutzMoeglich true .nein = .nein ∧
    einstweiligerRechtsschutzMoeglich true .offen = .offen ∧ einstweiligerRechtsschutzMoeglich false .ja = .nein ∧
    einstweiligerRechtsschutzMoeglich false .offen = .nein := by decide

/-- Zuständigkeit: alle Anordnungen, versammelt und nicht versammelt. -/
theorem zustaendigkeit_beispiele :
    zustaendigFuer .verfahrensleitend true = .referent ∧ zustaendigFuer .verfahrensleitend false = .referent ∧
    zustaendigFuer .verfahrenshilfeGewaehren true = .referent ∧ zustaendigFuer .verfahrenshilfeGewaehren false = .referent ∧
    zustaendigFuer .verfahrenshilfeAbweisen false = .praesidentAufAntragReferent ∧ zustaendigFuer .verfahrenshilfeAbweisen true = .nichtGeregelt := by decide

/-- Akteneinsicht: früher Ausgenommenes bleibt immer gesperrt; sonst nach dem Verlangen. -/
theorem akteneinsicht_beispiele :
    akteneinsicht true .keines = .gesperrt ∧ akteneinsicht true .zuWeitgehendBeschlossen = .gesperrt ∧ akteneinsicht true .beschlussAusstehend = .gesperrt ∧
    akteneinsicht false .keines = .nichtGeregelt ∧ akteneinsicht false .unbeanstandet = .gesperrt ∧ akteneinsicht false .beschlussAusstehend = .offen ∧
    akteneinsicht false .ausnahmeBeschlossen = .gesperrt ∧ akteneinsicht false .zuWeitgehendBeschlossen = .nichtGeregelt := by decide

/-- Früher ausgenommene Aktenbestandteile sind nie einsehbar, gleich was verlangt wurde (Abs 4 Satz 3). -/
theorem vorher_ausgenommen_gesperrt (v : Verlangen) : akteneinsicht true v = .gesperrt := rfl

end AustrianLawLean.VfGG.Entscheidungsform
