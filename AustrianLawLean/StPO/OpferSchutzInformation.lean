import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Verteidiger
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.PersFrBVG.Festnahme

/-!
# Besondere Schutzbedürftigkeit, Prozessbegleitung und Information der Opfer (§§ 66a, 66b, 70 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 66a (`NOR40250148`), § 66b (`NOR40267163`), § 67 (`NOR40229378`), § 70 (`NOR40229379`).
Wer Opfer ist und welche Grundrechte Opfer und Privatbeteiligte haben (§§ 65 bis 67), steht in `StPO.Rechte` (Typ `Betroffener`, `istOpfer`); die Akteneinsicht der Opfer (§ 68) und die privatrechtlichen Ansprüche (§ 69) stehen in `StPO.OpferAkteneinsichtAnsprueche`; die Beigebung und Bestellung des Rechtsanwalts nach § 67 Abs 7 Satz 3 rechnet dieses Modul über `StPO.Verteidiger` (§§ 61 bis 63).

Das Modul rechnet, **wann ein Opfer besonders schutzbedürftig ist und welche Rechte es dann hat** (§ 66a), **wem auf Verlangen Prozessbegleitung zu gewähren ist** (§ 66b) und **wann und worüber das Opfer zu informieren ist** (§ 70).

Zitate:
* **§ 66a StPO:**
  * § 66a Abs 1 Satz 1: „Opfer haben das Recht auf ehestmögliche Beurteilung und Feststellung ihrer besonderen Schutzbedürftigkeit nach Maßgabe ihres Alters, ihres seelischen und gesundheitlichen Zustands sowie der Art und konkreten Umstände der Straftat.“
  * § 66a Abs 1 Satz 2: „Als besonders schutzbedürftig gelten jedenfalls Opfer,“
  * § 66a Abs 1 Z 1: „die in ihrer sexuellen Integrität und Selbstbestimmung verletzt worden sein könnten,“
  * § 66a Abs 1 Z 2: „zu deren Schutz ein Betretungs- und Annäherungsverbot zum Schutz vor Gewalt nach § 38a Abs. 1 SPG erteilt werden könnte,“
  * § 66a Abs 1 Z 3: „die minderjährig (§ 74 Abs. 1 Z 3 StGB) sind.“
  * § 66a Abs 2 Satz 1: „Besonders schutzbedürftige Opfer haben das Recht:“
  * § 66a Abs 3: „Ist ein gesetzlicher Vertreter des minderjährigen Opfers der Straftat verdächtig oder überwiesen, besteht sonst die Gefahr eines Widerstreitens der Interessen des minderjährigen Opfers und seines gesetzlichen Vertreters oder kann dem minderjährigen Opfer im Strafverfahren kein gesetzlicher Vertreter beistehen, so ist beim Pflegschaftsgericht die Bestellung eines Kurators anzuregen.“
  * § 66a Abs 4: „Einem Opfer, dem auf Antrag Rechte nach Abs. 2 nicht gewährt werden, sind die Gründe dafür mitzuteilen.“
* **§ 66b StPO:**
  * § 66b Abs 1 Satz 1: „Auf ihr Verlangen ist“ (lit a) „Opfern im Sinne des § 65 Z 1 lit. a oder b,“ (lit b) „Opfern (§ 65 Z 1) terroristischer Straftaten (§ 278c StGB),“ (lit c) „Opfern (§ 65 Z 1) von beharrlicher Verfolgung (§ 107a StGB), fortdauernder Belästigung im Wege einer Telekommunikation oder eines Computersystems (§ 107c StGB) und Verhetzung (§ 283 StGB),“ (lit d) „Opfern (§ 65 Z 1) von übler Nachrede (§ 111 StGB), Vorwurf einer schon abgetanen gerichtlich strafbaren Handlung (§ 113 StGB), Beleidigung (§ 115 StGB) und Verleumdung (§ 297 StGB), wenn auf Grund bestimmter Anhaltspunkte angenommen werden kann, dass eine solche Tat im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen wurde, und“ (lit e) „Minderjährigen, die Zeugen von Gewalt waren,“ (Schlussteil) „psychosoziale und juristische Prozessbegleitung zu gewähren, soweit dies zur Wahrung ihrer prozessualen Rechte unter größtmöglicher Bedachtnahme auf ihre persönliche Betroffenheit erforderlich ist.“
  * § 66b Abs 1 Schlussteil Satz 2: „Opfern, die in ihrer sexuellen Integrität verletzt worden sein könnten und das vierzehnte Lebensjahr noch nicht vollendet haben, ist jedenfalls psychosoziale Prozessbegleitung zu gewähren.“
  * § 66b Abs 2: „Psychosoziale Prozessbegleitung umfasst die Vorbereitung der Betroffenen auf das Verfahren und die mit ihm verbundenen emotionalen Belastungen sowie die Begleitung zu Vernehmungen im Ermittlungs- und Hauptverfahren, juristische Prozessbegleitung die rechtliche Beratung und Vertretung durch einen Rechtsanwalt.“
* **§ 67 Abs 7 Satz 3 StPO** (Verweis; der Paragraph steht sonst in `StPO.Rechte`): „Für die Beigebung und Bestellung eines solchen Vertreters gelten die Bestimmungen der § 61 Abs. 4, § 62 Abs. 1, 2 und 4 sowie § 63 Abs. 1 sinngemäß.“
* **§ 70 StPO:**
  * § 70 Abs 1 Satz 1: „Sobald ein Ermittlungsverfahren geführt wird, hat die Kriminalpolizei oder die Staatsanwaltschaft Opfer über ihre wesentlichen Rechte (§§ 66 bis 67) zu informieren.“
  * § 70 Abs 1 Satz 2: „Dies darf nur so lange unterbleiben, als besondere Umstände befürchten lassen, dass ansonsten der Zweck der Ermittlungen gefährdet wäre.“
  * § 70 Abs 1 Satz 3: „Opfer im Sinn des § 65 Z 1 sind spätestens im Zeitpunkt ihrer Vernehmung darüber zu informieren, dass sie berechtigt sind, auf Antrag unverzüglich von“ (Z 1) „der Freilassung des Beschuldigten (§ 172 Abs. 4, § 177 Abs. 5),“ (Z 2) „der Flucht des in der Untersuchungshaft befindlichen Beschuldigten und seiner Wiederergreifung (§ 181a),“ (Z 3) „der Flucht und Wiederergreifung des Geflohenen (§ 106 Abs. 4 StVG) sowie“ (Z 4) „dem ersten unbewachten Verlassen der Anstalt oder der bevorstehenden oder erfolgten Entlassung des Strafgefangenen (§ 149 Abs. 5 StVG)“ (Schlussteil) „verständigt zu werden.“ „§ 50 Abs. 2 gilt sinngemäß.“
  * § 70 Abs 2: „Spätestens vor ihrer ersten Vernehmung sind Opfer im Sinn des § 66b Abs. 1 lit. a bis d überdies über die Voraussetzungen der Prozessbegleitung und besonders schutzbedürftige Opfer über ihre Rechte nach § 66a zu informieren.“
  * § 70 Abs 3: „Nach erfolgter Belehrung kann das Opfer in jeder Lage des Verfahrens erklären, auf weitere Verständigungen und Ladungen zu verzichten, in welchem Fall von einer weiteren Beteiligung des Opfers am Verfahren Abstand zu nehmen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 66a (0 Treffer), § 66b (1 Treffer), § 70 (2 Treffer). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: **OGH RS0127792** (§ 70 StPO: Die in Information und Verständigung zum Ausdruck gekommene Beurteilung des Anzeigers als Opfer begründet weder ein Ermittlungsverfahren noch einen Bezugspunkt eines Fortführungsantrags; der Rechtssatz betrifft den Fortführungsantrag des § 195, nicht die Rechenregeln dieses Moduls); die zweite Fundstelle zu § 70 betrifft dieselbe Frage.

* **OLG Linz RL0000234** (`ECLI:AT:OLG0459:2023:RL0000234`, 7Bs150/23t, Norm StPO § 66b): »Jene Opfer von Straftaten, die den in § 66b Abs 1 StPO genannten Personengruppen nicht angehören, und denen somit eine Prozessbegleitung verwehrt bleibt, haben erst als Privatbeteiligte – und damit nach ihrer Erklärung, sich am Verfahren zu beteiligen (§ 65 Z 2 StPO) – einen von gewissen einschränkenden Prämissen abhängigen Anspruch auf Verfahrenshilfe durch unentgeltliche Beigebung eines Rechtsanwalts nach § 67 Abs 7 StPO.« Das bildet `anwaltVerfahrenshilfe` ab (notwendige Bedingung). Für den Rechtsanwalt, der dem Privatbeteiligten nach § 67 Abs 7 beigegeben wird, gelten die §§ 61 bis 63 sinngemäß (`anwaltBeigebungGilt` und die folgenden Funktionen).

## Spannungen

Keine. Der Rechtssatz zu § 66b (OLG Linz) ist eine weitere Voraussetzung der Verfahrenshilfe nach § 67 Abs 7, kein Widerspruch zum Wortlaut des § 66b.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Jedenfalls‘ (§ 66a Abs 1 Satz 2, § 66b Abs 1 Schlussteil Satz 2):** Die Fälle der Z 1 bis 3 sind hinreichende Gründe für die besondere Schutzbedürftigkeit; andere Fälle schließt der Satz nicht aus (`besondersSchutzbeduerftig`: sonst `nichtGeregelt`; Satz 1 verlangt eine Beurteilung im Einzelfall, hier Eingabe).
* **‚Nach Maßgabe‘ (§ 66a Abs 1 Satz 1):** Das Recht auf ehestmögliche Beurteilung hat jedes Opfer; die genannten Gesichtspunkte (Alter, seelischer und gesundheitlicher Zustand, Art und konkrete Umstände der Straftat) sind Maßstäbe der Beurteilung (`beurteilungDerSchutzbeduerftigkeit`, `massgeblichFuerBeurteilung`). Ob andere Gesichtspunkte zulässig sind, sagt der Satz nicht (`nichtGeregelt`); das Ergebnis der Beurteilung ist eine Wertung (Eingabe von `besondersSchutzbeduerftig`).
* **‚Sinngemäß‘ (§ 67 Abs 7 Satz 3):** § 61 Abs 4 (Geltung der Beigebung), § 62 Abs 1 (Benachrichtigung der Rechtsanwaltskammer, Wünsche), § 62 Abs 2 (Bestellung bei Gericht tätiger Personen in dringenden Fällen), § 62 Abs 4 (Erlöschen mit dem Einschreiten eines bevollmächtigten Vertreters) und § 63 Abs 1 (Neulauf der Frist) gelten für den Rechtsanwalt des Privatbeteiligten; ‚Beschuldigter‘ und ‚Verteidiger‘ sind dabei der Privatbeteiligte und sein Rechtsanwalt. Die Voraussetzungen der Beigebung selbst (Satz 1) sind nicht gerechnet; ein Privatbeteiligter ist nach `Rechte.istPrivatbeteiligter` zu bestimmen.
* **‚Minderjährig (§ 74 Abs 1 Z 3 StGB)‘ (§ 66a Abs 1 Z 3):** Minderjährig ist, wer das 18. Lebensjahr noch nicht vollendet hat (`alterJahre < 18`).
* **‚Das vierzehnte Lebensjahr noch nicht vollendet‘ (§ 66b Abs 1 Schlussteil Satz 2):** `alterJahre < 14`; wer 14 Jahre alt ist, hat es vollendet.
* **‚Soweit … erforderlich‘ (§ 66b Abs 1 Schlussteil Satz 1):** Prozessbegleitung wird gewährt, soweit sie zur Wahrung der prozessualen Rechte erforderlich ist; die Erforderlichkeit ist eine Wertung (Eingabe). Dass die Gruppen der lit a bis e abschließend sind, sagt der Wortlaut nicht ausdrücklich; für andere Opfer sagt § 66b nichts (`nichtGeregelt`), siehe den Rechtssatz.
* **‚Nach Möglichkeit‘ (§ 66a Abs 2 Z 1 und 1a):** Ob eine Vernehmung oder Dolmetschleistung durch eine Person des gleichen Geschlechts möglich ist, ist eine Wertung (Eingabe).
* **‚Spätestens vor ihrer ersten Vernehmung‘ (§ 70 Abs 2):** Die Information muss zeitlich vor dem Beginn der ersten Vernehmung liegen; am selben Zeitpunkt genügt nicht (`<`). § 70 Abs 1 Satz 3 verlangt dagegen ‚spätestens im Zeitpunkt‘ der Vernehmung (`≤`).
* **‚Sinngemäß‘ (§ 70 Abs 1 Schlussteil Satz 2):** § 50 Abs 2 (verständliche Sprache, schriftliche Festhaltung) gilt für die Information; das Modell rechnet es über `Rechte.belehrungOrdnungsgemaess`.

## Befunde

* **Besondere Schutzbedürftigkeit (`schutzbeduerftig_beispiele`):** Opfer, die in ihrer sexuellen Integrität verletzt worden sein könnten, Opfer eines Betretungs- und Annäherungsverbots und Minderjährige gelten jedenfalls als besonders schutzbedürftig; 17 Jahre sind minderjährig, 18 nicht.
* **Rechte (`schutzrechte_beispiele`):** Besonders schutzbedürftige Opfer haben die sieben Rechte des Abs 2; die Rechte mit ‚zu verlangen‘ setzen ein Verlangen voraus. Ein minderjähriges Opfer, das in der Geschlechtssphäre verletzt worden sein könnte, wird jedenfalls auf die in § 165 Abs 3 beschriebene Art vernommen.
* **Kurator und Gründe (`kurator_beispiele`):** Der Kurator ist anzuregen, wenn ein gesetzlicher Vertreter verdächtig ist, die Interessen widerstreiten oder kein Vertreter beistehen kann; werden auf Antrag Rechte nicht gewährt, sind die Gründe mitzuteilen.
* **Prozessbegleitung (`prozessbegleitung_beispiele`):** Auf Verlangen für die Gruppen der lit a bis e, soweit erforderlich; Opfer unter 14 in der sexuellen Integrität jedenfalls psychosozial; Opfer außerhalb der Gruppen haben einen Anwalt auf Verfahrenshilfe erst als Privatbeteiligte (OLG Linz).
* **Information (`information_beispiele`):** Nach Beginn eines Ermittlungsverfahrens über die wesentlichen Rechte; Aufschub nur bei Zweckgefährdung; über die Verständigungsrechte spätestens bei der Vernehmung; über Prozessbegleitung und Schutzrechte vor der ersten Vernehmung; Verzicht nach Belehrung.

**Annahmen:** Alle Wertungen (‚erforderlich‘, ‚möglich‘, ‚bestimmte Anhaltspunkte‘, ‚Interessenwiderstreit‘, ‚Zweckgefährdung‘) sind Eingaben. Die Verweise auf § 165 Abs 3, § 158, § 229, § 160 Abs 2 StPO und die genannten Straftatbestände werden nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

* @nicht-modelliert p66b/abs3: Ermächtigung der Bundesministerin für Justiz, Einrichtungen vertraglich zu beauftragen und Qualitätsstandards durch Verordnung zu bestimmen; keine Rechenregel des Verfahrens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66a, 66b, 70 StPO, OLG Linz RL0000234 | `schutzbeduerftig_beispiele`, `schutzrechte_beispiele`, `kurator_beispiele`, `privatbeteiligtenanwalt_bruecke_beispiele`, `prozessbegleitung_beispiele`, `information_beispiele`

namespace AustrianLawLean.StPO.OpferSchutzInformation

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 66a: Besondere Schutzbedürftigkeit -/

/-- § 66a Abs 1 Satz 1: Opfer haben das Recht auf ehestmögliche Beurteilung und Feststellung ihrer besonderen Schutzbedürftigkeit. Ein Opfer im Sinn des § 65 Z 1 (`Rechte.hatRecht` mit `Recht.schutzbeduerftigkeit`) hat es (`besteht`); für andere Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p66a/abs1/satz1 -/
def beurteilungDerSchutzbeduerftigkeit (b : AustrianLawLean.StPO.Rechte.Betroffener) : Ausgang :=
  if AustrianLawLean.StPO.Rechte.hatRecht b .schutzbeduerftigkeit then .besteht else .nichtGeregelt

/-- Die Gesichtspunkte der Beurteilung nach § 66a Abs 1 Satz 1 (‚nach Maßgabe‘). -/
inductive Beurteilungsmassstab where
  | alter
  | seelischerZustand
  | gesundheitlicherZustand
  | artDerStraftat
  | konkreteUmstaendeDerStraftat
  | anderer
  deriving DecidableEq, Repr

/-- § 66a Abs 1 Satz 1: Die Beurteilung richtet sich nach Alter, seelischem und gesundheitlichem Zustand sowie Art und konkreten Umständen der Straftat (`besteht`); ob andere Gesichtspunkte maßgebend sein dürfen, sagt der Satz nicht (`nichtGeregelt`).
    * @key p66a/abs1/satz1 -/
def massgeblichFuerBeurteilung (m : Beurteilungsmassstab) : Ausgang :=
  match m with
  | .alter | .seelischerZustand | .gesundheitlicherZustand | .artDerStraftat | .konkreteUmstaendeDerStraftat => .besteht
  | .anderer => .nichtGeregelt

/-- § 66a Abs 1 Satz 2 und Z 1 bis 3: Als besonders schutzbedürftig gelten jedenfalls Opfer, die in ihrer sexuellen Integrität und Selbstbestimmung verletzt worden sein könnten (Z 1), zu deren Schutz ein Betretungs- und
    Annäherungsverbot erteilt werden könnte (Z 2) oder die minderjährig sind, also noch nicht 18 Jahre alt (Z 3). Hinreichende Gründe: trifft einer zu, `besteht` die Schutzbedürftigkeit; sonst sagt der Satz nichts (`nichtGeregelt`,
    die Beurteilung nach Satz 1 bleibt).
    * @key p66a/abs1/satz2
    * @key p66a/abs1/z1
    * @key p66a/abs1/z2
    * @key p66a/abs1/z3 -/
def besondersSchutzbeduerftig (sexuelleIntegritaetVerletztMoeglich betretungsverbotErteilbar : Wertung) (alterJahre : Nat) : Ausgang :=
  vonWertungHinreichend (Wertung.oder sexuelleIntegritaetVerletztMoeglich (Wertung.oder betretungsverbotErteilbar (Wertung.ofBool (decide (alterJahre < 18)))))

/-- Die Rechte besonders schutzbedürftiger Opfer nach § 66a Abs 2 Z 1 bis 6. -/
inductive Schutzrecht where
  /-- Z 1: Vernehmung im Ermittlungsverfahren nach Möglichkeit durch eine Person des gleichen Geschlechts. -/
  | gleichesGeschlechtVernehmung
  /-- Z 1a: Dolmetschleistungen nach Möglichkeit durch eine Person des gleichen Geschlechts. -/
  | gleichesGeschlechtDolmetsch
  /-- Z 2: die Beantwortung bestimmter Fragen verweigern. -/
  | aussageVerweigern
  /-- Z 3: auf schonende Weise vernommen werden. -/
  | schonendeVernehmung
  /-- Z 4: den Ausschluss der Öffentlichkeit der Hauptverhandlung verlangen. -/
  | oeffentlichkeitAusschliessen
  /-- Z 5: unverzüglich von Amts wegen informiert werden. -/
  | informationVonAmtsWegen
  /-- Z 6: eine Person des Vertrauens beiziehen. -/
  | vertrauensperson
  deriving DecidableEq, Repr

/-- Setzt das Recht nach dem Wortlaut ein Verlangen voraus („zu verlangen“: Z 1, 1a, 3, 4)? Z 2 (verweigern), Z 5 (von Amts wegen) und Z 6 (beiziehen) nicht. -/
def Schutzrecht.setztVerlangenVoraus : Schutzrecht → Bool
  | .gleichesGeschlechtVernehmung | .gleichesGeschlechtDolmetsch | .schonendeVernehmung | .oeffentlichkeitAusschliessen => true
  | .aussageVerweigern | .informationVonAmtsWegen | .vertrauensperson => false

/-- § 66a Abs 2 Satz 1 und Z 1 bis 6: Besonders schutzbedürftige Opfer haben das Recht; wo das Gesetz ein Verlangen vorsieht, besteht das Recht, wenn es verlangt wird. Ist das Opfer besonders schutzbedürftig (`besteht`) und, falls
    nötig, das Verlangen gestellt, `besteht` es; sonst sagt der Absatz nichts (`nichtGeregelt`). Fehlt bei einem Recht mit Verlangen das Verlangen, ist das Ergebnis auch bei offener Schutzbedürftigkeit `nichtGeregelt` (feststehend schlägt offen); ist sie offen und das Verlangen gestellt, ist es offen.
    * @key p66a/abs2/satz1
    * @key p66a/abs2/z1
    * @key p66a/abs2/z1a
    * @key p66a/abs2/z2
    * @key p66a/abs2/z3
    * @key p66a/abs2/z4
    * @key p66a/abs2/z5
    * @key p66a/abs2/z6 -/
def schutzrechtAusuebbar (schutzbeduerftig : Ausgang) (r : Schutzrecht) (verlangt : Bool) : Ausgang :=
  if r.setztVerlangenVoraus && !verlangt then .nichtGeregelt
  else match schutzbeduerftig with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- Die Art der schonenden Vernehmung (Z 3). -/
inductive Vernehmungsart where
  | schonend
  | nachParagraph165Abs3
  deriving DecidableEq, Repr

/-- § 66a Abs 2 Z 3: Ein minderjähriges Opfer, das durch die zur Last gelegte Straftat in seiner Geschlechtssphäre verletzt worden sein könnte, wird jedenfalls auf die in § 165 Abs 3 beschriebene Art vernommen, gegebenenfalls durch einen
    Sachverständigen; sonst auf schonende Weise.
    * @key p66a/abs2/z3 -/
def vernehmungsart (minderjaehrig geschlechtssphaereVerletztMoeglich : Bool) : Vernehmungsart :=
  if minderjaehrig && geschlechtssphaereVerletztMoeglich then .nachParagraph165Abs3 else .schonend

/-- § 66a Abs 3: Ist ein gesetzlicher Vertreter des minderjährigen Opfers verdächtig oder überwiesen, besteht sonst die Gefahr eines Widerstreitens der Interessen oder kann kein gesetzlicher Vertreter beistehen, ist beim Pflegschaftsgericht die
    Bestellung eines Kurators anzuregen. Hinreichende Gründe bei einem minderjährigen Opfer.
    * @key p66a/abs3 -/
def kuratorAnzuregen (minderjaehrig : Bool) (vertreterVerdaechtigOderUeberwiesen widerstreitInteressen keinVertreterKannBeistehen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool minderjaehrig) (Wertung.oder vertreterVerdaechtigOderUeberwiesen (Wertung.oder widerstreitInteressen keinVertreterKannBeistehen)))

/-- § 66a Abs 4: Einem Opfer, dem auf Antrag Rechte nach Abs 2 nicht gewährt werden, sind die Gründe mitzuteilen.
    * @key p66a/abs4 -/
def gruendeMitzuteilen (aufAntragRechteNichtGewaehrt : Bool) : Ausgang := if aufAntragRechteNichtGewaehrt then .besteht else .nichtGeregelt

theorem schutzbeduerftig_beispiele :
    besondersSchutzbeduerftig .ja .nein 40 = .besteht ∧ besondersSchutzbeduerftig .nein .ja 40 = .besteht ∧ besondersSchutzbeduerftig .nein .nein 17 = .besteht ∧
    besondersSchutzbeduerftig .nein .nein 18 = .nichtGeregelt ∧ besondersSchutzbeduerftig .offen .nein 40 = .offen ∧ besondersSchutzbeduerftig .offen .nein 17 = .besteht := by
  decide

theorem schutzrechte_beispiele :
    schutzrechtAusuebbar .besteht .gleichesGeschlechtVernehmung true = .besteht ∧ schutzrechtAusuebbar .besteht .gleichesGeschlechtVernehmung false = .nichtGeregelt ∧
    schutzrechtAusuebbar .besteht .aussageVerweigern false = .besteht ∧ schutzrechtAusuebbar .besteht .informationVonAmtsWegen false = .besteht ∧
    schutzrechtAusuebbar .nichtGeregelt .aussageVerweigern true = .nichtGeregelt ∧ schutzrechtAusuebbar .offen .aussageVerweigern true = .offen ∧
    schutzrechtAusuebbar .offen .gleichesGeschlechtVernehmung true = .offen ∧ schutzrechtAusuebbar .offen .gleichesGeschlechtVernehmung false = .nichtGeregelt ∧
    schutzrechtAusuebbar .offen .oeffentlichkeitAusschliessen false = .nichtGeregelt ∧ schutzrechtAusuebbar .ausgeschlossen .vertrauensperson true = .nichtGeregelt ∧
    beurteilungDerSchutzbeduerftigkeit { schadenOderBeeintraechtigung := true } = .besteht ∧ beurteilungDerSchutzbeduerftigkeit { gewaltDrohungSexuellAbhaengigkeit := true } = .besteht ∧
    beurteilungDerSchutzbeduerftigkeit {} = .nichtGeregelt ∧
    massgeblichFuerBeurteilung .alter = .besteht ∧ massgeblichFuerBeurteilung .seelischerZustand = .besteht ∧ massgeblichFuerBeurteilung .gesundheitlicherZustand = .besteht ∧
    massgeblichFuerBeurteilung .artDerStraftat = .besteht ∧ massgeblichFuerBeurteilung .konkreteUmstaendeDerStraftat = .besteht ∧ massgeblichFuerBeurteilung .anderer = .nichtGeregelt ∧
    vernehmungsart true true = .nachParagraph165Abs3 ∧ vernehmungsart false true = .schonend ∧ vernehmungsart true false = .schonend := by
  decide

theorem kurator_beispiele :
    kuratorAnzuregen true .ja .nein .nein = .besteht ∧ kuratorAnzuregen true .nein .ja .nein = .besteht ∧ kuratorAnzuregen true .nein .nein .ja = .besteht ∧
    kuratorAnzuregen true .nein .nein .nein = .nichtGeregelt ∧ kuratorAnzuregen false .ja .ja .ja = .nichtGeregelt ∧ kuratorAnzuregen true .offen .nein .nein = .offen ∧
    gruendeMitzuteilen true = .besteht ∧ gruendeMitzuteilen false = .nichtGeregelt := by
  decide

/-! ## § 66b: Prozessbegleitung -/

/-- Die Gruppen, denen auf Verlangen Prozessbegleitung zu gewähren ist (§ 66b Abs 1 lit a bis e). Alle Felder sind Pflichtfelder. -/
structure Prozessbegleitungsgruppe where
  /-- lit a: Opfer im Sinne des § 65 Z 1 lit a oder b. -/
  opferLitAOderB : Bool
  /-- lit b: Opfer terroristischer Straftaten (§ 278c StGB). -/
  terroristischeStraftat : Bool
  /-- lit c: Opfer von beharrlicher Verfolgung, fortdauernder Belästigung im Wege einer Telekommunikation oder Verhetzung. -/
  verfolgungBelaestigungVerhetzung : Bool
  /-- lit d: Opfer von übler Nachrede, Vorwurf einer abgetanen Handlung, Beleidigung und Verleumdung, wenn auf Grund bestimmter Anhaltspunkte angenommen werden kann, dass die Tat im Wege einer Telekommunikation oder unter Verwendung eines
      Computersystems begangen wurde. -/
  ehrdeliktTelekommunikation : Wertung
  /-- lit e: Minderjährige, die Zeugen von Gewalt waren. -/
  minderjaehrigerGewaltzeuge : Bool
  deriving DecidableEq, Repr

/-- § 66b Abs 1 lit a bis e: Gehört das Opfer einer der Gruppen an? -/
def gehoertZurGruppe (g : Prozessbegleitungsgruppe) : Wertung :=
  Wertung.oder (Wertung.ofBool (g.opferLitAOderB || g.terroristischeStraftat || g.verfolgungBelaestigungVerhetzung || g.minderjaehrigerGewaltzeuge)) g.ehrdeliktTelekommunikation

/-- § 66b Abs 1 Schlussteil Satz 1: Auf Verlangen ist den Opfern der Gruppen psychosoziale und juristische Prozessbegleitung zu gewähren, soweit dies zur Wahrung ihrer prozessualen Rechte unter größtmöglicher Bedachtnahme auf ihre
    persönliche Betroffenheit erforderlich ist. Hinreichend: Gruppe, Verlangen und Erforderlichkeit; fehlt eines, sagt der Satz nichts (`nichtGeregelt`).
    * @key p66b/abs1/satz1
    * @key p66b/abs1/lita
    * @key p66b/abs1/litb
    * @key p66b/abs1/litc
    * @key p66b/abs1/litd
    * @key p66b/abs1/lite
    * @key p66b/abs1/s1/satz1 -/
def prozessbegleitungZuGewaehren (g : Prozessbegleitungsgruppe) (verlangt : Bool) (erforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (gehoertZurGruppe g) (Wertung.und (Wertung.ofBool verlangt) erforderlich))

/-- § 66b Abs 1 Schlussteil Satz 2: Opfern, die in ihrer sexuellen Integrität verletzt worden sein könnten und das vierzehnte Lebensjahr noch nicht vollendet haben (`alterJahre < 14`), ist jedenfalls psychosoziale Prozessbegleitung zu
    gewähren. Hinreichend; die Erforderlichkeit nach Satz 1 entfällt.
    * @key p66b/abs1/s1/satz2 -/
def psychosozialJedenfalls (sexuelleIntegritaetVerletztMoeglich : Wertung) (alterJahre : Nat) : Ausgang :=
  vonWertungHinreichend (Wertung.und sexuelleIntegritaetVerletztMoeglich (Wertung.ofBool (decide (alterJahre < 14))))

/-- Die Arten der Prozessbegleitung (§ 66b Abs 2). -/
inductive Begleitart where
  | psychosozial
  | juristisch
  deriving DecidableEq, Repr

/-- Die Leistungen der Prozessbegleitung (§ 66b Abs 2). -/
inductive Leistung where
  | vorbereitungAufVerfahrenUndBelastungen
  | begleitungZuVernehmungen
  | rechtlicheBeratung
  | vertretungDurchRechtsanwalt
  deriving DecidableEq, Repr

/-- § 66b Abs 2: Psychosoziale Prozessbegleitung umfasst die Vorbereitung auf das Verfahren und die emotionalen Belastungen sowie die Begleitung zu Vernehmungen im Ermittlungs- und Hauptverfahren; juristische die rechtliche Beratung und
    Vertretung durch einen Rechtsanwalt.
    * @key p66b/abs2 -/
def umfasst (a : Begleitart) : List Leistung :=
  match a with
  | .psychosozial => [.vorbereitungAufVerfahrenUndBelastungen, .begleitungZuVernehmungen]
  | .juristisch => [.rechtlicheBeratung, .vertretungDurchRechtsanwalt]

/-- Rechtsprechung (OLG Linz RL0000234): Opfer, die den Gruppen des § 66b Abs 1 nicht angehören, haben erst als Privatbeteiligte einen Anspruch auf Verfahrenshilfe durch unentgeltliche Beigebung eines Rechtsanwalts nach § 67 Abs 7.
    Notwendige Bedingung: Gehört das Opfer keiner Gruppe an und ist es nicht Privatbeteiligter, ist der Anspruch ausgeschlossen; sonst sagt der Rechtssatz allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 66b. -/
def anwaltVerfahrenshilfe (gehoertZurGruppe : Wertung) (privatbeteiligter : Bool) : Ausgang :=
  if privatbeteiligter then .nichtGeregelt else vonWertungNotwendig gehoertZurGruppe

/-! ### Brücke: § 67 Abs 7 Satz 3 (Rechtsanwalt des Privatbeteiligten, sinngemäß §§ 61 bis 63) -/

/-- § 67 Abs 7 Satz 3 mit § 61 Abs 4 (sinngemäß): Die Beigebung eines Rechtsanwalts als Verfahrenshilfevertreter eines Privatbeteiligten gilt, wenn das Gericht nicht im Einzelnen etwas anderes anordnet, für das gesamte weitere Verfahren bis zu dessen rechtskräftigem Abschluss und die
    in § 61 Abs 4 genannten weiteren Verfahren (`Verteidiger.beigebungGilt`). Für andere Personen als Privatbeteiligte sagt der Satz nichts (`nichtGeregelt`).
    * Brücke zu § 67 Abs 7 Satz 3 (`StPO.Rechte`), kein Schlüssel dieses Moduls. -/
def anwaltBeigebungGilt (b : AustrianLawLean.StPO.Rechte.Betroffener) (anderesAngeordnet : Wertung) (f : AustrianLawLean.StPO.Verteidiger.Folgeabschnitt) : Ausgang :=
  if AustrianLawLean.StPO.Rechte.istPrivatbeteiligter b then AustrianLawLean.StPO.Verteidiger.beigebungGilt anderesAngeordnet f else .nichtGeregelt

/-- § 67 Abs 7 Satz 3 mit § 62 Abs 1 (sinngemäß): Hat das Gericht die Beigebung beschlossen, hat es den Ausschuss der Rechtsanwaltskammer zu benachrichtigen (Satz 1, `Verteidiger.kammerZuBenachrichtigen`), und der Ausschuss hat Wünschen des Privatbeteiligten zur Auswahl
    im Einvernehmen mit dem namhaft gemachten Rechtsanwalt nach Möglichkeit zu entsprechen (Satz 2, `Verteidiger.wunschZuEntsprechen`). Das Ergebnis der Benachrichtigung steht im ersten, das der Wünsche im zweiten Teil des Paares; für andere Personen als Privatbeteiligte sagt der Satz nichts.
    * Brücke zu § 67 Abs 7 Satz 3 (`StPO.Rechte`), kein Schlüssel dieses Moduls. -/
def anwaltKammerUndWunsch (b : AustrianLawLean.StPO.Rechte.Betroffener) (beigebungBeschlossen wunschGeaeussert einvernehmenMitRechtsanwalt : Bool) (moeglich : Wertung) : Ausgang × Ausgang :=
  if AustrianLawLean.StPO.Rechte.istPrivatbeteiligter b then
    (AustrianLawLean.StPO.Verteidiger.kammerZuBenachrichtigen beigebungBeschlossen, AustrianLawLean.StPO.Verteidiger.wunschZuEntsprechen wunschGeaeussert einvernehmenMitRechtsanwalt moeglich)
  else (.nichtGeregelt, .nichtGeregelt)

/-- § 67 Abs 7 Satz 3 mit § 62 Abs 2 (sinngemäß): In dringenden Fällen kann der Vorsteher des Gerichts auch bei Gericht tätige, zum Richteramt befähigte Personen mit ihrer Zustimmung zu Vertretern des Privatbeteiligten bestellen (`Verteidiger.gerichtsangehoerigeBestellbar`);
    für andere Personen als Privatbeteiligte sagt der Satz nichts.
    * Brücke zu § 67 Abs 7 Satz 3 (`StPO.Rechte`), kein Schlüssel dieses Moduls. -/
def anwaltDringendBestellbar (b : AustrianLawLean.StPO.Rechte.Betroffener) (dringend : Wertung) (beiGerichtTaetig zumRichteramtBefaehigt zugestimmt : Bool) : Ausgang :=
  if AustrianLawLean.StPO.Rechte.istPrivatbeteiligter b then AustrianLawLean.StPO.Verteidiger.gerichtsangehoerigeBestellbar dringend beiGerichtTaetig zumRichteramtBefaehigt zugestimmt else .nichtGeregelt

/-- § 67 Abs 7 Satz 3 mit § 62 Abs 4 (sinngemäß): Beigebung und Bestellung erlöschen jedenfalls mit dem Einschreiten eines bevollmächtigten Vertreters (`Verteidiger.erloeschen`); für andere Personen als Privatbeteiligte sagt der Satz nichts.
    * Brücke zu § 67 Abs 7 Satz 3 (`StPO.Rechte`), kein Schlüssel dieses Moduls. -/
def anwaltBestellungErlischt (b : AustrianLawLean.StPO.Rechte.Betroffener) (bevollmaechtigterVertreterEingeschritten : Bool) : Ausgang :=
  if AustrianLawLean.StPO.Rechte.istPrivatbeteiligter b then AustrianLawLean.StPO.Verteidiger.erloeschen bevollmaechtigterVertreterEingeschritten else .nichtGeregelt

/-- § 67 Abs 7 Satz 3 mit § 63 Abs 1 (sinngemäß): Wird dem Privatbeteiligten innerhalb der offenen Frist ein Rechtsanwalt beigegeben oder hat er vor Ablauf der Frist die Beigebung beantragt, beginnt die Frist ab der Zustellung neu zu laufen (`Verteidiger.neulauf`, mit
    Kalender nach § 84 Abs 1 Z 3 und 5). Für andere Personen als Privatbeteiligte sagt der Satz nichts (`nichtGeregelt`).
    * Brücke zu § 67 Abs 7 Satz 3 (`StPO.Rechte`), kein Schlüssel dieses Moduls. -/
def anwaltFristNeulauf (b : AustrianLawLean.StPO.Rechte.Betroffener) (k : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (beginn : AustrianLawLean.AVG.Fristen.Tag) (tage : Nat)
    (vertretenWaehrendGanzerFrist : Bool) (a : AustrianLawLean.StPO.Verteidiger.Anlass) : AustrianLawLean.StPO.Verteidiger.Neulauf :=
  if AustrianLawLean.StPO.Rechte.istPrivatbeteiligter b then AustrianLawLean.StPO.Verteidiger.neulauf k beginn tage vertretenWaehrendGanzerFrist a else .nichtGeregelt

/-- Beispiele zur Brücke: Ein Privatbeteiligter (Opfer mit wirksamer Erklärung) erhält die Rechtsfolgen der §§ 61 bis 63; ein Opfer ohne Erklärung nicht (`nichtGeregelt`). Beigabe am 18. Dezember 2026 innerhalb der Frist ab dem 7. Dezember (Ende Montag, 21. Dezember), Zustellung
    von Bescheid und Akt am 23. Dezember: neues Ende 7. Jänner 2027. -/
theorem privatbeteiligtenanwalt_bruecke_beispiele :
    anwaltBeigebungGilt { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .nein .weiteresVerfahrenBisRechtskraft = .besteht ∧
    anwaltBeigebungGilt { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .ja .weiteresVerfahrenBisRechtskraft = .nichtGeregelt ∧
    anwaltBeigebungGilt { schadenOderBeeintraechtigung := true } .nein .weiteresVerfahrenBisRechtskraft = .nichtGeregelt ∧
    anwaltKammerUndWunsch { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } true true true .ja = (.besteht, .besteht) ∧
    anwaltKammerUndWunsch { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } true true true .nein = (.besteht, .ausgeschlossen) ∧
    anwaltKammerUndWunsch { schadenOderBeeintraechtigung := true } true true true .ja = (.nichtGeregelt, .nichtGeregelt) ∧
    anwaltDringendBestellbar { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .ja true true true = .besteht ∧
    anwaltDringendBestellbar { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } .ja true true false = .ausgeschlossen ∧
    anwaltDringendBestellbar { schadenOderBeeintraechtigung := true } .ja true true true = .nichtGeregelt ∧
    anwaltBestellungErlischt { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } true = .besteht ∧
    anwaltBestellungErlischt { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } false = .nichtGeregelt ∧
    anwaltBestellungErlischt { schadenOderBeeintraechtigung := true } true = .nichtGeregelt ∧
    anwaltFristNeulauf { schadenOderBeeintraechtigung := true, erklaerungWirksam := true } (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) 14 false
      (.beigegeben (AustrianLawLean.AVG.Fristen.tagNr 2026 12 18) (some (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23)) (some (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23))) = .neuesEnde (AustrianLawLean.AVG.Fristen.tagNr 2027 1 7) ∧
    anwaltFristNeulauf { schadenOderBeeintraechtigung := true } (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) 14 false
      (.beigegeben (AustrianLawLean.AVG.Fristen.tagNr 2026 12 18) (some (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23)) (some (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23))) = .nichtGeregelt := by
  decide +kernel

theorem prozessbegleitung_beispiele :
    prozessbegleitungZuGewaehren ⟨true, false, false, .nein, false⟩ true .ja = .besteht ∧ prozessbegleitungZuGewaehren ⟨false, false, false, .ja, false⟩ true .ja = .besteht ∧
    prozessbegleitungZuGewaehren ⟨false, false, false, .nein, true⟩ true .ja = .besteht ∧ prozessbegleitungZuGewaehren ⟨true, false, false, .nein, false⟩ false .ja = .nichtGeregelt ∧
    prozessbegleitungZuGewaehren ⟨true, false, false, .nein, false⟩ true .nein = .nichtGeregelt ∧ prozessbegleitungZuGewaehren ⟨false, false, false, .nein, false⟩ true .ja = .nichtGeregelt ∧
    prozessbegleitungZuGewaehren ⟨true, false, false, .nein, false⟩ true .offen = .offen ∧
    prozessbegleitungZuGewaehren ⟨false, true, false, .nein, false⟩ true .ja = .besteht ∧ prozessbegleitungZuGewaehren ⟨false, false, true, .nein, false⟩ true .ja = .besteht ∧
    psychosozialJedenfalls .ja 13 = .besteht ∧ psychosozialJedenfalls .ja 14 = .nichtGeregelt ∧ psychosozialJedenfalls .nein 10 = .nichtGeregelt ∧
    umfasst .psychosozial = [.vorbereitungAufVerfahrenUndBelastungen, .begleitungZuVernehmungen] ∧ umfasst .juristisch = [.rechtlicheBeratung, .vertretungDurchRechtsanwalt] ∧
    anwaltVerfahrenshilfe .nein false = .ausgeschlossen ∧ anwaltVerfahrenshilfe .nein true = .nichtGeregelt ∧ anwaltVerfahrenshilfe .ja false = .nichtGeregelt := by
  decide

/-! ## § 70: Information -/

/-- § 70 Abs 1 Satz 1: Sobald ein Ermittlungsverfahren geführt wird, hat die Kriminalpolizei oder die Staatsanwaltschaft Opfer über ihre wesentlichen Rechte (§§ 66 bis 67) zu informieren. Wird noch keines geführt, sagt der Satz nichts.
    * @key p70/abs1/satz1 -/
def informationPflicht (ermittlungsverfahrenWirdGefuehrt : Bool) : Ausgang := if ermittlungsverfahrenWirdGefuehrt then .besteht else .nichtGeregelt

/-- § 70 Abs 1 Satz 2: Die Information darf nur so lange unterbleiben, als besondere Umstände befürchten lassen, dass der Zweck der Ermittlungen gefährdet wäre. Notwendige Bedingung: Ohne diese Befürchtung ist ein Unterbleiben
    ausgeschlossen.
    * @key p70/abs1/satz2 -/
def informationDarfUnterbleiben (zweckGefaehrdet : Wertung) : Ausgang := vonWertungNotwendig zweckGefaehrdet

/-- Die Anlässe, von denen das Opfer auf Antrag verständigt wird (§ 70 Abs 1 Satz 3 Z 1 bis 4). -/
inductive Verstaendigungsanlass where
  /-- Z 1: Freilassung des Beschuldigten. -/
  | freilassungBeschuldigter
  /-- Z 2: Flucht des in Untersuchungshaft befindlichen Beschuldigten und Wiederergreifung. -/
  | fluchtUntersuchungshaeftling
  /-- Z 3: Flucht und Wiederergreifung des Geflohenen. -/
  | fluchtGeflohener
  /-- Z 4: erstes unbewachtes Verlassen der Anstalt oder bevorstehende oder erfolgte Entlassung des Strafgefangenen. -/
  | unbewachtesVerlassenOderEntlassung
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Satz 3 und Schlussteil: Opfer im Sinn des § 65 Z 1 sind spätestens im Zeitpunkt ihrer Vernehmung (`informiert ≤ vernehmung`) darüber zu informieren, dass sie berechtigt sind, auf Antrag unverzüglich von den vier Anlässen verständigt zu
    werden. `besteht`, wenn die Information bis zum Zeitpunkt der Vernehmung erteilt ist; was bei späterer Information gilt, sagt der Satz nicht (`nichtGeregelt`).
    * @key p70/abs1/satz3
    * @key p70/abs1/z1
    * @key p70/abs1/z2
    * @key p70/abs1/z3
    * @key p70/abs1/z4
    * @key p70/abs1/s1/satz1 -/
def verstaendigungsrechtRechtzeitig (informiert vernehmung : Zeitpunkt) : Ausgang :=
  if informiert.minuten ≤ vernehmung.minuten then .besteht else .nichtGeregelt

/-- § 70 Abs 1 Schlussteil Satz 2: § 50 Abs 2 gilt sinngemäß; die Information ist verständlich und schriftlich festzuhalten (`Rechte.belehrungOrdnungsgemaess`). Hinreichend ordnungsgemäß, wenn beides erfüllt ist.
    * @key p70/abs1/s1/satz2 -/
def informationOrdnungsgemaess (sprachlichVerstaendlich schriftlichFestgehalten : Bool) : Ausgang :=
  if AustrianLawLean.StPO.Rechte.belehrungOrdnungsgemaess sprachlichVerstaendlich schriftlichFestgehalten then .besteht else .nichtGeregelt

/-- § 70 Abs 2: Spätestens vor ihrer ersten Vernehmung (`informiert < ersteVernehmung`) sind Opfer im Sinn des § 66b Abs 1 lit a bis d über die Voraussetzungen der Prozessbegleitung und besonders schutzbedürftige Opfer über ihre Rechte nach
    § 66a zu informieren. `besteht` für die Pflicht, wenn rechtzeitig informiert wurde und ein Gruppen- oder Schutzbedürftigkeitsfall vorliegt; sonst `nichtGeregelt`.
    * @key p70/abs2 -/
def informationVorErsterVernehmung (opferLitAbisD besondersSchutzbeduerftig : Bool) (informiert ersteVernehmung : Zeitpunkt) : Ausgang :=
  if (opferLitAbisD || besondersSchutzbeduerftig) && informiert.minuten < ersteVernehmung.minuten then .besteht else .nichtGeregelt

/-- § 70 Abs 3: Nach erfolgter Belehrung kann das Opfer in jeder Lage des Verfahrens erklären, auf weitere Verständigungen und Ladungen zu verzichten; dann ist von einer weiteren Beteiligung des Opfers am Verfahren Abstand zu nehmen.
    Belehrt und Verzicht erklärt: `besteht` (Abstand); sonst sagt der Absatz nichts.
    * @key p70/abs3 -/
def abstandVonBeteiligung (belehrt verzichtErklaert : Bool) : Ausgang := if belehrt && verzichtErklaert then .besteht else .nichtGeregelt

theorem information_beispiele :
    informationPflicht true = .besteht ∧ informationPflicht false = .nichtGeregelt ∧ informationDarfUnterbleiben .nein = .ausgeschlossen ∧
    informationDarfUnterbleiben .ja = .nichtGeregelt ∧ informationDarfUnterbleiben .offen = .offen ∧
    verstaendigungsrechtRechtzeitig (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) = .besteht ∧
    verstaendigungsrechtRechtzeitig (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 1) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) = .nichtGeregelt ∧
    informationOrdnungsgemaess true true = .besteht ∧ informationOrdnungsgemaess true false = .nichtGeregelt ∧
    informationVorErsterVernehmung true false (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 59) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) = .besteht ∧
    informationVorErsterVernehmung true false (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) = .nichtGeregelt ∧
    informationVorErsterVernehmung false false (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) = .nichtGeregelt ∧
    abstandVonBeteiligung true true = .besteht ∧ abstandVonBeteiligung false true = .nichtGeregelt ∧ abstandVonBeteiligung true false = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.StPO.OpferSchutzInformation
