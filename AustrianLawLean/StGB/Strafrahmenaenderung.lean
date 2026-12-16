import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Änderung des Strafrahmens: Rückfall, einmalige Erhöhung, außerordentliche Strafmilderung (§§ 30, 39, 41, 41a StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 30 (`NOR12029572`), § 39 (`NOR40217843`), § 41 (`NOR40017126`),
§ 41a (`NOR40033803`).

Ausgang ist ein `Bausteine.Strafrahmen`. Die Erhöhung um die Hälfte wird in halben Monaten und halben Tagessätzen gerechnet,
damit ungerade Höchstmaße genau bleiben.

Zitate:
* **§ 30 StGB:** „Eine Überschreitung der im Gesetz bestimmten Obergrenze einer Strafdrohung um die Hälfte ist immer nur einmal zulässig, mögen auch verschiedene Gründe, aus denen eine solche Überschreitung zulässig ist (§§ 39, 313), zusammentreffen.“
* **§ 39 Abs 1 StGB:** „Ist der Täter schon zweimal wegen Taten, die auf der gleichen schädlichen Neigung beruhen, zu einer Freiheitsstrafe verurteilt worden und hat er diese Strafen wenigstens zum Teil, wenn auch nur durch Anrechnung einer Vorhaft oder der mit dem Vollzug einer vorbeugenden Maßnahme verbundenen Freiheitsentziehung, verbüßt, so erhöht sich, wenn er nach Vollendung des neunzehnten Lebensjahres neuerlich aus der gleichen schädlichen Neigung eine strafbare Handlung begeht, das Höchstmaß der angedrohten Freiheitsstrafe oder Geldstrafe um die Hälfte. Doch darf die zeitliche Freiheitsstrafe die Dauer von zwanzig Jahren nicht überschreiten.“
* **§ 39 Abs 1a StGB:** „Ist der Täter schon zweimal wegen vorsätzlicher strafbarer Handlungen gegen Leib und Leben, gegen die Freiheit oder gegen die sexuelle Integrität und Selbstbestimmung zu einer Freiheitsstrafe verurteilt worden, so erhöht sich, wenn er nach Vollendung des neunzehnten Lebensjahres neuerlich eine vorsätzliche strafbare Handlung gegen eines dieser Rechtsgüter begeht, das Höchstmaß der angedrohten Freiheitsstrafe oder Geldstrafe um die Hälfte, höchstens jedoch auf zwanzig Jahre.“
* **§ 39 Abs 2 Satz 1 StGB:** „Eine frühere Strafe bleibt außer Betracht, wenn seit ihrer Verbüßung bis zur folgenden Tat mehr als fünf Jahre, bei einer Verurteilung wegen einer mit zehn oder mehr Jahren Freiheitsstrafe bedrohten strafbaren Handlung mehr als zehn Jahre, vergangen sind.“
* **§ 41 Abs 1 Z 1 bis 5 StGB:** „wenn die Tat mit lebenslanger Freiheitsstrafe bedroht ist oder wenn sie mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe bedroht ist, auf Freiheitsstrafe nicht unter einem Jahr;“ — „wenn die Tat zwar nicht mit lebenslanger Freiheitsstrafe, aber mit Freiheitsstrafe von mindestens zehn Jahren bedroht ist, auf Freiheitsstrafe nicht unter sechs Monaten;“ — „wenn die Tat mit Freiheitsstrafe von mindestens fünf Jahren bedroht ist, auf Freiheitsstrafe nicht unter drei Monaten;“ — „wann die Tat mit Freiheitsstrafe von mindestens einem Jahr bedroht ist, auf Freiheitsstrafe nicht unter einem Monat;“ — „wenn die Tat mit geringerer Freiheitsstrafe bedroht ist, auf Freiheitsstrafe von mindestens einem Tag.“
* **§ 41 Abs 2 StGB:** „Unter den Voraussetzungen des Abs. 1 Z 3 und 4 muß jedoch auf Freiheitsstrafe von mindestens sechs Monaten erkannt werden, wenn die Tat den Tod eines Menschen zur Folge gehabt hat (§ 7 Abs. 2), mag dieser Umstand auch schon die Strafdrohung bestimmen.“
* **§ 41 Abs 3 StGB:** „Die §§ 43 und 43a können auch angewendet werden, wenn auf eine Freiheitsstrafe von mehr als zwei beziehungsweise drei, aber nicht mehr als fünf Jahren erkannt wird oder zu erkennen wäre, sofern die Milderungsgründe die Erschwerungsgründe beträchtlich überwiegen und begründete Aussicht besteht, dass der Täter auch bei Verhängung einer solchen Strafe keine weiteren strafbaren Handlungen begehen werde.“
* **§ 41a Abs 1 Schlussteil StGB:** „so kann ein gesetzliches Mindestmaß der Strafe nach Maßgabe des § 41 unterschritten werden, wenn dies der Bedeutung der geoffenbarten Tatsachen im Verhältnis zur Schuld des Täters entspricht. § 41 Abs. 3 gilt entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 30 (5 Treffer), § 39 (86 Treffer), § 41 (32
Treffer), § 41a (0 Treffer); bei mehr als zehn Treffern nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 39, OGH **RS0133600** (`ECLI:AT:OGH0002:2021:RS0133600`, 12Os7/21b, zuletzt 2026-09-22): »§ 39 StGB (in der seit 1. Jänner 2020 geltenden Fassung des Gewaltschutzgesetzes 2019) normiert die Voraussetzungen, bei deren Vorliegen sich das Höchstmaß der angedrohten Strafe (zwingend) um die Hälfte erhöht« (Spannung unten; `rahmenBeiRueckfall`)
* § 39, OGH **RS0133690** (`ECLI:AT:OGH0002:2021:RS0133690`, 13Os39/21s, zuletzt 2026-04-21): »Das Gewaltschutzgesetz 2019 BGBl I 2019/105 hat aus § 39 StGB eine reine Strafrahmenvorschrift gemacht.« (Spannung unten)
* § 39, OGH **RS0153186** (`ECLI:AT:OGH0002:2026:RS0153186`, 11Os70/26t, zuletzt 2026-08-25): »§ 39 Abs 1 StGB verlangt, dass der Angeklagte vor der den Rückfall begründenden Tat nicht bloß eine, sondern mindestens zwei wegen auf der gleichen schädlichen Neigung beruhender Taten verhängte Freiheitsstrafen jeweils wenigstens zum Teil verbüßt hat.« (`zaehltAbs1`, `rueckfall_zwei_verbuesst`)
* § 39, OGH **RS0134087** (`ECLI:AT:OGH0002:2022:RS0134087`, 11Os46/22g, zuletzt 2026-03-18): »sondern eine rechtsgutbezogene Betrachtung vorgegeben.« (`Vorverurteilung.rechtsgutAbs1a` als Eingabe)
* § 39, OGH **RS0125293** (`ECLI:AT:OGH0002:2009:RS0125293`, 13Os44/09h, zuletzt 2026-02-17): »§§ 28 f StGB nachgelagerte Umstände - wie §§ 39 und 313 StGB - sind für die Anwendung von §§ 17, 21, 37, 57 StGB und § 191 StPO ohne Bedeutung.« (der erweiterte Rahmen ist ein eigener Typ, `ErweiterterRahmen`)
* § 39, OGH **RS0091527** (`ECLI:AT:OGH0002:1982:RS0091527`, 11Os69/82, zuletzt 2026-09-03): »Auch bei Vornahme einer Strafschärfung nach dem § 39 StGB sind sämtliche einschlägigen Vorstrafen als erschwerend zu berücksichtigen.« (Strafbemessung, nicht modelliert)
* § 39, OGH **RS0090973** (`ECLI:AT:OGH0002:1984:RS0090973`, 10Os187/84, zuletzt 2026-01-07): »Die Wertung eines raschen Rückfalls als besonderen Erschwerungsumstand verstößt trotz Anwendung des § 39 StGB (angesichts der fünfjährigen Rückfallsverjährungsfrist des § 39 Abs 2 StGB) nicht gegen das Doppelverwertungsverbot.« (Strafbemessung, nicht modelliert)
* § 39, OGH **RS0106650** (`ECLI:AT:OGH0002:1997:RS0106650`, 15Os204/96, zuletzt 2026-03-10): »Aus der getilgten Verurteilung dürfen keine dem Täter nachteiligen rechtlichen Konsequenzen mehr abgeleitet werden.« (Annahme: nur nicht getilgte Vorverurteilungen werden eingegeben)
* § 41, OGH **RS0119279** (`ECLI:AT:OGH0002:2004:RS0119279`, 12Os84/04, zuletzt 2017-05-23): »Anders als bei den fakultativen Strafzumessungsbestimmungen der §§ 39 und 41 StGB bewirkt § 36 StGB eine Änderung des Strafrahmens an sich.« (Spannung unten)
* § 41, OGH **RS0091321** (`ECLI:AT:OGH0002:1980:RS0091321`, 9Os163/80, zuletzt 2006-04-04): »Es kommt nicht auf die Zahl, sondern auf das Gewicht der mildernden Umstände an; gegebenenfalls kann auch ein einziger Milderungsgrund eine außerordentliche Strafmilderung rechtfertigen.« (`ueberwiegt` als Wertung)
* § 41, OGH **RS0102152** (`ECLI:AT:OGH0002:1996:RS0102152`, 11Os5/96, zuletzt 2016-10-11): »bei untergeordneten Beteiligungsformen oder in Fällen atypisch leichter Verwirklichung schwerer und deshalb mit strengen Mindeststrafdrohungen versehener Straftatbestände in Frage.« (Ermessen, nicht modelliert)
* § 41, OGH **RS0091336** (`ECLI:AT:OGH0002:1976:RS0091336`, 11Os76/76, zuletzt 2016-09-22): »§ 41 StGB ist daher auf besonders gelagerte Fälle beschränkt.« (Ermessen, nicht modelliert)
* § 41, OGH **RS0091303** (`ECLI:AT:OGH0002:1989:RS0091303`, 12Os71/89, zuletzt 2025-10-15): »dass die Anwendung der außerordentlichen Strafmilderung auf atypisch leichte Ausnahmefälle beschränkt sei, verstößt nicht gegen die Strafbemessungsvorschrift des § 41 StGB« (Ermessen, nicht modelliert)
* § 41, OGH **RS0112916** (`ECLI:AT:OGH0002:1999:RS0112916`, 12Os122/99, zuletzt 2000-04-13): »Im Rahmen außerordentlicher Strafmilderung gemäß § 41 StGB setzt die Anwendung des Absatzes 3 zwingend voraus, dass die ausgesprochene Freiheitsstrafe gemäß dem ersten Absatz dieser Gesetzesbestimmung das gesetzliche Mindestmaß unterschreitet.« (Spannung unten)
* § 41, OGH **RS0110755** (`ECLI:AT:OGH0002:1998:RS0110755`, 13Os111/98, zuletzt 1999-11-25): »kann doch dem Gesetz keineswegs entnommen werden, daß eine Freiheitsstrafe bei Übersteigen der in § 43a Abs 4 StGB genannten Obergrenze von drei Jahren nur dann teilweise bedingt nachgesehen werden kann, wenn sie zugleich auch unter der gesetzlichen Untergrenze bemessen wird« (Spannung unten)
* Gelesen und gestrichen (Konkurrenzlehre, Verfahrensrecht oder ohne Bezug): § 30 RS0113142, RS0113812, RS0125243, RS0113811,
  RS0113532; § 39 RS0134000, RS0125294; § 41 RS0091369, RS0091319, RS0099839. § 41a: keine Treffer.

## Spannungen

### § 39: fakultativ oder zwingend?
**Art:** Novelle

**Wortlaut:** § 39 Abs 1 StGB „so erhöht sich, wenn er nach Vollendung des neunzehnten Lebensjahres neuerlich aus der gleichen schädlichen Neigung eine strafbare Handlung begeht, das Höchstmaß der angedrohten Freiheitsstrafe oder Geldstrafe um die Hälfte“ (`NOR40217843`)

**Rechtsprechung:** OGH RS0119279 (12Os84/04, zuletzt 2017-05-23): »Anders als bei den fakultativen Strafzumessungsbestimmungen der §§ 39 und 41 StGB bewirkt § 36 StGB eine Änderung des Strafrahmens an sich.« Dagegen RS0133600 (12Os7/21b, zuletzt 2026-09-22): »sich das Höchstmaß der angedrohten Strafe (zwingend) um die Hälfte erhöht« und RS0133690 (13Os39/21s, zuletzt 2026-04-21): »Das Gewaltschutzgesetz 2019 BGBl I 2019/105 hat aus § 39 StGB eine reine Strafrahmenvorschrift gemacht.«

**Modell:** Nach geltendem Wortlaut und RS0133600 zwingend: `rahmenBeiRueckfall` kennt kein Ermessen. RS0119279 betrifft § 39 vor
dem Gewaltschutzgesetz 2019.

### § 41 Abs 3: Muss das Mindestmaß unterschritten werden?
**Art:** Gerichte

**Wortlaut:** § 41 Abs 3 StGB „sofern die Milderungsgründe die Erschwerungsgründe beträchtlich überwiegen und begründete Aussicht besteht, dass der Täter auch bei Verhängung einer solchen Strafe keine weiteren strafbaren Handlungen begehen werde.“ (`NOR40017126`)

**Rechtsprechung:** OGH RS0112916 (12Os122/99, zuletzt 2000-04-13): »setzt die Anwendung des Absatzes 3 zwingend voraus, dass die ausgesprochene Freiheitsstrafe gemäß dem ersten Absatz dieser Gesetzesbestimmung das gesetzliche Mindestmaß unterschreitet.« Dagegen RS0110755 (13Os111/98, zuletzt 1999-11-25): »kann doch dem Gesetz keineswegs entnommen werden, daß eine Freiheitsstrafe bei Übersteigen der in § 43a Abs 4 StGB genannten Obergrenze von drei Jahren nur dann teilweise bedingt nachgesehen werden kann, wenn sie zugleich auch unter der gesetzlichen Untergrenze bemessen wird«

**Modell:** Beide Lesarten (`Lesart41`); `lesarten41_weichen_ab` zeigt den Unterschied. Der Wortlaut nennt das Unterschreiten
nicht; Standard ist `Lesart41.wortlaut`. Die Fassung des § 41 Abs 3 zur Zeit beider Entscheidungen wurde nicht abgefragt.

## Befunde

* **Einmal um die Hälfte (`nur_einmal`):** Mehrere Erhöhungsgründe erhöhen nicht mehrfach (§ 30).
* **Rechnung (`erhoehung_beispiele`):** 3 Jahre werden 4½ Jahre, 15 Jahre werden 20 Jahre (Deckel), 360 Tagessätze werden 540;
  lebenslang bleibt lebenslang.
* **Rückfall (`rueckfall_grenzen`):** zwei beachtliche Vorverurteilungen, Alter ab 19; die Frist von fünf beziehungsweise zehn
  Jahren an beiden Rändern.
* **Neue Untergrenze nach § 41 (`mindestmass41_stufen`):** 12 Monate, 6 Monate, 3 Monate, 1 Monat, 1 Tag; bei Todesfolge in den
  Stufen der Z 3 und 4 mindestens 6 Monate.
* **Novellenfehler in § 39 Abs 2:** Das RIS vermerkt zu BGBl. I Nr. 105/2019, dass die Einfügung von „bedingt nachgesehen oder“
  in den dritten statt den zweiten Satz gehört; das Modell folgt dem konsolidierten Text (`fristMonate39`).

**Annahmen:**
* Ob Taten auf der gleichen schädlichen Neigung beruhen und ob sie sich gegen die Rechtsgüter des Abs 1a richten, ist eine
  Eingabe; getilgte Verurteilungen werden nicht eingegeben (RS0106650).
* Zeiten in ganzen Monaten. Die Frist nach § 39 Abs 2 (`Vorverurteilung.fristMonate`) ist in angefangenen Monaten einzugeben
  (aufgerundet): fünf Jahre und ein Tag sind 61 Monate und damit *mehr als fünf Jahre*; wer abrundet, erhält an der Grenze ein
  falsches „beachtlich“.
* § 41a Abs 1 Schlussteil Satz 2 (*§ 41 Abs. 3 gilt entsprechend*): Die Wertung nach § 41a ersetzt das Überwiegen der
  Milderungsgründe; ob die Prognose künftigen Wohlverhaltens bei § 41a verlangt wird, ist offen und eine Eingabe von
  `abs3Bei41a` (nicht abgefragt: Rechtsprechung zu dieser Frage).

## Nicht modelliert

* @nicht-modelliert p39/abs2/satz4: Anmerkung des RIS zu einem Novellenfehler, kein Normtext (siehe Befunde).
* Die Gewichtung der Milderungsgründe und das Ermessen bei § 41 („kann“) und § 41a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 39, 41, 41a StGB (einmalige Erhöhung, Rückfall, außerordentliche Strafmilderung, Zusammenarbeit), OGH RS0133600, RS0153186; Spannungen zu § 39 (RS0119279) und § 41 Abs 3 (RS0112916, RS0110755) | `nur_einmal`, `erhoehung_beispiele`, `rueckfall_grenzen`, `mindestmass41_stufen`, `lesarten41_weichen_ab`

namespace AustrianLawLean.StGB.Strafrahmenaenderung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Bausteine

/-! ## Erhöhung um die Hälfte (§§ 30, 39) -/

/-- Obergrenze in halben Monaten. -/
inductive ObergrenzeHalb where
  | halbmonate (n : Nat)
  | lebenslang
  deriving DecidableEq, Repr

/-- Ein Strafrahmen mit Höchstmaßen in halben Monaten und halben Tagessätzen. -/
structure ErweiterterRahmen where
  vonMonaten : Nat
  freiheitsstrafeBis : Option ObergrenzeHalb
  geldstrafeBisHalbeTagessaetze : Option Nat
  /-- Kumulative Geldstrafe (`Strafrahmen.geldstrafeNebenTagessaetze`) in halben Tagessätzen. -/
  geldstrafeNebenHalbeTagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Der Rahmen ohne Erhöhung, umgerechnet. -/
def ohneErhoehung (r : Strafrahmen) : ErweiterterRahmen :=
  { vonMonaten := r.vonMonaten,
    freiheitsstrafeBis := r.freiheitsstrafeBis.map (fun o => match o with
      | .monate b => .halbmonate (2 * b)
      | .lebenslang => .lebenslang),
    geldstrafeBisHalbeTagessaetze := r.geldstrafeBisTagessaetze.map (fun t => 2 * t),
    geldstrafeNebenHalbeTagessaetze := r.geldstrafeNebenTagessaetze.map (fun t => 2 * t) }

/-- § 39 Abs 1 Satz 2 und Abs 1a: Höchstmaß um die Hälfte erhöht, zeitliche Freiheitsstrafe höchstens 20 Jahre (480 halbe
    Monate). Annahme: *Freiheitsstrafe oder Geldstrafe* erfasst auch eine neben der Freiheitsstrafe angedrohte Geldstrafe.
    @key p39/abs1/satz2 -/
def erhoeht (r : Strafrahmen) : ErweiterterRahmen :=
  { vonMonaten := r.vonMonaten,
    freiheitsstrafeBis := r.freiheitsstrafeBis.map (fun o => match o with
      | .monate b => .halbmonate (min (3 * b) 480)
      | .lebenslang => .lebenslang),
    geldstrafeBisHalbeTagessaetze := r.geldstrafeBisTagessaetze.map (fun t => 3 * t),
    geldstrafeNebenHalbeTagessaetze := r.geldstrafeNebenTagessaetze.map (fun t => 3 * t) }

/-- § 30: Bei `gruende` Erhöhungsgründen (§§ 39, 313) wird höchstens einmal erhöht.
    @key p30/t1 -/
def mitErhoehungsgruenden (r : Strafrahmen) (gruende : Nat) : ErweiterterRahmen :=
  if gruende = 0 then ohneErhoehung r else erhoeht r

/-- **Beispiele (§ 30):** Ohne Grund bleibt der Rahmen (umgerechnet), mit einem Grund wird erhöht. -/
theorem erhoehungsgruende_beispiele :
    mitErhoehungsgruenden (Strafrahmen.bisOderGeld 12 360) 0 = ⟨0, some (.halbmonate 24), some 720, none⟩ ∧
    mitErhoehungsgruenden (Strafrahmen.bisOderGeld 12 360) 1 = ⟨0, some (.halbmonate 36), some 1080, none⟩ ∧
    ohneErhoehung Strafrahmen.zehnBisZwanzigOderLebenslang = ⟨120, some .lebenslang, none, none⟩ := by
  decide

/-- **Satz (§ 30):** Zwei Gründe wirken wie einer. -/
theorem nur_einmal (r : Strafrahmen) (n : Nat) : mitErhoehungsgruenden r (n + 1) = mitErhoehungsgruenden r 1 := by
  simp [mitErhoehungsgruenden]

/-- **Beispiele (§ 39 Abs 1):** 36 Monate werden 108 halbe Monate (4½ Jahre), 180 Monate werden 480 halbe Monate (Deckel 20
    Jahre), 360 Tagessätze werden 1080 halbe (540), lebenslang bleibt. -/
theorem erhoehung_beispiele :
    erhoeht (Strafrahmen.bis 36) = ⟨0, some (.halbmonate 108), none, none⟩ ∧
    erhoeht (Strafrahmen.vonBis 12 180) = ⟨12, some (.halbmonate 480), none, none⟩ ∧
    erhoeht (Strafrahmen.vonBis 12 160) = ⟨12, some (.halbmonate 480), none, none⟩ ∧
    erhoeht (Strafrahmen.vonBis 12 159) = ⟨12, some (.halbmonate 477), none, none⟩ ∧
    erhoeht (Strafrahmen.bisOderGeld 12 360) = ⟨0, some (.halbmonate 36), some 1080, none⟩ ∧
    erhoeht (Strafrahmen.bisUndGeld 12 360) = ⟨0, some (.halbmonate 36), none, some 1080⟩ ∧
    ohneErhoehung (Strafrahmen.bisUndGeld 12 360) = ⟨0, some (.halbmonate 24), none, some 720⟩ ∧
    erhoeht Strafrahmen.zehnBisZwanzigOderLebenslang = ⟨120, some .lebenslang, none, none⟩ := by
  decide

/-! ## Voraussetzungen des Rückfalls (§ 39) -/

/-- § 39 Abs 2 Satz 2 und 3: Frist von der Verbüßung bis zur folgenden Tat in Monaten, ohne Anhaltezeiten; bei bedingter
    Nachsicht oder Verbüßung nur durch Vorhaft ab Rechtskraft.
    @key p39/abs2/satz2-3 -/
def fristMonate39 (verbuesstMonat rechtskraftMonat folgetatMonat anhalteMonate : Nat) (bedingtOderNurVorhaft : Bool) : Nat :=
  let beginn := if bedingtOderNurVorhaft then rechtskraftMonat else verbuesstMonat
  folgetatMonat - beginn - anhalteMonate

/-- Eine frühere Verurteilung zu einer Freiheitsstrafe (nicht getilgt). -/
structure Vorverurteilung where
  /-- Beruht die Tat auf der gleichen schädlichen Neigung wie die neue? -/
  gleicheNeigung : Bool
  /-- Vorsätzlich gegen Leib und Leben, die Freiheit oder die sexuelle Integrität (RS0134087)? -/
  rechtsgutAbs1a : Bool
  /-- Wenigstens zum Teil verbüßt, auch durch Anrechnung (RS0153186)? -/
  teilweiseVerbuesst : Bool
  /-- War die Tat mit zehn oder mehr Jahren Freiheitsstrafe bedroht? -/
  zehnJahreDrohung : Bool
  /-- Frist nach Abs 2 (`fristMonate39`), in angefangenen Monaten (aufgerundet). -/
  fristMonate : Nat
  deriving DecidableEq, Repr

/-- § 39 Abs 2 Satz 1: Bleibt die Vorverurteilung beachtlich (höchstens fünf, bei Drohung ab zehn Jahren höchstens zehn Jahre)?
    @key p39/abs2/satz1 -/
def Vorverurteilung.beachtlich (v : Vorverurteilung) : Bool :=
  decide (v.fristMonate ≤ (if v.zehnJahreDrohung then 120 else 60))

/-- Zählt die Vorverurteilung für Abs 1? -/
def zaehltAbs1 (v : Vorverurteilung) : Bool := v.gleicheNeigung && v.teilweiseVerbuesst && v.beachtlich

/-- Zählt die Vorverurteilung für Abs 1a? -/
def zaehltAbs1a (v : Vorverurteilung) : Bool := v.rechtsgutAbs1a && v.beachtlich

/-- Die Lage zu § 39. -/
structure Lage39 where
  /-- Alter bei der neuen Tat in vollendeten Jahren. -/
  alterBeiTat : Nat
  vorverurteilungen : List Vorverurteilung
  /-- Beruht die neue Tat auf der gleichen schädlichen Neigung? -/
  neueTatGleicheNeigung : Wertung := .offen
  /-- Ist die neue Tat vorsätzlich gegen eines der Rechtsgüter des Abs 1a gerichtet? -/
  neueTatRechtsgutAbs1a : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 39 Abs 1 und 1a: Liegt ein Rückfall vor?
    @key p39/abs1/satz1, p39/abs1a -/
def rueckfallW (l : Lage39) : Wertung :=
  let alt := decide (19 ≤ l.alterBeiTat)
  Wertung.oder
    (Wertung.und (Wertung.ofBool (alt && decide (2 ≤ (l.vorverurteilungen.filter zaehltAbs1).length))) l.neueTatGleicheNeigung)
    (Wertung.und (Wertung.ofBool (alt && decide (2 ≤ (l.vorverurteilungen.filter zaehltAbs1a).length)))
      l.neueTatRechtsgutAbs1a)

/-- Der anzuwendende Rahmen: zwingend erhöht bei Rückfall (RS0133600); `none`, solange offen. -/
def rahmenBeiRueckfall (r : Strafrahmen) (l : Lage39) : Option ErweiterterRahmen :=
  match rueckfallW l with
  | .ja => some (erhoeht r)
  | .nein => some (ohneErhoehung r)
  | .offen => none

/-- Eine Vorverurteilung mit gleicher Neigung, teilweise verbüßt, Frist `f`. -/
def vv (f : Nat) : Vorverurteilung := ⟨true, false, true, false, f⟩

/-- Musterlage. -/
def muster39 : Lage39 :=
  { alterBeiTat := 19, vorverurteilungen := [vv 0, vv 60], neueTatGleicheNeigung := .ja, neueTatRechtsgutAbs1a := .nein }

/-- **Satz (§ 39 Abs 1 und 2):** Grenzen an beiden Seiten. -/
theorem rueckfall_grenzen :
    rueckfallW muster39 = .ja ∧
    rueckfallW { muster39 with alterBeiTat := 18 } = .nein ∧
    rueckfallW { muster39 with vorverurteilungen := [vv 0, vv 61] } = .nein ∧
    rueckfallW { muster39 with vorverurteilungen := [vv 0, { vv 120 with zehnJahreDrohung := true }] } = .ja ∧
    rueckfallW { muster39 with vorverurteilungen := [vv 0, { vv 121 with zehnJahreDrohung := true }] } = .nein ∧
    rueckfallW { muster39 with neueTatGleicheNeigung := .offen } = .offen := by
  decide

/-- Das Muster liegt an den Grenzen: Alter 19, eine Vorverurteilung mit Frist genau 60 Monaten, beide nur nach Abs 1. -/
theorem muster39_grenzfall :
    muster39.alterBeiTat = 19 ∧ muster39.vorverurteilungen = [vv 0, vv 60] ∧ muster39.neueTatRechtsgutAbs1a = .nein ∧
    vv 0 = ⟨true, false, true, false, 0⟩ := by
  decide

/-- **Satz (§ 39 Abs 1a und 2):** Nach Abs 1a genügt eine Vorverurteilung nicht, unter 19 Jahren nie, verjährte zählen nicht;
    der Rahmen ist dann zwingend erhöht, sonst nicht, und offen, solange der Rückfall offen ist. -/
theorem abs1a_grenzen :
    let a : Vorverurteilung := ⟨false, true, false, false, 0⟩
    let l : Lage39 := { alterBeiTat := 19, vorverurteilungen := [a, a], neueTatGleicheNeigung := .nein,
                        neueTatRechtsgutAbs1a := .ja }
    rueckfallW l = .ja ∧
    rueckfallW { l with vorverurteilungen := [a] } = .nein ∧
    rueckfallW { l with alterBeiTat := 18 } = .nein ∧
    rueckfallW { l with vorverurteilungen := [a, { a with fristMonate := 61 }] } = .nein ∧
    rueckfallW { l with vorverurteilungen := [a, { a with rechtsgutAbs1a := false }] } = .nein ∧
    rahmenBeiRueckfall (Strafrahmen.bis 36) l = some ⟨0, some (.halbmonate 108), none, none⟩ ∧
    rahmenBeiRueckfall (Strafrahmen.bis 36) { l with alterBeiTat := 18 } = some ⟨0, some (.halbmonate 72), none, none⟩ ∧
    rahmenBeiRueckfall (Strafrahmen.bis 36) { l with neueTatRechtsgutAbs1a := .offen } = none := by
  decide

/-- **Befund (RS0153186):** Beide Strafen müssen wenigstens zum Teil verbüßt sein; nach Abs 1a nicht. -/
theorem rueckfall_zwei_verbuesst :
    rueckfallW { muster39 with vorverurteilungen := [vv 0, { vv 0 with teilweiseVerbuesst := false }] } = .nein ∧
    rueckfallW { muster39 with
      vorverurteilungen := [⟨false, true, false, false, 0⟩, ⟨false, true, false, false, 0⟩],
      neueTatGleicheNeigung := .nein, neueTatRechtsgutAbs1a := .ja } = .ja := by
  decide

/-- **Satz (§ 39 Abs 2 Satz 2 und 3):** -/
theorem frist39_beispiele :
    fristMonate39 0 5 70 10 false = 60 ∧ fristMonate39 0 5 70 0 true = 65 := by
  decide

/-! ## Außerordentliche Strafmilderung (§ 41) -/

/-- Neue Untergrenze nach § 41. -/
inductive Mindestmass where
  | monate (n : Nat)
  | einTag
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Z 1 bis 5 und Abs 2: Die Untergrenze nach der Strafdrohung; bei Todesfolge in den Stufen der Z 3 und 4
    mindestens sechs Monate.
    @key p41/abs1/z1, p41/abs1/z2, p41/abs1/z3, p41/abs1/z4, p41/abs1/z5, p41/abs2 -/
def mindestmass41 (r : Strafrahmen) (todesfolge : Bool) : Mindestmass :=
  if r.freiheitsstrafeBis = some .lebenslang then .monate 12
  else if 120 ≤ r.vonMonaten then .monate 6
  else if 60 ≤ r.vonMonaten then (if todesfolge then .monate 6 else .monate 3)
  else if 12 ≤ r.vonMonaten then (if todesfolge then .monate 6 else .monate 1)
  else .einTag

/-- § 41 Abs 1 Einleitung: Die Untergrenze darf unterschritten werden („kann“), wenn die Milderungsgründe beträchtlich
    überwiegen (RS0091321) und begründete Aussicht besteht; `none`, solange offen, `some none`, wenn nicht.
    @key p41/abs1/satz1 -/
def milderung41 (r : Strafrahmen) (todesfolge : Bool) (ueberwiegt aussicht : Wertung) : Option (Option Mindestmass) :=
  match Wertung.und ueberwiegt aussicht with
  | .ja => some (some (mindestmass41 r todesfolge))
  | .nein => some none
  | .offen => none

/-- **Satz (§ 41 Abs 1 und 2):** Die Stufen an ihren Grenzen. -/
theorem mindestmass41_stufen :
    mindestmass41 Strafrahmen.zehnBisZwanzigOderLebenslang false = .monate 12 ∧
    mindestmass41 (Strafrahmen.vonBis 120 240) false = .monate 6 ∧
    mindestmass41 (Strafrahmen.vonBis 119 240) false = .monate 3 ∧
    mindestmass41 (Strafrahmen.vonBis 60 180) false = .monate 3 ∧
    mindestmass41 (Strafrahmen.vonBis 59 180) false = .monate 1 ∧
    mindestmass41 (Strafrahmen.vonBis 12 60) false = .monate 1 ∧
    mindestmass41 (Strafrahmen.vonBis 11 60) false = .einTag ∧
    mindestmass41 (Strafrahmen.vonBis 60 180) true = .monate 6 ∧
    mindestmass41 (Strafrahmen.vonBis 12 60) true = .monate 6 ∧
    mindestmass41 (Strafrahmen.vonBis 11 60) true = .einTag := by
  decide

/-- **Satz (§ 41 Abs 1):** Ohne beträchtliches Überwiegen keine Milderung. -/
theorem milderung41_faelle (r : Strafrahmen) (t : Bool) :
    milderung41 r t .nein .ja = some none ∧ milderung41 r t .ja .offen = none ∧
    milderung41 r t .ja .ja = some (some (mindestmass41 r t)) := by
  simp [milderung41, Wertung.und]

/-- Lesarten zu § 41 Abs 3 (Spannung oben). -/
inductive Lesart41 where
  /-- Wortlaut und RS0110755: Abs 3 auch ohne Unterschreiten des Mindestmaßes. -/
  | wortlaut
  /-- RS0112916: Abs 3 nur, wenn das Mindestmaß nach Abs 1 unterschritten wird. -/
  | mindestmassUnterschritten
  deriving DecidableEq, Repr

/-- § 41 Abs 3: Können §§ 43 und 43a auch über zwei beziehungsweise drei bis fünf Jahre angewendet werden?
    @key p41/abs3 -/
def abs3Anwendbar (l : Lesart41) (ueberwiegt aussicht unterschritten : Wertung) : Wertung :=
  match l with
  | .wortlaut => Wertung.und ueberwiegt aussicht
  | .mindestmassUnterschritten => Wertung.und (Wertung.und ueberwiegt aussicht) unterschritten

/-- Höchste Strafe in Monaten für § 43 (ganz bedingt) und § 43a Abs 4 (teilbedingt), mit oder ohne § 41 Abs 3. -/
def obergrenze43 (abs3 : Bool) : Nat := if abs3 then 60 else 24

/-- Wie `obergrenze43`, für § 43a Abs 4. -/
def obergrenze43a (abs3 : Bool) : Nat := if abs3 then 60 else 36

/-- **Spannung (§ 41 Abs 3):** Ohne Unterschreiten des Mindestmaßes weichen die Lesarten ab. -/
theorem lesarten41_weichen_ab :
    abs3Anwendbar .wortlaut .ja .ja .nein = .ja ∧ abs3Anwendbar .mindestmassUnterschritten .ja .ja .nein = .nein ∧
    abs3Anwendbar .wortlaut .ja .nein .ja = .nein ∧ abs3Anwendbar .wortlaut .nein .ja .ja = .nein ∧
    obergrenze43 true = 60 ∧ obergrenze43 false = 24 ∧ obergrenze43a true = 60 ∧ obergrenze43a false = 36 := by
  decide

/-! ## Zusammenarbeit mit den Strafverfolgungsbehörden (§ 41a) -/

/-- Die Lage zu § 41a. -/
structure Lage41a where
  /-- Abs 1: Täter einer Tat nach §§ 277, 278, 278a oder 278b oder einer damit zusammenhängenden Tat? -/
  bezugAbs1 : Wertung := .offen
  /-- Abs 2: Beteiligter einer nach dem Verbotsgesetz strafbaren Verabredung, Vereinigung oder Organisation oder Täter einer
      damit zusammenhängenden Tat? -/
  bezugVerbotsgesetz : Wertung := .offen
  /-- Wissen einer Strafverfolgungsbehörde offenbart? -/
  offenbart : Wertung := .offen
  /-- Z 1: wesentlicher Beitrag, die Gefahr zu beseitigen oder erheblich zu vermindern? -/
  z1Gefahr : Wertung := .offen
  /-- Z 2: wesentlicher Beitrag zur Aufklärung über den eigenen Tatbeitrag hinaus? -/
  z2Aufklaerung : Wertung := .offen
  /-- Z 3: wesentlicher Beitrag, eine führende Person auszuforschen? -/
  z3Ausforschung : Wertung := .offen
  /-- Entspricht die Milderung der Bedeutung der Tatsachen im Verhältnis zur Schuld? -/
  verhaeltnismaessig : Wertung := .offen
  /-- Gelten für die offenbarten Taten die österreichischen Strafgesetze? -/
  oesterreichischesStrafrecht : Bool
  /-- Abs 3: Wäre die Leistung von Rechtshilfe zulässig? -/
  rechtshilfeZulaessig : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 41a Abs 1 bis 3: Darf das Mindestmaß nach Maßgabe des § 41 unterschritten werden?
    @key p41a/abs1/satz1, p41a/abs1/z1, p41a/abs1/z2, p41a/abs1/z3, p41a/abs1/s1/satz1, p41a/abs2, p41a/abs3 -/
def zusammenarbeitW (l : Lage41a) : Wertung :=
  Wertung.und
    (Wertung.und (Wertung.oder l.bezugAbs1 l.bezugVerbotsgesetz) l.offenbart)
    (Wertung.und (Wertung.oder l.z1Gefahr (Wertung.oder l.z2Aufklaerung l.z3Ausforschung))
      (Wertung.und l.verhaeltnismaessig (if l.oesterreichischesStrafrecht then .ja else l.rechtshilfeZulaessig)))

/-- § 41a Abs 1 Schlussteil Satz 2: § 41 Abs 3 gilt entsprechend. Annahme: Die Wertung nach § 41a tritt an die Stelle des
    beträchtlichen Überwiegens der Milderungsgründe. Ob die begründete Aussicht, dass der Täter keine weiteren strafbaren
    Handlungen begehen werde, auch hier verlangt wird, sagt der Wortlaut nicht; sie ist deshalb eine eigene Eingabe `aussicht`
    (`.offen`, wenn nicht festgestellt). Wer sie mit `.ja` belegt, folgt der Lesart, dass die Prognose bei § 41a entfällt.
    @key p41a/abs1/s1/satz2 -/
def abs3Bei41a (l : Lesart41) (z : Lage41a) (aussicht unterschritten : Wertung) : Wertung :=
  abs3Anwendbar l (zusammenarbeitW z) aussicht unterschritten

/-- Musterlage zu § 41a. -/
def muster41a : Lage41a :=
  { bezugAbs1 := .ja, bezugVerbotsgesetz := .nein, offenbart := .ja, z1Gefahr := .nein, z2Aufklaerung := .ja,
    z3Ausforschung := .nein, verhaeltnismaessig := .ja, oesterreichischesStrafrecht := true }

/-- **Satz (§ 41a):** Eine der Z 1 bis 3 genügt; ohne Bezugstat nein; bei ausländischem Recht kommt es auf die Rechtshilfe an. -/
theorem zusammenarbeit_faelle :
    zusammenarbeitW muster41a = .ja ∧
    zusammenarbeitW { muster41a with z2Aufklaerung := .nein } = .nein ∧
    zusammenarbeitW { muster41a with bezugAbs1 := .nein } = .nein ∧
    zusammenarbeitW { muster41a with bezugAbs1 := .nein, bezugVerbotsgesetz := .ja } = .ja ∧
    zusammenarbeitW { muster41a with oesterreichischesStrafrecht := false } = .offen ∧
    zusammenarbeitW { muster41a with oesterreichischesStrafrecht := false, rechtshilfeZulaessig := .ja } = .ja ∧
    abs3Bei41a .wortlaut muster41a .ja .nein = .ja ∧ abs3Bei41a .wortlaut muster41a .offen .nein = .offen ∧
    abs3Bei41a .wortlaut muster41a .nein .nein = .nein ∧
    abs3Bei41a .wortlaut { muster41a with offenbart := .nein } .ja .nein = .nein := by
  decide

end AustrianLawLean.StGB.Strafrahmenaenderung
