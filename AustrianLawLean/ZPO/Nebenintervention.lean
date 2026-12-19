import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Streitgenossenschaft

/-!
# Nebenintervention und Streitverkündung (§§ 17 bis 21 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 17 (`NOR12020148`), § 18 (`NOR40105038`), § 19 (`NOR12020150`), § 20 (`NOR12020151`), § 21 (`NOR12020152`).

Dieses Modul bildet die Nebenintervention und die Streitverkündung nach den §§ 17 bis 21 ZPO ab.

Zitate:
* **§ 17 ZPO:**
  * § 17 Abs 1: „Wer ein rechtliches Interesse daran hat, dass in einem zwischen anderen Personen anhängigen Rechtsstreite die eine Person obsiege, kann dieser Partei im Rechtsstreite beitreten (Nebenintervention).“
  * § 17 Abs 2: „Zu solchem Beitritte sind ferner alle Personen befugt, welchen durch gesetzliche Vorschriften die Berechtigung zur Nebenintervention eingeräumt ist.“
* **§ 18 ZPO:**
  * § 18 Abs 1 Satz 1: „Die Nebenintervention kann in jeder Lage des Rechtsstreites bis zu dessen rechtskräftiger Entscheidung durch Zustellung eines Schriftsatzes an beide Parteien erfolgen.“
  * § 18 Abs 1 Satz 2: „Der Intervenient hat das Interesse, welches er am Siege einer der Processparteien hat, bestimmt anzugeben.“
  * § 18 Abs 2 Satz 1: „Über den von einer der Processparteien gestellten Antrag auf Zurückweisung des Nebenintervenienten ist nach vorhergehender mündlicher Verhandlung zwischen dem Bestreitenden und dem Intervenienten durch Beschluss zu entscheiden.“
  * § 18 Abs 2 Satz 2: „Hiedurch wird der Fortgang des Hauptverfahrens nicht gehemmt.“
  * § 18 Abs 3 Satz 1: „Solange dem Zurückweisungsantrage nicht rechtskräftig stattgegeben ist, muss der Intervenient dem Hauptverfahren zugezogen werden und können Processhandlungen desselben nicht ausgeschlossen werden.“
* **§ 19 ZPO:**
  * § 19 Abs 1 Satz 1: „Der Intervenient muss den Rechtsstreit in der Lage annehmen, in welcher sich derselbe zur Zeit seines Beitrittes befindet.“
  * § 19 Abs 1 Satz 2: „Er ist berechtigt, zur Unterstützung derjenigen Partei, an deren Sieg er ein rechtliches Interesse hat (Hauptpartei), Angriffs- und Vertheidigungsmittel geltend zu machen, Beweise anzubieten und alle sonstigen Processhandlungen vorzunehmen.“
  * § 19 Abs 1 Satz 3: „Seine Processhandlungen sind insoweit für die Hauptpartei rechtlich wirksam, als sie nicht mit deren eigenen Processhandlungen im Widerspruche stehen.“
  * § 19 Abs 2: „Mit Einwilligung beider Processparteien kann der Intervenient auch an Stelle desjenigen, dem er beigetreten ist, in den Rechtsstreit als Partei eintreten.“
* **§ 20 ZPO:**
  * § 20 Satz 1: „Wenn das in einem Processe ergehende Urteil kraft der Beschaffenheit des streitigen Rechtsverhältnisses oder kraft gesetzlicher Vorschrift auch in Bezug auf das Rechtsverhältnis des Intervenienten zum Gegner der Hauptpartei rechtlich wirksam ist, kommt dem Intervenienten die Stellung eines Streitgenossen zu (§.“
  * § 20 Satz 2: „14).“
* **§ 21 ZPO:**
  * § 21 Abs 1: „Wer behufs Begründung civilrechtlicher Wirkungen einen Dritten von einem Rechtsstreite zu benachrichtigen hat (Streitverkündigung), kann dies durch Zustellung eines Schriftsatzes bewirken, in welchem auch der Grund der Benachrichtigung anzugeben und die Lage des Rechtsstreites, falls derselbe bereits begonnen hat, kurz zu bezeichnen ist.“
  * § 21 Abs 2: „Mit einer solchen Benachrichtigung kann eine in den Vorschriften des bürgerlichen Rechtes begründete Aufforderung zur Leistung der Vertretung im bereits anhängigen oder erst einzuleitenden Rechtsstreite (Nebenintervention) verbunden werden.“
  * § 21 Abs 3: „Die Streitverkündigung gibt der benachrichtigenden Partei nicht das Recht, die Unterbrechung des anhängigen Rechtsstreites, die Erstreckung von Fristen oder die Verlegung einer zur Verhandlung bestimmten Tagsatzung zu begehren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. 12. 2026, Justiz, mit Text, `ris.py judikatur "ZPO §<nr>"`, je Paragraph die ersten zehn Treffer gelesen; nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Treffer: § 17 (98), § 18 (71), § 19 (52), § 20 (54), § 21 (33).
* **§ 17, OGH RS0035724** (`ECLI:AT:OGH0002:1990:RS0035724`): »Ein rechtliches Interesse hat der Nebenintervenient dann, wenn die Entscheidung unmittelbar oder mittelbar auf seine privatrechtlichen oder öffentlich - rechtlichen Verhältnisse rechtlich günstig oder ungünstig einwirkt.« Konkretisiert das »rechtliche Interesse« nach § 17 Abs 1; das Modell hat die Wertung als Eingabe von `beitrittBefugt`.
* **§ 17, OGH RS0035638** (`ECLI:AT:OGH0002:1966:RS0035638`): »Bei der Beurteilung, ob die Nebenintervention zulässig ist, ist kein strenger Maßstab anzulegen. Es genügt, dass der Rechtsstreit die Rechtssphäre des Nebenintervenienten berührt.« Kein strenger Maßstab bei der Zulässigkeit; auch das ist Teil dieser Wertung.
* **§ 17, OGH RS0106173** (`ECLI:AT:OGH0002:1996:RS0106173`): »Das rechtliche Interesse muss konkret sein; die bloße Möglichkeit, dass die Entscheidung die Rechtssphäre des Nebenintervenienten berühren könnte, reicht nicht aus.« Das rechtliche Interesse muss konkret sein; Beispiele: Solidarschuldner, Bürge.
* **§ 17, OGH RS0035565** (`ECLI:AT:OGH0002:1980:RS0035565`): »Das Interesse an einer bestimmten Beweislage und an der Lösung von Rechtsfragen in einem Musterprozess berührt nur wirtschaftliche Interessen und rechtfertigt daher nicht eine Nebenintervention.« Ein bloß wirtschaftliches Interesse genügt nicht.
* **§ 18, OGH RS0115771** (`ECLI:AT:OGH0002:2001:RS0115771`): »Ein wirksamer Beitritt des Nebenintervenienten liegt spätestens dann vor, wenn sein Beitrittsschriftsatz in Gegenwart beider Parteien in einer Tagsatzung vorgetragen und anschließend mit den Parteien über einen Zurückweisungsantrag mündlich verhandelt wird, mag auch eine förmliche Zustellung des Beitrittsschriftsatzes durch das« Zum Zeitpunkt des Beitritts: wirksam spätestens bei Vortrag in Gegenwart beider Parteien in der Tagsatzung; das Modell unterscheidet Zustellung und Vortrag (`beitritt_durch_zustellung`, `beitritt_durch_vortrag_in_tagsatzung`).
* **§ 17, OGH RS0035678** (`ECLI:AT:OGH0002:1978:RS0035678`): »Nicht die widersprechende Gegenpartei, sondern der Nebenintervenient hatte infolge des Zurückweisungsantrages sein rechtliches Interesse zu konkretisieren und zu bescheinigen, und die Zulässigkeit der Nebenintervention darf nicht aus anderen als den von der Nebenintervenientin vorgebrachten Tatsachen abgeleitet werden.« Der Nebenintervenient hat sein rechtliches Interesse zu konkretisieren und zu bescheinigen; das Modell rechnet kein Beweisverfahren.
* **§ 18, OGH RS0135405** (`ECLI:AT:OGH0002:2025:RS0135405`): »Der Nebenintervenient kann seinen Beitritt jederzeit (also auch noch im Rechtsmittelverfahren) widerrufen und scheidet dadurch aus dem Verfahren aus.« Der Beitritt kann widerrufen werden; das Modell kennt keinen Widerruf.
* **§ 17, OGH RS0035743** (`ECLI:AT:OGH0002:1963:RS0035743`): »Ein Recht einer Prozesspartei, die Unterstützung des Nebenintervenienten "zu genießen", ist aus der Prozessordnung nicht abzuleiten. Im Zwischenverfahren nach § 18 Abs 2 ZPO ist lediglich der Intervenient und diejenige Prozesspartei beteiligt, welche die Zurückweisung der Nebenintervention beantragt hat.« Das ist das Zwischenverfahren nach § 18 Abs 2; beteiligt sind nur Intervenient und antragstellende Partei.
* **§ 19, OGH RS0035472** (`ECLI:AT:OGH0002:1991:RS0035472`): »Einfache Nebenintervenienten können aber keine Prozesshandlungen setzen, die im Widerspruch zu den Prozesshandlungen der Hauptpartei stehen; es gelten sonst die Handlungen der Hauptpartei, die widersprechenden Handlungen der Nebenintervenienten sind unwirksam.« Das ist § 19 Abs 1 Satz 2 und 3 (`widerspruch_beispiele`): Handlungen im Widerspruch zur Hauptpartei sind unwirksam.
* **§ 19, OGH RS0035474** (`ECLI:AT:OGH0002:1975:RS0035474`): »Der Nebenintervenient kann nur Einwendungen oder Sacheinreden erheben, die das Rechtsverhältnis der Hauptpartei zum Prozessgegner betreffen, nicht aber auch solche kraft eigenen Rechtes.« Betrifft die Einwendungen des Nebenintervenienten; § 19 sagt dazu nichts Näheres.
* **§ 19, OGH RS0117093** (`ECLI:AT:OGH0002:2002:RS0117093`): »Auch dem nicht streitgenössischen Nebenintervenienten sind Ausfertigungen der in dem Verfahren, dem er beigetreten ist, ergangenen Entscheidungen wie der Hauptpartei zuzustellen. Die ihm offen stehende Rechtsmittelfrist beginnt mit dem Zeitpunkt dieser Zustellung.« Auch der einfache Nebenintervenient bekommt Entscheidungen zugestellt; das ist § 19 Abs 2 (die Rechtsmittelfrist beginnt mit der Zustellung an ihn).
* **§ 19, OGH RS0134035** (`ECLI:AT:OGH0002:2022:RS0134035`): »Dem Nebenintervenienten, der seinen Beitritt innerhalb der Rechtsmittelfrist für die Hauptpartei erklärt, steht das Recht auf Zustellung einer Urteilsausfertigung mit der Konsequenz einer eigenen Rechtsmittelfrist unter der Voraussetzung zu, dass einerseits seine Nebenintervention nicht bereits im Vorprüfungsverfahren amtswegig« Ergänzt die Zustellung an den Nebenintervenienten nach Beitritt innerhalb der Rechtsmittelfrist der Hauptpartei.
* **§ 20, OGH RS0035579** (`ECLI:AT:OGH0002:1981:RS0035579`): »Die rechtliche Wirksamkeit des Urteiles ist in Bezug auf das Rechtsverhältnis des Nebenintervenienten zum Gegner des Hauptprozesses nur dann gegeben, wenn das Rechtsverhältnis zwischen dem Nebenintervenienten und der Hauptpartei durch die erweiterte Rechtskraftwirkung des Urteils mitumfaßt wird oder wenn das Urteil auch gegen« Zur Wirkung des Urteils auf das Rechtsverhältnis des Nebenintervenienten zum Gegner: Das ist die Voraussetzung der streitgenössischen Nebenintervention nach § 20 (`stellungAlsStreitgenosse`).
* **§ 21, OGH RS0132091** (`ECLI:AT:OGH0002:2018:RS0132091`): »Fehlen die von § 21 Abs 1 ZPO verlangten Informationen über die Lage des Verfahrens in einem als "Streitverkündigung" bezeichneten Schriftsatz, so liegt nicht mehr als eine bloße Information des Dritten über das Vorliegen eines anhängigen Rechtsstreits vor, nicht aber eine gerichtliche Streitverkündigung.« Fehlen die Informationen über die Lage des Verfahrens, liegt nur eine bloße Information vor (`streitverkuendigung_ohne_lage_bei_begonnenem_streit`); das Modell überträgt das als Analogie auch auf das Fehlen von Grund und Zustellung (`streitverkuendigung_ohne_grund`, `streitverkuendigung_ohne_zustellung`), der Rechtssatz sagt dazu nichts. Ist der Rechtsstreit noch nicht begonnen, braucht der Schriftsatz die Lage nicht (`streitverkuendigung_ohne_lage_vor_beginn`).
* **§ 21, OGH RS0038096** (`ECLI:AT:OGH0002:1994:RS0038096`): »Derjenige, dem der Streit verkündet wurde, der aber dem Verfahren nicht als Nebenintervenient beitrat, kann in jedem (nicht nur im Regressprozess) denselben Ausgleich betreffenden Folgeprozess keine Einwendungen erheben, die er schon im Vorprozess hätte erheben können und die dort für die Entscheidung wesentlich wären.« Die Wirkung der Streitverkündung im Folgeprozess nach § 21 Abs 3; das Modell hält die Wirkung als Anspruch auf Begehren fest (`rechtAufBegehren`).
* **§ 21, OGH RS0018558** (`ECLI:AT:OGH0002:1958:RS0018558`): »Der Beklagte, dem im Vorprozeß der Streit verkündet wurde, kann den Bestand eines zwischen dem Kläger und dem Dritten festgestellten Rechtes nicht mehr bestreiten.« Wirkung der Streitverkündung: Der Beklagte kann den Bestand eines festgestellten Rechtes nicht mehr bestreiten.
* **gelesen, nicht verwertet** (§§ 17 bis 21): RS0035603 (Wirtschaftsführer im Kündigungsprozess) und weitere Treffer zu den §§ 17 bis 21 betreffen Einzelfälle der Beurteilung des rechtlichen Interesses und der Rechtskraftwirkung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 17 Abs 1 verlangt ein „rechtliches Interesse“; das Modell führt es als Wertung (`beitrittBefugt`, Eingabe `Wertung`), nicht als Bool.
* § 18 Abs 1 und § 19: Ob die Angabe nach Abs 1 Satz 1 vollständig ist, ist Sache des Gerichts (`angabeFehlt`); bei einem Mangel regelt das Gesetz keine eigene Frist (`angabe_beispiele`).
* § 18 Abs 2 und 3: Die Zurückweisung geschieht auf Antrag einer Partei; ohne Antrag sagt § 18 nichts (`zurueckweisung_beispiele`).
* § 19 Abs 1 Satz 3 sagt, die Prozesshandlungen des Nebenintervenienten seien „insoweit“ für die Hauptpartei wirksam, als sie nicht mit deren eigenen Prozesshandlungen im Widerspruch stehen; das Modell liest das als Wirksamkeit bei fehlendem Widerspruch und Unwirksamkeit bei Widerspruch (`wirksamFuerHauptpartei`, teilweiser Widerspruch ist nicht aufgelöst); ob eine Handlung im Widerspruch steht, ist eine Wertung.
* § 21 Abs 1: Die Streitverkündung ist nur wirksam, wenn das Verfahren anhängig ist und der Schriftsatz alle drei Angaben enthält (`streitverkuendigungBewirkt`); die zivilrechtlichen Wirkungen sind Sache des bürgerlichen Rechts.

## Befunde

* **Beitritt (`beitritt_beispiele`, `beitritt_ohne_zustellung_nicht_geregelt`, `beitritt_nach_rechtskraft`):** Der Beitritt erfolgt bis zur rechtskräftigen Entscheidung durch Zustellung des Schriftsatzes an beide Parteien oder (RS0115771) durch Vortrag in der Tagsatzung (`beitrittErfolgt`); die Angabe des Interesses ist davon getrennt (`angabeFehlt`). Fehlt etwas, ist das Ergebnis nicht geregelt, nicht offen.
* **Zurückweisung (`zurueckweisung_beispiele`, `ungehemmt_beispiele`, `zuziehung_grenze`):** Bei Antrag ist der Nebenintervenient zuzuziehen, das Hauptverfahren bleibt ungehemmt.
* **Handlungen (`unterstuetzung_beispiele`, `widerspruch_beispiele`, `eintritt_beispiele`, `stellung_beispiele`):** Der Nebenintervenient darf die Hauptpartei unterstützen (§ 19 Abs 1 Satz 2), im Widerspruch zur Hauptpartei ist die Handlung für sie unwirksam (Satz 3); an die Stelle der Hauptpartei tritt er nur mit Einwilligung beider Parteien (§ 19 Abs 2, `eintritt_beispiele`); die Stellung eines Streitgenossen hat er unter den Voraussetzungen des § 20 (`stellung_beispiele`).
* **Streitverkündung (`streitverkuendigung_vollstaendig`, `streitverkuendigung_ohne_lage_bei_begonnenem_streit`, `streitverkuendigung_ohne_lage_vor_beginn`, `streitverkuendigung_ohne_grund`, `streitverkuendigung_ohne_zustellung`, `streitverkuendigung_ohne_zivilrechtliche_wirkung`, `aufforderung_beispiele`, `begehren_beispiele`):** Die Wirkung tritt ein, wenn alle Bestandteile vorliegen; fehlt einer, ist das nicht geregelt.
* **Monotonie:** `beitrittBefugt_monoton`.

**Annahmen:**
* Alle Tatsachen sind Eingaben; das rechtliche Interesse ist eine `Wertung`.
* `Ausgang` wie in `Prozessfaehigkeit`; `stellungAlsStreitgenosse` verwendet `Streitgenossenschaft.einheitlicheStreitpartei`.

## Mutationstest

`tools/mutiere.py`: 26 Mutanten, 26 gültig, 26 getötet, 0 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten (6 von 22: `beitrittBefugt_monoton`, `beitritt_ohne_zustellung_nicht_geregelt`, `beitritt_nach_rechtskraft`, `unterstuetzung_beispiele`, `widerspruch_beispiele`, `begehren_beispiele`). Es gibt keinen Überlebenden. Die Sätze ohne brechenden Mutanten sind Beispielsätze zu Definitionen, deren Mutanten andere Sätze desselben Moduls brechen, und allgemeine Monotonie- und Aussagesätze, die kein Mutant des Werkzeugs verletzt; weitere Prüfung ist nicht erfolgt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `unterstuetzungBefugt`, `wirksamFuerHauptpartei`, `rechtAufBegehren`.

## Nicht modelliert

* @nicht-modelliert 10001699/p19/abs1/satz1: Der Satz sagt, der Nebenintervenient müsse den Rechtsstreit in der Lage annehmen, in der er sich zur Zeit des Beitritts befindet; der Satz ordnet eine Rechtsfolge an (der Nebenintervenient kann Versäumtes nicht nachholen), das Modell hat aber keinen Verfahrensstand, an dem sich die Bindung ausdrücken ließe, und rechnet deshalb nicht damit.
* @nicht-modelliert 10001699/p18/abs3/satz2: Der Satz ist aufgehoben (Anmerkung im RIS).
* Der Widerruf des Beitritts, die Bescheinigung des rechtlichen Interesses und die zivilrechtlichen Wirkungen der Streitverkündung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 21 ZPO | `beitritt_durch_vortrag_in_tagsatzung`, `zuziehung_grenze`, `streitverkuendigung_vollstaendig`, `streitverkuendigung_ohne_lage_vor_beginn`

namespace AustrianLawLean.ZPO.Nebenintervention

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wer beitreten kann (§ 17) -/

/-- Kann jemand dem Rechtsstreit als Nebenintervenient beitreten?
    * @key p17/abs1
    Wer ein rechtliches Interesse daran hat, dass die eine Person obsiegt (Wertung `rechtlichesInteresse`).
    * @key p17/abs2
    Alle Personen, denen durch gesetzliche Vorschriften die Berechtigung zur Nebenintervention eingeräumt ist; das steht
      fest und schlägt ein offenes rechtliches Interesse. Fehlt die gesetzliche Berechtigung, bleibt es beim rechtlichen Interesse. -/
def beitrittBefugt (rechtlichesInteresse : Wertung) (gesetzlichBerechtigt : Bool) : Ausgang :=
  if gesetzlichBerechtigt then .besteht else Ausgang.ausWertung rechtlichesInteresse

theorem beitritt_beispiele :
    beitrittBefugt .ja false = .besteht ∧ beitrittBefugt .nein false = .nichtGeregelt ∧ beitrittBefugt .offen false = .offen ∧
    beitrittBefugt .nein true = .besteht ∧ beitrittBefugt .offen true = .besteht := by decide

/-- Monotonie von `beitrittBefugt` im rechtlichen Interesse (Schnittstelle). -/
theorem beitrittBefugt_monoton (g : Bool) : Monoton (fun w : Wertung => beitrittBefugt w g) := by
  intro a b h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h
  · subst h; cases g <;> simp [beitrittBefugt, Ausgang.ausWertung]
  · subst h; simp

/-! ## Der Beitritt (§ 18) -/

/-- Der Beitritt eines Nebenintervenienten. -/
structure Beitritt where
  /-- Der Rechtsstreit ist rechtskräftig entschieden. -/
  rechtskraeftigEntschieden : Bool
  /-- Ein Schriftsatz ist beiden Parteien zugestellt worden. -/
  schriftsatzAnBeideZugestellt : Bool
  /-- Der Beitrittsschriftsatz wurde in Gegenwart beider Parteien in einer Tagsatzung vorgetragen und anschließend mit den Parteien
      mündlich über einen Zurückweisungsantrag verhandelt (OGH RS0115771). -/
  inTagsatzungVorgetragenUndVerhandelt : Bool
  /-- Der Intervenient hat das Interesse, das er am Sieg einer der Prozessparteien hat, bestimmt angegeben. -/
  interesseBestimmtAngegeben : Bool

/-- Ist der Beitritt erfolgt?
    @key p18/abs1/satz1
    In jeder Lage des Rechtsstreites bis zu dessen rechtskräftiger Entscheidung, durch Zustellung eines Schriftsatzes
    an beide Parteien. Nach der Rechtsprechung (OGH RS0115771) liegt ein wirksamer Beitritt spätestens dann vor, wenn der Schriftsatz
    in Gegenwart beider Parteien in einer Tagsatzung vorgetragen und anschließend über einen Zurückweisungsantrag mündlich verhandelt
    wird, auch wenn die förmliche Zustellung fehlt. Nach der rechtskräftigen Entscheidung regelt § 18 Abs 1 den Beitritt nicht. -/
def beitrittErfolgt (b : Beitritt) : Ausgang :=
  if b.rechtskraeftigEntschieden then .nichtGeregelt
  else if b.schriftsatzAnBeideZugestellt || b.inTagsatzungVorgetragenUndVerhandelt then .besteht
  else .nichtGeregelt

/-- Fehlt im Beitrittsschriftsatz die bestimmte Angabe des Interesses? Der Intervenient „hat“ es anzugeben; welche Folge das Fehlen hat,
    sagt § 18 Abs 1 Satz 2 nicht.
    @key p18/abs1/satz2 -/
def angabeFehlt (b : Beitritt) : Bool := !b.interesseBestimmtAngegeben

/-- Muster: ein Beitritt ohne Zustellung, ohne Verhandlung, noch nicht rechtskräftig entschieden. -/
def musterBeitritt : Beitritt :=
  { rechtskraeftigEntschieden := false, schriftsatzAnBeideZugestellt := false, inTagsatzungVorgetragenUndVerhandelt := false,
    interesseBestimmtAngegeben := false }

theorem beitritt_durch_zustellung :
    beitrittErfolgt { musterBeitritt with schriftsatzAnBeideZugestellt := true } = .besteht := by decide

theorem beitritt_durch_vortrag_in_tagsatzung :
    beitrittErfolgt { musterBeitritt with inTagsatzungVorgetragenUndVerhandelt := true } = .besteht := by decide

theorem beitritt_ohne_zustellung_nicht_geregelt : beitrittErfolgt musterBeitritt = .nichtGeregelt := by decide

/-- Grenzfall: Mit der rechtskräftigen Entscheidung endet die Möglichkeit, auch bei Zustellung. -/
theorem beitritt_nach_rechtskraft :
    beitrittErfolgt { musterBeitritt with schriftsatzAnBeideZugestellt := true, rechtskraeftigEntschieden := true } = .nichtGeregelt ∧
    beitrittErfolgt { musterBeitritt with inTagsatzungVorgetragenUndVerhandelt := true, rechtskraeftigEntschieden := true } = .nichtGeregelt := by
  decide

theorem angabe_beispiele :
    angabeFehlt musterBeitritt = true ∧ angabeFehlt { musterBeitritt with interesseBestimmtAngegeben := true } = false := by decide

/-- Wie wird über den Antrag auf Zurückweisung des Nebenintervenienten entschieden?
    @key p18/abs2/satz1
    Über den von einer der Prozessparteien gestellten Antrag ist nach vorhergehender mündlicher Verhandlung
    zwischen dem Bestreitenden und dem Intervenienten durch Beschluss zu entscheiden: `besteht` heißt, der Beschluss ist zu fassen;
    ohne die vorhergehende Verhandlung darf er noch nicht ergehen (`ausgeschlossen`); ohne Antrag regelt Abs 2 nichts. -/
def zurueckweisungBeschluss (antragEinerProzesspartei verhandeltMitBestreitendemUndIntervenient : Bool) : Ausgang :=
  if !antragEinerProzesspartei then .nichtGeregelt
  else if verhandeltMitBestreitendemUndIntervenient then .besteht else .ausgeschlossen

/-- Der Fortgang des Hauptverfahrens bleibt durch den Zurückweisungsantrag ungehemmt (`besteht`).
    @key p18/abs2/satz2 -/
def hauptverfahrenUngehemmt (zurueckweisungsantragAnhaengig : Bool) : Ausgang :=
  if zurueckweisungsantragAnhaengig then .besteht else .nichtGeregelt

/-- Ist der Intervenient dem Hauptverfahren zuzuziehen und sind seine Prozesshandlungen nicht auszuschließen? Solange dem
    Zurückweisungsantrag nicht rechtskräftig stattgegeben ist. Ist ihm rechtskräftig stattgegeben, ordnet Abs 3 es nicht mehr an.
    @key p18/abs3/satz1 -/
def zuzuziehen (zurueckweisungsantragGestellt rechtskraeftigStattgegeben : Bool) : Ausgang :=
  if zurueckweisungsantragGestellt && !rechtskraeftigStattgegeben then .besteht else .nichtGeregelt

theorem zurueckweisung_beispiele :
    zurueckweisungBeschluss true true = .besteht ∧ zurueckweisungBeschluss true false = .ausgeschlossen ∧
    zurueckweisungBeschluss false true = .nichtGeregelt ∧ zurueckweisungBeschluss false false = .nichtGeregelt := by decide

theorem ungehemmt_beispiele :
    hauptverfahrenUngehemmt true = .besteht ∧ hauptverfahrenUngehemmt false = .nichtGeregelt := by decide

theorem zuziehung_grenze :
    zuzuziehen true false = .besteht ∧ zuzuziehen true true = .nichtGeregelt ∧
    zuzuziehen false false = .nichtGeregelt ∧ zuzuziehen false true = .nichtGeregelt := by decide

/-! ## Stellung und Befugnisse des Intervenienten (§§ 19, 20) -/

/-- Darf der Intervenient die Prozesshandlung vornehmen, die der Unterstützung der Hauptpartei dient? Angriffs- und Verteidigungsmittel,
    Beweisanbote und alle sonstigen Prozesshandlungen „zur Unterstützung“ derjenigen Partei, an deren Sieg er ein rechtliches Interesse hat.
    Ob eine Handlung der Unterstützung dient, ist eine Wertung (Rechtsprechung OGH RS0035474: nur Einwendungen, die das Rechtsverhältnis
    der Hauptpartei zum Prozessgegner betreffen, nicht solche kraft eigenen Rechts).
    @key p19/abs1/satz2 -/
def unterstuetzungBefugt (dientDerHauptpartei : Wertung) : Ausgang := Ausgang.ausWertung dientDerHauptpartei

/-- Ist die Prozesshandlung des Intervenienten für die Hauptpartei rechtlich wirksam? Insoweit, als sie nicht mit deren eigenen
    Prozesshandlungen im Widerspruch steht (Wertung `widerspruch`): `ja` ohne Widerspruch, `nein` bei Widerspruch (OGH RS0035472).
    @key p19/abs1/satz3 -/
def wirksamFuerHauptpartei (widerspruch : Wertung) : Wertung := Wertung.nicht widerspruch

/-- Kann der Intervenient mit Einwilligung beider Prozessparteien an Stelle desjenigen, dem er beigetreten ist, als Partei eintreten?
    Ohne die Einwilligung beider regelt Abs 2 es nicht.
    @key p19/abs2 -/
def eintrittAlsPartei (einwilligungHauptpartei einwilligungGegner : Bool) : Ausgang :=
  if einwilligungHauptpartei && einwilligungGegner then .besteht else .nichtGeregelt

/-- Hat der Intervenient die Stellung eines Streitgenossen? Wenn das Urteil kraft der Beschaffenheit des streitigen Rechtsverhältnisses
    oder kraft gesetzlicher Vorschrift auch in Bezug auf sein Rechtsverhältnis zum Gegner der Hauptpartei rechtlich wirksam ist (§ 14:
    einheitliche Streitpartei, `Streitgenossenschaft.einheitlicheStreitpartei`). Sonst bleibt er einfacher Nebenintervenient; das sagt
    § 20 nicht ausdrücklich (`nichtGeregelt`).
    @key p20/t1/satz1-2 -/
def stellungAlsStreitgenosse (kraftBeschaffenheit kraftGesetz : Wertung) : Ausgang :=
  Ausgang.ausWertung (Streitgenossenschaft.einheitlicheStreitpartei kraftBeschaffenheit kraftGesetz true)

theorem unterstuetzung_beispiele :
    unterstuetzungBefugt .ja = .besteht ∧ unterstuetzungBefugt .nein = .nichtGeregelt ∧ unterstuetzungBefugt .offen = .offen := by decide

theorem widerspruch_beispiele :
    wirksamFuerHauptpartei .nein = .ja ∧ wirksamFuerHauptpartei .ja = .nein ∧ wirksamFuerHauptpartei .offen = .offen := by decide

theorem eintritt_beispiele :
    eintrittAlsPartei true true = .besteht ∧ eintrittAlsPartei true false = .nichtGeregelt ∧
    eintrittAlsPartei false true = .nichtGeregelt ∧ eintrittAlsPartei false false = .nichtGeregelt := by decide

theorem stellung_beispiele :
    stellungAlsStreitgenosse .ja .nein = .besteht ∧ stellungAlsStreitgenosse .nein .ja = .besteht ∧
    stellungAlsStreitgenosse .nein .nein = .nichtGeregelt ∧ stellungAlsStreitgenosse .offen .nein = .offen ∧
    stellungAlsStreitgenosse .offen .ja = .besteht := by decide

/-! ## Streitverkündigung (§ 21) -/

/-- Eine Streitverkündigung nach § 21 Abs 1. -/
structure Streitverkuendigung where
  /-- Sie dient der Begründung zivilrechtlicher Wirkungen (Benachrichtigung eines Dritten). -/
  zivilrechtlicheWirkungenBeabsichtigt : Bool
  /-- Ein Schriftsatz wurde zugestellt. -/
  schriftsatzZugestellt : Bool
  /-- Der Grund der Benachrichtigung ist im Schriftsatz angegeben. -/
  grundAngegeben : Bool
  /-- Der Rechtsstreit hat bereits begonnen. -/
  rechtsstreitBegonnen : Bool
  /-- Die Lage des Rechtsstreits ist im Schriftsatz kurz bezeichnet. -/
  lageKurzBezeichnet : Bool

/-- Ist die Streitverkündigung bewirkt? Durch Zustellung eines Schriftsatzes, in dem der Grund der Benachrichtigung anzugeben und, falls
    der Rechtsstreit bereits begonnen hat, dessen Lage kurz zu bezeichnen ist. Fehlt die Angabe über die Lage des Verfahrens, liegt nach
    der Rechtsprechung (OGH RS0132091) nicht mehr als eine bloße Information des Dritten vor; der Rechtssatz betrifft nur diese Angabe. Das
    Modell überträgt ihn sinngemäß auf das Fehlen der anderen Bestandteile (Grund der Benachrichtigung, Zustellung): Das ist eine Analogie, der
    Wortlaut selbst sagt zur Folge des Fehlens nichts. In allen diesen Fällen regelt § 21 Abs 1 die Streitverkündigung nicht (`nichtGeregelt`).
    @key p21/abs1 -/
def streitverkuendigungBewirkt (s : Streitverkuendigung) : Ausgang :=
  if s.zivilrechtlicheWirkungenBeabsichtigt && s.schriftsatzZugestellt && s.grundAngegeben && (!s.rechtsstreitBegonnen || s.lageKurzBezeichnet)
  then .besteht else .nichtGeregelt

/-- Kann mit der Benachrichtigung eine im bürgerlichen Recht begründete Aufforderung zur Leistung der Vertretung (Nebenintervention) im
    anhängigen oder erst einzuleitenden Rechtsstreit verbunden werden?
    @key p21/abs2 -/
def aufforderungVerbindbar (imBuergerlichenRechtBegruendet : Bool) : Ausgang :=
  if imBuergerlichenRechtBegruendet then .besteht else .nichtGeregelt

/-- Begehren, das die benachrichtigende Partei stellen könnte. -/
inductive Begehren where
  | unterbrechung
  | fristerstreckung
  | verlegungTagsatzung
  | anderes
  deriving DecidableEq, Repr

/-- Gibt die Streitverkündigung das Recht auf das Begehren? Nicht für die Unterbrechung des anhängigen Rechtsstreits, die Erstreckung von
    Fristen und die Verlegung einer zur Verhandlung bestimmten Tagsatzung (`ausgeschlossen`); für anderes sagt Abs 3 nichts.
    @key p21/abs3 -/
def rechtAufBegehren (b : Begehren) : Ausgang :=
  match b with
  | .unterbrechung => .ausgeschlossen
  | .fristerstreckung => .ausgeschlossen
  | .verlegungTagsatzung => .ausgeschlossen
  | .anderes => .nichtGeregelt

/-- Muster: eine vollständige Streitverkündigung in einem begonnenen Rechtsstreit. -/
def musterStreitverkuendigung : Streitverkuendigung :=
  { zivilrechtlicheWirkungenBeabsichtigt := true, schriftsatzZugestellt := true, grundAngegeben := true,
    rechtsstreitBegonnen := true, lageKurzBezeichnet := true }

theorem streitverkuendigung_vollstaendig : streitverkuendigungBewirkt musterStreitverkuendigung = .besteht := by decide

theorem streitverkuendigung_ohne_lage_bei_begonnenem_streit :
    streitverkuendigungBewirkt { musterStreitverkuendigung with lageKurzBezeichnet := false } = .nichtGeregelt := by decide

/-- Ist der Rechtsstreit noch nicht begonnen, braucht der Schriftsatz die Lage nicht. -/
theorem streitverkuendigung_ohne_lage_vor_beginn :
    streitverkuendigungBewirkt { musterStreitverkuendigung with lageKurzBezeichnet := false, rechtsstreitBegonnen := false } = .besteht := by
  decide

theorem streitverkuendigung_ohne_grund :
    streitverkuendigungBewirkt { musterStreitverkuendigung with grundAngegeben := false } = .nichtGeregelt := by decide

theorem streitverkuendigung_ohne_zustellung :
    streitverkuendigungBewirkt { musterStreitverkuendigung with schriftsatzZugestellt := false } = .nichtGeregelt := by decide

theorem streitverkuendigung_ohne_zivilrechtliche_wirkung :
    streitverkuendigungBewirkt { musterStreitverkuendigung with zivilrechtlicheWirkungenBeabsichtigt := false } = .nichtGeregelt := by decide

theorem aufforderung_beispiele :
    aufforderungVerbindbar true = .besteht ∧ aufforderungVerbindbar false = .nichtGeregelt := by decide

theorem begehren_beispiele :
    rechtAufBegehren .unterbrechung = .ausgeschlossen ∧ rechtAufBegehren .fristerstreckung = .ausgeschlossen ∧
    rechtAufBegehren .verlegungTagsatzung = .ausgeschlossen ∧ rechtAufBegehren .anderes = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Nebenintervention
