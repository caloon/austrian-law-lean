import AustrianLawLean.StGB.Ehre

/-!
# Unterlassung der Verhinderung einer mit Strafe bedrohten Handlung und Volltrunkenheit (§§ 286, 287 StGB)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (abgerufen am 15. 12. 2026), CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 286 (`NOR12029835`), § 287 (`NOR40173728`).
Strafrahmen und Ergebnistyp sind bewusst schmal und lokal gehalten (der Strafrahmen kommt aus `StGB.Ehre`); die allgemeinen Bausteine anderer Pakete (Zurechnungsfähigkeit § 11, Unterlassen § 2) werden nur im Text genannt.

Zitate:
* **§ 286 StGB:** „Wer es mit dem Vorsatz, daß vorsätzlich eine mit Strafe bedrohte Handlung begangen werde, unterläßt, ihre unmittelbar bevorstehende oder schon begonnene Ausführung zu verhindern oder in den Fällen, in denen eine Benachrichtigung die Verhinderung ermöglicht, der Behörde (§ 151 Abs. 3) oder dem Bedrohten mitzuteilen, ist, wenn die strafbare Handlung zumindest versucht worden und mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. Die Strafe darf jedoch nach Art und Maß nicht strenger sein, als sie das Gesetz für die nicht verhinderte Tat androht.“ […] „Der Täter ist nach Abs. 1 nicht zu bestrafen, wenn er“ […] „die Verhinderung oder Benachrichtigung nicht leicht und ohne sich oder einen Angehörigen der Gefahr eines beträchtlichen Nachteils auszusetzen, bewirken konnte,“ […] „von der mit Strafe bedrohten Handlung ausschließlich durch eine Mitteilung Kenntnis erhalten hat, die ihm in seiner Eigenschaft als Seelsorger anvertraut worden ist oder“ […] „durch die Verhinderung oder Benachrichtigung eine andere rechtlich anerkannte Verschwiegenheitspflicht verletzen würde und die aus der Verletzung dieser Pflicht drohenden Folgen schwerer gewogen hätten als die nachteiligen Folgen aus der Unterlassung der Verhinderung oder Bekanntmachung.“
* **§ 287 StGB:** „Wer sich, wenn auch nur fahrlässig, durch den Genuß von Alkohol oder den Gebrauch eines anderen berauschenden Mittels in einen die Zurechnungsfähigkeit ausschließenden Rausch versetzt, ist, wenn er im Rausch eine Handlung begeht, die ihm außer diesem Zustand als Verbrechen oder Vergehen zugerechnet würde, mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. Die Strafe darf jedoch nach Art und Maß nicht strenger sein, als sie das Gesetz für die im Rausch begangene Tat androht.“ […] „Der Täter ist nur auf Verlangen oder mit Ermächtigung zu verfolgen, wenn die im Rausch begangene mit Strafe bedrohte Handlung nur auf Verlangen, auf Antrag oder mit Ermächtigung zu verfolgen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 286 (24 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 287 (76, nur zehn). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0125243 (Nichtigkeitsgrund der Strafbefugnis, Verfahrensrecht), RS0125611 (Anklageumfang bei Diebstahl und § 286), RS0095688 (Wesen des Delikts als sachliche Begünstigung, Charakterisierung ohne Rechenregel), RS0112533 (zivilrechtliche Haftung nach § 1295 und § 1301 ABGB), RS0086945 (zum FinStrG), RS0089704 (Dreifragenschema der Geschworenen, Verfahrensrecht), RS0091492 (gleiche schädliche Neigung, Strafzumessung), RS0089931 (Indizien der Volltrunkenheit im Einzelnen, Beweiswürdigung).
* **§ 286, OGH RS0120218** (`ECLI:AT:OGH0002:2005:RS0120218`, 2024-04-23): »Eine mit gerichtlicher Strafe bedrohte Handlung liegt nur dann vor, wenn sowohl der objektive als auch der subjektive Tatbestand erfüllt sind.« Im Modell die Wertung `strafbareHandlung`.
* **§ 286, OGH RS0113959** (`ECLI:AT:OGH0002:2000:RS0113959`, 2022-06-02): »Ungeschriebenes Tatbestandsmerkmal ist allerdings, dass dem Handlungspflichtigen die Vornahme der gebotenen Handlung im Einzelfall physisch-real möglich war.« Im Modell die Wertung `physischRealMoeglich`. Nach demselben Rechtssatz fällt es dem Handlungspflichtigen in der Regel nicht zur Last, wenn die objektiv geeignete Verhinderungshandlung ihr Ziel verfehlt.
* **§ 286, OGH RS0089536** (`ECLI:AT:OGH0002:1989:RS0089536`, 2000-08-10): »Das Vergehen nach § 286 StGB ist ein echtes Unterlassungsdelikt, dessen Tatbestandsverwirklichung auch erfordert, daß im Einzelfall dem Handlungspflichtigen das gebotene Verhalten physisch - real möglich war.«
* **§ 286, OGH RS0095756** (`ECLI:AT:OGH0002:1978:RS0095756`, 2019-05-29): »Die innere Tatseite beim Tatbestand des § 286 Abs 1 StGB erschöpft sich in der vorsätzlichen Nichtverhinderung der unmittelbar bevorstehenden oder schon begonnenen Ausführung einer mit Strafe bedrohten Vorsatztat; Begünstigungsabsicht ist hiebei nicht erforderlich.« Im Modell kein Merkmal der Begünstigungsabsicht.
* **§ 286, OGH RS0095765** (`ECLI:AT:OGH0002:1976:RS0095765`, 2014-08-28): »Ob ein Täter die begonnene Ausführung einer Straftat eines anderen leicht verhindern konnte, richtet sich nicht nach dem subjektiven Empfinden dieses Täters, sondern lediglich darnach, ob ihm objektiv die leichte Möglichkeit zur Verhinderung der Straftat gegeben war.« Im Modell die Wertung `abs2Z1`, die objektiv zu bewerten ist.
* **§ 287, OGH RS0095966** (`ECLI:AT:OGH0002:1979:RS0095966`, 2023-06-27): »Zur Strafbarkeit genügt unbewußte Fahrlässigkeit beim Versetzen in einen Rauschzustand.« Das Modell verlangt vom Versetzen in den Rausch keinen Vorsatz.
* **§ 287, OGH RS0095809** (`ECLI:AT:OGH0002:1981:RS0095809`, 2022-02-08): »§ 287 StGB erfordert einen Zustand, der ausschließlich oder überwiegend auf Alkohol oder andere berauschende Mittel zurückzuführen ist.« Im Modell die Wertung `ueberwiegendBerauschung`.
* **§ 287, OGH RS0095936** (`ECLI:AT:OGH0002:1975:RS0095936`, 2025-07-01): »Alle in demselben Rauschzustand verübten strafbaren Handlungen begründen nur ein Vergehen nach dem § 287 StGB, denn die mehreren "Grunddelikte" haben hier keine andere Bedeutung als eine Verstärkung der objektiven Bedingung für die Strafbarkeit der Berauschung schlechthin.« Im Modell `anzahlVergehen`.
* **§ 287, OGH RS0089898** (`ECLI:AT:OGH0002:1980:RS0089898`, 2026-02-11): »Nach gesicherten forensischen Erfahrungen kann überhaupt erst eine Blutalkoholkonzentration von drei Promille oder darüber - nur in besonderen Fällen schon ein Blutalkoholwert ab 2,5 Promille - eine volle Berauschung indizieren.« Im Modell `Indiz`.
* **§ 287, OGH RS0089826** (`ECLI:AT:OGH0002:1977:RS0089826`, 2026-02-11): »Es gibt keinen allgemeinen Erfahrungssatz, daß jeder Mensch bei einer Blutalkoholkonzentration von über drei Promille zurechnungsunfähig ist. Es kommt vielmehr auf die Umstände des Einzelfalls an.« Das Indiz ersetzt die Wertung `rauschSchliesstZurechnungsfaehigkeitAus` nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 286 Abs 1: „mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht“ nennt weder Höchst- noch Mindeststrafe; das Modell nimmt die Obergrenze des Strafrahmens der nicht verhinderten Tat (Annahme).
* § 286 Abs 1: „unterläßt, ihre … Ausführung zu verhindern oder … mitzuteilen“: Das Modell fasst beide Unterlassungen in einer Wertung zusammen (die Benachrichtigung zählt nur, wo sie die Verhinderung ermöglicht).
* § 287 Abs 2 sagt, wann die Verfolgung eine Voraussetzung braucht, nicht, dass sie sonst ohne Voraussetzung möglich ist; das Modell gibt für den Gegenfall keine Aussage („nicht von Abs 2 bestimmt“).

## Befunde

* **Unterlassung der Verhinderung (`unterlassen_rahmen_grenzen`, `unterlassen_schwelle`, `unterlassen_abs2`):** Rahmen bis zwei Jahre; die Schwelle „ein Jahr übersteigend“ ist beidseitig geprüft (zwölf Monate genügen nicht, dreizehn schon). Die drei Ausschlussgründe des Abs 2 heben die Strafbarkeit auf, jeder für sich.
* **Deckel (`unterlassen_deckel`):** Die Strafe darf nicht strenger sein als die der nicht verhinderten Tat; genau gleich ist zulässig, ein Monat mehr nicht.
* **Volltrunkenheit (`rausch_tatbestand`, `rausch_anzahl_vergehen`, `rausch_indiz_grenzen`):** Ein Rausch, der die Zurechnungsfähigkeit ausschließt, und eine Rauschtat, die außerdem als Verbrechen oder Vergehen zurechenbar wäre; mehrere Taten im selben Rausch sind ein Vergehen; das Indiz der Blutalkoholkonzentration ist ab 2,5 (besondere Fälle) und ab 3,0 Promille gegeben.
* **Verfolgung (`rausch_verfolgung`):** Ist die Rauschtat nur auf Verlangen, Antrag oder Ermächtigung zu verfolgen, gilt das auch für § 287; im Gegenfall sagt Abs 2 nichts; bleibt die Frage offen, bleibt auch das offen.

**Annahmen:**
* Alle Tatbestandsmerkmale sind Wertungen mit der Voreinstellung offen; die Entscheidung nennt der Aufrufer dort, wo der Leser das Ergebnis liest.
* Die Blutalkoholkonzentration ist in Zehntelpromille angegeben (30 sind 3,0 Promille); sie ist ein Indiz, kein Tatbestandsmerkmal.
* Ein feststehender Ausschlussgrund schlägt einen offenen Tatbestand.

## Nicht modelliert

* Die Zurechnungsfähigkeit selbst (§ 11), das Unterlassen im Allgemeinen (§ 2), die Pflichten von Seelsorgern und Berufsgeheimnisträgern im Einzelnen (Wertungen).
* Die Beweiswürdigung der Volltrunkenheit (Indizien im Einzelnen), das Dreifragenschema der Geschworenen, Konkurrenzen, Strafzumessung und Tagessatzhöhe.
* Die Art der Strafe beim Deckel (nur das Maß der Freiheitsstrafe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 286, 287 StGB (Unterlassung der Verhinderung, Volltrunkenheit); Strafdeckel, Indizwerte 25 und 30 Zehntelpromille, Verfolgungsformen | `unterlassen_deckel`, `rausch_indiz_grenzen`, `rausch_anzahl_vergehen`, `rausch_verfolgung`

namespace AustrianLawLean.StGB.UnterlassungVerhinderung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung eines Tatbestands dieses Moduls. „Tatbestand nicht erfüllt“ ist nie „straflos“: Rechtswidrigkeit, Schuld und Strafzumessung sind nicht geprüft. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt; die Strafdrohung ist dieser Rahmen. -/
  | tatbestandErfuellt (rahmen : Strafrahmen)
  /-- Der Täter ist nach dem Gesetz nicht zu bestrafen. -/
  | nichtZuBestrafen
  /-- Nicht entschieden: mindestens eine Wertung ist offen. Weder strafbar noch straflos. -/
  | offen
  deriving DecidableEq, Repr

/-- Gemeinsame Auswertung: Tatbestand `tb`, Rahmen und ein Grund, nicht zu bestrafen. Kein Tatbestand ist feststehend; ein feststehender Ausschluss schlägt einen offenen Tatbestand. -/
def auswerten (tb : Wertung) (r : Strafrahmen) (ausschluss : Wertung) : Ergebnis :=
  match tb, ausschluss with
  | .nein, _ => .keinTatbestand
  | _, .ja => .nichtZuBestrafen
  | .ja, .nein => .tatbestandErfuellt r
  | _, _ => .offen

/-! ### § 286: Unterlassung der Verhinderung einer mit Strafe bedrohten Handlung -/

/-- § 286 Abs 1 Satz 1: bis zu zwei Jahren. -/
def rahmen286 : Strafrahmen := ⟨0, 24, none⟩

/-- Die Schwelle des Abs 1: Die Tat ist mit einer ein Jahr (zwölf Monate) übersteigenden Freiheitsstrafe bedroht (Obergrenze des Strafrahmens, Annahme). -/
def uebersteigtEinJahr (hoechststrafeMonate : Nat) : Bool := decide (12 < hoechststrafeMonate)

/-- Abs 1 Satz 2: Die Strafe darf nach Maß nicht strenger sein als die für die nicht verhinderte Tat (Obergrenze `tatHoechst` in Monaten); der Rahmen des Ergebnisses hat daher als Obergrenze das kleinere von 24 Monaten (Satz 1) und `tatHoechst`.
    @key p286/abs1/satz2 -/
def rahmen286Gedeckelt (tatHoechst : Nat) : Strafrahmen := ⟨0, min 24 tatHoechst, none⟩

/-- Ist eine Freiheitsstrafe von `m` Monaten zulässig (Satz 1 und Deckel des Satzes 2)? -/
def strafeZulaessig (tatHoechst m : Nat) : Bool := (rahmen286Gedeckelt tatHoechst).zulaessig m

/-- Die Unterlassung der Verhinderung.
    @key p286/abs1/satz1, p286/abs2 -/
structure Unterlassen where
  /-- Obergrenze des Strafrahmens der nicht verhinderten Tat in Monaten (Tatsache). -/
  tatHoechststrafeMonate : Nat
  /-- Vorsatz, dass vorsätzlich eine mit Strafe bedrohte Handlung begangen werde (keine Begünstigungsabsicht nötig, RS0095756)? -/
  vorsatzVorsatztat : Wertung := .offen
  /-- Ist die Handlung mit gerichtlicher Strafe bedroht (objektiver und subjektiver Tatbestand, RS0120218)? -/
  strafbareHandlung : Wertung := .offen
  /-- Unterlässt der Täter es, die unmittelbar bevorstehende oder schon begonnene Ausführung zu verhindern oder (wo das die Verhinderung ermöglicht) der Behörde oder dem Bedrohten mitzuteilen? -/
  unterlassen : Wertung := .offen
  /-- War ihm das physisch-real möglich (ungeschriebenes Merkmal, RS0113959, RS0089536)? -/
  physischRealMoeglich : Wertung := .offen
  /-- Wurde die strafbare Handlung zumindest versucht? -/
  zumindestVersucht : Wertung := .offen
  /-- Abs 2 Z 1: Konnte er die Verhinderung oder Benachrichtigung nicht leicht und ohne sich oder einen Angehörigen der Gefahr eines beträchtlichen Nachteils auszusetzen bewirken (objektiv, RS0095765)? -/
  abs2Z1 : Wertung := .offen
  /-- Abs 2 Z 2: Hat er von der Handlung ausschließlich durch eine Mitteilung Kenntnis erhalten, die ihm als Seelsorger anvertraut worden ist? -/
  abs2Z2 : Wertung := .offen
  /-- Abs 2 Z 3: Würde er durch die Verhinderung oder Benachrichtigung eine andere rechtlich anerkannte Verschwiegenheitspflicht verletzen, und hätten die aus der Verletzung drohenden Folgen schwerer gewogen als die nachteiligen Folgen der Unterlassung? -/
  abs2Z3 : Wertung := .offen

/-- Der Tatbestand des Abs 1 Satz 1: Vorsatz, Unterlassen, Möglichkeit, Versuch, und die Schwelle „ein Jahr übersteigend“.
    @key p286/abs1/satz1 -/
def Unterlassen.tatbestand (u : Unterlassen) : Wertung :=
  und (und u.vorsatzVorsatztat u.strafbareHandlung)
    (und (und u.unterlassen u.physischRealMoeglich) (und u.zumindestVersucht (ofBool (uebersteigtEinJahr u.tatHoechststrafeMonate))))

/-- Die Ausschlussgründe des Abs 2: jeder für sich.
    @key p286/abs2 -/
def Unterlassen.ausschluss (u : Unterlassen) : Wertung :=
  oder u.abs2Z1 (oder u.abs2Z2 u.abs2Z3)

/-- Prüfung des § 286 mit dem Deckel des Satzes 2 im Rahmen.
    @key p286/abs1/satz1, p286/abs1/satz2, p286/abs2 -/
def Unterlassen.beurteile (u : Unterlassen) : Ergebnis :=
  auswerten u.tatbestand (rahmen286Gedeckelt u.tatHoechststrafeMonate) u.ausschluss

/-- Beispiel: Tat mit der Obergrenze `m` Monate, alle Merkmale bejaht, alle Ausschlussgründe verneint. -/
def musterUnterlassen (m : Nat) : Unterlassen :=
  { tatHoechststrafeMonate := m, vorsatzVorsatztat := .ja, strafbareHandlung := .ja, unterlassen := .ja, physischRealMoeglich := .ja,
    zumindestVersucht := .ja, abs2Z1 := .nein, abs2Z2 := .nein, abs2Z3 := .nein }

/-- **Satz (Rahmen beidseitig):** Bis 24 Monate, ein Monat mehr nicht; keine Geldstrafe. -/
theorem unterlassen_rahmen_grenzen :
    rahmen286.zulaessig 24 = true ∧ rahmen286.zulaessig 25 = false ∧ rahmen286.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Schwelle beidseitig):** Zwölf Monate übersteigen ein Jahr nicht, dreizehn schon; entsprechend das Ergebnis. -/
theorem unterlassen_schwelle :
    uebersteigtEinJahr 12 = false ∧ uebersteigtEinJahr 13 = true ∧
    (musterUnterlassen 12).beurteile = .keinTatbestand ∧ (musterUnterlassen 13).beurteile = .tatbestandErfuellt (rahmen286Gedeckelt 13) := by
  decide

/-- **Satz (Deckel, beidseitig):** Für eine Tat mit Obergrenze 18 Monate sind 18 Monate zulässig, 19 nicht; für eine schwere Tat gilt die Grenze von 24 Monaten. -/
theorem unterlassen_deckel :
    strafeZulaessig 18 18 = true ∧ strafeZulaessig 18 19 = false ∧
    strafeZulaessig 60 24 = true ∧ strafeZulaessig 60 25 = false := by
  decide

/-- **Satz (Ausschlussgründe, Abs 2):** Jede der drei Ziffern hebt die Strafbarkeit auf; sind alle verneint, bleibt es bei der Strafbarkeit; ist eine offen, bleibt das Ergebnis offen. -/
theorem unterlassen_abs2 :
    { musterUnterlassen 13 with abs2Z1 := .ja }.beurteile = .nichtZuBestrafen ∧
    { musterUnterlassen 13 with abs2Z2 := .ja }.beurteile = .nichtZuBestrafen ∧
    { musterUnterlassen 13 with abs2Z3 := .ja }.beurteile = .nichtZuBestrafen ∧
    (musterUnterlassen 13).beurteile = .tatbestandErfuellt (rahmen286Gedeckelt 13) ∧
    { musterUnterlassen 13 with abs2Z3 := .offen }.beurteile = .offen := by
  decide

/-- **Satz (Unmöglichkeit, RS0113959):** War die Verhinderung physisch-real nicht möglich (Nein), ist der Tatbestand nicht erfüllt; ohne Versuch der Tat ebenso. -/
theorem unterlassen_unmoeglich :
    { musterUnterlassen 13 with physischRealMoeglich := .nein }.beurteile = .keinTatbestand ∧
    { musterUnterlassen 13 with zumindestVersucht := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem unterlassen_offen_nie_straflos :
    ({ tatHoechststrafeMonate := 13 } : Unterlassen).beurteile = .offen := by
  decide

/-! ### § 287: Begehung einer mit Strafe bedrohten Handlung im Zustand voller Berauschung -/

/-- § 287 Abs 1 Satz 1: bis zu drei Jahren. -/
def rahmen287 : Strafrahmen := ⟨0, 36, none⟩

/-- Das Indiz der Blutalkoholkonzentration (RS0089898): erst ab drei Promille, nur in besonderen Fällen ab 2,5 Promille. -/
inductive Indiz where
  /-- Unter 2,5 Promille: kein Indiz für volle Berauschung. -/
  | keinIndiz
  /-- Ab 2,5 bis unter 3 Promille: nur in besonderen Fällen. -/
  | nurInBesonderenFaellen
  /-- Ab 3 Promille: indiziert volle Berauschung (kein Erfahrungssatz, RS0089826). -/
  | indiziert
  deriving DecidableEq, Repr

/-- Das Indiz zu einer Blutalkoholkonzentration in Zehntelpromille (30 sind 3,0 Promille). -/
def indiz (zehntelPromille : Nat) : Indiz :=
  if 30 ≤ zehntelPromille then .indiziert
  else if 25 ≤ zehntelPromille then .nurInBesonderenFaellen
  else .keinIndiz

/-- Wie viele Vergehen nach § 287 bilden `n` in demselben Rausch begangene strafbare Handlungen? Höchstens eines (RS0095936). -/
def anzahlVergehen (taten : Nat) : Nat := min taten 1

/-- Die Verfolgungsvoraussetzung nach Abs 2. -/
inductive Verfolgung where
  /-- Nur auf Verlangen, Antrag oder mit Ermächtigung zu verfolgen. -/
  | aufVerlangenAntragOderErmaechtigung
  /-- Abs 2 bestimmt nichts (die Rauschtat ist nicht nur auf Verlangen, Antrag oder Ermächtigung zu verfolgen). -/
  | nichtVonAbs2Bestimmt
  /-- Nicht entschieden: Es ist offen, ob die Rauschtat solche Voraussetzungen hat. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 2: Ist die Rauschtat nur auf Verlangen, Antrag oder mit Ermächtigung zu verfolgen (`ja`), gilt das auch für § 287; sonst bestimmt Abs 2 nichts.
    @key p287/abs2 -/
def verfolgung (rauschtatNurAufVerlangen : Wertung) : Verfolgung :=
  match rauschtatNurAufVerlangen with
  | .ja => .aufVerlangenAntragOderErmaechtigung
  | .nein => .nichtVonAbs2Bestimmt
  | .offen => .offen

/-- Die Volltrunkenheit.
    @key p287/abs1/satz1, p287/abs1/satz2, p287/abs2 -/
structure Volltrunkenheit where
  /-- Obergrenze des Strafrahmens der im Rausch begangenen Tat in Monaten (Tatsache; für den Deckel des Satzes 2). -/
  rauschtatHoechststrafeMonate : Nat
  /-- Versetzt sich der Täter, wenn auch nur fahrlässig (auch unbewusst, RS0095966), durch Alkohol oder ein anderes berauschendes Mittel in einen Rausch? -/
  versetztSichInRausch : Wertung := .offen
  /-- Ist der Zustand ausschließlich oder überwiegend auf Alkohol oder andere berauschende Mittel zurückzuführen (RS0095809)? -/
  ueberwiegendBerauschung : Wertung := .offen
  /-- Schließt der Rausch die Zurechnungsfähigkeit aus (die Blutalkoholkonzentration ist nur ein Indiz, RS0089826)? -/
  rauschSchliesstZurechnungsfaehigkeitAus : Wertung := .offen
  /-- Begeht er im Rausch eine Handlung, die ihm außer diesem Zustand als Verbrechen oder Vergehen zugerechnet würde? -/
  rauschtatVerbrechenOderVergehen : Wertung := .offen

/-- Der Tatbestand des Abs 1 Satz 1.
    @key p287/abs1/satz1 -/
def Volltrunkenheit.tatbestand (v : Volltrunkenheit) : Wertung :=
  und (und v.versetztSichInRausch v.ueberwiegendBerauschung)
    (und v.rauschSchliesstZurechnungsfaehigkeitAus v.rauschtatVerbrechenOderVergehen)

/-- Abs 1 Satz 2: Die Strafe darf nach Maß nicht strenger sein als die für die im Rausch begangene Tat (Obergrenze `tatHoechst`). Der Rahmen des Ergebnisses hat als Obergrenze das kleinere von 36 Monaten (Satz 1) und `tatHoechst`.
    @key p287/abs1/satz2 -/
def rahmen287Gedeckelt (tatHoechst : Nat) : Strafrahmen := ⟨0, min 36 tatHoechst, none⟩

/-- Ist eine Freiheitsstrafe von `m` Monaten zulässig (Satz 1 und Deckel des Satzes 2)?
    @key p287/abs1/satz2 -/
def rauschStrafeZulaessig (tatHoechst m : Nat) : Bool := (rahmen287Gedeckelt tatHoechst).zulaessig m

/-- Prüfung des § 287 mit dem Deckel des Satzes 2 im Rahmen.
    @key p287/abs1/satz1, p287/abs1/satz2 -/
def Volltrunkenheit.beurteile (v : Volltrunkenheit) : Ergebnis :=
  auswerten v.tatbestand (rahmen287Gedeckelt v.rauschtatHoechststrafeMonate) .nein

/-- Beispiel: alle Merkmale bejaht. -/
def musterRausch : Volltrunkenheit :=
  { rauschtatHoechststrafeMonate := 12, versetztSichInRausch := .ja, ueberwiegendBerauschung := .ja,
    rauschSchliesstZurechnungsfaehigkeitAus := .ja, rauschtatVerbrechenOderVergehen := .ja }

/-- **Satz (Rahmen und Deckel beidseitig):** Bis 36 Monate; die Strafe der Rauschtat bleibt Obergrenze: Bei zwölf Monaten Rauschtat sind zwölf zulässig, dreizehn nicht; bei schwerer Rauschtat gelten 36, nicht 37. -/
theorem rausch_rahmen_grenzen :
    rahmen287.zulaessig 36 = true ∧ rahmen287.zulaessig 37 = false ∧
    rauschStrafeZulaessig 12 12 = true ∧ rauschStrafeZulaessig 12 13 = false ∧
    rauschStrafeZulaessig 120 36 = true ∧ rauschStrafeZulaessig 120 37 = false := by
  decide

/-- **Satz (Tatbestand):** Alle vier Merkmale sind nötig: Ohne Ausschluss der Zurechnungsfähigkeit, ohne überwiegende Berauschung, ohne Rauschtat oder ohne Versetzen in den Rausch (jeweils Nein) ist § 287 nicht erfüllt. -/
theorem rausch_tatbestand :
    musterRausch.beurteile = .tatbestandErfuellt (rahmen287Gedeckelt 12) ∧
    { musterRausch with rauschSchliesstZurechnungsfaehigkeitAus := .nein }.beurteile = .keinTatbestand ∧
    { musterRausch with ueberwiegendBerauschung := .nein }.beurteile = .keinTatbestand ∧
    { musterRausch with rauschtatVerbrechenOderVergehen := .nein }.beurteile = .keinTatbestand ∧
    { musterRausch with versetztSichInRausch := .nein }.beurteile = .keinTatbestand ∧
    { musterRausch with rauschSchliesstZurechnungsfaehigkeitAus := .offen }.beurteile = .offen := by
  decide

/-- **Satz (ein Vergehen, RS0095936):** Mehrere Taten im selben Rausch ergeben ein Vergehen; keine Tat kein Vergehen. -/
theorem rausch_anzahl_vergehen :
    anzahlVergehen 0 = 0 ∧ anzahlVergehen 1 = 1 ∧ anzahlVergehen 2 = 1 ∧ anzahlVergehen 10 = 1 := by
  decide

/-- **Satz (Indiz, beidseitig):** Unter 2,5 Promille (24 Zehntel) kein Indiz, ab 2,5 (25) nur in besonderen Fällen, ab 3,0 (30) indiziert; 29 noch nicht. -/
theorem rausch_indiz_grenzen :
    indiz 24 = .keinIndiz ∧ indiz 25 = .nurInBesonderenFaellen ∧ indiz 29 = .nurInBesonderenFaellen ∧
    indiz 30 = .indiziert ∧ indiz 0 = .keinIndiz := by
  decide

/-- **Satz (Verfolgung, Abs 2):** Nur wenn die Rauschtat auf Verlangen, Antrag oder Ermächtigung zu verfolgen ist, gilt das auch für § 287; im Gegenfall bestimmt Abs 2 nichts, bei offener Frage bleibt es offen. -/
theorem rausch_verfolgung :
    verfolgung .ja = .aufVerlangenAntragOderErmaechtigung ∧ verfolgung .nein = .nichtVonAbs2Bestimmt ∧
    verfolgung .offen = .offen := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem rausch_offen_nie_straflos :
    ({ rauschtatHoechststrafeMonate := 12 } : Volltrunkenheit).beurteile = .offen := by
  decide

/-- **Satz (weitere Fälle):** Fehlt der Vorsatz bezüglich der Vorsatztat (Nein), ist § 286 nicht erfüllt, auch wenn die übrigen Merkmale bejaht sind. -/
theorem unterlassungVerhinderung_weitere_faelle :
    { musterUnterlassen 13 with vorsatzVorsatztat := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Deckel im Ergebnis, § 286):** Bei einer Tat mit Obergrenze 13 Monate ist das Höchstmaß im Ergebnis 13, bei 24 Monaten 24, und bei einer schweren Tat (60 Monate) bleibt es bei 24 (Satz 1). -/
theorem unterlassen_deckel_im_ergebnis :
    (musterUnterlassen 13).beurteile = .tatbestandErfuellt ⟨0, 13, none⟩ ∧
    (musterUnterlassen 24).beurteile = .tatbestandErfuellt ⟨0, 24, none⟩ ∧
    (musterUnterlassen 60).beurteile = .tatbestandErfuellt ⟨0, 24, none⟩ := by
  decide

/-- **Satz (Deckel im Ergebnis, § 287):** Bei einer Rauschtat mit Obergrenze 12 Monate ist das Höchstmaß im Ergebnis 12, bei 36 Monaten 36, und bei einer schweren Rauschtat (120 Monate) bleibt es bei 36 (Satz 1). -/
theorem rausch_deckel_im_ergebnis :
    musterRausch.beurteile = .tatbestandErfuellt ⟨0, 12, none⟩ ∧
    { musterRausch with rauschtatHoechststrafeMonate := 36 }.beurteile = .tatbestandErfuellt ⟨0, 36, none⟩ ∧
    { musterRausch with rauschtatHoechststrafeMonate := 120 }.beurteile = .tatbestandErfuellt ⟨0, 36, none⟩ := by
  decide

/-- **Satz (Untergrenzen):** Die Untergrenze jedes Rahmens dieses Moduls gehört zum Rahmen; liegt sie über null, fällt der Monat darunter heraus. -/
theorem unterlassungVerhinderung_untergrenzen :
    rahmen286.zulaessig 0 = true ∧
    rahmen287.zulaessig 0 = true := by
  decide

end AustrianLawLean.StGB.UnterlassungVerhinderung
