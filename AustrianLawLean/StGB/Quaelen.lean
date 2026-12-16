import AustrianLawLean.StGB.Gefaehrdung

/-!
# Quälen oder Vernachlässigen und Überanstrengung unmündiger, jüngerer, wehrloser oder schonungsbedürftiger Personen (§§ 92, 93 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 92 (`NOR40105137`), § 93 (`NOR12029636`). Strafrahmen und Ergebnistyp kommen aus `StGB.Gefaehrdung`, die Altersgrenze (§ 74 Abs 1 Z 3) aus `StGB.Begriffsbestimmungen`; die schwere Dauerfolge (§ 85) ist hier eine Tatsache.

Zitate:
* **§ 92 StGB:** „Wer einem anderen, der seiner Fürsorge oder Obhut untersteht und der das achtzehnte Lebensjahr noch nicht vollendet hat oder wegen Gebrechlichkeit, Krankheit oder einer geistigen Behinderung wehrlos ist, körperliche oder seelische Qualen zufügt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. … Ebenso ist zu bestrafen, wer seine Verpflichtung zur Fürsorge oder Obhut einem solchen Menschen gegenüber gröblich vernachlässigt und dadurch, wenn auch nur fahrlässig, dessen Gesundheit oder dessen körperliche oder geistige Entwicklung beträchtlich schädigt. … Hat die Tat eine Körperverletzung mit schweren Dauerfolgen (§ 85) zur Folge, so ist der Täter mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, hat sie den Tod des Geschädigten zur Folge, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 93 StGB:** „Wer einen anderen, der von ihm abhängig ist oder seiner Fürsorge oder Obhut untersteht und der das achtzehnte Lebensjahr noch nicht vollendet hat oder wegen seines Gesundheitszustandes offensichtlich schonungsbedürftig ist, aus Bosheit oder rücksichtslos überanstrengt und dadurch, wenn auch nur fahrlässig, die Gefahr des Todes oder einer beträchtlichen Körperverletzung oder Gesundheitsschädigung des Überanstrengten herbeiführt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. … Hat die Tat eine der im § 92 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 92 (27 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 93 (4). Nicht abgefragt: VwGH und VfGH.
* **§ 92, OGH RS0093099** (`ECLI:AT:OGH0002:1987:RS0093099`, 2023-03-08): »Der Tatbestand des § 92 Abs 1 StGB erfordert weder die Zufügung besonderer Qualen noch die Herbeiführung eines qualvollen Zustandes« Im Modell die Wertung `qualenZugefuegt`; RS0093088 (Begriff „Qual“) gelesen.
* **§ 92, OGH RS0133835** (`ECLI:AT:OGH0002:2021:RS0133835`, 2023-09-07): »Das Zufügen von körperlichen oder seelischen Qualen wird von der Ausübung (allenfalls übertragener) Erziehungsbefugnisse nicht umfasst« Das Modell kennt keine Rechtfertigung durch Erziehung.
* **§ 92, OGH RS0093076** (`ECLI:AT:OGH0002:1995:RS0093076`, 2012-05-10): »Der Begriff der Fürsorge umfasst alle Rechtsverhältnisse, welche die Verpflichtung begründen, für das körperliche oder geistig-seelische Wohl der geschützten Person zu sorgen« Ebenso RS0092359, RS0093074 (Obhut als faktisches Schutzverhältnis); im Modell die Wertung `fuersorgeOderObhut`.
* **§ 92, OGH RS0093155** (`ECLI:AT:OGH0002:1978:RS0093155`, 2012-05-10): »Gröblichkeit im Sinne dieser Gesetzestelle liegt vor, wenn der Täter durch seine Tat zu erkennen gibt, dass ihm an der Bereitschaft, seinen Pflichten nachzukommen, erheblich mangelt« Ebenso RS0093116, RS0093109; im Modell die Wertung `groeblichVernachlaessigt`.
* **§ 92, OGH RS0093116** (`ECLI:AT:OGH0002:1983:RS0093116`, 2012-05-10): »In subjektiver Hinsicht müssen sowohl die Pflichtwidrigkeit als auch jene Umstände, die deren Gröblichkeit auszumachen, vom Tätervorsatz umfasst sein.« Im Modell der Vorsatz (`vorsatz`); für die Schädigung genügt Fahrlässigkeit (Wortlaut).
* **§ 92:** RS0093067 (Idealkonkurrenz mit Körperverletzung) gelesen, nicht übernommen.
* **§ 93, OGH RS0093187** (`ECLI:AT:OGH0002:1979:RS0093187`, 1979-05-08): »Keine beträchtliche Körperverletzung oder Gesundheitsschädigung bei leichten Verletzungen oder Gesundheitsschädigungen im Ausmaße von nicht mehr als drei Tagen« Im Modell steckt das in der Wertung `gefahrHerbeigefuehrt`.
* **§ 93, OGH RS0093192** (`ECLI:AT:OGH0002:1979:RS0093192`, 1979-05-08): »Die Herbeiführung der Gefahr des Todes oder der beträchtlichen Körperverletzung oder Gesundheitsschädigung muß vom Täter wenigstens fahrlässig erfolgt sein.« Bestätigt den Wortlaut („wenn auch nur fahrlässig“).
* **§ 93, OGH RS0093086** (`ECLI:AT:OGH0002:1977:RS0093086`, 1991-03-12): »Das Obhutsverhältnis (hier: des Stiefvaters) ist von der allenfalls einen anderen (primär) treffenden Fürsorgepflicht (hier: der Kindesmutter) unabhängig.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 92 Abs 3 und § 93 Abs 2 sagen nicht, wie die Todes- oder Dauerfolge verschuldet sein muss; das Modell nimmt sie als Tatsache (`folge`) und verweist für das Verschulden auf § 7 Abs 2 (nicht modelliert).
* § 92 Abs 1 nennt die Wehrlosigkeit „wegen Gebrechlichkeit, Krankheit oder einer geistigen Behinderung“, § 93 Abs 1 die Schonungsbedürftigkeit „wegen seines Gesundheitszustandes“ und „offensichtlich“; § 93 schützt dazu Abhängige, § 92 nicht. Das Modell führt beide getrennt.

## Befunde

* **Altersgrenze (`quaelen_grenze_18`):** Ein Siebzehnjähriger ist ohne weiteres geschützt, ein Achtzehnjähriger nur, wenn er wehrlos ist.
* **Folgen (`quaelen_folgen`, `ueberanstrengung_abs2_wie_92`):** Grundtatbestand bis drei Jahre (§ 93: bis zwei), mit schwerer Dauerfolge sechs Monate bis fünf Jahre, mit Tod ein bis zehn Jahre; § 93 Abs 2 übernimmt die Rahmen des § 92 Abs 3.
* **Feststehend schlägt offen (`ohne_fuersorge_nicht`):** Fehlt die Fürsorge oder Obhut fest, ist § 92 nicht erfüllt, auch wenn die Qualen offen sind.

**Annahmen:** Tatsachen sind Pflichtfelder, Vorsatz ist eine Tatfrage als `Option Bool`; Fürsorge, Wehrlosigkeit, Qualen, Gröblichkeit, Beträchtlichkeit, die Überanstrengung und die Gefahr nach § 93 sind Wertungen. „Tatbestand nicht erfüllt“ heißt nicht „straflos“.

## Nicht modelliert

Die Abgrenzung der Erziehungsbefugnis (RS0133835), Konkurrenzen (RS0093067), Versuch und Beteiligung, das Verschulden an der schweren Folge (§ 7 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 92, 93 StGB (Quälen oder Vernachlässigen, Überanstrengung), OGH RS0093099, RS0093155, RS0093187 | `quaelen_grenze_18`, `quaelen_folgen`, `ohne_fuersorge_nicht`, `ueberanstrengung_abs2_wie_92`

namespace AustrianLawLean.StGB.Quaelen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Gefaehrdung (Rahmen Ergebnis ausWertung)
open AustrianLawLean.StGB.Begriffsbestimmungen (ausFeststellung minderjaehrig)

/-- Schwere Folge nach § 92 Abs 3 (und § 93 Abs 2). -/
inductive Folge where
  | keine
  /-- Körperverletzung mit schweren Dauerfolgen (§ 85). -/
  | schwereDauerfolge
  /-- Tod des Geschädigten. -/
  | tod
  deriving DecidableEq, Repr

/-- § 92 Abs 3: sechs Monate bis fünf Jahre bei schwerer Dauerfolge, ein bis zehn Jahre bei Tod; sonst der Grundrahmen.
    @key p92/abs3 -/
def rahmenAbs3 (grund : Rahmen) : Folge → Rahmen
  | .keine => grund
  | .schwereDauerfolge => ⟨6, 60, 0⟩
  | .tod => ⟨12, 120, 0⟩

/-! ## § 92: Quälen oder Vernachlässigen -/

/-- Eingaben zu § 92. -/
structure Quaelerei where
  /-- Das Opfer untersteht der Fürsorge oder Obhut des Täters (Wertung). -/
  fuersorgeOderObhut : Wertung
  /-- Vollendete Lebensjahre des Opfers. -/
  alter : Nat
  /-- Das Opfer ist wegen Gebrechlichkeit, Krankheit oder einer geistigen Behinderung wehrlos (Wertung). -/
  wehrlos : Wertung
  /-- Abs 1: der Täter fügt ihm körperliche oder seelische Qualen zu (Wertung, RS0093099). -/
  qualenZugefuegt : Wertung
  /-- Abs 2: der Täter vernachlässigt seine Verpflichtung zur Fürsorge oder Obhut gröblich (Wertung). -/
  groeblichVernachlaessigt : Wertung
  /-- Abs 2: dadurch wird die Gesundheit oder die körperliche oder geistige Entwicklung beträchtlich geschädigt (Wertung). -/
  betraechtlichGeschaedigt : Wertung
  /-- Vorsatz auf die Handlung des Abs 1 oder die Pflichtverletzung des Abs 2 (RS0093116), Tatfrage. -/
  vorsatz : Option Bool
  /-- Abs 3: Folge der Tat. -/
  folge : Folge
  deriving Repr

/-- § 92 Abs 1 und 2: geschützte Person (Fürsorge oder Obhut, unter achtzehn oder wehrlos) und Quälen (Abs 1) oder
    gröbliche Vernachlässigung mit beträchtlicher Schädigung (Abs 2), mit Vorsatz.
    @key p92/abs1, p92/abs2 -/
def quaelenW (q : Quaelerei) : Wertung :=
  Wertung.und (Wertung.und q.fuersorgeOderObhut (Wertung.oder (Wertung.ofBool (minderjaehrig q.alter)) q.wehrlos))
    (Wertung.und (ausFeststellung q.vorsatz)
      (Wertung.oder q.qualenZugefuegt (Wertung.und q.groeblichVernachlaessigt q.betraechtlichGeschaedigt)))

/-- § 92: Ergebnis mit Strafrahmen (bis drei Jahre, Abs 3 bei schwerer Folge). -/
def quaelen (q : Quaelerei) : Ergebnis := ausWertung (quaelenW q) (rahmenAbs3 ⟨0, 36, 0⟩ q.folge)

/-- Musterfall: Ein Elternteil quält sein zehnjähriges Kind. -/
def muster : Quaelerei :=
  { fuersorgeOderObhut := .ja, alter := 10, wehrlos := .nein, qualenZugefuegt := .ja, groeblichVernachlaessigt := .nein,
    betraechtlichGeschaedigt := .nein, vorsatz := some true, folge := .keine }

/-- **Befund (Grenzfall 18):** Ein Siebzehnjähriger ist ohne Wehrlosigkeit geschützt, ein Achtzehnjähriger nur, wenn er
    wehrlos ist. -/
theorem quaelen_grenze_18 :
    quaelen { muster with alter := 17 } = .erfuellt ⟨0, 36, 0⟩ ∧ quaelen { muster with alter := 18 } = .nichtErfuellt ∧
    quaelen { muster with alter := 18, wehrlos := .ja } = .erfuellt ⟨0, 36, 0⟩ ∧
    quaelen { muster with alter := 18, wehrlos := .offen } = .offen := by decide

/-- **Befund (Abs 3):** Mit schwerer Dauerfolge sechs Monate bis fünf Jahre, mit Tod ein bis zehn Jahre. -/
theorem quaelen_folgen :
    quaelen { muster with folge := .schwereDauerfolge } = .erfuellt ⟨6, 60, 0⟩ ∧
    quaelen { muster with folge := .tod } = .erfuellt ⟨12, 120, 0⟩ := by decide

/-- **Befund (Abs 2):** Gröbliche Vernachlässigung genügt nur mit beträchtlicher Schädigung. -/
theorem vernachlaessigung_braucht_schaden :
    quaelen { muster with qualenZugefuegt := .nein, groeblichVernachlaessigt := .ja, betraechtlichGeschaedigt := .ja } =
      .erfuellt ⟨0, 36, 0⟩ ∧
    quaelen { muster with qualenZugefuegt := .nein, groeblichVernachlaessigt := .ja, betraechtlichGeschaedigt := .nein } =
      .nichtErfuellt := by decide

/-- **Befund (feststehend schlägt offen):** Fehlt die Fürsorge oder Obhut fest, ist § 92 nicht erfüllt, auch wenn alles
    andere offen ist. -/
theorem ohne_fuersorge_nicht (q : Quaelerei) (h : q.fuersorgeOderObhut = .nein) : quaelen q = .nichtErfuellt := by
  simp [quaelen, quaelenW, h, Wertung.und, ausWertung]

/-- Nicht-Leerheit: Vorsatz nicht festgestellt. -/
theorem quaelen_vorsatz_offen : quaelen { muster with vorsatz := none } = .offen := by decide

/-! ## § 93: Überanstrengung -/

/-- Eingaben zu § 93. -/
structure Ueberanstrengung where
  /-- Das Opfer ist vom Täter abhängig oder untersteht seiner Fürsorge oder Obhut (Wertung). -/
  abhaengigOderFuersorge : Wertung
  /-- Vollendete Lebensjahre des Opfers. -/
  alter : Nat
  /-- Das Opfer ist wegen seines Gesundheitszustandes offensichtlich schonungsbedürftig (Wertung). -/
  schonungsbeduerftig : Wertung
  /-- Der Täter überanstrengt es (Wertung: das Maß der Anstrengung ist ein unbestimmter Begriff). -/
  ueberanstrengt : Wertung
  /-- aus Bosheit oder rücksichtslos (Wertung). -/
  bosheitOderRuecksichtslos : Wertung
  /-- Dadurch, wenn auch nur fahrlässig, die Gefahr des Todes oder einer beträchtlichen Körperverletzung oder
      Gesundheitsschädigung herbeigeführt (Wertung: „beträchtlich“, RS0093187). -/
  gefahrHerbeigefuehrt : Wertung
  /-- Abs 2: Folge der Tat. -/
  folge : Folge
  deriving Repr

/-- § 93 Abs 1: bis zu zwei Jahren; Abs 2: bei einer Folge des § 92 Abs 3 dessen Strafen.
    @key p93/abs1, p93/abs2 -/
def ueberanstrengung (u : Ueberanstrengung) : Ergebnis :=
  ausWertung
    (Wertung.und (Wertung.und u.abhaengigOderFuersorge (Wertung.oder (Wertung.ofBool (minderjaehrig u.alter)) u.schonungsbeduerftig))
      (Wertung.und (Wertung.und u.ueberanstrengt u.gefahrHerbeigefuehrt) u.bosheitOderRuecksichtslos))
    (rahmenAbs3 ⟨0, 24, 0⟩ u.folge)

/-- Musterfall: Ein Lehrherr überanstrengt einen sechzehnjährigen Lehrling rücksichtslos. -/
def musterU : Ueberanstrengung :=
  { abhaengigOderFuersorge := .ja, alter := 16, schonungsbeduerftig := .nein, ueberanstrengt := .ja,
    bosheitOderRuecksichtslos := .ja, gefahrHerbeigefuehrt := .ja, folge := .keine }

/-- **Befund (Abs 2):** Bei schwerer Dauerfolge oder Tod gelten dieselben Rahmen wie in § 92 Abs 3; ohne Folge bis zwei
    Jahre statt bis drei. -/
theorem ueberanstrengung_abs2_wie_92 (f : Folge) (h : f ≠ .keine) : rahmenAbs3 ⟨0, 24, 0⟩ f = rahmenAbs3 ⟨0, 36, 0⟩ f := by
  cases f <;> simp_all [rahmenAbs3]

/-- Nicht-Leerheit: Überanstrengung erfüllt, mit Folge, ohne Gefahr nicht, mit offenem Beweggrund offen. -/
theorem beispiel_ueberanstrengung :
    ueberanstrengung musterU = .erfuellt ⟨0, 24, 0⟩ ∧
    ueberanstrengung { musterU with folge := .tod } = .erfuellt ⟨12, 120, 0⟩ ∧
    ueberanstrengung { musterU with gefahrHerbeigefuehrt := .nein } = .nichtErfuellt ∧
    ueberanstrengung { musterU with ueberanstrengt := .offen } = .offen ∧
    ueberanstrengung { musterU with ueberanstrengt := .nein, gefahrHerbeigefuehrt := .offen } = .nichtErfuellt ∧
    ueberanstrengung { musterU with bosheitOderRuecksichtslos := .offen } = .offen ∧
    ueberanstrengung { musterU with alter := 18 } = .nichtErfuellt := by decide

end AustrianLawLean.StGB.Quaelen
