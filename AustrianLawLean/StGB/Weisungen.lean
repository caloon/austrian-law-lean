import AustrianLawLean.StGB.Widerruf

/-!
# Weisungen und gerichtliche Aufsicht (§§ 51, 52a, 52b StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 51 (`NOR40250135`), § 52a (`NOR40235980`), § 52b (`NOR40281261`). Die Fristen rechnet das Modell nach § 68 (`StGB.Begriffsbestimmungen`); der Vergleich mit der Verlängerung nach § 53 Abs 5 stützt sich auf `StGB.Widerruf`. Die Anordnung von Weisungen und Bewährungshilfe (§ 50) gehört zum Allgemeinen Teil und ist hier eine Eingabe.

Zitate:
* **§ 51 StGB:** „Als Weisungen kommen Gebote und Verbote in Betracht, deren Beachtung geeignet scheint, den Rechtsbrecher von weiteren mit Strafe bedrohten Handlungen abzuhalten. Weisungen, die einen unzumutbaren Eingriff in die Persönlichkeitsrechte oder in die Lebensführung des Rechtsbrechers darstellen würden, sind unzulässig. … Dem Rechtsbrecher kann insbesondere aufgetragen werden, an einem bestimmten Ort, bei einer bestimmten Familie oder in einem bestimmten Heim zu wohnen, eine bestimmte Wohnung, bestimmte Orte oder einen bestimmten Umgang zu meiden, sich alkoholischer Getränke zu enthalten, einen geeigneten, seinen Kenntnissen, Fähigkeiten und Neigungen tunlichst entsprechenden Beruf zu erlernen oder auszuüben, jeden Wechsel seines Aufenthaltsortes oder Arbeitsplatzes anzuzeigen und sich in bestimmten Zeitabständen bei Gericht oder einer anderen Stelle zu melden. Den aus seiner Tat entstandenen Schaden nach Kräften gutzumachen, kann dem Rechtsbrecher auch dann aufgetragen werden, wenn das von Einfluß darauf ist, ob es der Vollstreckung der Strafe bedarf, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken. … Mit seiner Zustimmung kann dem Rechtsbrecher unter den Voraussetzungen des Abs. 1 auch die Weisung erteilt werden, sich einer Entwöhnungsbehandlung, einer psychotherapeutischen oder einer medizinischen Behandlung zu unterziehen. Die Weisung, sich einer medizinischen Behandlung zu unterziehen, die einen operativen Eingriff umfaßt, darf jedoch auch mit Zustimmung des Rechtsbrechers nicht erteilt werden. … Das Gericht hat während der Probezeit Weisungen auch nachträglich zu erteilen oder erteilte Weisungen zu ändern oder aufzuheben, soweit dies nach § 50 geboten scheint. … Für Weisungen im Zusammenhang mit der bedingten Nachsicht einer Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher nach § 45 gilt § 179a des Strafvollzugsgesetzes (StVG), BGBl. Nr. 144/1969, sinngemäß.“
* **§ 52a StGB:** „Wird ein Rechtsbrecher, der wegen einer strafbaren Handlung … gegen die sexuelle Integrität und Selbstbestimmung oder … gegen Leib und Leben oder die Freiheit, wenn diese Handlung begangen wurde, um sich geschlechtlich zu erregen oder zu befriedigen, … zu einer Freiheitsstrafe verurteilt oder gegen den wegen einer solchen Handlung eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme angeordnet worden ist, bedingt entlassen, so ist er für die Dauer der Probezeit unter gerichtliche Aufsicht zu stellen, soweit die Überwachung des Verhaltens des Rechtsbrechers (Abs. 2), insbesondere hinsichtlich der Befolgung einer Weisung gemäß § 51 Abs. 3 oder einer Weisung, bestimmte Tätigkeiten nicht auszuüben, notwendig oder zweckmäßig ist, ihn von weiteren solchen mit Strafe bedrohten Handlungen abzuhalten. … Das Gericht hat während der gerichtlichen Aufsicht das Verhalten des Rechtsbrechers und die Erfüllung der Weisungen mit Unterstützung der Bewährungshilfe, in geeigneten Fällen unter Betrauung der Sicherheitsbehörden oder anderer geeigneter Einrichtungen, zu überwachen. Die mit der Überwachung betrauten Stellen haben dem Gericht über die von ihnen gesetzten Maßnahmen und ihre Wahrnehmungen zu berichten. Der Bewährungshelfer hat dem Gericht bei Anordnung der gerichtlichen Aufsicht, soweit dies das Gericht verlangt oder es erforderlich oder zweckmäßig ist, in jedem Fall aber in der ersten Hälfte der gerichtlichen Aufsicht mindestens alle drei, in der zweiten Hälfte mindestens alle sechs Monate zu berichten. … Die Organe des öffentlichen Sicherheitsdienstes sind zur Erfüllung der den Sicherheitsbehörden gemäß Abs. 2 übertragenen Aufgaben zur Feststellung der Identität einer Person nach den Vorschriften des Sicherheitspolizeigesetzes ermächtigt, wenn aufgrund bestimmter Tatsachen anzunehmen ist, sie stehe unter gerichtlicher Aufsicht und habe die ihr erteilten Weisungen nicht befolgt oder sonst ein Verhalten gesetzt, das mit den Zwecken der gerichtlichen Aufsicht nicht vereinbar ist.“
* **§ 52b StGB:** „Wird ein Rechtsbrecher, der … wegen einer strafbaren Handlung nach dem Verbotsgesetz oder wegen staatsfeindlicher Verbindung (§ 246), staatsfeindlicher Bewegung (247a) oder religiös motivierter extremistischer Verbindung (§ 247b), … wegen terroristischer Vereinigung (§ 278b), terroristischer Straftaten (§ 278c), Terrorismusfinanzierung (§ 278d), Ausbildung für terroristische Zwecke (§ 278e), Anleitung zur Begehung einer terroristischen Straftat (§ 278f), Reisen für terroristische Zwecke (§ 278g) oder Aufforderung zu terroristischen Straftaten und Gutheißung terroristischer Straftaten (§ 282a) („terroristische Strafsachen“) oder … wegen einer strafbaren Handlung nach dem fünfundzwanzigsten Abschnitt … zu einer Freiheitsstrafe verurteilt oder gegen den wegen einer solchen Handlung eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme angeordnet worden ist, bedingt entlassen, so hat das Gericht für die Dauer der Probezeit gerichtliche Aufsicht anzuordnen, soweit die Überwachung des Verhaltens des Rechtsbrechers, insbesondere hinsichtlich der Befolgung einer Weisung gemäß § 51 Abs. 2 erster Satz oder Abs. 3 oder einer Weisung, bestimmte Tätigkeiten nicht auszuüben, notwendig oder zweckmäßig ist, ihn von weiteren solchen mit Strafe bedrohten Handlungen abzuhalten. … § 52a Abs. 2 und 3 sind sinngemäß anzuwenden. … Vor Ablauf der ersten Hälfte der gerichtlichen Aufsicht hat das Gericht eine Fallkonferenz einzuberufen, um das Verhalten des Rechtsbrechers während gerichtlicher Aufsicht zu beurteilen und jene Maßnahmen festzulegen, die dazu dienen, die Einhaltung von Weisungen sicherzustellen sowie den Verurteilten von der Begehung strafbarer Handlungen abzuhalten. Die Organisationseinheiten gemäß § 1 Abs. 3 Bundesgesetz über die Organisation, Aufgaben und Befugnisse des Verfassungsschutzes (Staatsschutz- und Nachrichtendienst-Gesetz – SNG), BGBl. I Nr. 5/2016, die Koordinationsstelle für Extremismusprävention und Deradikalisierung im Straf- und Maßnahmenvollzug sowie die Bewährungshilfe und gegebenenfalls sonstige Einrichtungen, die in die gerichtliche Aufsicht eingebunden sind, sind daran zu beteiligen. Eine solche Konferenz kann auch zu einem früheren Zeitpunkt oder wiederholt von Amts wegen oder auf Anregung der zur Mitwirkung berechtigten Stellen angeordnet werden und ist jedenfalls drei Monate vor Ablauf der gerichtlichen Aufsicht durchzuführen. Die Teilnehmer einer Fallkonferenz sind ermächtigt, einander personenbezogene Daten zu übermitteln, soweit dies für die Zwecke der Fallkonferenz erforderlich ist. Die Teilnehmer sind zur vertraulichen Behandlung der Daten verpflichtet; darüber sind sie zu informieren. … Dem Rechtsbrecher, der aufgrund einer strafbaren Handlung nach Abs. 1 zu einer mindestens achtzehnmonatigen Freiheitsstrafe verurteilt wurde, kann ferner die Weisung erteilt werden, während gerichtlicher Aufsicht die für eine elektronische Überwachung der Befolgung von Weisungen, die Gebote oder Verbote zum örtlichen Aufenthalt beinhalten, angemessenen, technisch geeigneten Mittel – mit Ausnahme der Dauer des Aufenthaltes in der eigenen Wohnung – ständig am Körper in betriebsbereitem Zustand bei sich zu führen und deren Funktionsfähigkeit nicht zu beeinträchtigen, soweit die elektronische Überwachung unbedingt notwendig ist, um durch die Möglichkeit der Datenverwendung nach Abs. 6 ein weisungsgemäßes Verhalten sicherzustellen und der Rechtsbrecher seine Zustimmung erteilt hat. Das Gericht hat dabei insbesondere die Tatumstände sowie das Umfeld des Rechtsbrechers, die bereits gesetzten Deradikalisierungmaßnahmen sowie sein Verhalten während der Haft oder Maßnahme zu berücksichtigen. Mit der Durchführung der Überwachung hat das Gericht die Überwachungszentrale für den elektronisch überwachten Hausarrest zu beauftragen. … Das Gericht hat die unbedingte Notwendigkeit der elektronischen Überwachung unbeschadet des Abs. 3 zumindest jährlich zu überprüfen. Dabei hat das Gericht die nach Abs. 2 in Verbindung mit § 52a Abs. 2 gewonnen Informationen zu berücksichtigen. Wurde dem Rechtsbrecher eine Weisung zu Deradikalisierungsmaßnahmen erteilt, so ist auch die damit befasste Person oder Stelle im Überprüfungsverfahren beizuziehen. Bei Wegfall der unbedingten Notwendigkeit ist die elektronische Überwachung unverzüglich zu beenden. … Bei einer Weisung nach Abs. 4 werden mit Hilfe der vom Betroffenen mitgeführten technischen Mittel automatisiert Daten über dessen Aufenthaltsort sowie über etwaige Beeinträchtigungen der Datenerhebung erhoben und gespeichert. Unbeschadet des § 76 Abs. 2 StPO dürfen die Daten nur verwendet werden, soweit dies für die folgenden Zwecke erforderlich ist: … zur Feststellung eines Verstoßes gegen ein in einer Weisung nach § 51 Abs. 2 oder 3 enthaltenes Gebot oder Verbot zum örtlichen Aufenthalt oder … zur Ergreifung von Maßnahmen, die sich an einen Verstoß gegen eine Weisung anschließen können. … Zur Einhaltung der Zweckbindung nach Abs. 6 zweiter Satz hat die Verarbeitung der Daten zur Feststellung von Verstößen nach Abs. 6 Z 1 automatisiert zu erfolgen und sind die Daten gegen unbefugte Kenntnisnahme besonders zu sichern. Diese Daten sind spätestens zwei Wochen nach ihrer Erhebung zu löschen, soweit sie nicht für die in Abs. 6 Z 1 und 2 genannten Zwecke verwendet werden. Bei jedem Abruf der Daten sind zumindest der Zeitpunkt, die abgerufenen Daten und der Bearbeiter zu protokollieren. Die überwachte Person ist über jeden Zugriff auf ihre Daten zu informieren. Die Protokolldaten dürfen nur für die Kontrolle der Zulässigkeit der Abrufe verwendet werden und sind nach zwölf Monaten zu löschen. … Die Kosten der elektronischen Überwachung trägt der Bund. … Die Bundesministerin für Justiz ist ermächtigt, durch Verordnung Richtlinien über die Art und die Durchführung der elektronischen Überwachung zu erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 51 (46 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 52a (0), § 52b (0). Nicht abgefragt: VwGH und VfGH.
* **§ 51, OGH RS0092363** (`ECLI:AT:OGH0002:1992:RS0092363`, 2023-11-23): »Ihrem Inhalt nach kann sich die Gutmachung des Schadens nach Kräften nur auf jenen Schaden beziehen, der aus der Tat des Verurteilten entstanden ist (§ 51 Abs 2 zweiter Satz StGB).« Im Modell die Tatsache `schadenAusDerTat`.
* **§ 51, OGH RS0092261** (`ECLI:AT:OGH0002:1993:RS0092261`, 2012-08-28): »Eine solche Weisung entspricht jedoch nicht der Zielsetzung der §§ 50 ff StGB und ist unzulässig.« Ebenso RS0092285 (Weisung, die sich im Verbot einer Straftat erschöpft); im Modell die Tatsache `nurStraftatverbot`.
* **§ 51:** RS0120887 und RS0101841 (Beschluss statt Urteil), RS0132825 (Kosten trägt der Rechtsbrecher), RS0129803 und RS0129804 (Widerruf, siehe `StGB.Widerruf`) gelesen, nicht übernommen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 52b Abs 4 verlangt eine „mindestens achtzehnmonatige“ Freiheitsstrafe, § 53 Abs 5 eine Freiheitsstrafe von mehr als achtzehn Monaten. Bei genau achtzehn Monaten ist die elektronische Überwachung zulässig, die Verlängerung nach § 53 Abs 4 und 5 aber nicht (`achtzehn_monate_verschieden`).
* § 52b Abs 3 sagt, die Fallkonferenz sei „jedenfalls drei Monate vor Ablauf“ durchzuführen, aber nicht, ob genau an diesem Tag oder spätestens dann. Das Modell liest „spätestens“ (Annahme, `konferenz_grenze`).
* § 51 Abs 2 zählt Weisungen „insbesondere“ auf; der Katalog ist nicht abschließend. Das Modell prüft jede Weisung nach Abs 1.

## Befunde

* **Behandlung (`behandlung_braucht_zustimmung`):** Entwöhnungs-, psychotherapeutische oder medizinische Behandlung nur mit Zustimmung; eine Operation auch mit Zustimmung nie.
* **Schadensgutmachung (`schadensgutmachung_generalpraevention`):** Sie darf auch aus generalpräventiven Gründen auferlegt werden, aber nur für den Schaden aus der Tat.
* **Berichte (`berichte_52a`):** Bei zwei Jahren gerichtlicher Aufsicht berichtet der Bewährungshelfer im ersten Jahr mindestens alle drei, im zweiten mindestens alle sechs Monate.
* **Löschfristen (`loeschfristen`):** Standortdaten spätestens nach zwei Wochen, außer sie werden für Abs 6 Z 1 oder 2 verwendet; Protokolle nach zwölf Monaten. Andere Verwendungen richten sich nach der StPO (nicht modelliert).
* **Verfahrenspflichten (`verfahrenspflichten`):** Fallkonferenz, Überprüfung und Datenabruf mit ihren Mindestbestandteilen; die Überwachung ist unverzüglich zu beenden, wenn die unbedingte Notwendigkeit wegfällt.

**Annahmen:** Eignung, Unzumutbarkeit, Notwendigkeit und generalpräventive Bedeutung sind Wertungen; Zustimmung, Art der Weisung, Anlasstat und Daten sind Tatsachen.

## Nicht modelliert

@nicht-modelliert p51/abs2/satz1: demonstrativer Katalog („insbesondere“); jede Weisung wird nach Abs 1 geprüft, der Katalog ändert das Ergebnis nicht.
@nicht-modelliert p51/abs5: Verweis auf § 179a StVG (nicht modelliert).
@nicht-modelliert p52a/abs2/satz1, p52a/abs2/satz2, p52a/abs3: Überwachungsaufgaben und Befugnisse der Sicherheitsbehörden, kein Prüfausgang.
@nicht-modelliert p52b/abs3/satz4, p52b/abs3/satz5: Ermächtigung zur Datenübermittlung und Vertraulichkeitspflicht der Teilnehmer; sie regeln Befugnisse, keine Voraussetzung eines hier berechneten Ergebnisses.
@nicht-modelliert p52b/abs4/satz2, p52b/abs4/satz3: Abwägungsgesichtspunkte („insbesondere“, gehen in die Wertung `unbedingtNotwendig` ein) und Zuständigkeit der Überwachungszentrale (Organisationsregel).
@nicht-modelliert p52b/abs6/satz1, p52b/abs7/satz1: Beschreibung der automatisierten Erhebung und Pflicht zur besonderen Sicherung; technische Vorgaben ohne Merkmal, das ein Ergebnis dieses Moduls ändert.
@nicht-modelliert p52b/abs8, p52b/abs9: Kostentragung und Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 52a, 52b StGB (Weisungen, gerichtliche Aufsicht, elektronische Überwachung), OGH RS0092363, RS0092261 | `behandlung_braucht_zustimmung`, `schadensgutmachung_generalpraevention`, `konferenz_grenze`, `achtzehn_monate_verschieden`

namespace AustrianLawLean.StGB.Weisungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 51 -/

/-- Art der Weisung. -/
inductive Art where
  /-- Schadensgutmachung nach Kräften (Abs 2 Satz 2) -/
  | schadensgutmachung
  /-- Entwöhnungsbehandlung, psychotherapeutische oder medizinische Behandlung ohne Operation (Abs 3) -/
  | behandlung
  /-- medizinische Behandlung mit operativem Eingriff (Abs 3 Satz 2) -/
  | operativeBehandlung
  /-- jedes andere Gebot oder Verbot (Abs 1, Abs 2 Satz 1) -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eingaben zu einer Weisung nach § 51. -/
structure Weisung where
  art : Art
  /-- Die Beachtung scheint geeignet, den Rechtsbrecher von weiteren Straftaten abzuhalten (Wertung). -/
  geeignet : Wertung
  /-- Sie wäre ein unzumutbarer Eingriff in Persönlichkeitsrechte oder Lebensführung (Wertung). -/
  unzumutbar : Wertung
  /-- Zustimmung des Rechtsbrechers. -/
  zustimmung : Bool
  /-- Abs 2 Satz 2: Die Gutmachung beeinflusst, ob es zur Abschreckung anderer der Vollstreckung bedarf (Wertung). -/
  generalpraeventiv : Wertung
  /-- Der Schaden ist aus der abgeurteilten Tat entstanden (RS0092363). -/
  schadenAusDerTat : Bool
  /-- Die Weisung erschöpft sich im Verbot, eine Straftat zu begehen (RS0092285, RS0092261). -/
  nurStraftatverbot : Bool
  deriving Repr

/-- § 51 Abs 1 bis 3: zulässige Weisung.
    @key p51/abs1/satz1, p51/abs1/satz2, p51/abs2/satz2, p51/abs3/satz1, p51/abs3/satz2 -/
def zulaessig (w : Weisung) : Wertung :=
  let zweck : Wertung :=
    if w.art = .schadensgutmachung then
      Wertung.und (Wertung.ofBool w.schadenAusDerTat) (Wertung.oder w.geeignet w.generalpraeventiv)
    else w.geeignet
  let form : Bool :=
    match w.art with
    | .operativeBehandlung => false
    | .behandlung => w.zustimmung
    | _ => true
  Wertung.und (Wertung.ofBool (form && !w.nurStraftatverbot)) (Wertung.und zweck (Wertung.nicht w.unzumutbar))

/-- § 51 Abs 4: nachträgliche Erteilung, Änderung oder Aufhebung während der Probezeit, soweit nach § 50 geboten.
    @key p51/abs4 -/
def nachtraeglichAendern (inProbezeit : Bool) (geboten50 : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool inProbezeit) geboten50

/-- Musterfall: Weisung, Alkohol zu meiden, geeignet und zumutbar. -/
def muster : Weisung :=
  { art := .sonstige, geeignet := .ja, unzumutbar := .nein, zustimmung := false, generalpraeventiv := .nein,
    schadenAusDerTat := false, nurStraftatverbot := false }

/-- **Befund (Abs 3):** Behandlung nur mit Zustimmung; Operation nie. -/
theorem behandlung_braucht_zustimmung :
    zulaessig { muster with art := .behandlung } = .nein ∧ zulaessig { muster with art := .behandlung, zustimmung := true } = .ja ∧
    zulaessig { muster with art := .operativeBehandlung, zustimmung := true } = .nein := by decide

/-- **Befund (Abs 2 Satz 2):** Schadensgutmachung auch nur generalpräventiv, aber nur für den Schaden aus der Tat. -/
theorem schadensgutmachung_generalpraevention :
    zulaessig { muster with art := .schadensgutmachung, geeignet := .nein, generalpraeventiv := .ja, schadenAusDerTat := true } = .ja ∧
    zulaessig { muster with art := .schadensgutmachung, generalpraeventiv := .ja, schadenAusDerTat := false } = .nein ∧
    zulaessig { muster with geeignet := .nein, generalpraeventiv := .ja } = .nein := by decide

/-- **Befund:** Unzumutbare Weisungen und bloße Straftatverbote sind unzulässig; offene Unzumutbarkeit bleibt offen. -/
theorem unzulaessige_weisungen :
    zulaessig { muster with unzumutbar := .ja } = .nein ∧ zulaessig { muster with nurStraftatverbot := true } = .nein ∧
    zulaessig { muster with unzumutbar := .offen } = .offen ∧ zulaessig muster = .ja ∧
    nachtraeglichAendern true .ja = .ja ∧ nachtraeglichAendern false .ja = .nein := by decide

/-! ## §§ 52a, 52b: gerichtliche Aufsicht -/

/-- Anlasstat der Verurteilung oder Maßnahme. -/
inductive Anlasstat where
  /-- § 52a Abs 1 Z 1: gegen die sexuelle Integrität und Selbstbestimmung -/
  | sexualdelikt
  /-- § 52a Abs 1 Z 2: gegen Leib und Leben oder die Freiheit, um sich geschlechtlich zu erregen oder zu befriedigen -/
  | sexuellMotiviert
  /-- § 52b Abs 1 Z 1: Verbotsgesetz, §§ 246, 247a, 247b -/
  | staatsfeindlich
  /-- § 52b Abs 1 Z 2: terroristische Strafsachen -/
  | terroristisch
  /-- § 52b Abs 1 Z 3: fünfundzwanzigster Abschnitt -/
  | abschnitt25
  | andere
  deriving DecidableEq, Repr

/-- Eingaben zur gerichtlichen Aufsicht. -/
structure Entlassung where
  anlass : Anlasstat
  /-- zu einer Freiheitsstrafe verurteilt oder eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme angeordnet -/
  freiheitsentziehend : Bool
  bedingtEntlassen : Bool
  /-- Die Überwachung ist notwendig oder zweckmäßig, um von weiteren solchen Taten abzuhalten (Wertung). -/
  notwendigOderZweckmaessig : Wertung
  deriving Repr

/-- §§ 52a Abs 1 und 52b Abs 1: gerichtliche Aufsicht für die Dauer der Probezeit.
    @key p52a/abs1/satz1, p52a/abs1/z1, p52a/abs1/z2, p52a/abs1/s1, p52b/abs1/satz1, p52b/abs1/z1, p52b/abs1/z2, p52b/abs1/z3, p52b/abs1/s1 -/
def gerichtlicheAufsicht (e : Entlassung) : Wertung :=
  Wertung.und (Wertung.ofBool (e.anlass != .andere && e.freiheitsentziehend && e.bedingtEntlassen)) e.notwendigOderZweckmaessig

/-- § 52a Abs 2 Satz 3 (für § 52b nach dessen Abs 2): Berichtsintervall des Bewährungshelfers in Monaten, im Monat
    `monat` (ab 0) einer Aufsicht von `dauer` Monaten.
    @key p52a/abs2/satz3, p52b/abs2 -/
def berichtsintervall (dauer monat : Nat) : Nat := if 2 * monat < dauer then 3 else 6

/-- **Befund:** Andere Anlasstaten führen nicht zur Aufsicht nach §§ 52a, 52b; bei Sexual- und Terrordelikten entscheidet
    die Notwendigkeit. -/
theorem aufsicht_anlass :
    gerichtlicheAufsicht ⟨.andere, true, true, .ja⟩ = .nein ∧ gerichtlicheAufsicht ⟨.sexualdelikt, true, true, .ja⟩ = .ja ∧
    gerichtlicheAufsicht ⟨.terroristisch, true, false, .ja⟩ = .nein ∧
    gerichtlicheAufsicht ⟨.abschnitt25, true, true, .offen⟩ = .offen := by decide

/-- **Befund:** Zwei Jahre Aufsicht: Monate 0 bis 11 alle drei Monate, ab Monat 12 alle sechs. -/
theorem berichte_52a : berichtsintervall 24 11 = 3 ∧ berichtsintervall 24 12 = 6 := by decide

/-- § 52b Abs 3 Satz 1 und 3: Fallkonferenz vor Ablauf der ersten Hälfte und (Annahme) spätestens drei Monate vor Ablauf.
    @key p52b/abs3/satz1, p52b/abs3/satz3 -/
def konferenzRechtzeitig (beginn ende konferenz : Datum) : Bool × Bool :=
  (decide (2 * (konferenz.toTag - beginn.toTag) < ende.toTag - beginn.toTag),
   Datum.le (Datum.plusMonate konferenz 3) ende)

/-- **Befund (Grenzfall):** Aufsicht vom 1. Jänner 2026 bis 1. Jänner 2028: Konferenz am 1. Oktober 2027 rechtzeitig vor
    Ablauf, am 2. Oktober nicht mehr; die erste Hälfte endet vor dem 2. Jänner 2027. -/
theorem konferenz_grenze :
    (konferenzRechtzeitig ⟨2026, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 10, 1⟩).2 = true ∧
    (konferenzRechtzeitig ⟨2026, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 10, 2⟩).2 = false ∧
    (konferenzRechtzeitig ⟨2026, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2026, 12, 31⟩).1 = true ∧
    (konferenzRechtzeitig ⟨2026, 1, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩).1 = false := by decide +kernel

/-- § 52b Abs 1 und 4: Anlasstaten, nach denen eine elektronische Überwachung angeordnet werden kann. -/
def anlass52b : Anlasstat → Bool
  | .staatsfeindlich | .terroristisch | .abschnitt25 => true
  | _ => false

/-- § 52b Abs 4 Satz 1: Weisung zur elektronischen Überwachung: Verurteilung wegen einer Tat nach Abs 1 zu mindestens
    achtzehn Monaten, während gerichtlicher Aufsicht, Weisung zum örtlichen Aufenthalt, angemessene und technisch geeignete
    Mittel (Wertung), unbedingt notwendig (Wertung), Zustimmung.
    @key p52b/abs4/satz1 -/
def elektronischeUeberwachung (anlass : Anlasstat) (unterAufsicht : Bool) (strafeMonate : Nat)
    (aufenthaltsweisung zustimmung : Bool) (mittelGeeignet unbedingtNotwendig : Wertung) : Wertung :=
  Wertung.und
    (Wertung.ofBool (anlass52b anlass && unterAufsicht && decide (18 ≤ strafeMonate) && aufenthaltsweisung && zustimmung))
    (Wertung.und mittelGeeignet unbedingtNotwendig)

/-- § 52b Abs 5 Satz 4: Fällt die unbedingte Notwendigkeit weg, ist die Überwachung unverzüglich zu beenden; das Ergebnis
    sagt, ob sie (unverzüglich) zu beenden ist.
    @key p52b/abs5/satz4 -/
def ueberwachungBeenden (unbedingtNotwendig : Wertung) : Wertung := Wertung.nicht unbedingtNotwendig

/-- § 52b Abs 5 Satz 1: Überprüfung zumindest jährlich; fällig ein Jahr nach der letzten.
    @key p52b/abs5/satz1 -/
def pruefungFaellig (letztePruefung heute : Datum) : Bool := Datum.le (Datum.plusJahre letztePruefung 1) heute

/-- § 52b Abs 5 Satz 2 und 3: Die Überprüfung berücksichtigt die Informationen nach Abs 2 mit § 52a Abs 2; wurde eine
    Weisung zu Deradikalisierungsmaßnahmen erteilt, ist die damit befasste Person oder Stelle beizuziehen.
    @key p52b/abs5/satz2, p52b/abs5/satz3 -/
def ueberpruefungOrdnungsgemaess (informationenBeruecksichtigt deradikalisierungsweisung stelleBeigezogen : Bool) : Bool :=
  informationenBeruecksichtigt && (!deradikalisierungsweisung || stelleBeigezogen)

/-- § 52b Abs 3 Satz 2: An der Fallkonferenz sind die Organisationseinheiten nach § 1 Abs 3 SNG, die Koordinationsstelle
    für Extremismusprävention und Deradikalisierung, die Bewährungshilfe und gegebenenfalls sonstige eingebundene
    Einrichtungen zu beteiligen.
    @key p52b/abs3/satz2 -/
def konferenzBesetzt (sng koordinationsstelle bewaehrungshilfe sonstigeEingebunden sonstigeBeteiligt : Bool) : Bool :=
  sng && koordinationsstelle && bewaehrungshilfe && (!sonstigeEingebunden || sonstigeBeteiligt)

/-- Zweck einer Verwendung der Standortdaten. -/
inductive Zweck where
  /-- Abs 6 Z 1: Verstoß gegen ein Aufenthaltsgebot oder -verbot feststellen -/
  | verstossFeststellen
  /-- Abs 6 Z 2: Maßnahmen nach einem Verstoß -/
  | massnahmenNachVerstoss
  | anderer
  deriving DecidableEq, Repr

/-- § 52b Abs 6 Satz 2: Verwendung für die Zwecke der Z 1 und 2, soweit erforderlich (Wertung). Für andere Zwecke gilt
    „unbeschadet des § 76 Abs 2 StPO“ die StPO, die hier nicht modelliert ist (`none`).
    @key p52b/abs6/satz2, p52b/abs6/z1, p52b/abs6/z2 -/
def verwendungZulaessig (z : Zweck) (erforderlich : Wertung) : Option Wertung :=
  match z with
  | .verstossFeststellen | .massnahmenNachVerstoss => some erforderlich
  | .anderer => none

/-- § 52b Abs 7 Satz 2 und 5: Standortdaten sind spätestens zwei Wochen nach der Erhebung zu löschen, soweit sie nicht für
    die Zwecke des Abs 6 Z 1 und 2 verwendet werden (dann keine Frist aus Satz 2, `none`); Protokolle nach zwölf Monaten.
    @key p52b/abs7/satz2, p52b/abs7/satz5 -/
def loeschfrist (protokoll verwendetFuerZ1oderZ2 : Bool) (erhoben : Datum) : Option Datum :=
  if protokoll then some (Datum.plusMonate erhoben 12)
  else if verwendetFuerZ1oderZ2 then none
  else some (Datum.plusTage erhoben 14)

/-- § 52b Abs 7 Satz 3 und 4: Jeder Abruf ist mit zumindest Zeitpunkt, abgerufenen Daten und Bearbeiter zu protokollieren;
    die überwachte Person ist über jeden Zugriff zu informieren.
    @key p52b/abs7/satz3, p52b/abs7/satz4 -/
def abrufOrdnungsgemaess (zeitpunkt daten bearbeiter informiert : Bool) : Bool :=
  zeitpunkt && daten && bearbeiter && informiert

/-- **Befund:** Löschfristen, Verwendung und jährliche Prüfung. -/
theorem loeschfristen :
    loeschfrist false false ⟨2026, 3, 1⟩ = some ⟨2026, 3, 15⟩ ∧ loeschfrist false true ⟨2026, 3, 1⟩ = none ∧
    loeschfrist true true ⟨2026, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    pruefungFaellig ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = false ∧ pruefungFaellig ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    verwendungZulaessig .anderer .ja = none ∧ verwendungZulaessig .verstossFeststellen .ja = some .ja ∧
    verwendungZulaessig .massnahmenNachVerstoss .offen = some .offen := by decide +kernel

/-- **Befund (Abs 3, 5, 7):** Fehlt ein Pflichtbeteiligter, eine Pflichtangabe oder die beizuziehende Stelle, ist der
    Schritt nicht ordnungsgemäß; sonstige Einrichtungen nur, wenn sie eingebunden sind. -/
theorem verfahrenspflichten :
    konferenzBesetzt true true true false false = true ∧ konferenzBesetzt true true true true false = false ∧
    konferenzBesetzt false true true false false = false ∧ konferenzBesetzt true false true false false = false ∧
    konferenzBesetzt true true false false false = false ∧
    ueberpruefungOrdnungsgemaess true false false = true ∧ ueberpruefungOrdnungsgemaess true true false = false ∧
    ueberpruefungOrdnungsgemaess true true true = true ∧ ueberpruefungOrdnungsgemaess false false false = false ∧
    abrufOrdnungsgemaess true true true true = true ∧ abrufOrdnungsgemaess false true true true = false ∧
    abrufOrdnungsgemaess true false true true = false ∧ abrufOrdnungsgemaess true true false true = false ∧
    abrufOrdnungsgemaess true true true false = false ∧
    ueberwachungBeenden .nein = .ja ∧ ueberwachungBeenden .ja = .nein ∧ ueberwachungBeenden .offen = .offen := by decide

/-- **Befund (Wortlautfrage):** Genau achtzehn Monate: elektronische Überwachung zulässig, Verlängerung nach § 53 Abs 4 und
    5 nicht. Ohne Anlasstat nach Abs 1 oder außerhalb der gerichtlichen Aufsicht nie. -/
theorem achtzehn_monate_verschieden :
    elektronischeUeberwachung .terroristisch true 18 true true .ja .ja = .ja ∧
    elektronischeUeberwachung .terroristisch true 17 true true .ja .ja = .nein ∧
    elektronischeUeberwachung .sexualdelikt true 18 true true .ja .ja = .nein ∧
    elektronischeUeberwachung .abschnitt25 false 18 true true .ja .ja = .nein ∧
    elektronischeUeberwachung .staatsfeindlich true 18 false true .ja .ja = .nein ∧
    elektronischeUeberwachung .staatsfeindlich true 18 true false .ja .ja = .nein ∧
    elektronischeUeberwachung .staatsfeindlich true 18 true true .offen .ja = .offen ∧
    elektronischeUeberwachung .staatsfeindlich true 18 true true .ja .nein = .nein ∧
    Widerruf.abs4Anwendbar false false true true 18 = false := by decide

end AustrianLawLean.StGB.Weisungen
