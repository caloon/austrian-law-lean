import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Zweck und Gang des Ermittlungsverfahrens: Vorfragen, Schluss des Verfahrens, Dolmetscher (§§ 37, 38, 38a, 39, 39a AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 37 (`NOR12066794`), § 38 (`NOR40148218`), § 38a (`NOR40132476`), § 39 (`NOR40205606`), § 39a (`NOR40272694`).
Die Fristen rechnen nach `AVG.Fristen` (§§ 32, 33 AVG, in diesem Worktree vorhanden). Die Parteistellung steht in `AVG.Bescheid`; die Zustellung in den Modulen der `ZustG`.

Zitate:
* **§ 37 AVG:**
  * § 37 Satz 1: „Zweck des Ermittlungsverfahrens ist, den für die Erledigung einer Verwaltungssache maßgebenden Sachverhalt festzustellen und den Parteien Gelegenheit zur Geltendmachung ihrer Rechte und rechtlichen Interessen zu geben.“
  * § 37 Satz 2: „Nach einer Antragsänderung (§ 13 Abs. 8) hat die Behörde das Ermittlungsverfahren insoweit zu ergänzen, als dies im Hinblick auf seinen Zweck notwendig ist.“
* **§ 38 AVG:**
  * § 38 Satz 1: „Sofern die Gesetze nicht anderes bestimmen, ist die Behörde berechtigt, im Ermittlungsverfahren auftauchende Vorfragen, die als Hauptfragen von anderen Verwaltungsbehörden oder von den Gerichten zu entscheiden wären, nach der über die maßgebenden Verhältnisse gewonnenen eigenen Anschauung zu beurteilen und diese Beurteilung ihrem Bescheid zugrunde zu legen.“
  * § 38 Satz 2: „Sie kann aber auch das Verfahren bis zur rechtskräftigen Entscheidung der Vorfrage aussetzen, wenn die Vorfrage schon den Gegenstand eines anhängigen Verfahrens bei der zuständigen Verwaltungsbehörde bzw. beim zuständigen Gericht bildet oder ein solches Verfahren gleichzeitig anhängig gemacht wird.“
* **§ 38a AVG:**
  * § 38a Abs 1: „Hat die Behörde dem Gerichtshof der Europäischen Union eine Frage zur Vorabentscheidung nach Art. 267 des Vertrags über die Arbeitsweise der Europäischen Union vorgelegt, so dürfen bis zum Einlangen der Vorabentscheidung nur solche Handlungen vorgenommen oder Entscheidungen und Verfügungen getroffen werden, die durch die Vorabentscheidung nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 38a Abs 2: „Erachtet die Behörde die noch nicht ergangene Vorabentscheidung für ihre Entscheidung in der Sache als nicht mehr erforderlich, so hat sie ihren Antrag unverzüglich zurückzuziehen.“
* **§ 39 AVG:**
  * § 39 Abs 1: „Für die Durchführung des Ermittlungsverfahrens sind die Verwaltungsvorschriften maßgebend.“
  * § 39 Abs 2 Satz 1: „Soweit die Verwaltungsvorschriften hierüber keine Anordnungen enthalten, hat die Behörde von Amts wegen vorzugehen und unter Beobachtung der in diesem Teil enthaltenen Vorschriften den Gang des Ermittlungsverfahrens zu bestimmen.“
  * § 39 Abs 2 Satz 2: „Sie kann insbesondere von Amts wegen oder auf Antrag eine mündliche Verhandlung durchführen und mehrere Verwaltungssachen zur gemeinsamen Verhandlung und Entscheidung verbinden oder sie wieder trennen.“
  * § 39 Abs 2 Satz 3: „Die Behörde hat sich bei allen diesen Verfahrensanordnungen von Rücksichten auf möglichste Zweckmäßigkeit, Raschheit, Einfachheit und Kostenersparnis leiten zu lassen.“
  * § 39 Abs 2a: „Jede Partei hat ihr Vorbringen so rechtzeitig und vollständig zu erstatten, dass das Verfahren möglichst rasch durchgeführt werden kann (Verfahrensförderungspflicht).“
  * § 39 Abs 2b Satz 1: „Sind nach den Verwaltungsvorschriften für ein Vorhaben mehrere Bewilligungen, Genehmigungen oder bescheidmäßige Feststellungen erforderlich und werden diese unter einem beantragt, so hat die Behörde die Verfahren zur gemeinsamen Verhandlung und Entscheidung zu verbinden und mit den von anderen Behörden geführten Verfahren zu koordinieren.“
  * § 39 Abs 2b Satz 2: „Eine getrennte Verfahrensführung ist zulässig, wenn diese im Interesse der Zweckmäßigkeit, Raschheit, Einfachheit und Kostenersparnis gelegen ist.“
  * § 39 Abs 3 Satz 1: „Wenn die Sache zur Entscheidung reif ist, kann die Behörde das Ermittlungsverfahren durch Verfahrensanordnung für geschlossen erklären.“
  * § 39 Abs 3 Satz 2: „Die Erklärung hat nach Möglichkeit in der mündlichen Verhandlung, in allen anderen Fällen schriftlich zu ergehen.“
  * § 39 Abs 4 Satz 1: „Das Ermittlungsverfahren ist auf Antrag fortzusetzen, wenn eine Partei glaubhaft macht, dass Tatsachen oder Beweismittel ohne ihr Verschulden nicht geltend gemacht werden konnten und allein oder in Verbindung mit dem sonstigen Ergebnis des Ermittlungsverfahrens voraussichtlich einen im Hauptinhalt des Spruches anders lautenden Bescheid herbeiführen würden.“
  * § 39 Abs 4 Satz 2: „Die Entscheidung über den Antrag erfolgt durch Verfahrensanordnung.“
  * § 39 Abs 4 Satz 3: „Die Behörde kann das Ermittlungsverfahren jederzeit von Amts wegen fortsetzen.“
  * § 39 Abs 5: „Soweit in den Verwaltungsvorschriften nicht anderes bestimmt ist, gilt das Ermittlungsverfahren als nicht geschlossen, wenn der Bescheid nicht binnen acht Wochen ab jenem Zeitpunkt, zu dem erstmals einer Partei gegenüber das Ermittlungsverfahren für geschlossen erklärt worden ist, gegenüber einer Partei erlassen wird.“
* **§ 39a AVG:**
  * § 39a Abs 1 Satz 1: „Ist eine Partei oder eine zu vernehmende Person der deutschen Sprache nicht hinreichend kundig, stumm, gehörlos oder hochgradig hörbehindert, so ist erforderlichenfalls der der Behörde beigegebene oder zur Verfügung stehende Dolmetscher (Amtsdolmetscher) beizuziehen.“
  * § 39a Abs 1 Satz 2: „Die §§ 52 Abs. 2 und 3 und 53 sind anzuwenden.“
  * § 39a Abs 2: „Als Dolmetscher im Sinne dieses Bundesgesetzes gelten auch die Übersetzer.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: § 37 (2 Treffer), § 38 (4), § 38a (0), § 39 (3), § 39a (0). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter „AVG §38a“ und „AVG §39a“ im RIS (Justiz) nichts verzeichnet ist.
* **§ 37:** RS0105560 (OGH 1Ob2191/96d, 25. 6. 1996): »Die Wahrung des Parteiengehörs ist mit einem Anspruch auf persönliche Anwesenheit bei einer Beweisaufnahme nicht gleichzusetzen«; ebenso kein Anspruch, »zu einem bestimmten Zeitpunkt als Partei gehört zu werden«. Das Modell bildet das Parteiengehör nicht ab (siehe `AVG.Beweise`); der Rechtssatz schränkt nur ein, was „Gelegenheit zur Geltendmachung“ heißt. RS0049652 (zu § 45 Abs 3 in Verbindung mit § 37) steht in `AVG.Beweise`.
* **§ 38, Vorfrage und Rechtsprechungssatz:** RS0036845 (OGH 1Ob34/84 u. a., 13. 11. 2003): »Keine Vorfrage liegt vor, wenn zwei verschiedene Akte über Rechte und Pflichten zu ergehen haben, die von verschiedenen Behörden nach verschiedenen Gesichtspunkten zu erlassen sind.« Das Modell setzt das als Ausschluss um (`zwei_akte_keine_vorfrage`); es geht über den Wortlaut des § 38 hinaus.
* **§ 38, ohne Umsetzung:** RS0037032 (OGH 2Ob601/85, 2. 12. 1986): »Ein "Bindungskonflikt" kann nur dort entstehen, wo eine Behörde bei Entscheidung einer Rechtsfrage eine Vorfrage zu beurteilen hat, über welche eine andere Behörde als Hauptfrage rechtskräftig abgesprochen hat.« RS0049665 (OGH 3Ob617/89, 14. 3. 1990): »Die Verwaltungsbehörde ist an die Beurteilung einer Vorfrage eines gerichtlichen Verfahrens durch das Gericht nicht gebunden.« RS0045514 (OGH 9ObA12/92, 26. 3. 1996) betrifft die Rechtskraftwirkung einer Garagenzuweisung auf einen Rechtsweg und trägt zur Rechenregel nichts bei. Die Bindung an eine rechtskräftige Entscheidung der Hauptfrage durch eine andere Behörde ist nicht modelliert.
* **§ 39:** RS0049771 (OGH 1Ob8/90, 12. 9. 1990): »Der Umfang der amtswegigen Prüfungspflicht der Behörde (Offizialmaxime) ergibt sich aus § 39 Abs 2 AVG.« Das Modell nimmt das als Begründung der Vorrangregel (`quelleDerRegel`). RS0049555 und RS0049553 (OGH 3Ob507/81, Mietengesetz, Schlichtungsstelle) betreffen die übergangene Partei und die Parteistellung des Hauseigentümers in einem Verfahren nach dem Mietengesetz und tragen zur Rechenregel nichts bei.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (die Rechtssätze bestätigen oder ergänzen den Wortlaut, ein Auseinandergehen ist nicht belegt).

## Befunde

* **Vorfragen (`eigene_beurteilung_ohne_vorbehalt`, `aussetzung_nur_bei_anhaengigkeit`, `zwei_akte_keine_vorfrage`):** Die eigene Beurteilung ist erlaubt, wenn eine Vorfrage vorliegt und kein Gesetz Abweichendes bestimmt; die Aussetzung nur, wenn die Frage schon anhängig ist oder gleichzeitig anhängig gemacht wird.
* **Vorabentscheidung (`vorabentscheidung_beschraenkt`):** Nach der Vorlage an den EuGH sind bis zum Einlangen nur Handlungen zulässig, die die Entscheidung nicht beeinflusst, oder die die Frage nicht abschließend regeln und keinen Aufschub dulden.
* **Verbindung der Verfahren (`verbindung_geboten`):** Mehrere Bewilligungen, unter einem beantragt, sind zu verbinden, außer die getrennte Führung ist zweckmäßig.
* **Schluss des Verfahrens (`schluss_grenze_acht_wochen`, `schluss_ende_verschoben`):** Der Bescheid muss binnen acht Wochen ab der ersten Schlusserklärung erlassen werden, sonst gilt das Ermittlungsverfahren als nicht geschlossen; der letzte Tag der Frist ist noch rechtzeitig, der Folgetag nicht, und ein freier Endtag verschiebt das Ende nach § 33 Abs 2.
* **Fortsetzung (`fortsetzung_braucht_antrag_und_merkmale`):** Die Fortsetzung auf Antrag verlangt den Antrag, die Glaubhaftmachung, das fehlende Verschulden und einen voraussichtlich anders lautenden Spruch.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob § 33 Abs 2 AVG (freie Tage am Fristende) auf die Achtwochenfrist des Abs 5 anwendbar ist, sagt der Text nicht; das Modell rechnet sie wie jede nach Wochen bestimmte Frist (`achtWochenEnde`).
* Ob der Vorbehalt „Sofern die Gesetze nicht anderes bestimmen“ in § 38 Satz 1 auch für die Aussetzung nach Satz 2 gilt, sagt der Text nicht; das Modell liest Satz 2 als davon unabhängig (`aussetzung_unabhaengig_vom_vorbehalt`).
* Ob die zweite Alternative des § 38a Abs 1 („keinen Aufschub gestatten“) bedeutet, dass die Handlung keinen Aufschub duldet, ist eine Auslegung des Wortlauts; das Modell liest es so.

* Auf welche Dolmetscher der Verweis des § 39a Abs 1 Satz 2 auf §§ 52 Abs 2 und 3 und 53 zielt (Amtsdolmetscher oder nichtamtliche), sagt der Text nicht; das Modell überträgt die Regeln nicht (siehe Nicht modelliert).

**Annahmen:**
* Zeiten sind ganze Tage ab dem Zeitpunkt der Erklärung und der Erlassung; der Aufrufer nennt den Kalender der freien Tage (`AVG.Fristen`). `ja` beim Schluss heißt: Das Ermittlungsverfahren gilt als geschlossen; `offen` heißt: kein Bescheid, aber die Frist läuft noch.
* Alle Wertungen (Entscheidungsreife, Verschulden, Zweckmäßigkeit) sind Eingaben mit der Voreinstellung offen.

## Nicht modelliert

* @nicht-modelliert p39/abs2/satz2: Aufzählung von Befugnissen im Ermessen der Behörde („kann“) ohne Voraussetzungen, die rechnerisch zu prüfen wären.
* @nicht-modelliert p39/abs2/satz3: Leitlinie für die Behörde (Zweckmäßigkeit, Raschheit, Einfachheit, Kostenersparnis), eine Auslegungsregel ohne Rechenregel; die Zweckmäßigkeit geht in `verbindungGeboten` als Wertung ein.
* @nicht-modelliert p39/abs2a: Mitwirkungspflicht der Partei („Verfahrensförderungspflicht“) ohne eigene Rechtsfolge im Text; Folgen (Präklusion nach § 39 Abs 3 in Verbindung mit § 41 Abs 2 Satz 3) stehen in `AVG.MuendlicheVerhandlung`.
* @nicht-modelliert p39/abs3/satz1: Ermessensnorm („kann“); die einzige Voraussetzung (Entscheidungsreife der Sache) ist selbst die Wertung der Behörde, eine Rechenregel gäbe es nicht.
* @nicht-modelliert p39/abs3/satz2: Formvorschrift für die Schlusserklärung („nach Möglichkeit in der mündlichen Verhandlung“), eine Sollvorschrift ohne messbare Voraussetzung.
* @nicht-modelliert p39/abs4/satz2: Die Entscheidung über den Fortsetzungsantrag ergeht durch Verfahrensanordnung, eine Formvorschrift ohne Rechenregel.
* @nicht-modelliert p39/abs4/satz3: Ermessensnorm ohne Voraussetzungen („jederzeit“).
* @nicht-modelliert p39a/abs1/satz2: Verweis „Die §§ 52 Abs. 2 und 3 und 53 sind anzuwenden.“ Die Rechenregeln dieser Vorschriften stehen in `AVG.Sachverstaendige`. Auf Dolmetscher übertragen sind sie hier nicht, weil der Text offen lässt, welcher Dolmetscher gemeint ist: Satz 1 nennt den Amtsdolmetscher, § 52 Abs 2 und 3 betreffen nach ihrem Wortlaut nichtamtliche Sachverständige (§ 53 Abs 1 unterscheidet Amts- und andere Sachverständige). Eine Zuordnung wäre eine Lesart des Aufrufers und kein Ergebnis aus dem Wortlaut.
* @nicht-modelliert p39a/abs2: Begriffsbestimmung (Übersetzer gelten als Dolmetscher) ohne Rechenregel.
* Die Wiederaufnahme des Verfahrens, die Verbindung im Einzelnen (Koordinierung mit anderen Behörden) und die Folgen der Verfahrensanordnung im Rechtsmittel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 38, 38a, 39, 39a AVG (Vorfragen, Vorabentscheidung, Verbindung, Schluss des Ermittlungsverfahrens in acht Wochen, Dolmetscher), OGH RS0036845, RS0049771 | `zwei_akte_keine_vorfrage`, `aussetzung_nur_bei_anhaengigkeit`, `vorabentscheidung_beschraenkt`, `schluss_grenze_acht_wochen`, `fortsetzung_braucht_antrag_und_merkmale`

namespace AustrianLawLean.AVG.ZweckGangErmittlungsverfahrens

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen kalender2026 tagNr wtNr)

/-! ### § 37: Ergänzung nach Antragsänderung -/

/-- § 37 Satz 2: Nach einer Antragsänderung (§ 13 Abs 8) ist das Ermittlungsverfahren zu ergänzen, soweit es im Hinblick auf
    seinen Zweck notwendig ist. `ja`: geboten; `nein`: Diese Bestimmung gebietet keine Ergänzung (andere Normen sind nicht
    geprüft); `offen`: Ob die Ergänzung notwendig ist, steht nicht fest.
    @key p37/t1/satz1, p37/t1/satz2 -/
def ergaenzungGeboten (antragsaenderung : Bool) (notwendig : Wertung) : Wertung :=
  und (ofBool antragsaenderung) notwendig

/-! ### § 38: Vorfragen -/

/-- Die Lage einer Vorfrage im Ermittlungsverfahren. -/
structure Vorfrage where
  /-- Die Frage wäre als Hauptfrage von einer anderen Verwaltungsbehörde oder einem Gericht zu entscheiden. -/
  hauptfrageAndererStelle : Wertung := .offen
  /-- Es sind zwei verschiedene Akte über Rechte und Pflichten zu erlassen, von verschiedenen Behörden nach verschiedenen
      Gesichtspunkten (RS0036845). -/
  zweiVerschiedeneAkte : Bool
  /-- Ein Gesetz bestimmt für diese Frage etwas anderes (Vorbehalt des Satzes 1). -/
  gesetzBestimmtAnderes : Wertung := .offen
  /-- Die Frage bildet schon den Gegenstand eines anhängigen Verfahrens bei der zuständigen Behörde oder dem zuständigen Gericht. -/
  verfahrenAnhaengig : Bool
  /-- Ein solches Verfahren wird gleichzeitig anhängig gemacht. -/
  wirdGleichzeitigAnhaengig : Bool

/-- Liegt eine Vorfrage vor? Nach dem Wortlaut, wenn die Frage als Hauptfrage anderswo zu entscheiden wäre; nach RS0036845 nicht,
    wenn zwei verschiedene Akte zu erlassen sind. Feststehend schlägt offen.
    @key p38/t1/satz1 -/
def Vorfrage.liegtVor (v : Vorfrage) : Wertung :=
  if v.zweiVerschiedeneAkte then nein else v.hauptfrageAndererStelle

/-- § 38 Satz 1: Die Behörde darf die Vorfrage selbst beurteilen und ihrem Bescheid zugrunde legen, wenn eine Vorfrage vorliegt
    und kein Gesetz Abweichendes bestimmt.
    @key p38/t1/satz1 -/
def Vorfrage.eigeneBeurteilung (v : Vorfrage) : Wertung :=
  und v.liegtVor (nicht v.gesetzBestimmtAnderes)

/-- § 38 Satz 2: Die Behörde darf das Verfahren aussetzen, wenn eine Vorfrage vorliegt und das Verfahren darüber schon
    anhängig ist oder gleichzeitig anhängig gemacht wird.
    @key p38/t1/satz2 -/
def Vorfrage.aussetzung (v : Vorfrage) : Wertung :=
  und v.liegtVor (ofBool (v.verfahrenAnhaengig || v.wirdGleichzeitigAnhaengig))

/-- Ein Beispiel: Vorfrage liegt vor, kein Gesetz bestimmt Abweichendes, kein Verfahren anhängig. -/
def musterVorfrage : Vorfrage where
  hauptfrageAndererStelle := .ja
  zweiVerschiedeneAkte := false
  gesetzBestimmtAnderes := .nein
  verfahrenAnhaengig := false
  wirdGleichzeitigAnhaengig := false

/-- Eigene Beurteilung ohne Vorbehalt; ein Vorbehalt eines Gesetzes sperrt sie, ein offener Vorbehalt macht sie offen. -/
theorem eigene_beurteilung_ohne_vorbehalt :
    musterVorfrage.eigeneBeurteilung = ja ∧
    { musterVorfrage with gesetzBestimmtAnderes := .ja }.eigeneBeurteilung = nein ∧
    { musterVorfrage with gesetzBestimmtAnderes := .offen }.eigeneBeurteilung = offen := by decide

/-- Aussetzung nur bei Anhängigkeit; jede der beiden Alternativen genügt. -/
theorem aussetzung_nur_bei_anhaengigkeit :
    musterVorfrage.aussetzung = nein ∧
    { musterVorfrage with verfahrenAnhaengig := true }.aussetzung = ja ∧
    { musterVorfrage with wirdGleichzeitigAnhaengig := true }.aussetzung = ja := by decide

/-- Lesart: Die Aussetzung hängt nicht am Vorbehalt der Gesetze (siehe Wortlautfragen). -/
theorem aussetzung_unabhaengig_vom_vorbehalt (w : Wertung) :
    { musterVorfrage with verfahrenAnhaengig := true, gesetzBestimmtAnderes := w }.aussetzung = ja := by
  cases w <;> decide

/-- RS0036845: Bei zwei verschiedenen Akten liegt keine Vorfrage vor, auch wenn die Frage anderswo zu entscheiden wäre. -/
theorem zwei_akte_keine_vorfrage (v : Vorfrage) (h : v.zweiVerschiedeneAkte = true) :
    v.liegtVor = nein ∧ v.eigeneBeurteilung = nein ∧ v.aussetzung = nein := by
  simp [Vorfrage.liegtVor, Vorfrage.eigeneBeurteilung, Vorfrage.aussetzung, h, und, nicht]

/-- Ist die Vorfrage noch offen, bleibt die eigene Beurteilung offen (und nicht unzulässig). -/
theorem vorfrage_offen_bleibt_offen :
    { musterVorfrage with hauptfrageAndererStelle := .offen }.eigeneBeurteilung = offen := by decide

/-! ### § 38a: Vorabentscheidung des Gerichtshofes der Europäischen Union -/

/-- Eine Handlung der Behörde während des Vorabentscheidungsverfahrens. -/
structure Handlung where
  /-- Die Vorabentscheidung kann die Handlung beeinflussen. -/
  beeinflusst : Wertung := .offen
  /-- Die Handlung regelt die Frage abschließend. -/
  regeltAbschliessend : Wertung := .offen
  /-- Die Handlung gestattet keinen Aufschub. -/
  duldetKeinenAufschub : Wertung := .offen

/-- § 38a Abs 1: Ist die Frage vorgelegt und die Vorabentscheidung noch nicht eingelangt, ist die Handlung zulässig, wenn die
    Vorabentscheidung sie nicht beeinflussen kann, oder wenn sie die Frage nicht abschließend regelt und keinen Aufschub
    gestattet. Sonst steht § 38a der Handlung nicht entgegen (`ja`).
    @key p38a/abs1 -/
def Handlung.zulaessig (vorgelegt eingelangt : Bool) (h : Handlung) : Wertung :=
  if vorgelegt && !eingelangt then
    oder (nicht h.beeinflusst) (und (nicht h.regeltAbschliessend) h.duldetKeinenAufschub)
  else ja

/-- § 38a Abs 2: Hält die Behörde die noch nicht ergangene Vorabentscheidung nicht mehr für erforderlich, ist der Antrag
    unverzüglich zurückzuziehen. `nein`: Abs 2 greift nicht (die Entscheidung ist ergangen oder nichts vorgelegt).
    @key p38a/abs2 -/
def rueckziehungGeboten (vorgelegt eingelangt : Bool) (nichtMehrErforderlich : Wertung) : Wertung :=
  und (ofBool (vorgelegt && !eingelangt)) nichtMehrErforderlich

/-- Während des Verfahrens sind nur die genannten Handlungen zulässig; davor und danach ist § 38a kein Hindernis. -/
theorem vorabentscheidung_beschraenkt :
    ({ beeinflusst := .ja, regeltAbschliessend := .ja, duldetKeinenAufschub := .nein } : Handlung).zulaessig true false = nein ∧
    ({ beeinflusst := .nein } : Handlung).zulaessig true false = ja ∧
    ({ beeinflusst := .ja, regeltAbschliessend := .nein, duldetKeinenAufschub := .ja } : Handlung).zulaessig true false = ja ∧
    ({ beeinflusst := .ja, regeltAbschliessend := .ja, duldetKeinenAufschub := .ja } : Handlung).zulaessig true false = nein ∧
    ({ beeinflusst := .ja, regeltAbschliessend := .nein, duldetKeinenAufschub := .nein } : Handlung).zulaessig true false = nein ∧
    ({ beeinflusst := .ja, regeltAbschliessend := .ja, duldetKeinenAufschub := .nein } : Handlung).zulaessig true true = ja ∧
    ({ beeinflusst := .ja, regeltAbschliessend := .ja, duldetKeinenAufschub := .nein } : Handlung).zulaessig false false = ja := by
  decide

/-- Offen bleibt offen: Steht nicht fest, ob die Vorabentscheidung die Handlung beeinflusst, ist die Handlung nicht entschieden. -/
theorem vorabentscheidung_offen :
    ({ beeinflusst := .offen, regeltAbschliessend := .ja } : Handlung).zulaessig true false = offen := by decide

/-- Abs 2: Zurückziehen nur bei noch nicht ergangener Vorabentscheidung. -/
theorem rueckziehung_nur_vor_entscheidung :
    rueckziehungGeboten true false .ja = ja ∧ rueckziehungGeboten true true .ja = nein ∧
    rueckziehungGeboten false false .ja = nein ∧ rueckziehungGeboten true false .offen = offen := by decide

/-! ### § 39: Gang des Ermittlungsverfahrens -/

/-- Woher die Regeln für den Gang des Verfahrens kommen. -/
inductive Quelle where
  /-- Die Verwaltungsvorschriften (Abs 1). -/
  | verwaltungsvorschrift
  /-- Das AVG: Die Behörde geht von Amts wegen vor (Abs 2 Satz 1). -/
  | avgVonAmtsWegen
  deriving DecidableEq, Repr

/-- § 39 Abs 1 und Abs 2 Satz 1: Enthalten die Verwaltungsvorschriften Anordnungen, sind sie maßgebend; sonst geht die Behörde
    nach dem AVG von Amts wegen vor (Offizialmaxime, RS0049771).
    @key p39/abs1, p39/abs2/satz1 -/
def quelleDerRegel (vorschriftEnthaeltAnordnung : Bool) : Quelle :=
  if vorschriftEnthaeltAnordnung then .verwaltungsvorschrift else .avgVonAmtsWegen

/-- § 39 Abs 2b: Müssen nach den Verwaltungsvorschriften mehrere Bewilligungen eingeholt werden und werden sie unter einem
    beantragt, sind die Verfahren zu verbinden; getrennt darf sie die Behörde führen, wenn das zweckmäßig ist.
    `nein` heißt: Abs 2b gebietet die Verbindung nicht.
    @key p39/abs2b/satz1, p39/abs2b/satz2 -/
def verbindungGeboten (mehrereErforderlich untereinemBeantragt : Bool) (getrenntZweckmaessig : Wertung) : Wertung :=
  und (ofBool (mehrereErforderlich && untereinemBeantragt)) (nicht getrenntZweckmaessig)

/-- § 39 Abs 4 Satz 1: Das Ermittlungsverfahren ist auf Antrag fortzusetzen, wenn eine Partei glaubhaft macht, dass Tatsachen oder
    Beweismittel ohne ihr Verschulden nicht geltend gemacht werden konnten, und diese allein oder mit dem sonstigen Ergebnis voraussichtlich
    einen im Hauptinhalt des Spruches anders lautenden Bescheid herbeiführen würden. Vier Merkmale: der Antrag (Tatsache), die
    Glaubhaftmachung, das fehlende Verschulden und die voraussichtlich andere Entscheidung (je Wertung mit der Voreinstellung offen).
    `nein`: Ohne Antrag gebietet dieser Satz keine Fortsetzung (Satz 3 lässt sie von Amts wegen zu).
    @key p39/abs4/satz1 -/
def fortsetzungGeboten (antrag : Bool) (glaubhaftGemacht ohneVerschulden anderslautendVoraussichtlich : Wertung) : Wertung :=
  und (ofBool antrag) (und glaubhaftGemacht (und ohneVerschulden anderslautendVoraussichtlich))

/-- § 39 Abs 5: Das Ende der Achtwochenfrist ab der ersten Schlusserklärung (nach `AVG.Fristen`). -/
def achtWochenEnde (k : Kalender) (erstmalsGeschlossen : Tag) : Tag := fristEndeWochen k erstmalsGeschlossen 8

/-- § 39 Abs 5: Das Ermittlungsverfahren gilt als geschlossen (`ja`), wenn der Bescheid binnen acht Wochen ab der ersten
    Schlusserklärung gegenüber einer Partei erlassen wurde; sonst gilt es als nicht geschlossen (`nein`). Ist noch kein Bescheid
    erlassen und die Frist läuft noch, ist es offen. Bestimmen die Verwaltungsvorschriften anderes, ist es ebenfalls offen
    (andere Regelung, nicht geprüft).
    @key p39/abs5 -/
def schlussGilt (k : Kalender) (erstmalsGeschlossen : Tag) (erlassen : Option Tag) (heute : Tag)
    (vorschriftBestimmtAnderes : Bool) : Wertung :=
  if vorschriftBestimmtAnderes then offen
  else
    match erlassen with
    | some t => ofBool (decide (t ≤ achtWochenEnde k erstmalsGeschlossen))
    | none => if heute ≤ achtWochenEnde k erstmalsGeschlossen then offen else nein

/-- Vorrang beidseitig: Anordnungen der Verwaltungsvorschriften gehen vor, sonst gilt das AVG von Amts wegen. -/
theorem vorrang_verwaltungsvorschrift :
    quelleDerRegel true = .verwaltungsvorschrift ∧ quelleDerRegel false = .avgVonAmtsWegen := by decide

/-- Verbindung: geboten nur bei mehreren Bewilligungen unter einem beantragt und ohne zweckmäßige Trennung. -/
theorem verbindung_geboten :
    verbindungGeboten true true .nein = ja ∧ verbindungGeboten true true .ja = nein ∧
    verbindungGeboten true false .nein = nein ∧ verbindungGeboten false true .nein = nein ∧
    verbindungGeboten true true .offen = offen := by decide

/-- Eine feststehende Tatsache schlägt das offene Merkmal: ohne mehrere Bewilligungen keine Verbindung, auch wenn die
    Zweckmäßigkeit offen ist. -/
theorem verbindung_ohne_mehrere_nein (u : Bool) (w : Wertung) : verbindungGeboten false u w = nein := by
  simp [verbindungGeboten, ofBool, und]

/-- Die Fortsetzung braucht den Antrag und alle drei Merkmale; je ein feststehendes Nein schlägt ein offenes Merkmal, ein offenes
    Merkmal macht das Ergebnis offen. -/
theorem fortsetzung_braucht_antrag_und_merkmale :
    fortsetzungGeboten true .ja .ja .ja = ja ∧ fortsetzungGeboten false .ja .ja .ja = nein ∧
    fortsetzungGeboten true .nein .ja .ja = nein ∧ fortsetzungGeboten true .ja .nein .ja = nein ∧
    fortsetzungGeboten true .ja .ja .nein = nein ∧ fortsetzungGeboten true .offen .ja .ja = offen ∧
    fortsetzungGeboten true .ja .offen .ja = offen ∧ fortsetzungGeboten true .ja .ja .offen = offen ∧
    fortsetzungGeboten false .offen .offen .offen = nein ∧ fortsetzungGeboten true .nein .offen .offen = nein := by decide

/-- Grenzfall der Achtwochenfrist: Die Schlusserklärung am Montag, 7. Dezember 2026, ergibt das Ende am Montag, 1. Februar 2027;
    am Fristende erlassen genügt, einen Tag später nicht. -/
theorem schluss_grenze_acht_wochen :
    achtWochenEnde kalender2026 (tagNr 2026 12 7) = tagNr 2027 2 1 ∧
    schlussGilt kalender2026 (tagNr 2026 12 7) (some (tagNr 2027 2 1)) (tagNr 2027 2 1) false = ja ∧
    schlussGilt kalender2026 (tagNr 2026 12 7) (some (tagNr 2027 2 2)) (tagNr 2027 2 2) false = nein := by
  decide +kernel

/-- Fällt das Ende auf einen freien Tag, verschiebt es sich: Die Schlusserklärung am Samstag, 5. Dezember 2026, ergäbe rechnerisch
    Samstag, 30. Jänner 2027; Ende ist Montag, 1. Februar 2027. -/
theorem schluss_ende_verschoben :
    achtWochenEnde kalender2026 (tagNr 2026 12 5) = tagNr 2027 2 1 ∧
    wtNr (tagNr 2026 12 5 + 7 * 8) = 5 := by
  decide +kernel

/-- Ohne Bescheid: Läuft die Frist noch, ist es offen, danach gilt das Verfahren als nicht geschlossen; eine abweichende
    Vorschrift macht es offen. -/
theorem schluss_ohne_bescheid :
    schlussGilt kalender2026 (tagNr 2026 12 7) none (tagNr 2027 1 15) false = offen ∧
    schlussGilt kalender2026 (tagNr 2026 12 7) none (tagNr 2027 2 1) false = offen ∧
    schlussGilt kalender2026 (tagNr 2026 12 7) none (tagNr 2027 2 2) false = nein ∧
    schlussGilt kalender2026 (tagNr 2026 12 7) none (tagNr 2027 2 2) true = offen := by
  decide +kernel

/-! ### § 39a: Dolmetscher -/

/-- § 39a Abs 1 Satz 1: Ist eine Partei oder zu vernehmende Person der deutschen Sprache nicht hinreichend kundig, stumm,
    gehörlos oder hochgradig hörbehindert, ist erforderlichenfalls der Amtsdolmetscher beizuziehen.
    @key p39a/abs1/satz1 -/
def amtsdolmetscherBeizuziehen (hindernis erforderlich : Wertung) : Wertung := und hindernis erforderlich

/-- Beizuziehen nur, wenn das Hindernis vorliegt und es erforderlich ist; ein feststehendes Nein schlägt das offene Merkmal. -/
theorem dolmetscher_beide_merkmale :
    amtsdolmetscherBeizuziehen .ja .ja = ja ∧ amtsdolmetscherBeizuziehen .ja .nein = nein ∧
    amtsdolmetscherBeizuziehen .nein .offen = nein ∧ amtsdolmetscherBeizuziehen .ja .offen = offen := by decide

/-- § 37 Satz 2: Ergänzung nach Antragsänderung geboten nur bei Antragsänderung und Notwendigkeit. -/
theorem ergaenzung_nur_nach_aenderung :
    ergaenzungGeboten true .ja = ja ∧ ergaenzungGeboten false .ja = nein ∧ ergaenzungGeboten true .nein = nein ∧
    ergaenzungGeboten true .offen = offen := by decide

end AustrianLawLean.AVG.ZweckGangErmittlungsverfahrens
