import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Angehoerige
import AustrianLawLean.AVG.OrdnungsMutwillensstrafen

/-!
# Zeugen und Vernehmung von Beteiligten (§§ 48, 49, 50, 51, 51a AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 48 (`NOR40270753`), § 49 (`NOR40205609`), § 50 (`NOR12063038`), § 51 (`NOR12063039`), § 51a (`NOR40205612`).
Die Angehörigen (§ 36a) stehen in `AVG.Angehoerige`, die Ordnungsstrafe (§ 34) in `AVG.OrdnungsMutwillensstrafen`. Die Strafbarkeit der falschen Aussage (Art IX EGVG) ist hier nicht modelliert.

Zitate:
* **§ 48 AVG:**
  * § 48 Satz 1: „Als Zeugen dürfen nicht vernommen werden:“
  * § 48 Z 1: „Personen, die zur Mitteilung ihrer Wahrnehmungen unfähig sind oder die zur Zeit, auf die sich ihre Aussage beziehen soll, zur Wahrnehmung der zu beweisenden Tatsache unfähig waren;“
  * § 48 Z 2: „Geistliche darüber, was ihnen in der Beichte oder sonst unter dem Siegel geistlicher Amtsverschwiegenheit anvertraut wurde;“
  * § 48 Z 3: „mit der Besorgung von Geschäften der Bundes- oder Landesverwaltung, der Gesetzgebung oder der Gerichtsbarkeit betraute Organe, soweit sie hinsichtlich dieser Geschäfte einer gesetzlichen Pflicht zur Geheimhaltung unterliegen und davon nicht entbunden worden sind.“
* **§ 49 AVG:**
  * § 49 Abs 1 Satz 1: „Die Aussage darf von einem Zeugen verweigert werden:“
  * § 49 Abs 1 Z 1: „über Fragen, deren Beantwortung dem Zeugen, einem seiner Angehörigen (§ 36a), einer mit seiner Obsorge betrauten Person, seinem Erwachsenenvertreter, seinem Vorsorgebevollmächtigten nach Wirksamwerden der Vorsorgevollmacht oder der von ihm in einer dieser Eigenschaften vertretenen Person einen unmittelbaren Vermögensnachteil oder die Gefahr einer strafrechtlichen Verfolgung zuziehen oder zur Unehre gereichen würde;“
  * § 49 Abs 1 Z 2: „über Fragen, die er nicht beantworten könnte, ohne eine ihm obliegende gesetzlich anerkannte Pflicht zur Verschwiegenheit, von der er nicht gültig entbunden wurde, zu verletzen oder ein Kunst-, Betriebs- oder Geschäftsgeheimnis zu offenbaren;“
  * § 49 Abs 1 Z 3: „über Fragen, wie er sein Wahl- oder Stimmrecht ausgeübt hat, wenn dessen Ausübung gesetzlich für geheim erklärt ist.“
  * § 49 Abs 2: „Die zur berufsmäßigen Parteienvertretung befugten Personen können die Zeugenaussage auch darüber verweigern, was ihnen in ihrer Eigenschaft als Vertreter einer Partei von dieser anvertraut wurde.“
  * § 49 Abs 3: „Wegen der Gefahr eines Vermögensnachteils darf die Aussage über Geburten, Eheschließungen und Sterbefälle der in Abs. 1 Z 1 bezeichneten Personen nicht verweigert werden.“
  * § 49 Abs 4: „Will ein Zeuge die Aussage verweigern, so hat er die Gründe seiner Weigerung glaubhaft zu machen.“
  * § 49 Abs 5: „Einem Zeugen, der einer Ladung (§§ 19 und 20) ohne genügende Entschuldigung nicht Folge leistet oder die Aussage ohne Angabe von Gründen verweigert oder auf seiner Weigerung beharrt, obwohl die vorgebrachten Gründe als nicht gerechtfertigt (Abs. 1 bis 3) erkannt wurden, kann die Verpflichtung zum Ersatz aller durch seine Säumnis oder Weigerung verursachten Kosten auferlegt werden; im Fall der ungerechtfertigten Aussageverweigerung kann über ihn eine Ordnungsstrafe (§ 34) verhängt werden.“
* **§ 50 AVG:**
  * § 50 Satz 1: „Jeder Zeuge ist zu Beginn seiner Vernehmung über die für die Vernehmung maßgebenden persönlichen Verhältnisse zu befragen und zu ermahnen, die Wahrheit anzugeben und nichts zu verschweigen.“
  * § 50 Satz 2: „Er ist auch auf die gesetzlichen Gründe für die Verweigerung der Aussage, auf die Folgen einer ungerechtfertigten Verweigerung der Aussage und die strafrechtlichen Folgen einer falschen Aussage aufmerksam zu machen.“
* **§ 51 AVG:**
  * § 51: „Die §§ 48 und 49 sind auch auf die Vernehmung von Beteiligten zum Zweck der Beweisführung anzuwenden, doch gilt der Weigerungsgrund des § 49 Abs. 1 Z 1 wegen Gefahr eines Vermögensnachteils nicht.“
* **§ 51a AVG:**
  * § 51a: „Nach Maßgabe der technischen Möglichkeiten kann eine Vernehmung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchgeführt werden, es sei denn, das persönliche Erscheinen vor der Behörde ist unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder aus besonderen Gründen erforderlich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: § 48 (0 Treffer), § 49 (5), § 50 (4), § 51 (0), § 51a (0). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter der jeweiligen Norm im RIS (Justiz) nichts verzeichnet ist.
* **§ 49 Abs 1 Z 1, nicht umgesetzt (drei Rechtssätze zum Vermögensnachteil und zur Verwaltungsverfolgung):** RS0049773 (OGH 11Os83/77, 6. 9. 1977): »Die Gefahr einer verwaltungsbehördlichen Verfolgung auf Grund wahrheitsgemäßer Aussage begründet an sich kein Entschlagungsrecht.« RS0049731 (OGH 11Os83/77, 21. 6. 1979): »Die Gefahr einer Bestrafung (durch die Verwaltungsbehörde) kann nur dann einen drohenden, die Zeugnisverweigerung begründenden Vermögensnachteil darstellen, wenn konkret zu besorgen ist, daß 1) die Aussage für das Straferkenntnis unmittelbar kausal ist und 2) dieses Erkenntnis am Vermögen des Zeugen (anders § 321 Abs 1 Z 1 ZPO) einen bedeutenden Schaden verursacht.« RS0049729 (OGH 11Os83/77, 6. 9. 1977): »Bedeutender vermögensrechtlicher Schaden liegt nur bei einer auf längerer Zeit hin wirksamen nachhaltigen Beeinträchtigung der wirtschaftlichen Gesamtsituation vor.« Das Modell behandelt alle drei gleich: Es setzt keinen davon als Rechenregel um. Ob ein Vermögensnachteil, die Gefahr einer strafrechtlichen Verfolgung oder die Unehre droht, ist eine Wertung des Aufrufers, auch wenn nur eine Verwaltungsverfolgung in Frage steht. Aus den Rechtssätzen geht nicht hervor, ob sie § 49 AVG oder eine andere Vorschrift auslegen (das RIS führt sie unter „AVG §49 Abs1“ und „StPO §153“); der Entscheidungstext wurde nicht gelesen. Siehe die Spannung unten.
* **§ 49, ohne Umsetzung:** RS0049769 (OGH 11Os127/95 u. a., 12. 12. 1995): »Unterlassene Belehrung über Entschlagungsrecht vor Verwaltungsbehörde - kein Nichtigkeitsgrund.« (Strafverfahren.) RS0049775 (Verzicht auf das Zeugnisverweigerungsrecht des Ehegatten als Eheverfehlung) und RS0049753 (Verlesung polizeilicher Vernehmungsprotokolle; „§ 94 AVG“ in früherer Zählung) betreffen andere Fragen und tragen zur Rechenregel nichts bei.
* **§ 50, ohne Umsetzung:** RS0038794 (OGH 5Ob680/81 u. a., 27. 2. 2014): »Daher zivilrechtlicher Haftung eines Zeugen, der in einem derartigen Verfahren ungerechtfertigt sein Erscheinen oder die Aussage verweigert, für den dadurch schuldhaft verursachten Schaden.« (Erscheinens- und Aussagepflicht als Schutzgesetz im Sinn des § 1311 ABGB; die Haftung steht im ABGB.) RS0049478 (OGH 8Os13/59, 6. 2. 1959): »Trotz unterbliebener Belehrung über den § 50 Abs 1 AVG unterliegt die vor einer Gemeindebehörde abgelegte Zeugenaussage der Strafdrohung des Art IX EGVG.« (Art IX EGVG ist nicht modelliert.)

## Spannungen

### Vermögensnachteil nach dem Wortlaut „unmittelbar“, nach dem OGH-Strafsenat nur bei „bedeutendem“ Schaden
**Art:** Einschränkung

**Wortlaut:** § 49 Abs 1 Z 1 (NOR40205609): „einen unmittelbaren Vermögensnachteil oder die Gefahr einer strafrechtlichen Verfolgung zuziehen“

**Rechtsprechung:** OGH 11Os83/77, 21. 6. 1979 (RS0049731): »Die Gefahr einer Bestrafung (durch die Verwaltungsbehörde) kann nur dann einen drohenden, die Zeugnisverweigerung begründenden Vermögensnachteil darstellen, wenn konkret zu besorgen ist, daß 1) die Aussage für das Straferkenntnis unmittelbar kausal ist und 2) dieses Erkenntnis am Vermögen des Zeugen (anders § 321 Abs 1 Z 1 ZPO) einen bedeutenden Schaden verursacht.« Dazu OGH 11Os83/77, 6. 9. 1977 (RS0049729): »Bedeutender vermögensrechtlicher Schaden liegt nur bei einer auf längerer Zeit hin wirksamen nachhaltigen Beeinträchtigung der wirtschaftlichen Gesamtsituation vor.« Der Wortlaut nennt das Merkmal „bedeutend“ nicht. Die Entscheidung stammt vom Strafsenat des OGH (Zeugnisverweigerung im Strafverfahren; das RIS führt die Rechtssätze unter „AVG §49 Abs1“ und „StPO §153“). Verwaltungsgerichtliche Rechtsprechung (VwGH) wurde nicht abgefragt, der Entscheidungstext nicht gelesen.

**Modell:** Das Modell folgt keiner der beiden Lesarten selbst: `Nachteil.vermoegensnachteil` ist eine Wertung des Aufrufers, die nicht auf „unmittelbar“ oder „bedeutend“ geprüft wird. Wer dem Wortlaut folgt, setzt sie schon bei jedem unmittelbaren Vermögensnachteil auf `ja`, wer dem Rechtssatz folgt, erst bei einem bedeutenden Schaden; beides ist mit dem Modell darstellbar (`vermoegensnachteil_wertung_des_aufrufers`).

## Befunde

* **Zeugenverbote (`zeugenverbot_gruende`, `zeugenverbot_organ_entbunden`):** Wahrnehmungsunfähige, Geistliche über Beichtgeheimnisse und Organe mit Geheimhaltungspflicht dürfen nicht vernommen werden, Organe nur, solange sie nicht entbunden sind.
* **Aussageverweigerung (`weigerung_z1_zeuge`, `personenstand_ohne_vermoegen`, `vermoegensnachteil_wertung_des_aufrufers`):** Gefahr eines Vermögensnachteils, strafrechtlicher Verfolgung oder Unehre für den Zeugen oder einen Angehörigen; bei Geburten, Eheschließungen und Sterbefällen zählt der Vermögensnachteil nicht; ob der Nachteil „unmittelbar“ oder „bedeutend“ sein muss, entscheidet der Aufrufer (siehe Spannungen).
* **Weigerung gerechtfertigt (`weigerung_glaubhaft`):** Der Grund muss glaubhaft gemacht werden.
* **Folgen (`kosten_und_ordnungsstrafe`):** Kosten kann auferlegt werden bei Nichterscheinen ohne Entschuldigung und bei unbegründeter oder unbegründet beharrender Verweigerung; eine Ordnungsstrafe nur bei ungerechtfertigter Aussageverweigerung und nur bis 726 Euro.
* **Beteiligte (`beteiligte_ohne_vermoegensnachteil`, `beteiligter_vermoegen_unerheblich`, `zeugenverbot_gilt_fuer_beteiligte`):** Auf die Vernehmung von Beteiligten sind die §§ 48 und 49 anzuwenden; der Weigerungsgrund des Vermögensnachteils gilt nicht, ob der Nachteil droht, ist dann unerheblich.
* **Belehrung (`belehrung_vollstaendig`):** Alle fünf Bestandteile der Belehrung nach § 50 sind nötig.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob § 49 Abs 1 Z 1 („zur Unehre gereichen“) einen eigenen Maßstab verlangt, sagt der Text nicht; die Unehre ist eine Wertung des Aufrufers.
* Ob das Weigerungsrecht des Abs 2 (berufsmäßige Parteienvertreter) auch Dritte erfasst, denen eine Partei etwas anvertraut hat, sagt der Text nicht; das Modell verlangt, dass es dem berufsmäßigen Vertreter von der Partei anvertraut wurde.
* Ob die Ordnungsstrafe nach § 49 Abs 5 auch gegen einen Zeugen ohne erfolgte Belehrung zulässig ist, sagt der Wortlaut nicht (siehe `AVG.OrdnungsMutwillensstrafen` für den Rahmen); das Modell stellt darauf nicht ab.

**Annahmen:**
* Die Tatsachen (Rolle, Beziehung, Entbindung, Geheimhaltungspflicht) sind Eingaben; die Gefahr eines Vermögensnachteils, der strafrechtlichen Verfolgung, die Unehre, das Geheimnis und die Glaubhaftmachung sind Wertungen mit der Voreinstellung offen.
* Das Ergebnis `ja` heißt, dass nach den Merkmalen dieses Moduls ein Weigerungsrecht besteht; die Entscheidung der Behörde über die Rechtfertigung ist damit nicht getroffen.

## Nicht modelliert

* Die Strafbarkeit der falschen Aussage, die zivilrechtliche Haftung des Zeugen nach ABGB, die Entbindung von der Verschwiegenheit im Einzelnen und die Zeugengebühr.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 49, 50, 51, 51a AVG (Zeugenverbote, Aussageverweigerung, Beteiligte, Belehrung, Videovernehmung), OGH RS0049731, RS0049773 | `zeugenverbot_gruende`, `personenstand_ohne_vermoegen`, `vermoegensnachteil_wertung_des_aufrufers`, `beteiligte_ohne_vermoegensnachteil`, `kosten_und_ordnungsstrafe`

namespace AustrianLawLean.AVG.Zeugen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Angehoerige (Beziehung istAngehoeriger)
open AustrianLawLean.AVG.OrdnungsMutwillensstrafen (imRahmen)

/-! ### § 48: Zeugenverbote -/

/-- In welcher Rolle der Befragte vernommen wird: als Zeuge, (§ 51) als Beteiligter zum Zweck der Beweisführung oder (§ 52 Abs 3 Satz 3) als nichtamtlicher Sachverständiger. -/
inductive Rolle where
  /-- Zeuge. -/
  | zeuge
  /-- Beteiligter. -/
  | beteiligter
  /-- Nichtamtlicher Sachverständiger: § 52 Abs 3 Satz 3 erklärt die §§ 49 und 50 auch für ihn für anwendbar. -/
  | nichtamtlicherSachverstaendiger
  deriving DecidableEq, Repr

/-- Die Lage eines möglichen Zeugen im Blick auf § 48. -/
structure Zeugenverbot where
  /-- Zeuge oder (§ 51 Satz 1) Beteiligter zum Zweck der Beweisführung: § 48 gilt für beide. -/
  rolle : Rolle
  /-- Z 1: Die Person ist zur Mitteilung ihrer Wahrnehmungen unfähig. -/
  unfaehigZurMitteilung : Wertung := .offen
  /-- Z 1: Die Person war zur Zeit, auf die sich die Aussage beziehen soll, zur Wahrnehmung der Tatsache unfähig. -/
  unfaehigZurWahrnehmung : Wertung := .offen
  /-- Z 2: Die Person ist Geistlicher und soll über das in der Beichte oder unter dem Siegel geistlicher Amtsverschwiegenheit
      Anvertraute aussagen. -/
  geistlicherUeberAnvertrautes : Bool
  /-- Z 3: Die Person ist ein mit Geschäften der Verwaltung, Gesetzgebung oder Gerichtsbarkeit betrautes Organ und unterliegt
      hinsichtlich dieser Geschäfte einer gesetzlichen Pflicht zur Geheimhaltung. -/
  organMitGeheimhaltung : Bool
  /-- Z 3: Die Person ist von der Pflicht entbunden. -/
  entbunden : Bool

/-- § 48: Nicht vernommen werden dürfen die Personen der Z 1 bis 3 (`ja`: Vernehmung verboten).
    Nach § 51 ist § 48 auch auf die Vernehmung von Beteiligten anzuwenden. Für nichtamtliche Sachverständige erklärt § 52 Abs 3 Satz 3 nur die §§ 49 und 50 für anwendbar; zu § 48 sagt der Text dort nichts: `offen`.
    @key p48/t1/satz1, p48/z1, p48/z2, p48/z3 -/
def Zeugenverbot.verboten (z : Zeugenverbot) : Wertung :=
  match z.rolle with
  | .nichtamtlicherSachverstaendiger => offen
  | _ =>
    oder (oder z.unfaehigZurMitteilung z.unfaehigZurWahrnehmung)
      (oder (ofBool z.geistlicherUeberAnvertrautes) (ofBool (z.organMitGeheimhaltung && !z.entbunden)))

/-! ### § 49: Verweigerung der Aussage -/

/-- Wessen Nachteil die Frage betrifft (Z 1). -/
inductive Betroffener where
  /-- Der Zeuge selbst. -/
  | zeuge
  /-- Ein Angehöriger (§ 36a) in einer Beziehung; `besteht`: ob die Verbindung noch besteht. -/
  | angehoeriger (b : Beziehung) (besteht : Bool)
  /-- Eine mit der Obsorge des Zeugen betraute Person. -/
  | obsorgeperson
  /-- Der Erwachsenenvertreter des Zeugen. -/
  | erwachsenenvertreter
  /-- Der Vorsorgebevollmächtigte nach Wirksamwerden der Vorsorgevollmacht (`vollmachtWirksam`). -/
  | vorsorgebevollmaechtigter (vollmachtWirksam : Bool)
  /-- Eine vom Zeugen in einer dieser Eigenschaften vertretene Person. -/
  | vertretenePerson
  deriving DecidableEq, Repr

/-- Ist der Betroffene einer der in Z 1 genannten Personen? Bei den Angehörigen gilt die Beziehung nach `AVG.Angehoerige`.
    @key p49/abs1/z1 -/
def Betroffener.nenntZ1 : Betroffener → Wertung
  | .zeuge => ja
  | .angehoeriger b besteht => istAngehoeriger b besteht
  | .obsorgeperson => ja
  | .erwachsenenvertreter => ja
  | .vorsorgebevollmaechtigter w => ofBool w
  | .vertretenePerson => ja

/-- Die drohenden Nachteile (Z 1). -/
structure Nachteil where
  /-- Die Antwort würde einen unmittelbaren Vermögensnachteil zuziehen. -/
  vermoegensnachteil : Wertung := .offen
  /-- Die Antwort würde die Gefahr einer strafrechtlichen Verfolgung zuziehen. -/
  strafrechtlicheVerfolgung : Wertung := .offen
  /-- Die Antwort würde zur Unehre gereichen. -/
  unehre : Wertung := .offen

/-- Ob ein Nachteil der Z 1 droht. Bei Fragen nach Geburten, Eheschließungen und Sterbefällen zählt der Vermögensnachteil nicht
    (Abs 3). Ob der Vermögensnachteil „unmittelbar“ ist oder „bedeutend“ sein muss, und ob eine Verwaltungsverfolgung die Gefahr
    einer strafrechtlichen Verfolgung bedeutet, entscheidet der Aufrufer in den Wertungen (siehe Spannungen).
    @key p49/abs1/z1, p49/abs3 -/
def Nachteil.droht (n : Nachteil) (personenstandsfrage : Bool) : Wertung :=
  oder (if personenstandsfrage then nein else n.vermoegensnachteil)
    (oder n.strafrechtlicheVerfolgung n.unehre)

/-- Die Lage einer Aussageverweigerung. -/
structure Weigerung where
  /-- Zeuge oder Beteiligter. -/
  rolle : Rolle
  /-- Wessen Nachteil droht. -/
  betroffener : Betroffener
  /-- Der drohende Nachteil. -/
  nachteil : Nachteil
  /-- Die Frage betrifft Geburten, Eheschließungen oder Sterbefälle der in Z 1 bezeichneten Personen. -/
  personenstandsfrage : Bool
  /-- Z 2: Dem Zeugen obliegt eine gesetzlich anerkannte Pflicht zur Verschwiegenheit. -/
  verschwiegenheitspflicht : Bool
  /-- Z 2: Er wurde von ihr gültig entbunden. -/
  gueltigEntbunden : Bool
  /-- Z 2: Die Antwort würde ein Kunst-, Betriebs- oder Geschäftsgeheimnis offenbaren. -/
  geheimnisOffenbaren : Wertung := .offen
  /-- Z 3: Die Frage betrifft die Ausübung eines gesetzlich für geheim erklärten Wahl- oder Stimmrechts. -/
  wahlgeheimnis : Bool
  /-- Abs 2: Der Zeuge ist zur berufsmäßigen Parteienvertretung befugt, und die Frage betrifft, was ihm als Vertreter von der Partei
      anvertraut wurde. -/
  berufsvertreterAnvertraut : Bool

/-- Z 1: Der Nachteil droht einer genannten Person. Beim Beteiligten (§ 51) gilt der Weigerungsgrund des Vermögensnachteils nicht.
    @key p49/abs1/z1, p49/abs3, p51/t1 -/
def Weigerung.grundZ1 (w : Weigerung) : Wertung :=
  let n := match w.rolle with
    | .zeuge => w.nachteil
    | .nichtamtlicherSachverstaendiger => w.nachteil
    | .beteiligter => { w.nachteil with vermoegensnachteil := .nein }
  und w.betroffener.nenntZ1 (n.droht w.personenstandsfrage)

/-- Z 2: Die Antwort verletzt eine nicht entbundene Pflicht zur Verschwiegenheit oder offenbart ein Geheimnis.
    @key p49/abs1/z2 -/
def Weigerung.grundZ2 (w : Weigerung) : Wertung :=
  oder (ofBool (w.verschwiegenheitspflicht && !w.gueltigEntbunden)) w.geheimnisOffenbaren

/-- Z 3: Die Frage betrifft das geheime Wahl- oder Stimmrecht.
    @key p49/abs1/z3 -/
def Weigerung.grundZ3 (w : Weigerung) : Wertung := ofBool w.wahlgeheimnis

/-- Abs 2: Berufsmäßige Parteienvertreter können die Aussage über das ihnen Anvertraute verweigern.
    @key p49/abs2 -/
def Weigerung.grundAbs2 (w : Weigerung) : Wertung := ofBool w.berufsvertreterAnvertraut

/-- Besteht ein Weigerungsrecht (Abs 1 und 2, Beteiligte nach § 51 mit Einschränkung)? Ein feststehender Grund genügt.
    @key p49/abs1/satz1, p49/abs2 -/
def Weigerung.recht (w : Weigerung) : Wertung :=
  oder (oder w.grundZ1 w.grundZ2) (oder w.grundZ3 w.grundAbs2)

/-- Abs 4: Will der Zeuge die Aussage verweigern, hat er die Gründe glaubhaft zu machen; die Weigerung ist gerechtfertigt, wenn
    das Recht besteht und die Gründe glaubhaft gemacht sind.
    @key p49/abs4 -/
def Weigerung.gerechtfertigt (w : Weigerung) (glaubhaftGemacht : Wertung) : Wertung :=
  und w.recht glaubhaftGemacht

/-- Abs 5 Satz 1: Dem Zeugen kann der Ersatz der Kosten auferlegt werden, wenn er der Ladung ohne genügende Entschuldigung nicht
    Folge leistet, die Aussage ohne Angabe von Gründen verweigert oder auf der Weigerung beharrt, obwohl die Gründe als nicht
    gerechtfertigt erkannt wurden.
    @key p49/abs5 -/
def kostenersatzMoeglich (ladungOhneEntschuldigung ohneGruendeVerweigert beharrtTrotzUngerechtfertigt : Bool) : Bool :=
  ladungOhneEntschuldigung || ohneGruendeVerweigert || beharrtTrotzUngerechtfertigt

/-- Abs 5 Satz 1, zweiter Teil: Im Fall der ungerechtfertigten Aussageverweigerung kann eine Ordnungsstrafe nach § 34 (bis 726 Euro)
    verhängt werden; das Nichterscheinen allein genügt dafür nicht.
    @key p49/abs5 -/
def ordnungsstrafeMoeglich (ohneGruendeVerweigert beharrtTrotzUngerechtfertigt : Bool) (cent : Nat) : Bool :=
  (ohneGruendeVerweigert || beharrtTrotzUngerechtfertigt) && imRahmen cent

/-! ### § 50: Belehrung -/

/-- Die Belehrung des Zeugen zu Beginn der Vernehmung. -/
structure Belehrung where
  /-- Zu Beginn der Vernehmung. -/
  zuBeginn : Bool
  /-- Befragung über die für die Vernehmung maßgebenden persönlichen Verhältnisse. -/
  persoenlicheVerhaeltnisse : Bool
  /-- Ermahnung, die Wahrheit anzugeben und nichts zu verschweigen. -/
  ermahnungWahrheit : Bool
  /-- Hinweis auf die gesetzlichen Gründe für die Verweigerung der Aussage. -/
  gruendeVerweigerung : Bool
  /-- Hinweis auf die Folgen einer ungerechtfertigten Verweigerung. -/
  folgenUngerechtfertigt : Bool
  /-- Hinweis auf die strafrechtlichen Folgen einer falschen Aussage. -/
  strafrechtlicheFolgen : Bool

/-- § 50: Alle Bestandteile der Belehrung liegen vor.
    @key p50/t1/satz1, p50/t1/satz2 -/
def Belehrung.vollstaendig (b : Belehrung) : Bool :=
  b.zuBeginn && b.persoenlicheVerhaeltnisse && b.ermahnungWahrheit && b.gruendeVerweigerung && b.folgenUngerechtfertigt &&
    b.strafrechtlicheFolgen

/-! ### § 51a: Vernehmung mit Wort- und Bildübertragung -/

/-- § 51a: Nach Maßgabe der technischen Möglichkeiten kann eine Vernehmung unter Verwendung technischer Einrichtungen zur Wort-
    und Bildübertragung durchgeführt werden, es sei denn, das persönliche Erscheinen ist zweckmäßiger oder aus besonderen Gründen
    erforderlich.
    @key p51a/t1 -/
def videoVernehmungZulaessig (technischMoeglich : Bool) (persoenlichZweckmaessigOderErforderlich : Wertung) : Wertung :=
  und (ofBool technischMoeglich) (nicht persoenlichZweckmaessigOderErforderlich)

/-- Ein Beispiel: ein Zeuge ohne Verbot. -/
def musterZeugenverbot : Zeugenverbot where
  rolle := .zeuge
  unfaehigZurMitteilung := .nein
  unfaehigZurWahrnehmung := .nein
  geistlicherUeberAnvertrautes := false
  organMitGeheimhaltung := false
  entbunden := false

/-- Ein Beispiel: eine Aussageverweigerung ohne Grund. -/
def musterWeigerung : Weigerung where
  rolle := .zeuge
  betroffener := .zeuge
  nachteil := { vermoegensnachteil := .nein, strafrechtlicheVerfolgung := .nein, unehre := .nein }
  personenstandsfrage := false
  verschwiegenheitspflicht := false
  gueltigEntbunden := false
  geheimnisOffenbaren := .nein
  wahlgeheimnis := false
  berufsvertreterAnvertraut := false

theorem zeugenverbot_gruende :
    musterZeugenverbot.verboten = nein ∧
    { musterZeugenverbot with unfaehigZurMitteilung := .ja }.verboten = ja ∧
    { musterZeugenverbot with unfaehigZurWahrnehmung := .ja }.verboten = ja ∧
    { musterZeugenverbot with geistlicherUeberAnvertrautes := true }.verboten = ja ∧
    { musterZeugenverbot with organMitGeheimhaltung := true }.verboten = ja ∧
    { musterZeugenverbot with unfaehigZurMitteilung := .offen }.verboten = offen := by decide

/-- Z 3: Ein Organ mit Geheimhaltungspflicht darf nicht vernommen werden, solange es nicht entbunden ist; ein feststehendes
    Verbot schlägt ein offenes Merkmal. -/
theorem zeugenverbot_organ_entbunden :
    { musterZeugenverbot with organMitGeheimhaltung := true, entbunden := true }.verboten = nein ∧
    { musterZeugenverbot with organMitGeheimhaltung := true, unfaehigZurMitteilung := .offen }.verboten = ja := by decide

/-- Z 1: Der Nachteil des Zeugen selbst genügt; ohne drohenden Nachteil gibt es keinen Grund; bei offenem Nachteil bleibt es offen. -/
theorem weigerung_z1_zeuge :
    { musterWeigerung with nachteil := { musterWeigerung.nachteil with vermoegensnachteil := .ja } }.recht = ja ∧
    { musterWeigerung with nachteil := { musterWeigerung.nachteil with strafrechtlicheVerfolgung := .ja } }.recht = ja ∧
    { musterWeigerung with nachteil := { musterWeigerung.nachteil with unehre := .ja } }.recht = ja ∧
    musterWeigerung.recht = nein ∧
    { musterWeigerung with nachteil := { musterWeigerung.nachteil with unehre := .offen } }.recht = offen := by decide

/-- Z 1: Die Beziehung der betroffenen Person bestimmt, ob ein Angehöriger vorliegt: Ein Vorsorgebevollmächtigter zählt erst nach
    Wirksamwerden der Vollmacht; ein Pflegeverhältnis nach dessen Ende ist offen. -/
theorem weigerung_z1_betroffene :
    let u : Nachteil := { musterWeigerung.nachteil with unehre := .ja }
    { musterWeigerung with betroffener := .vorsorgebevollmaechtigter true, nachteil := u }.recht = ja ∧
    { musterWeigerung with betroffener := .vorsorgebevollmaechtigter false, nachteil := u }.recht = nein ∧
    { musterWeigerung with betroffener := .angehoeriger .ehegatte false, nachteil := u }.recht = ja ∧
    { musterWeigerung with betroffener := .angehoeriger .wahlOderPflege false, nachteil := u }.recht = offen ∧
    { musterWeigerung with betroffener := .angehoeriger (.verwandt (.seite 5)) true, nachteil := u }.recht = nein ∧
    { musterWeigerung with betroffener := .obsorgeperson, nachteil := u }.recht = ja ∧
    { musterWeigerung with betroffener := .erwachsenenvertreter, nachteil := u }.recht = ja ∧
    { musterWeigerung with betroffener := .vertretenePerson, nachteil := u }.recht = ja := by decide

/-- Abs 3: Bei Fragen nach Geburten, Eheschließungen und Sterbefällen darf die Aussage nicht wegen der Gefahr eines
    Vermögensnachteils verweigert werden; strafrechtliche Verfolgung und Unehre bleiben Gründe. -/
theorem personenstand_ohne_vermoegen :
    { musterWeigerung with personenstandsfrage := true, nachteil := { musterWeigerung.nachteil with vermoegensnachteil := .ja } }.recht = nein ∧
    { musterWeigerung with personenstandsfrage := true, nachteil := { musterWeigerung.nachteil with strafrechtlicheVerfolgung := .ja } }.recht = ja ∧
    { musterWeigerung with personenstandsfrage := true, nachteil := { musterWeigerung.nachteil with unehre := .ja } }.recht = ja := by
  decide

/-- Spannung: Der Wortlaut nennt den „unmittelbaren Vermögensnachteil“, der OGH-Strafsenat (RS0049731) einen „bedeutenden“ Schaden.
    Das Modell rechnet nicht selbst nach dem Maßstab; es gibt dieselbe Antwort, welcher Lesart der Aufrufer bei der Wertung
    folgt. Bei einem Nachteil, den die eine Lesart bejaht und die andere verneint, kommt der Aufrufer zu `ja` oder `nein`. -/
theorem vermoegensnachteil_wertung_des_aufrufers :
    { musterWeigerung with nachteil := { musterWeigerung.nachteil with vermoegensnachteil := .ja } }.recht = ja ∧
    { musterWeigerung with nachteil := { musterWeigerung.nachteil with vermoegensnachteil := .nein } }.recht = nein ∧
    { musterWeigerung with nachteil := { musterWeigerung.nachteil with vermoegensnachteil := .offen } }.recht = offen := by decide

/-- § 51 Satz 1: Das Zeugenverbot gilt für Beteiligte wie für Zeugen; für nichtamtliche Sachverständige gibt § 48 kein Ergebnis. -/
theorem zeugenverbot_gilt_fuer_beteiligte (z : Zeugenverbot) :
    { z with rolle := Rolle.beteiligter }.verboten = { z with rolle := Rolle.zeuge }.verboten ∧
    { z with rolle := Rolle.nichtamtlicherSachverstaendiger }.verboten = offen := ⟨rfl, rfl⟩

/-- Z 2 und Z 3 und Abs 2: Verschwiegenheitspflicht (nicht entbunden), Geheimnis, Wahlgeheimnis und anvertraute Mitteilung sind
    je für sich ein Grund. -/
theorem weigerung_weitere_gruende :
    { musterWeigerung with verschwiegenheitspflicht := true }.recht = ja ∧
    { musterWeigerung with verschwiegenheitspflicht := true, gueltigEntbunden := true }.recht = nein ∧
    { musterWeigerung with geheimnisOffenbaren := .ja }.recht = ja ∧
    { musterWeigerung with wahlgeheimnis := true }.recht = ja ∧
    { musterWeigerung with berufsvertreterAnvertraut := true }.recht = ja := by decide

/-- § 51: Bei der Vernehmung von Beteiligten gilt der Weigerungsgrund des Vermögensnachteils nicht, wohl aber Strafverfolgung und
    Unehre. -/
theorem beteiligte_ohne_vermoegensnachteil :
    { musterWeigerung with rolle := .beteiligter, nachteil := { musterWeigerung.nachteil with vermoegensnachteil := .ja } }.recht = nein ∧
    { musterWeigerung with rolle := .beteiligter, nachteil := { musterWeigerung.nachteil with strafrechtlicheVerfolgung := .ja } }.recht = ja ∧
    { musterWeigerung with rolle := .beteiligter, nachteil := { musterWeigerung.nachteil with unehre := .ja } }.recht = ja := by
  decide

/-- Beim Beteiligten ist der Vermögensnachteil unerheblich: Gleich, ob er droht, das Ergebnis ist dasselbe. -/
theorem beteiligter_vermoegen_unerheblich (w : Weigerung) (h : w.rolle = .beteiligter) (a b : Wertung) :
    { w with nachteil := { w.nachteil with vermoegensnachteil := a } }.recht =
      { w with nachteil := { w.nachteil with vermoegensnachteil := b } }.recht := by
  simp [Weigerung.recht, Weigerung.grundZ1, Weigerung.grundZ2, Weigerung.grundZ3, Weigerung.grundAbs2, h]

/-- Abs 4: Gerechtfertigt ist die Weigerung nur, wenn das Recht besteht und die Gründe glaubhaft sind. -/
theorem weigerung_glaubhaft :
    { musterWeigerung with wahlgeheimnis := true }.gerechtfertigt .ja = ja ∧
    { musterWeigerung with wahlgeheimnis := true }.gerechtfertigt .nein = nein ∧
    musterWeigerung.gerechtfertigt .ja = nein ∧
    { musterWeigerung with wahlgeheimnis := true }.gerechtfertigt .offen = offen := by decide

/-- Abs 5: Kosten bei Nichterscheinen, unbegründeter Weigerung oder Beharren; eine Ordnungsstrafe nur bei Weigerung und im
    Rahmen von 726 Euro (72 600 Cent beidseitig). -/
theorem kosten_und_ordnungsstrafe :
    kostenersatzMoeglich true false false = true ∧ kostenersatzMoeglich false true false = true ∧
    kostenersatzMoeglich false false true = true ∧ kostenersatzMoeglich false false false = false ∧
    ordnungsstrafeMoeglich true false 72600 = true ∧ ordnungsstrafeMoeglich false true 72600 = true ∧
    ordnungsstrafeMoeglich true false 72601 = false ∧ ordnungsstrafeMoeglich false false 100 = false := by decide

theorem belehrung_vollstaendig :
    (Belehrung.mk true true true true true true).vollstaendig = true ∧
    (Belehrung.mk false true true true true true).vollstaendig = false ∧
    (Belehrung.mk true false true true true true).vollstaendig = false ∧
    (Belehrung.mk true true false true true true).vollstaendig = false ∧
    (Belehrung.mk true true true false true true).vollstaendig = false ∧
    (Belehrung.mk true true true true false true).vollstaendig = false ∧
    (Belehrung.mk true true true true true false).vollstaendig = false := by decide

theorem video_vernehmung :
    videoVernehmungZulaessig true .nein = ja ∧ videoVernehmungZulaessig true .ja = nein ∧
    videoVernehmungZulaessig false .nein = nein ∧ videoVernehmungZulaessig true .offen = offen := by decide

end AustrianLawLean.AVG.Zeugen
