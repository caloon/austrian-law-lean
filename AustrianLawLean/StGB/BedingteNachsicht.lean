import AustrianLawLean.StGB.Strafrahmenaenderung

/-!
# Strafgesetzbuch — Bedingte Strafnachsicht, teilbedingte Strafe, Zusammentreffen, Probezeiten (§§ 43, 43a, 44, 49 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 43 (`NOR40217845`), § 43a (`NOR40217846`), § 44 (`NOR12039037`),
§ 49 (`NOR40093639`).

Die Obergrenzen nach § 41 Abs 3 kommen aus `StGB.Strafrahmenaenderung` (`Strafrahmenaenderung.obergrenze43`,
`Strafrahmenaenderung.obergrenze43a`); die bedingte Nachsicht der Unterbringung steht in `StGB.VorbeugendeMassnahmen`, der
Amtsverlust in `StGB.Amtsverlust`.

Zitate:
* **§ 43 Abs 1 StGB:** „Wird ein Rechtsbrecher zu einer zwei Jahre nicht übersteigenden Freiheitsstrafe verurteilt, so hat ihm das Gericht die Strafe unter Bestimmung einer Probezeit von mindestens einem und höchstens drei Jahren bedingt nachzusehen, wenn anzunehmen ist, daß die bloße Androhung der Vollziehung allein oder in Verbindung mit anderen Maßnahmen genügen werde, um ihn von weiteren strafbaren Handlungen abzuhalten, und es nicht der Vollstreckung der Strafe bedarf, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken.“
* **§ 43 Abs 2 StGB:** „Wird die Nachsicht nicht widerrufen, so ist die Strafe endgültig nachzusehen. Fristen, deren Lauf beginnt, sobald die Strafe vollstreckt ist, sind in einem solchen Fall ab Rechtskraft des Urteils zu berechnen.“
* **§ 43 Abs 3 StGB:** „Die bedingte Nachsicht (Abs. 1) einer wegen Vergewaltigung (§ 201) verhängten Strafe ist ausgeschlossen.“
* **§ 43a Abs 1 StGB:** „Wird auf eine Geldstrafe erkannt und treffen die Voraussetzungen des § 43 Abs. 1 auf einen Teil der Strafe zu, so hat das Gericht diesen Teil“ (weiter: *höchstens jedoch drei Viertel davon, bedingt nachzusehen*)
* **§ 43a Abs 3 Satz 2 StGB:** „Der nicht bedingt nachgesehene Teil der Strafe muß mindestens einen Monat und darf nicht mehr als ein Drittel der Strafe betragen.“
* **§ 44 StGB:** „Werden eine Freiheitsstrafe und eine Geldstrafe nebeneinander verhängt, so sind, wenn die Voraussetzungen dafür zutreffen, beide Strafen bedingt nachzusehen. Ist anzunehmen, daß der Vollzug einer dieser Strafen oder eines Teiles einer Strafe genügen werde, so können die §§ 43 und 43a auf jede der beiden Strafen angewendet werden.“ — „Nebenstrafen und Rechtsfolgen der Verurteilung können unabhängig von der Hauptstrafe bedingt nachgesehen werden.“
* **§ 49 StGB:** „Die Probezeit beginnt mit der Rechtskraft der Entscheidung, mit der die bedingte Nachsicht (§§ 43 bis 45) oder die bedingte Entlassung (§§ 46 und 47) ausgesprochen worden ist. Zeiten, in denen der Verurteilte auf behördliche Anordnung angehalten worden ist, werden in die Probezeit nicht eingerechnet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 43 (140 Treffer), § 43a (54 Treffer), § 44
(25 Treffer), § 49 (15 Treffer); mehr als zehn Treffer, nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 43, OGH **RS0142706** (`ECLI:AT:OGH0002:2025:RS0142706`, 13Os88/25b, zuletzt 2025-10-15): »wird die Rückfallsverjährungsfrist (§ 39 Abs 2 StGB: "seit ihrer Verbüßung") ab Rechtkraft des Urteils berechnet, mit dem sie verhängt wurde (§ 43 Abs 2 StGB).« (`fristbeginn`)
* § 43, OGH **RS0091864** (`ECLI:AT:OGH0002:1979:RS0091864`, 10Os14/79, zuletzt 2022-10-18): »Ist die bedingte Strafnachsicht mit rechtskräftigem Beschluss für endgültig erklärt worden, kann nachträglich ein Widerruf oder eine Probezeitverlängerung (weil eine Verurteilung in der Probezeit später hervorgekommen ist) nicht mehr erfolgen.« (Widerruf nicht modelliert)
* § 43, OGH **RS0133833** (`ECLI:AT:OGH0002:2021:RS0133833`, 12Os120/21w, zuletzt 2025-10-07): »findet § 43 Abs 3 StGB auch für die Ahndung von Jugendstraftaten Anwendung« (`nachsicht43`: § 201 ohne Ausnahme)
* § 43a, OGH **RS0091963** (`ECLI:AT:OGH0002:1995:RS0091963`, 12Os134/94, zuletzt 2025-09-24): »Nach § 43 a Abs 2 StGB kommt die Kombination von Freiheitsstrafe und Geldstrafe bei teilbedingter Verurteilung nur in Betracht, wenn auf eine Freiheitsstrafe von (mehr als sechs Monaten aber) nicht mehr als zwei Jahren zu erkennen wäre.« (`form43a`)
* § 43a, OGH **RS0091949** (`ECLI:AT:OGH0002:1990:RS0091949`, 11Os112/90, zuletzt 2024-01-31): »nur jeweils eine (unbedingte) Geldstrafe und eine (bedingte) Freiheitsstrafe zu verhängen.« (`Form43a.geldstrafeStattTeil`)
* § 43a, OGH **RS0109806** (`ECLI:AT:OGH0002:1998:RS0109806`, 15Os56/98, zuletzt 2024-11-13): »wobei hiefür im Falle der Verhängung einer Zusatzstrafe gemäß §§ 31, 40 StGB ausschließlich diese - und nicht die unter Einrechnung der im "Vorurteil" ausgesprochenen Freiheitsstrafe sich ergebende "Gesamtstrafe" - maßgeblich ist.« (`unbedingterTeilZulaessig`)
* § 43a, OGH **RS0092050** (`ECLI:AT:OGH0002:1994:RS0092050`, 11Os56/94, zuletzt 2024-05-15): »Die Anwendung des § 43 a Abs 4 StGB ist auf extreme Ausnahmefälle beschränkt.« (`hoheWahrscheinlichkeit` als Wertung)
* §§ 43, 44, OGH **RS0119774** (`ECLI:AT:OGH0002:2005:RS0119774`, 15Os129/04, zuletzt 2026-04-21): »§ 44 Abs 2 StGB ist in Zusammenhang mit § 43 StGB zu lesen, sodass eine bedingte Nachsicht der Rechtsfolge nicht in jedem Fall, sondern nur unter den Präventionsvoraussetzungen des § 43 Abs 1 StGB zu gewähren ist.« (Spannung unten)
* § 44, OGH **RS0090512** (`ECLI:AT:OGH0002:1988:RS0090512`, 12Os108/88, zuletzt 1994-09-22): »Eine bedingte Nachsicht von Rechtsfolgen (hier: Amstverlust) kommt (weiterhin) nur in Betracht, wenn die Strafe gemäß § 43 StGB (zur Gänze) bedingt nachgesehen wird.« (Spannung unten)
* § 44, OGH **RS0088128** (`ECLI:AT:OGH0002:1988:RS0088128`, 13Os181/87, zuletzt 1995-12-20): »Die Wertersatzstrafe des § 13 Abs 2 (zweiter Satz) SGG ist eine Nebenstrafe, die zufolge § 44 Abs 2 nur dann bedingt nachgesehen werden darf, wenn auch die Hauptstrafe bedingt nachgesehen wird« (Spannung unten)
* § 44, OGH **RS0088243** (`ECLI:AT:OGH0002:1984:RS0088243`, 10Os49/84, zuletzt 1992-04-14): »ist im Gesetz (§ 44 Abs 2 zweiter Satz StGB) - unter der weiteren Voraussetzung, daß auch ihre selbständige Vollstreckung als entbehrlich erscheint - nur für den Fall vorgesehen, daß auch die Hauptstrafe bedingt nachgesehen wird.« (Spannung unten)
* § 44, OGH **RS0091618** (`ECLI:AT:OGH0002:1981:RS0091618`, 11Os172/81, zuletzt 2024-02-13): »§ 44 Abs 2 letzter Satz StGB bezieht sich nur auf unmittelbar kraft Gesetzes eintretende Rechtsfolgen.« (Spannung unten)
* § 44, OGH **RS0091612** (`ECLI:AT:OGH0002:1994:RS0091612`, 12Os111/94, zuletzt 1994-09-22): »Nicht nur der Verfall, sondern auch der an seine Stelle tretende Geldbetrag nach § 20 Abs 2 StGB darf nicht bedingt nachgesehen werden.« (Verfall ist keine Nebenstrafe; nicht modelliert)
* § 44, OGH **RS0119775** (`ECLI:AT:OGH0002:2005:RS0119775`, 15Os129/04, zuletzt 2005-02-17): eingeordnet in `StGB.Amtsverlust`.
* § 49, OGH **RS0132075** (`ECLI:AT:OGH0002:2018:RS0132075`, 15Os59/18t, zuletzt 2018-06-27): »Auch bei bedingter Nachsicht nur eines Teil der Strafe beginnt die Probezeit mit Rechtskraft der Entscheidung zu laufen, mit der die bedingte Nachsicht ausgesprochen worden ist.« (`probezeitEnde`)
* § 49, OGH **RS0092126** (`ECLI:AT:OGH0002:1975:RS0092126`, 9Os35/75, zuletzt 1988-01-21): »Beginn, dh erster Tag ist der dem Rechtskrafteintritt folgende Tag« (Annahme: Monate statt Tage)
* § 49, OGH **RS0092019** (`ECLI:AT:OGH0002:1993:RS0092019`, 12Os14/93, zuletzt 2026-05-20): »Ein Widerruf der bedingten Entlassung ist unzulässig, wenn die strafbare Handlung nicht während der Probezeit, sondern vor deren Beginn (§ 49 StGB) verübt wurde.« (Widerruf nicht modelliert)
* Gelesen und gestrichen (Verfahrensrecht, Disziplinar- oder Finanzstrafrecht, Erschwerungsgründe): § 43 RS0099865, RS0091907,
  RS0096654, RS0091489, RS0056724, RS0091237; § 43a RS0091988, RS0117846, RS0096841; § 44 RS0143713, RS0091610, RS0113689; § 49
  RS0092039, RS0118011, RKL0000029 (LG Klagenfurt, § 35 SMG), RS0092139, RS0091545, RS0088609, RS0092074.

## Spannungen

### Bedingte Nachsicht von Nebenstrafen und Rechtsfolgen: „unabhängig von der Hauptstrafe“?
**Art:** Novelle

**Wortlaut:** § 44 Abs 2 StGB „Nebenstrafen und Rechtsfolgen der Verurteilung können unabhängig von der Hauptstrafe bedingt nachgesehen werden.“ (`NOR12039037`)

**Rechtsprechung:** OGH RS0090512 (12Os108/88, zuletzt 1994-09-22): »Eine bedingte Nachsicht von Rechtsfolgen (hier: Amstverlust) kommt (weiterhin) nur in Betracht, wenn die Strafe gemäß § 43 StGB (zur Gänze) bedingt nachgesehen wird.« Ebenso RS0088128 und RS0088243 zu Nebenstrafen; RS0088243 und RS0091618 nennen einen zweiten beziehungsweise letzten Satz des § 44 Abs 2, den die geltende Fassung nicht hat. Die jüngere RS0119774 (15Os129/04, zuletzt 2026-04-21) verlangt nur die Präventionsvoraussetzungen des § 43 Abs 1.

**Modell:** Drei Lesarten (`Lesart44`); `lesarten44_weichen_ab` zeigt den Unterschied bei unbedingter Hauptstrafe und günstiger
Prognose. Standard ist `Lesart44.praevention` (RS0119774). Die frühere Fassung des § 44 Abs 2 wurde nicht abgefragt.

## Befunde

* **Grenzen des § 43 (`nachsicht43_grenzen`):** bis 24 Monate, mit § 41 Abs 3 bis 60; nie bei § 201; Probezeit ein bis drei Jahre.
* **Geldstrafe nie ganz bedingt (`geldstrafe_hoechstens_drei_viertel`):** § 43a Abs 1 erlaubt höchstens drei Viertel.
* **Teilbedingt (`unbedingter_teil_grenzen`, `form43a_beispiele`):** unbedingter Teil mindestens ein Monat, höchstens ein Drittel;
  Abs 2 und 3 von mehr als sechs bis 24 Monate, Abs 4 von mehr als 24 bis 36 Monate.
* **Probezeit (`probezeit_beispiele`):** ab Rechtskraft, Anhaltezeiten verlängern; bei bedingter Entlassung aus dem unbedingten
  Teil enden beide Probezeiten gemeinsam.

**Annahmen:**
* Zeiten in ganzen Monaten (RS0092126 rechnet tageweise); Tagessätze bei drei Vierteln abgerundet.
* Die Prognosen nach § 43 Abs 1 (Satz 2: Art der Tat, Person, Schuld, Vorleben, Verhalten nach der Tat) sind Wertungen.

## Nicht modelliert

* Widerruf und Probezeitverlängerung (§§ 53 ff, RS0091864, RS0092019), Weisungen und Bewährungshilfe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 43a, 44, 49 StGB (bedingte und teilbedingte Nachsicht, Zusammentreffen, Probezeiten), OGH RS0109806, RS0132075; Spannung zu § 44 Abs 2 (RS0090512, RS0119774) | `nachsicht43_grenzen`, `geldstrafe_hoechstens_drei_viertel`, `form43a_beispiele`, `lesarten44_weichen_ab`, `probezeit_beispiele`

namespace AustrianLawLean.StGB.BedingteNachsicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Strafrahmenaenderung (obergrenze43 obergrenze43a)

/-! ## Bedingte Strafnachsicht (§ 43) -/

/-- § 43 Abs 1 und 3: Ist die Freiheitsstrafe von `monate` Monaten bedingt nachzusehen? `abs41_3`: liegen die Voraussetzungen
    des § 41 Abs 3 vor; `spezial`: genügt die Androhung, um ihn abzuhalten; `general`: bedarf es nicht der Vollstreckung gegenüber
    anderen. Die Gesichtspunkte des Satzes 2 gehen in diese Wertungen ein.
    @key p43/abs1/satz1-2, p43/abs3 -/
def nachsicht43 (monate : Nat) (abs41_3 wegen201 : Bool) (spezial general : Wertung) : Wertung :=
  if wegen201 || decide (obergrenze43 abs41_3 < monate) then .nein else Wertung.und spezial general

/-- § 43 Abs 1: Probezeit von mindestens einem und höchstens drei Jahren. -/
def probezeitZulaessig (jahre : Nat) : Bool := decide (1 ≤ jahre) && decide (jahre ≤ 3)

/-- **Satz (§ 43 Abs 1 und 3):** Grenzen an beiden Seiten. -/
theorem nachsicht43_grenzen :
    nachsicht43 24 false false .ja .ja = .ja ∧ nachsicht43 25 false false .ja .ja = .nein ∧
    nachsicht43 60 true false .ja .ja = .ja ∧ nachsicht43 61 true false .ja .ja = .nein ∧
    nachsicht43 6 false true .ja .ja = .nein ∧ nachsicht43 6 false false .ja .offen = .offen ∧
    probezeitZulaessig 0 = false ∧ probezeitZulaessig 1 = true ∧ probezeitZulaessig 3 = true ∧
    probezeitZulaessig 4 = false := by
  decide

/-- § 43 Abs 2 Satz 1: Endgültig nachgesehen, wenn nicht widerrufen.
    @key p43/abs2/satz1 -/
def endgueltig (widerrufen : Wertung) : Wertung := Wertung.nicht widerrufen

/-- § 43 Abs 2 Satz 2: Fristen, die mit der Vollstreckung beginnen, laufen bei endgültiger Nachsicht ab Rechtskraft (RS0142706).
    @key p43/abs2/satz2 -/
def fristbeginn (endgueltigNachgesehen : Bool) (rechtskraftMonat vollstrecktMonat : Nat) : Nat :=
  if endgueltigNachgesehen then rechtskraftMonat else vollstrecktMonat

/-- **Satz (§ 43 Abs 2):** -/
theorem endgueltig_faelle :
    endgueltig .nein = .ja ∧ endgueltig .ja = .nein ∧ fristbeginn true 3 40 = 3 ∧ fristbeginn false 3 40 = 40 := by
  decide

/-! ## Teilbedingte Strafe (§ 43a) -/

/-- § 43a Abs 1: Bedingt nachgesehener Teil einer Geldstrafe in Tagessätzen: der Teil, auf den § 43 Abs 1 zutrifft, höchstens
    drei Viertel (abgerundet).
    @key p43a/abs1 -/
def geldBedingt (gesamtTs teilTs : Nat) : Nat := min teilTs (gesamtTs * 3 / 4)

/-- **Beispiele (§ 43a Abs 1):** Höchstens drei Viertel; ein kleinerer Teil bleibt. -/
theorem geldBedingt_beispiele : geldBedingt 100 100 = 75 ∧ geldBedingt 100 50 = 50 ∧ geldBedingt 360 360 = 270 := by decide

/-- **Befund (§ 43a Abs 1):** Eine Geldstrafe ist nie ganz bedingt nachzusehen. -/
theorem geldstrafe_hoechstens_drei_viertel (g t : Nat) (h : 0 < g) : geldBedingt g t < g := by
  unfold geldBedingt; omega

/-- § 43a Abs 3 Satz 2 und Abs 4 Satz 2: Unbedingter Teil mindestens ein Monat, höchstens ein Drittel der Strafe; bei einer
    Zusatzstrafe zählt nur diese (RS0109806).
    @key p43a/abs3/satz2, p43a/abs4/satz2 -/
def unbedingterTeilZulaessig (strafeMonate unbedingtMonate : Nat) : Bool :=
  decide (1 ≤ unbedingtMonate) && decide (3 * unbedingtMonate ≤ strafeMonate)

/-- **Satz (§ 43a Abs 3 Satz 2):** -/
theorem unbedingter_teil_grenzen :
    unbedingterTeilZulaessig 12 0 = false ∧ unbedingterTeilZulaessig 12 1 = true ∧
    unbedingterTeilZulaessig 12 4 = true ∧ unbedingterTeilZulaessig 12 5 = false := by
  decide

/-- Form der Nachsicht. -/
inductive Form43a where
  /-- § 43: ganz bedingt. -/
  | ganzBedingt
  /-- § 43a Abs 2: Geldstrafe bis 720 Tagessätze an Stelle eines Teiles, Rest bedingt (RS0091949). -/
  | geldstrafeStattTeil
  /-- § 43a Abs 3: Teil bedingt. -/
  | teilbedingtAbs3
  /-- § 43a Abs 4: Teil bedingt bei hoher Wahrscheinlichkeit. -/
  | teilbedingtAbs4
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 43a Abs 2 bis 4: Welche Form kommt bei einer Freiheitsstrafe von `monate` Monaten in Betracht? `ganz`: Voraussetzungen des
    § 43 für die ganze Strafe; `geldGenuegt`: kann mit Geldstrafe an Stelle eines Teiles der Rest nach § 43 nachgesehen werden;
    `teil`: treffen die Voraussetzungen des § 43 Abs 1 auf einen Teil zu; `hoheWahrscheinlichkeit` für Abs 4 (RS0092050).
    @key p43a/abs2, p43a/abs3/satz1, p43a/abs4/satz1 -/
def form43a (monate : Nat) (abs41_3 : Bool) (ganz geldGenuegt teil hoheWahrscheinlichkeit : Wertung) : Form43a :=
  let weiter : Form43a :=
    if monate ≤ 6 then .keine
    else if monate ≤ 24 then
      match geldGenuegt with
      | .ja => .geldstrafeStattTeil
      | .offen => .offen
      | .nein => match teil with
        | .ja => .teilbedingtAbs3
        | .nein => .keine
        | .offen => .offen
    else if monate ≤ obergrenze43a abs41_3 then
      match Wertung.und hoheWahrscheinlichkeit teil with
      | .ja => .teilbedingtAbs4
      | .nein => .keine
      | .offen => .offen
    else .keine
  if monate ≤ obergrenze43 abs41_3 then
    match ganz with
    | .ja => .ganzBedingt
    | .nein => weiter
    | .offen => .offen
  else weiter

/-- **Beispiele (§ 43a):** Abs 2 und 3 ab mehr als sechs Monaten bis 24, Abs 4 von mehr als 24 bis 36 (mit § 41 Abs 3 bis 60). -/
theorem form43a_beispiele :
    form43a 6 false .nein .ja .ja .ja = .keine ∧
    form43a 7 false .nein .ja .ja .ja = .geldstrafeStattTeil ∧
    form43a 24 false .nein .nein .ja .ja = .teilbedingtAbs3 ∧
    form43a 25 false .nein .nein .ja .ja = .teilbedingtAbs4 ∧
    form43a 36 false .nein .nein .ja .ja = .teilbedingtAbs4 ∧
    form43a 37 false .nein .nein .ja .ja = .keine ∧
    form43a 37 true .nein .nein .ja .ja = .teilbedingtAbs4 ∧
    form43a 61 true .ja .nein .ja .ja = .keine ∧
    form43a 12 false .ja .nein .nein .nein = .ganzBedingt ∧
    form43a 30 false .nein .nein .ja .nein = .keine ∧
    form43a 12 false .nein .nein .nein .ja = .keine ∧
    form43a 24 false .ja .nein .nein .nein = .ganzBedingt ∧
    form43a 25 false .ja .nein .ja .ja = .teilbedingtAbs4 ∧
    form43a 60 true .ja .nein .nein .nein = .ganzBedingt := by
  decide

/-- § 43a Abs 2: Höchstzahl der Tagessätze. -/
def hoechstTagessaetze43a : Nat := 720

/-- § 43a Abs 2: Ist eine Geldstrafe von `ts` Tagessätzen an Stelle eines Teiles der Freiheitsstrafe zulässig? -/
def geldStattTeilZulaessig (ts : Nat) : Bool := decide (ts ≤ hoechstTagessaetze43a)

/-- **Satz (§ 43a Abs 2):** Grenze bei 720 Tagessätzen. -/
theorem geldStattTeil_grenze : geldStattTeilZulaessig 720 = true ∧ geldStattTeilZulaessig 721 = false := by decide

/-! ## Zusammentreffen (§ 44) -/

/-- Ergebnis zu § 44 Abs 1. -/
inductive Ergebnis44 where
  | beideBedingt
  /-- §§ 43 und 43a auf jede Strafe gesondert. -/
  | jedeGesondert
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 1: Freiheitsstrafe und Geldstrafe nebeneinander.
    @key p44/abs1/satz1-2 -/
def zusammentreffen44 (beideVoraussetzungen vollzugEinerGenuegt : Wertung) : Ergebnis44 :=
  match beideVoraussetzungen with
  | .ja => .beideBedingt
  | .offen => .offen
  | .nein => match vollzugEinerGenuegt with
    | .ja => .jedeGesondert
    | .nein => .keine
    | .offen => .offen

/-- **Satz (§ 44 Abs 1):** -/
theorem zusammentreffen_faelle :
    zusammentreffen44 .ja .nein = .beideBedingt ∧ zusammentreffen44 .nein .ja = .jedeGesondert ∧
    zusammentreffen44 .nein .nein = .keine := by
  decide

/-- Lesarten zu § 44 Abs 2 (Spannung oben). -/
inductive Lesart44 where
  /-- Wortlaut: unabhängig von der Hauptstrafe; nur die Nachsicht selbst. -/
  | wortlaut
  /-- RS0119774: unter den Präventionsvoraussetzungen des § 43 Abs 1. -/
  | praevention
  /-- RS0090512, RS0088128, RS0088243: nur bei (ganz) bedingt nachgesehener Hauptstrafe. -/
  | ganzeHauptstrafe
  deriving DecidableEq, Repr

/-- Die Lesart der jüngsten Rechtsprechung. -/
def rechtsprechung44 : Lesart44 := .praevention

/-- § 44 Abs 2: Kann die Nebenstrafe oder Rechtsfolge bedingt nachgesehen werden?
    @key p44/abs2 -/
def nachsichtRechtsfolge (l : Lesart44) (praevention hauptstrafeGanzBedingt : Wertung) : Wertung :=
  match l with
  | .wortlaut => .ja
  | .praevention => praevention
  | .ganzeHauptstrafe => Wertung.und praevention hauptstrafeGanzBedingt

/-- **Spannung (§ 44 Abs 2):** Bei unbedingter Hauptstrafe und günstiger Prognose weichen die Lesarten ab; ohne günstige Prognose
    nur der Wortlaut. -/
theorem lesarten44_weichen_ab :
    nachsichtRechtsfolge .praevention .ja .nein = .ja ∧ nachsichtRechtsfolge .ganzeHauptstrafe .ja .nein = .nein ∧
    nachsichtRechtsfolge .wortlaut .nein .nein = .ja ∧ nachsichtRechtsfolge .praevention .nein .ja = .nein ∧
    rechtsprechung44 = .praevention := by
  decide

/-! ## Probezeiten (§ 49) -/

/-- § 49 Satz 1 und 2: Ende der Probezeit in Monaten: ab Rechtskraft (auch bei teilbedingter Strafe, RS0132075), verlängert um
    Zeiten behördlicher Anhaltung.
    @key p49/t1/satz1-2 -/
def probezeitEnde (rechtskraftMonat probezeitMonate anhalteMonate : Nat) : Nat :=
  rechtskraftMonat + probezeitMonate + anhalteMonate

/-- § 49 Satz 3: Wird der Verurteilte aus dem unbedingten Teil vor Ablauf der Probezeit des bedingten Teils bedingt entlassen,
    laufen beide Probezeiten nur gemeinsam ab.
    @key p49/t1/satz3 -/
def gemeinsamesEnde (endeTeil endeEntlassung : Nat) : Nat := max endeTeil endeEntlassung

/-- **Beispiele (§ 49):** -/
theorem probezeit_beispiele :
    probezeitEnde 5 36 0 = 41 ∧ probezeitEnde 5 36 4 = 45 ∧ gemeinsamesEnde 41 50 = 50 ∧ gemeinsamesEnde 41 30 = 41 := by
  decide

end AustrianLawLean.StGB.BedingteNachsicht
