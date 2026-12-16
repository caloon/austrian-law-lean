import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Vorwurf einer abgetanen Handlung und öffentliche Beleidigung von Behörden (§§ 113, 116 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 113 (`NOR12029656`), § 116 (`NOR12029659`).

Dieses Modul ergänzt `StGB.Ehre` (§§ 111, 115). § 113 stellt unter Strafe, einem anderen eine schon abgetane gerichtlich strafbare Handlung (wahrnehmbar für einen Dritten) vorzuwerfen. § 116 dehnt den Ehrenschutz der §§ 111 und 115 auf
Nationalrat, Bundesrat, Bundesversammlung, Landtage, das Bundesheer, selbständige Abteilungen des Bundesheeres und Behörden aus, wenn die Handlung öffentlich begangen wird. Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung
`offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden.
Die Rahmen des § 116 sind die der §§ 111 und 115 aus `StGB.Ehre`; sie werden nicht neu definiert.

Zitate:
* **§ 113 StGB:** „Wer einem anderen in einer für einen Dritten wahrnehmbaren Weise eine strafbare Handlung vorwirft, für die die Strafe schon vollzogen oder wenn auch nur bedingt nachgesehen oder nachgelassen oder für die der Ausspruch der Strafe vorläufig aufgeschoben worden ist, ist mit Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen.“
* **§ 116 StGB:** „Handlungen nach dem § 111 oder dem § 115 sind auch strafbar, wenn sie gegen den Nationalrat, den Bundesrat, die Bundesversammlung oder einen Landtag, gegen das Bundesheer, eine selbständige Abteilung des Bundesheeres oder gegen eine Behörde gerichtet sind und öffentlich begangen werden. Die Bestimmungen der §§ 111 Abs. 3, 112 und 114 gelten auch für solche strafbare Handlungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 113 (6 Treffer, 6 gelesen), § 116 (4 Treffer, 4 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 113, OGH RS0130181** (`ECLI:AT:OGH0002:2015:RS0130181`, 15Os16/15i; 2015-07-22): »§ 113 StGB pönalisiert nur wahre Vorwürfe; unwahre verwirklichen hingegen (bloß) § 111 StGB.« Das trägt das Merkmal `wahrerVorwurf`: Ein unwahrer Vorwurf erfüllt § 113 nicht, sondern (bloß) § 111; das Modell gibt dann `keinTatbestand` und sagt nichts über § 111.
* **§ 113, OGH RS0130182** (`ECLI:AT:OGH0002:2015:RS0130182`, 15Os16/15i; 2015-07-22): »Der Vergehenstatbestand nach § 113 StGB setzt den Vorwurf einer gerichtlich strafbaren Handlung voraus und ist daher nicht bereits bei einer bloßen Erwähnung, sondern erst einem tadelnden Vorhalt derselben verwirklicht.« Das trägt das Merkmal `tadelnderVorhalt`: Eine bloße Erwähnung genügt nicht.
* **§ 113, OGH RS0114460** (`ECLI:AT:OGH0002:2000:RS0114460`, 6Ob109/00y; 6Ob83/04f; 15Os16/15i; 2015-07-22): »Auch bei einem Vorwurf einer schon abgetanen gerichtlich strafbaren Handlung nach § 113 StGB ist eine Interessenabwägung nach Art 10 MRK vorzunehmen. (EGMR 28.8.1992, Nr. 46/1991/298/369 im Fall Schwabe gegen Österreich)« Interessenabwägung nach Art 10 MRK: ein Rechtfertigungsgrund, nicht modelliert (siehe Nicht modelliert).
* **§ 113, OGH RS0093330** (`ECLI:AT:OGH0002:1991:RS0093330`, 14Os26/91; 1991-04-09): »Auch der bloße Vorwurf einer verbüßten (gerichtlichen) Strafe ohne Konkretisierung des zugrundeliegenden strafbaren Verhaltens kann als Tathandlung im Sinn des § 113 StGB in Frage kommen. Da jede gerichtliche Strafhaft begriffsnotwendig eine strafgerichtliche Verurteilung voraussetzt, die wiederum ohne Nachweis der Begehung einer (gerichtlich) strafbaren Handlung nicht vorstellbar ist, entspricht der denknotwendig auch die Behauptung der Begehung einer gerichtlichen Straftat implizierende Vorwurf der verbüßten Strafhaft - sofern er in einer für einen Dritten wahrnehmbaren Weise vorgebracht wurde - dem im § 113 StGB unter Strafdrohung gestellten Verhalten.« Der Vorwurf der verbüßten Strafhaft ohne Konkretisierung kann genügen; das Modell lässt das als Wertung `vorwurfEinerStraftat` des Aufrufers.
* **§ 113, OGH RS0093322** (`ECLI:AT:OGH0002:1990:RS0093322`, 13Os32/90 (13Os33/90); 1990-06-07): »Verletzung des § 111 StGB infolge Feststellungsmangels betreffend einen angebotenen Beweis des guten Glaubens.« Betrifft § 111 (Feststellungsmangel zum guten Glauben), nicht § 113; nicht modelliert.
* **§ 113, OGH RS0093310** (`ECLI:AT:OGH0002:1988:RS0093310`, 15Os38/88 (15Os39/88); 1988-11-29): »Ein Vorwurf im Sinne des § 113 StGB, der in einer für einen Dritten wahrnehmbaren Weise geäußert wird, erfüllt den Tatbestand dieses Vergehens auch dann, wenn er weder gegenüber dem Beleidigten selbst noch in seiner Anwesenheit erhoben wird.« Das trägt, dass der Vorwurf weder dem Beleidigten gegenüber noch in dessen Anwesenheit erhoben werden muss; es kommt nur auf die Wahrnehmbarkeit für einen Dritten an (Feld `fuerDrittenWahrnehmbar`).
* **§ 116, OGH RS0093435** (`ECLI:AT:OGH0002:1977:RS0093435`, 12Os17/77; 12Os9/81; 1981-03-26): »Der Erweiterung des grundsätzlich nur physischen Einzelpersonen zukommenden strafrechtlichen Ehrenschutzes auf die im § 116 StGB bezeichneten Schutzobjekte, welche eine Befassung mit staatlichen Aufgaben gemeinsam ist, liegt ein besonderes öffentliches Interesse zugrunde, ehrverletzende Angriffe auf Staatsorgane hintanzuhalten. Da aber das Offizierskorps des Österreichischen Bundesheeres in seiner Gesamtheit als solches - sozusagen als Berufsstand - nicht mit staatlichen Agenden betraut ist, fällt es auch nicht in den durch diesen Schutzzweck abgegrenzten Anwendungsbereich des § 116 StGB.« Das trägt, dass die Schutzobjekte des § 116 mit staatlichen Aufgaben befasst sein müssen; das Modell nimmt die Zugehörigkeit als Wertung `schutzobjekt` an.
* **§ 116, OGH RS0053184** (`ECLI:AT:OGH0002:1981:RS0053184`, 12Os9/81; 1981-03-26): »Der Ausschuß der Rechtsanwaltskammer ist Behörde.« Beispiel für „Behörde“.
* **§ 116, OGH RS0082595** (`ECLI:AT:OGH0002:1977:RS0082595`, 12Os17/77; 1977-03-03): »Die gesonderte Anführung der Berufsoffiziere in § 1 Abs 3 WehrG macht diese noch nicht zu einer selbständigen Abteilung des Bundesheeres.« Beispiel gegen eine „selbständige Abteilung“.
* **§ 116, OGH RS0093447** (`ECLI:AT:OGH0002:1977:RS0093447`, 12Os17/77; 1977-03-03): »Eine selbständige Abteilung des Bundesheeres verlangt eine organisatorische, zu militärischen Dienstverrichtungen zusammengefaßte Einheit.« Auslegung von „selbständige Abteilung“ (Wertung `schutzobjekt`).

## Spannungen

* **Satz 2 des § 116 und die Folgen für § 111 Abs 3:** § 116 Satz 2 erklärt §§ 111 Abs 3, 112 und 114 für anwendbar; die Wahrheitsbeweis- und Gutglaubensregeln des Ehre-Moduls werden hier nicht nachgebildet. Wer das Modul § 116 nutzt, muss sie auf der Seite der Grundhandlung prüfen.
* **Art 10 MRK bei § 113 (RS0114460):** Der Wortlaut kennt keine Abwägungsklausel; sie kommt aus der Rechtsprechung. Das Modell behandelt sie nicht; ein Tatbestand `strafbar` kann deshalb nach Abwägung rechtswidrig sein.

## Befunde

* **§ 113 nur bei wahrem, tadelndem Vorwurf (`unwahr_kein_tatbestand113`, `bloss_erwaehnt_kein_tatbestand113`):** Ein unwahrer Vorwurf oder eine bloße Erwähnung erfüllt § 113 nicht, ohne etwas über § 111 zu sagen.
* **§ 113 Rahmen (`rahmen_grenzen`):** bis zu drei Monaten oder bis zu 180 Tagessätzen; beidseitig geprüft.
* **§ 116 verweist auf die Rahmen der §§ 111 und 115 (`rahmen116_wie_grundhandlung`):** Der Rahmen ist der der Grundhandlung.
* **§ 116 gilt nur öffentlich (`nicht_oeffentlich_kein_tatbestand116`):** Ohne öffentliche Begehung ist § 116 nicht erfüllt, gleich wie die Grundhandlung ausfällt.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Vorwurf, Wahrnehmbarkeit, abgetan, Schutzobjekt, öffentlich, Vorsatz), sind Wertungen des Aufrufers. Die Erfüllung der Grundhandlung der §§ 111 und 115 ist ein Eingabewert des Aufrufers.

## Nicht modelliert

* Interessenabwägung nach Art 10 MRK (RS0114460), Rechtswidrigkeit und Schuld, Konkurrenz, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung; die Wahrheits- und Gutglaubensregeln der §§ 111 Abs 3, 112 und 114, auf die § 116 Satz 2 verweist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113, 116 StGB, OGH RS0130181, RS0130182, RS0114460, RS0093330, RS0093322, RS0093310, RS0093435, RS0053184 | `rahmen_grenzen`, `rahmen113_vergehen`, `beurteile113_ausgaenge`, `unwahr_kein_tatbestand113`, `bloss_erwaehnt_kein_tatbestand113`, `beurteile116_ausgaenge`

namespace AustrianLawLean.StGB.EhreErgaenzung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen rahmen111Abs1 rahmen111Abs2 rahmen115)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer oder niedrigerer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- § 113: bis zu drei Monaten oder bis zu 180 Tagessätzen.
    @key p113/t1 -/
def rahmen113 : Strafrahmen := ⟨0, 3, some 180⟩

/-- **Satz (Grenzen beidseitig):** Der Rahmen lässt drei Monate und 180 Tagessätze zu und weder einen Monat noch einen Tagessatz darüber. -/
theorem rahmen_grenzen :
    rahmen113.zulaessig 3 = true ∧ rahmen113.zulaessig 4 = false ∧ rahmen113.geldstrafeZulaessig 180 = true ∧ rahmen113.geldstrafeZulaessig 181 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen113.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Der Rahmen des § 113 ist ein Vergehen. -/
theorem rahmen113_vergehen : AllgemeinerTeil.deliktsart true (alsDrohung rahmen113) = .vergehen := by
  decide

/-- Hilfssatz: Ein verneintes rechtes Glied macht das Kleene-„und“ zu `nein`, gleich wie das linke ausfällt. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by
  cases a <;> rfl

/-- Der Sachverhalt für § 113. Wertungen haben die Voreinstellung `offen`. -/
structure Vorwurf where
  /-- Der Täter wirft einem anderen eine gerichtlich strafbare Handlung vor (Wertung; RS0093330). -/
  vorwurfEinerStraftat : Wertung := .offen
  /-- Der Vorwurf ist ein tadelnder Vorhalt, nicht bloß eine Erwähnung (Wertung; RS0130182). -/
  tadelnderVorhalt : Wertung := .offen
  /-- Der Vorwurf ist wahr (Wertung; RS0130181). -/
  wahrerVorwurf : Wertung := .offen
  /-- Der Vorwurf ist für einen Dritten wahrnehmbar (Wertung; RS0093310). -/
  fuerDrittenWahrnehmbar : Wertung := .offen
  /-- Die Strafe wurde schon vollzogen oder auch nur bedingt nachgesehen oder nachgelassen (Wertung). -/
  strafeVollzogenOderNachgesehen : Wertung := .offen
  /-- Der Ausspruch der Strafe wurde vorläufig aufgeschoben (Wertung). -/
  ausspruchAufgeschoben : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Handlung ist abgetan: Strafe vollzogen, bedingt nachgesehen, nachgelassen oder der Ausspruch vorläufig aufgeschoben (Kleene-„oder“).
    @key p113/t1 -/
def abgetan (s : Vorwurf) : Wertung := oder s.strafeVollzogenOderNachgesehen s.ausspruchAufgeschoben

/-- § 113: Vorwurf einer schon abgetanen gerichtlich strafbaren Handlung in einer für einen Dritten wahrnehmbaren Weise, wahr, tadelnd, vorsätzlich (Kleene-„und“).
    @key p113/t1 -/
def tatbestand113 (s : Vorwurf) : Wertung :=
  und (und (und s.vorwurfEinerStraftat s.tadelnderVorhalt) (und s.wahrerVorwurf s.fuerDrittenWahrnehmbar)) (und (abgetan s) s.vorsatz)

/-- § 113 mit seinem Rahmen. -/
def beurteile113 (s : Vorwurf) : Ergebnis :=
  match tatbestand113 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen113

/-- Ein Sachverhalt, in dem § 113 voll erfüllt ist (Beispiel). -/
def voll113 : Vorwurf :=
  { vorwurfEinerStraftat := .ja, tadelnderVorhalt := .ja, wahrerVorwurf := .ja, fuerDrittenWahrnehmbar := .ja,
    strafeVollzogenOderNachgesehen := .ja, ausspruchAufgeschoben := .nein, vorsatz := .ja }

/-- Das Beispiel `voll113` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll113_entschieden :
    voll113.vorwurfEinerStraftat ≠ .offen ∧ voll113.tadelnderVorhalt ≠ .offen ∧ voll113.wahrerVorwurf ≠ .offen ∧ voll113.fuerDrittenWahrnehmbar ≠ .offen ∧ voll113.strafeVollzogenOderNachgesehen ≠ .offen ∧ voll113.ausspruchAufgeschoben ≠ .offen ∧ voll113.vorsatz ≠ .offen := by
  decide

/-- Befund (§ 113, alle Ausgänge): Voller Sachverhalt: bis drei Monate; aufgeschobener Ausspruch statt vollzogener Strafe genügt; kein Vorwurf, bloße Erwähnung, unwahr, nicht wahrnehmbar, nicht abgetan oder ohne Vorsatz: kein Tatbestand;
    offene Wertungen: `offen`. -/
theorem beurteile113_ausgaenge :
    beurteile113 voll113 = .strafbar rahmen113 ∧
    beurteile113 { voll113 with strafeVollzogenOderNachgesehen := .nein, ausspruchAufgeschoben := .ja } = .strafbar rahmen113 ∧
    beurteile113 { voll113 with vorwurfEinerStraftat := .nein } = .keinTatbestand ∧
    beurteile113 { voll113 with tadelnderVorhalt := .nein } = .keinTatbestand ∧
    beurteile113 { voll113 with wahrerVorwurf := .nein } = .keinTatbestand ∧
    beurteile113 { voll113 with fuerDrittenWahrnehmbar := .nein } = .keinTatbestand ∧
    beurteile113 { voll113 with strafeVollzogenOderNachgesehen := .nein } = .keinTatbestand ∧
    beurteile113 { voll113 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile113 { voll113 with vorwurfEinerStraftat := .offen } = .offen ∧
    beurteile113 { voll113 with tadelnderVorhalt := .offen } = .offen ∧
    beurteile113 { voll113 with wahrerVorwurf := .offen } = .offen ∧
    beurteile113 { voll113 with fuerDrittenWahrnehmbar := .offen } = .offen ∧
    beurteile113 { voll113 with strafeVollzogenOderNachgesehen := .offen } = .offen ∧
    beurteile113 { voll113 with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (RS0130181):** Ist der Vorwurf unwahr, ist § 113 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. Das sagt nichts über § 111. -/
theorem unwahr_kein_tatbestand113 (s : Vorwurf) (h : s.wahrerVorwurf = .nein) : beurteile113 s = .keinTatbestand := by
  unfold beurteile113 tatbestand113
  simp [h, und]
  cases s.vorwurfEinerStraftat <;> cases s.tadelnderVorhalt <;> simp

/-- **Satz (RS0130182):** Bei bloßer Erwähnung ohne tadelnden Vorhalt ist § 113 nicht erfüllt. -/
theorem bloss_erwaehnt_kein_tatbestand113 (s : Vorwurf) (h : s.tadelnderVorhalt = .nein) : beurteile113 s = .keinTatbestand := by
  unfold beurteile113 tatbestand113
  simp [h, und]
  cases s.vorwurfEinerStraftat <;> simp

/-! ## § 116: Handlungen nach den §§ 111 und 115 gegen Körperschaften, Bundesheer und Behörden -/

/-- Die Grundhandlung, auf die § 116 verweist. -/
inductive Grundhandlung where
  /-- § 111 Abs 1: üble Nachrede. -/
  | uebleNachredeAbs1
  /-- § 111 Abs 2: üble Nachrede vor einer breiten Öffentlichkeit. -/
  | uebleNachredeAbs2
  /-- § 115: Beleidigung. -/
  | beleidigung115
  deriving DecidableEq, Repr

/-- Der Rahmen der Grundhandlung aus `StGB.Ehre`. -/
def rahmenGrundhandlung : Grundhandlung → Strafrahmen
  | .uebleNachredeAbs1 => rahmen111Abs1
  | .uebleNachredeAbs2 => rahmen111Abs2
  | .beleidigung115 => rahmen115

/-- Der Sachverhalt für § 116. -/
structure Behoerdenehre where
  /-- Die Art der Grundhandlung (Tatsache des Aufrufers). -/
  art : Grundhandlung
  /-- Die Grundhandlung nach § 111 oder § 115 ist (abgesehen von der Öffentlichkeit) erfüllt (Wertung). -/
  grundhandlungErfuellt : Wertung := .offen
  /-- Die Handlung richtet sich gegen Nationalrat, Bundesrat, Bundesversammlung, einen Landtag, das Bundesheer, eine selbständige Abteilung des Bundesheeres oder eine Behörde (Wertung; RS0093435, RS0053184, RS0082595, RS0093447). -/
  schutzobjekt : Wertung := .offen
  /-- Die Handlung wird öffentlich begangen (Wertung). -/
  oeffentlich : Wertung := .offen
  deriving Repr

/-- § 116: Grundhandlung, gerichtet gegen ein Schutzobjekt, öffentlich begangen (Kleene-„und“).
    @key p116/t1/satz1 -/
def tatbestand116 (s : Behoerdenehre) : Wertung := und s.grundhandlungErfuellt (und s.schutzobjekt s.oeffentlich)

/-- § 116 mit dem Rahmen der Grundhandlung. Satz 2 (Verweis auf §§ 111 Abs 3, 112, 114) wirkt über die Grundhandlung.
    @key p116/t1/satz1
    @nicht-modelliert p116/t1/satz2: Verweis auf die Wahrheits- und Gutglaubensregeln (§§ 111 Abs 3, 112, 114); sie werden im Ehre-Modul, nicht hier geprüft. -/
def beurteile116 (s : Behoerdenehre) : Ergebnis :=
  match tatbestand116 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar (rahmenGrundhandlung s.art)

/-- Ein Sachverhalt, in dem § 116 voll erfüllt ist (Beispiel): Beleidigung einer Behörde in der Öffentlichkeit. -/
def voll116 : Behoerdenehre :=
  { art := .beleidigung115, grundhandlungErfuellt := .ja, schutzobjekt := .ja, oeffentlich := .ja }

/-- Das Beispiel `voll116` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll116_entschieden :
    voll116.grundhandlungErfuellt ≠ .offen ∧ voll116.schutzobjekt ≠ .offen ∧ voll116.oeffentlich ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll116` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll116_beispieldaten :
    voll116.art = .beleidigung115 :=
  rfl

/-- Befund (§ 116, alle Ausgänge): Rahmen je nach Grundhandlung; ohne Grundhandlung, ohne Schutzobjekt oder nicht öffentlich: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile116_ausgaenge :
    beurteile116 voll116 = .strafbar rahmen115 ∧
    beurteile116 { voll116 with art := .uebleNachredeAbs1 } = .strafbar rahmen111Abs1 ∧
    beurteile116 { voll116 with art := .uebleNachredeAbs2 } = .strafbar rahmen111Abs2 ∧
    beurteile116 { voll116 with grundhandlungErfuellt := .nein } = .keinTatbestand ∧
    beurteile116 { voll116 with schutzobjekt := .nein } = .keinTatbestand ∧
    beurteile116 { voll116 with oeffentlich := .nein } = .keinTatbestand ∧
    beurteile116 { voll116 with grundhandlungErfuellt := .offen } = .offen ∧
    beurteile116 { voll116 with schutzobjekt := .offen } = .offen ∧
    beurteile116 { voll116 with oeffentlich := .offen } = .offen := by
  decide

/-- **Satz (§ 116 verweist auf die Rahmen):** Ist § 116 erfüllt, ist der Rahmen der der Grundhandlung. -/
theorem rahmen116_wie_grundhandlung (s : Behoerdenehre) (h : tatbestand116 s = .ja) :
    beurteile116 s = .strafbar (rahmenGrundhandlung s.art) := by
  unfold beurteile116
  rw [h]

/-- **Satz (nur öffentlich):** Ist die Handlung nicht öffentlich, ist § 116 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem nicht_oeffentlich_kein_tatbestand116 (s : Behoerdenehre) (h : s.oeffentlich = .nein) : beurteile116 s = .keinTatbestand := by
  unfold beurteile116 tatbestand116
  simp [h, und_nein_rechts]

end AustrianLawLean.StGB.EhreErgaenzung
