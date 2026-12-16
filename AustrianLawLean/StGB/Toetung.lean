import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Begriffsbestimmungen

/-!
# Vorsätzliche Tötungsdelikte: Mord, Totschlag, Tötung auf Verlangen, Mitwirkung an der Selbsttötung, Tötung eines Kindes bei der Geburt (§§ 75 bis 79 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 75 (`NOR12029618`), § 76 (`NOR12029619`), § 77 (`NOR12029620`), § 78 (`NOR40240918`), § 79 (`NOR40173611`). Die fahrlässige Tötung (§§ 80, 81) steht in `StGB.FahrlaessigeToetung`, die Strafdrohung und die Einteilung in Verbrechen und Vergehen (§ 17) sowie die Verjährungsfrist (§ 57) in `StGB.AllgemeinerTeil`, die Altersgrenzen (§ 74 Abs 1 Z 1 und Z 3) in `StGB.Begriffsbestimmungen`.

Zitate:
* **§ 75 StGB:** „Wer einen anderen tötet, ist mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 76 StGB:** „Wer sich in einer allgemein begreiflichen heftigen Gemütsbewegung dazu hinreißen läßt, einen anderen zu töten, ist mit Freiheitsstrafe von fünf bis zu zehn Jahren zu bestrafen.“
* **§ 77 StGB:** „Wer einen anderen auf dessen ernstliches und eindringliches Verlangen tötet, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 78 StGB:** „Wer eine andere Person dazu verleitet, sich selbst zu töten, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. … Ebenso ist zu bestrafen, wer … einer minderjährigen Person, … einer Person aus einem verwerflichen Beweggrund oder … einer Person, die nicht an einer Krankheit im Sinne des § 6 Abs. 3 des Sterbeverfügungsgesetzes (StVfG), BGBl. I Nr. 242/2021, leidet oder die nicht gemäß § 7 StVfG ärztlich aufgeklärt wurde, … dazu physisch Hilfe leistet, sich selbst zu töten.“
* **§ 79 StGB:** „Eine Mutter, die das Kind während der Geburt oder solange sie noch unter der Einwirkung des Geburtsvorgangs steht, tötet, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 75 (83 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 76 (58, ebenso), § 77 (4), § 78 (13, ebenso), § 79 (17, ebenso). Nicht abgefragt: VwGH und VfGH.
* **§ 76, OGH RS0092113** (`ECLI:AT:OGH0002:1989:RS0092113`, 2025-05-13): »Das Verbrechen des Totschlags nach § 76 StGB unterscheidet sich von dem des Mordes nach § 75 StGB ausschließlich durch die besondere Gemütsbeschaffenheit des Täters zur Tatzeit.« Darum prüft das Modell die Privilegierungen auf der Grundlage der vorsätzlichen Tötung (`beurteile`).
* **§ 76, OGH RS0092164** (`ECLI:AT:OGH0002:1975:RS0092164`, 2023-02-23): »§ 76 StGB stellt ein eigenes Tatbild dar und enthält daher nicht bloß einen namentlich angeführten Milderungsumstand« Im Modell ein eigener Ausgang (`Delikt.totschlag`) mit eigenem Strafrahmen.
* **§ 76, OGH RS0092338** (`ECLI:AT:OGH0002:1989:RS0092338`, 2026-07-01): »Ein für die Annahme eines Totschlags nach § 76 StGB erforderliches Sich-Hinreißen-lassen in einer heftigen Gemütsbewegung setzt voraus, dass beim Täter zur Tatzeit ein tiefgreifender, mächtiger Erregungszustand der Gefühle nach Art eines "Affektsturmes" vorgelegen hat« Als Tatfrage `heftigeGemuetsbewegung` (`Option Bool`).
* **§ 76, OGH RS0092092** (`ECLI:AT:OGH0002:1990:RS0092092`, 2026-07-01): »Totschlag verlangt vielmehr die Spontaneität des Tötungsvorsatzes, für welchen der tiefgreifende und zur Tatzeit noch nicht abgeklungene Affekt kausal war.« Als Tatfrage `hinreissenLassen` (`Option Bool`); ebenso RS0092283 (»ruhiger Überlegung«).
* **§ 76, OGH RS0092271** (`ECLI:AT:OGH0002:1994:RS0092271`, 2024-09-05): »Allgemein begreiflich ist eine heftige Gemütsbewegung dann, wenn das Verhältnis zwischen dem sie herbeiführenden Anlass und dem eingetretenen psychischen Ausnahmezustand allgemein verständlich ist« Ebenso RS0092127, RS0092259, RS0092072, RS0092138, RS0092115 und RS0092353 (Maßfigur des rechtstreuen Durchschnittsmenschen, sittliche Verständlichkeit, nicht aus abnormer Charakteranlage). Im Modell die Wertung `allgemeinBegreiflich`.
* **§ 77, OGH RS0123141** (`ECLI:AT:OGH0002:2008:RS0123141`, 2008-02-19): »Für die Verwirklichung des Tatbestands der Tötung auf Verlangen ist neben einem - über das aus einer Augenblicksstimmung entspringende bloße Einverständnis des Opfers hinausgehenden - ernsthaften Verlangen des Opfers das Vorliegen eines sowohl die Tötung als auch das ernstliche und eindringliche Verlangen und den Sterbewillen des Opfers umfassenden Vorsatzes des Täters Voraussetzung.« Das Modell führt das Verlangen als zwei Wertungen; den Vorsatz darauf nicht gesondert (Annahme: der festgestellte Vorsatz umfasst ihn).
* **§ 77, OGH RS0092179** (`ECLI:AT:OGH0002:1935:RS0092179`, 1970-10-08): »Tötung auf Verlangen liegt vor, wenn die Handlung, die unmittelbar den Tod eines anderen herbeiführt, auf dessen ausdrückliches und ernstliches Verlangen vom Täter selbst unternommen wird.« (zu § 139a StG); ebenso RS0092185 zur Abgrenzung von der Mitwirkung am Selbstmord. RS0092176 (1937, falsche Vorstellungen des Opfers) gelesen, nicht übernommen (alte Fassung).
* **§ 78, OGH RS0113431** (`ECLI:AT:OGH0002:2000:RS0113431`, 2000-03-14): »Einem Unmündigen mangelt generell die für eine Selbsttötung im Sinne des § 78 StGB erforderliche Freiwilligkeit.« Siehe „Spannungen“; ebenso RS0111325.
* **§ 78, OGH RS0110981** (`ECLI:AT:OGH0002:1998:RS0110981`, 1998-10-27): »"Selbstmord" iSd § 78 StGB setzt zum Unterschied von "Fremdtötung" voraus, daß der zur Selbsttötung Entschlossene selbst Hand an sich legt, mithin die den Tod auslösende Handlung unmittelbar an sich vornimmt.« Abgrenzung zu § 77; im Modell getrennte Eingaben.
* **§ 78, OGH RS0121808** (`ECLI:AT:OGH0002:2007:RS0121808`, 2007-03-07): »jegliches dieses Rechtsgut zur Disposition stellende Verhalten, somit auch die beabsichtigte Beteiligung an einer Selbsttötung, stets eine uneingeschränkte Erkundigungspflicht zur Folge hat.« Nicht modelliert (Sorgfalt, Vorsatz).
* **§ 78:** RS0092191, RS0092196, RS0092200, RS0092199, RS0090402 und RS0092185 betreffen § 139b StG (Fassung vor dem StGB) und die frühere Fassung des § 78 (Hilfeleistung jeder Art, auch psychische Beihilfe nach RS0092200); die geltende Fassung nennt in Abs 2 nur, wer „physisch Hilfe leistet“. Gelesen, nicht übernommen.
* **§ 79, OGH RS0118116** (`ECLI:AT:OGH0002:2003:RS0118116`, 2003-10-30): »Die Zeitspanne der Begehung ist in § 79 StGB durch Anführung von zwei Abschnitten beschrieben, nämlich erstens "während der Geburt", die mit dem Einsetzen der Eröffnungswehen beginnt« Im Modell die Tatsache `waehrendGeburt` und die Wertung `unterEinwirkungGeburt`.
* **§ 79, OGH RS0091986** (`ECLI:AT:OGH0002:1976:RS0091986`, 1998-10-15): »Objekt eines (vorsätzlichen oder fahrlässigen) Tötungsdelikts kann jeder lebend geborene Mensch von der Geburt an ohne Rücksicht auf seine (weitere) Lebensfähigkeit sein.« Ebenso RS0103806 und RS0103808 (Beginn mit den Eröffnungswehen); die Abgrenzung zum Schwangerschaftsabbruch steht in `StGB.Schwangerschaftsabbruch`.
* **§ 79, OGH RS0091064** (`ECLI:AT:OGH0002:1978:RS0091064`, 2003-10-30): »Der privilegierende psychische Ausnahmezustand darf nicht nochmals bei der Strafzumessung als mildernd gewertet werden.« Nicht modelliert (Strafbemessung).
* **§ 75:** RS0091997, RS0092036 (Kausalität), RS0107021, RS0092212 (Verfahren), RS0126577, RS0092159, RS0133003 (Konkurrenzen) gelesen; nicht übernommen, weil das Modell weder Kausalität noch Konkurrenzen rechnet. RS0092206, RS0092217, RS0092213, RS0090173 zu § 79 gelesen (Verfahren, Einzelfälle), nicht übernommen.

## Spannungen

### Hilfe zur Selbsttötung eines Unmündigen ist nach der Rechtsprechung Mord, nicht Mitwirkung an der Selbsttötung
**Art:** Einschränkung

**Wortlaut:** § 78 Abs 1 „Wer eine andere Person dazu verleitet, sich selbst zu töten“ und Abs 2 Z 1 „einer minderjährigen Person“ (NOR40240918) erfassen dem Wortlaut nach auch Unmündige.

**Rechtsprechung:** OGH 14 Os 158/99, 14. 3. 2000, RS0113431: »Wird also ein Unmündiger dazu verleitet, sich selbst zu töten oder ihm dazu Hilfe geleistet, scheidet Strafbarkeit nach § 78 StGB aus.«

**Modell:** Lesart als Parameter (`Lesart78`). Die Rechtssätze RS0113431 und RS0111325 sind zu einer früheren Fassung des § 78 ergangen (Entscheidungen von 1998 bis 2004); ob sie nach der geltenden Fassung, die Minderjährige in Abs 2 Z 1 ausdrücklich nennt, weiter gelten, ist nicht abgefragt. `lesarten_unmuendig_verschieden` zeigt den Unterschied an einer Dreizehnjährigen, `lesarten_ab_vierzehn_gleich` die Übereinstimmung ab dem vierzehnten Geburtstag.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Das Zusammentreffen mehrerer Privilegierungen (etwa eine Mutter, die ihr Kind während der Geburt in einer allgemein begreiflichen heftigen Gemütsbewegung tötet: §§ 76 und 79) regelt der Wortlaut nicht. Das Modell gibt dafür einen eigenen Ausgang (`Ergebnis.mehrerePrivilegierungen`) und wählt keinen Strafrahmen.
* § 78 Abs 2 nennt nur physische Hilfe; ob psychische Unterstützung ohne Verleiten unter § 78 fällt, sagt der Wortlaut nicht. Das Modell kennt nur Verleiten (Abs 1) und physische Hilfe (Abs 2).

## Befunde

* **Privilegierungen (`privileg_77_schlaegt_mord`, `ohne_privileg_mord`, `offenes_privileg_offen`):** Steht eine der Privilegierungen (§§ 76, 77, 79) fest und die anderen sind verneint, gilt sie; ist eine offen, bleibt auch das Ergebnis offen.
* **Strafrahmen (`rahmen_77_bis_totschlag_ab`, `alle_verbrechen`, `mord_unverjaehrbar`):** Das Höchstmaß der Tötung auf Verlangen (fünf Jahre) ist das Mindestmaß des Totschlags; alle vier Delikte sind Verbrechen; Mord verjährt nach dem Modell des § 57 in `StGB.AllgemeinerTeil` nicht.
* **Mitwirkung an der Selbsttötung (`hilfe_grenze_18`, `hilfe_ohne_aufklaerung`, `verleiten_immer`):** Physische Hilfe an eine Siebzehnjährige erfüllt § 78 Abs 2 Z 1 immer; bei einer Achtzehnjährigen, die an einer Krankheit nach § 6 Abs 3 StVfG leidet, aufgeklärt ist und ohne verwerflichen Beweggrund unterstützt wird, ist der Tatbestand nicht erfüllt; fehlt die Aufklärung, ist er erfüllt. Verleiten erfüllt Abs 1 bei jeder Person ab vierzehn; bei Unmündigen nach dem Wortlaut auch, nach der Lesart der Rechtsprechung ist es Mord. Fehlt der objektive Tatbestand fest, ist § 78 auch bei offenem Vorsatz nicht erfüllt (`beispiel_mitwirkung_vorsatz`).

**Annahmen:** Tatsachen sind Pflichtfelder; der Vorsatz (§ 7 Abs 1), die heftige Gemütsbewegung und das Sich-Hinreißen-Lassen (§ 76) sind Tatfragen als `Option Bool` (`none`: nicht festgestellt, dann offen). Unbestimmte Begriffe („allgemein begreiflich“, „ernstlich“, „eindringlich“, „unter der Einwirkung des Geburtsvorgangs“, „verwerflicher Beweggrund“) sind Wertungen. „Tatbestand nicht erfüllt“ heißt nicht „straflos“: Fahrlässigkeitsdelikte, Versuch und Beteiligung bleiben außerhalb des Modells.

## Nicht modelliert

Versuch (§ 15) und Beteiligung (§ 12), Kausalität und Zurechnung, Konkurrenzen, Strafbemessung, die Frage, ob die Selbsttötung vollendet oder versucht sein muss, die Voraussetzungen der Sterbeverfügung im Einzelnen (§§ 6, 7 StVfG) und die Erkundigungspflicht (RS0121808).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75 bis 79 StGB (Mord, Totschlag, Tötung auf Verlangen, Mitwirkung an der Selbsttötung, Kindestötung), OGH RS0113431 (Spannung: Hilfe zur Selbsttötung eines Unmündigen) | `privileg_77_schlaegt_mord`, `zwei_privilegierungen`, `lesarten_unmuendig_verschieden`, `hilfe_grenze_18`, `privilegierung_monoton`

namespace AustrianLawLean.StGB.Toetung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)
open AustrianLawLean.StGB.AllgemeinerTeil (Strafdrohung Deliktsart deliktsart verjaehrungsfrist Verjaehrung)
open AustrianLawLean.StGB.Begriffsbestimmungen (ausFeststellung unmuendig minderjaehrig)

/-! ## Strafrahmen (lokale Schnittstelle) -/

/-- Strafrahmen eines Tatbestands: Freiheitsstrafe von `minMonate` bis `maxMonate` Monaten, wahlweise lebenslang
    (`lebenslang`). Lokale Schnittstelle dieses Moduls, bis ein gemeinsamer Baustein für die Strafdrohung besteht. -/
structure Rahmen where
  minMonate : Nat
  maxMonate : Nat
  lebenslang : Bool
  deriving DecidableEq, Repr

/-- Der Rahmen als `AllgemeinerTeil.Strafdrohung` (für § 17 und § 57). -/
def Rahmen.alsStrafdrohung (r : Rahmen) : Strafdrohung :=
  if r.lebenslang then .lebenslang else .freiheitsstrafeMonate r.minMonate r.maxMonate

/-- Die vorsätzlichen Tötungsdelikte der §§ 75, 76, 77 und 79. -/
inductive Delikt where
  /-- § 75 Mord. -/
  | mord
  /-- § 76 Totschlag. -/
  | totschlag
  /-- § 77 Tötung auf Verlangen. -/
  | toetungAufVerlangen
  /-- § 79 Tötung eines Kindes bei der Geburt. -/
  | kindestoetung
  deriving DecidableEq, Repr

/-- Strafrahmen der Delikte: § 75 zehn bis zwanzig Jahre oder lebenslang, § 76 fünf bis zehn Jahre, § 77 und § 79 sechs
    Monate bis fünf Jahre.
    @key p75/t1, p76/t1, p77/t1, p79/t1 -/
def rahmen : Delikt → Rahmen
  | .mord => ⟨120, 240, true⟩
  | .totschlag => ⟨60, 120, false⟩
  | .toetungAufVerlangen => ⟨6, 60, false⟩
  | .kindestoetung => ⟨6, 60, false⟩

/-! ## §§ 75, 76, 77, 79: Vorsätzliche Tötung und Privilegierungen -/

/-- Eingaben zu einer Tötung. -/
structure Tat where
  /-- Der Täter tötet einen anderen Menschen (§ 75 „einen anderen tötet“). -/
  todEinesAnderen : Bool
  /-- Vorsatz (§ 7 Abs 1), Tatfrage; `none`: nicht festgestellt. -/
  vorsatz : Option Bool
  /-- § 76: heftige Gemütsbewegung zur Tatzeit (tiefgreifender Affekt, RS0092338), Tatfrage; `none`: nicht festgestellt. -/
  heftigeGemuetsbewegung : Option Bool
  /-- § 76: „dazu hinreißen läßt“: der Tötungsentschluss entsteht spontan aus dem Affekt (RS0092092), Tatfrage; `none`:
      nicht festgestellt. -/
  hinreissenLassen : Option Bool
  /-- § 76: die Gemütsbewegung ist allgemein begreiflich (Wertung). -/
  allgemeinBegreiflich : Wertung
  /-- § 77: das Verlangen des Getöteten ist ernstlich (Wertung). -/
  verlangenErnstlich : Wertung
  /-- § 77: das Verlangen ist eindringlich (Wertung). -/
  verlangenEindringlich : Wertung
  /-- § 79: Täterin ist die Mutter, Getötet ihr Kind. -/
  mutterUndKind : Bool
  /-- § 79: Tötung während der Geburt (Tatsache; RS0118116: ab den Eröffnungswehen). -/
  waehrendGeburt : Bool
  /-- § 79: die Mutter steht noch unter der Einwirkung des Geburtsvorgangs (Wertung). -/
  unterEinwirkungGeburt : Wertung
  deriving Repr

/-- § 76: Die Privilegierung des Totschlags als Wertung. -/
def privileg76 (t : Tat) : Wertung :=
  Wertung.und (Wertung.und (ausFeststellung t.heftigeGemuetsbewegung) (ausFeststellung t.hinreissenLassen)) t.allgemeinBegreiflich

/-- § 77: „auf dessen ernstliches und eindringliches Verlangen“. -/
def privileg77 (t : Tat) : Wertung := Wertung.und t.verlangenErnstlich t.verlangenEindringlich

/-- § 79: „Eine Mutter, die das Kind während der Geburt oder solange sie noch unter der Einwirkung des Geburtsvorgangs
    steht, tötet“. -/
def privileg79 (t : Tat) : Wertung :=
  Wertung.und (Wertung.ofBool t.mutterUndKind) (Wertung.oder (Wertung.ofBool t.waehrendGeburt) t.unterEinwirkungGeburt)

/-- Ergebnis der Prüfung einer Tötung nach den §§ 75 bis 79 (ohne § 78). -/
inductive Ergebnis where
  /-- Der Tatbestand dieses Delikts ist erfüllt. -/
  | tatbestand (d : Delikt)
  /-- Mehr als eine Privilegierung steht fest; das Zusammentreffen regelt der Wortlaut nicht. -/
  | mehrerePrivilegierungen
  /-- Der Vorsatz fehlt fest: kein vorsätzliches Tötungsdelikt (die fahrlässige Tötung prüft `StGB.FahrlaessigeToetung`). -/
  | keinVorsatzdelikt
  /-- Kein Tod eines anderen Menschen durch den Täter: die §§ 75 bis 79 sind nicht erfüllt. -/
  | keineToetung
  /-- Es steht nicht fest (Vorsatz nicht festgestellt oder eine Privilegierung offen). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Privilegierungen der §§ 76, 77, 79 auf der Grundlage einer vorsätzlichen Tötung (RS0092113): mehrere feststehende
    ergeben einen eigenen Ausgang, eine offene lässt das Ergebnis offen, eine feststehende gilt, keine ergibt Mord. -/
def privilegierung (p76 p77 p79 : Wertung) : Ergebnis :=
  let nJa := ([p76, p77, p79].filter (fun w => decide (w = .ja))).length
  if 2 ≤ nJa then .mehrerePrivilegierungen
  else if p76 = .offen ∨ p77 = .offen ∨ p79 = .offen then .offen
  else if p76 = .ja then .tatbestand .totschlag
  else if p77 = .ja then .tatbestand .toetungAufVerlangen
  else if p79 = .ja then .tatbestand .kindestoetung
  else .tatbestand .mord

/-- §§ 75 bis 79 (ohne § 78): Prüfung einer Tötung. Ohne Tod eines anderen kein Tötungsdelikt; ohne festgestellten Vorsatz
    offen; ohne Vorsatz kein Vorsatzdelikt; sonst die Privilegierungen. -/
def beurteile (t : Tat) : Ergebnis :=
  if !t.todEinesAnderen then .keineToetung
  else match t.vorsatz with
    | none => .offen
    | some false => .keinVorsatzdelikt
    | some true => privilegierung (privileg76 t) (privileg77 t) (privileg79 t)

/-- Der Strafrahmen eines Ergebnisses; `none`, wenn kein Tatbestand feststeht oder mehrere Privilegierungen zusammentreffen. -/
def Ergebnis.strafrahmen : Ergebnis → Option Rahmen
  | .tatbestand d => some (rahmen d)
  | _ => none

/-- Musterfall einer vorsätzlichen Tötung ohne Privilegierung. -/
def muster : Tat :=
  { todEinesAnderen := true, vorsatz := some true, heftigeGemuetsbewegung := some false, hinreissenLassen := some false,
    allgemeinBegreiflich := .nein, verlangenErnstlich := .nein, verlangenEindringlich := .nein, mutterUndKind := false,
    waehrendGeburt := false, unterEinwirkungGeburt := .nein }

/-! ## Befunde zu den §§ 75 bis 77 und 79 -/

/-- **Befund:** Ohne Privilegierung ist die vorsätzliche Tötung Mord. -/
theorem ohne_privileg_mord : beurteile muster = .tatbestand .mord := by decide

/-- **Befund (§ 77):** Ernstliches und eindringliches Verlangen ohne andere Privilegierung ergibt Tötung auf Verlangen. -/
theorem privileg_77_schlaegt_mord :
    beurteile { muster with verlangenErnstlich := .ja, verlangenEindringlich := .ja } = .tatbestand .toetungAufVerlangen := by
  decide

/-- **Befund (§ 77 „und“):** Ein ernstliches, aber nicht eindringliches Verlangen genügt nicht. -/
theorem verlangen_braucht_beides :
    beurteile { muster with verlangenErnstlich := .ja, verlangenEindringlich := .nein } = .tatbestand .mord := by decide

/-- **Befund (§ 76):** Eine heftige, allgemein begreifliche Gemütsbewegung, die zur spontanen Tötung hinreißt, ergibt
    Totschlag; ohne Spontaneität (ruhige Überlegung, RS0092283) bleibt es Mord. -/
theorem totschlag_braucht_hinreissen :
    beurteile { muster with heftigeGemuetsbewegung := some true, hinreissenLassen := some true, allgemeinBegreiflich := .ja } =
      .tatbestand .totschlag ∧
    beurteile { muster with heftigeGemuetsbewegung := some true, hinreissenLassen := some false, allgemeinBegreiflich := .ja } =
      .tatbestand .mord ∧
    beurteile { muster with heftigeGemuetsbewegung := none, hinreissenLassen := some true, allgemeinBegreiflich := .ja } = .offen ∧
    beurteile { muster with heftigeGemuetsbewegung := some true, hinreissenLassen := none, allgemeinBegreiflich := .ja } = .offen ∧
    beurteile { muster with heftigeGemuetsbewegung := none, hinreissenLassen := some false, allgemeinBegreiflich := .ja } =
      .tatbestand .mord := by decide

/-- **Befund (§ 79):** Die Mutter, die ihr Kind während der Geburt tötet, begeht § 79; nach der Geburt nur, solange sie
    unter der Einwirkung des Geburtsvorgangs steht. Eine andere Person erfüllt § 79 nie. -/
theorem kindestoetung_beispiele :
    beurteile { muster with mutterUndKind := true, waehrendGeburt := true } = .tatbestand .kindestoetung ∧
    beurteile { muster with mutterUndKind := true, unterEinwirkungGeburt := .ja } = .tatbestand .kindestoetung ∧
    beurteile { muster with mutterUndKind := true, unterEinwirkungGeburt := .offen } = .offen ∧
    beurteile { muster with mutterUndKind := false, waehrendGeburt := true } = .tatbestand .mord := by decide

/-- **Befund:** Ist eine Privilegierung offen und keine andere fest, bleibt das Ergebnis offen. -/
theorem offenes_privileg_offen :
    beurteile { muster with allgemeinBegreiflich := .offen, heftigeGemuetsbewegung := some true, hinreissenLassen := some true } = .offen := by
  decide

/-- **Befund:** Treffen zwei Privilegierungen fest zusammen, wählt das Modell keinen Strafrahmen. -/
theorem zwei_privilegierungen :
    beurteile { muster with mutterUndKind := true, waehrendGeburt := true, heftigeGemuetsbewegung := some true, hinreissenLassen := some true, allgemeinBegreiflich := .ja } = .mehrerePrivilegierungen ∧
    Ergebnis.strafrahmen .mehrerePrivilegierungen = none := by decide

/-- **Befund (feststehend schlägt offen):** Ohne Tod eines anderen ist das Ergebnis `keineToetung`, auch wenn alles
    andere offen ist; fehlt der Vorsatz fest, kein Vorsatzdelikt. -/
theorem ohne_tod_keine_toetung (t : Tat) (h : t.todEinesAnderen = false) : beurteile t = .keineToetung := by
  simp [beurteile, h]

/-- **Befund:** Fehlt der Vorsatz fest, ist kein Tötungsdelikt der §§ 75 bis 79 erfüllt, wie die Wertungen auch stehen. -/
theorem ohne_vorsatz_kein_vorsatzdelikt (t : Tat) (h1 : t.todEinesAnderen = true) (h2 : t.vorsatz = some false) :
    beurteile t = .keinVorsatzdelikt := by
  simp [beurteile, h1, h2]

/-- **Befund:** Ist der Vorsatz nicht festgestellt, ist das Ergebnis offen. -/
theorem vorsatz_offen (t : Tat) (h1 : t.todEinesAnderen = true) (h2 : t.vorsatz = none) : beurteile t = .offen := by
  simp [beurteile, h1, h2]

/-- **Befund (Strafrahmen):** Das Höchstmaß der Tötung auf Verlangen und der Kindestötung (fünf Jahre) ist das Mindestmaß
    des Totschlags; nur Mord kennt die lebenslange Freiheitsstrafe. -/
theorem rahmen_77_bis_totschlag_ab :
    (rahmen .toetungAufVerlangen).maxMonate = (rahmen .totschlag).minMonate ∧
    (rahmen .kindestoetung).maxMonate = (rahmen .totschlag).minMonate ∧
    (rahmen .mord).lebenslang = true ∧ (rahmen .totschlag).lebenslang = false := by decide

/-- **Befund (§ 17 in `StGB.AllgemeinerTeil`):** Alle vier vorsätzlichen Tötungsdelikte sind Verbrechen (Höchstmaß über
    drei Jahren oder lebenslang). -/
theorem alle_verbrechen (d : Delikt) : deliktsart true (rahmen d).alsStrafdrohung = .verbrechen := by
  cases d <;> decide

/-- **Befund (§ 57 in `StGB.AllgemeinerTeil`):** Mord verjährt nicht; Totschlag nach zehn Jahren, Tötung auf Verlangen und
    Kindestötung nach fünf Jahren. -/
theorem mord_unverjaehrbar :
    verjaehrungsfrist false (rahmen .mord).alsStrafdrohung = some .unverjaehrbar ∧
    verjaehrungsfrist false (rahmen .totschlag).alsStrafdrohung = some (.jahre 10) ∧
    verjaehrungsfrist false (rahmen .toetungAufVerlangen).alsStrafdrohung = some (.jahre 5) := by decide

/-! ## § 78: Mitwirkung an der Selbsttötung -/

/-- Lesarten zur Mitwirkung an der Selbsttötung eines Unmündigen (siehe „Spannungen“). -/
inductive Lesart78 where
  /-- Wortlaut: § 78 gilt für jede Person. -/
  | wortlaut
  /-- Rechtsprechung (RS0113431, RS0111325): bei Unmündigen scheidet § 78 aus; die Tat ist Mord (§§ 12, 75). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Eingaben zu § 78. -/
structure Mitwirkung where
  /-- Abs 1: der Täter verleitet die andere Person dazu, sich selbst zu töten. -/
  verleitet : Bool
  /-- Abs 2: der Täter leistet ihr physisch Hilfe, sich selbst zu töten. -/
  physischeHilfe : Bool
  /-- Vollendete Lebensjahre der anderen Person. -/
  alter : Nat
  /-- Abs 2 Z 2: Hilfe aus einem verwerflichen Beweggrund (Wertung). -/
  verwerflicherBeweggrund : Wertung
  /-- Abs 2 Z 3: die Person leidet an einer Krankheit im Sinne des § 6 Abs 3 StVfG. -/
  krankheitStVfG : Bool
  /-- Abs 2 Z 3: die Person wurde gemäß § 7 StVfG ärztlich aufgeklärt. -/
  aufgeklaertStVfG : Bool
  /-- Vorsatz (§ 7 Abs 1), Tatfrage; `none`: nicht festgestellt. -/
  vorsatz : Option Bool
  deriving Repr

/-- Ergebnis der Prüfung nach § 78. -/
inductive Ergebnis78 where
  /-- § 78 Abs 1 (Verleiten) erfüllt. -/
  | abs1
  /-- § 78 Abs 2 (physische Hilfe in einem Fall der Z 1 bis 3) erfüllt. -/
  | abs2
  /-- Nach der Rechtsprechung Mord statt § 78 (Unmündige). -/
  | mordNachRechtsprechung
  /-- Der Tatbestand des § 78 ist nicht erfüllt (das heißt nicht „straflos“: andere Tatbestände prüft das Modell nicht). -/
  | nichtErfuellt
  /-- Es steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 78 Abs 2 Z 1 bis 3: Liegt einer der Fälle vor, in denen physische Hilfe strafbar ist? Z 1 und Z 3 sind Tatsachen,
    Z 2 eine Wertung; „feststehend schlägt offen“.
    @key p78/abs2/satz1, p78/abs2/z1, p78/abs2/z2, p78/abs2/z3 -/
def fallAbs2 (m : Mitwirkung) : Wertung :=
  Wertung.oder (Wertung.ofBool (minderjaehrig m.alter || !m.krankheitStVfG || !m.aufgeklaertStVfG)) m.verwerflicherBeweggrund

/-- § 78 ohne den Vorsatz: Verleiten erfüllt Abs 1; physische Hilfe erfüllt Abs 2 nur in einem Fall der Z 1 bis 3; nach
    der Lesart der Rechtsprechung ist die Tat an einem Unmündigen Mord.
    @key p78/abs1, p78/abs2/s1 -/
def mitwirkungObjektiv (l : Lesart78) (m : Mitwirkung) : Ergebnis78 :=
  if !(m.verleitet || m.physischeHilfe) then .nichtErfuellt
  else if l = .rechtsprechung && unmuendig m.alter then .mordNachRechtsprechung
  else if m.verleitet then .abs1
  else match fallAbs2 m with
    | .ja => .abs2
    | .nein => .nichtErfuellt
    | .offen => .offen

/-- § 78 mit dem Vorsatz (§ 7 Abs 1): Steht fest, dass der objektive Tatbestand fehlt oder der Vorsatz fehlt, ist § 78
    nicht erfüllt; sonst entscheidet der Vorsatz („feststehend schlägt offen“). -/
def mitwirkung (l : Lesart78) (m : Mitwirkung) : Ergebnis78 :=
  match mitwirkungObjektiv l m, m.vorsatz with
  | .nichtErfuellt, _ => .nichtErfuellt
  | _, some false => .nichtErfuellt
  | r, some true => r
  | _, none => .offen

/-- Strafrahmen nach § 78 Abs 1 und 2: sechs Monate bis fünf Jahre. -/
def rahmen78 : Rahmen := ⟨6, 60, false⟩

/-- Musterfall: physische Hilfe an eine volljährige, kranke, aufgeklärte Person ohne verwerflichen Beweggrund. -/
def musterHilfe : Mitwirkung :=
  { verleitet := false, physischeHilfe := true, alter := 50, verwerflicherBeweggrund := .nein, krankheitStVfG := true,
    aufgeklaertStVfG := true, vorsatz := some true }

/-- **Befund (Abs 2 Z 1, Grenzfall 18):** Physische Hilfe an eine Siebzehnjährige erfüllt Abs 2, auch wenn sie krank und
    aufgeklärt ist; an eine Achtzehnjährige unter denselben Umständen nicht. -/
theorem hilfe_grenze_18 (l : Lesart78) :
    mitwirkung l { musterHilfe with alter := 17 } = .abs2 ∧ mitwirkung l { musterHilfe with alter := 18 } = .nichtErfuellt := by
  cases l <;> decide

/-- **Befund (Abs 2 Z 3):** Fehlt die ärztliche Aufklärung nach § 7 StVfG oder die Krankheit nach § 6 Abs 3 StVfG, ist
    Abs 2 erfüllt; ein offener Beweggrund ändert daran nichts (feststehend schlägt offen). -/
theorem hilfe_ohne_aufklaerung (l : Lesart78) :
    mitwirkung l { musterHilfe with aufgeklaertStVfG := false, verwerflicherBeweggrund := .offen } = .abs2 ∧
    mitwirkung l { musterHilfe with krankheitStVfG := false } = .abs2 ∧
    mitwirkung l { musterHilfe with verwerflicherBeweggrund := .offen } = .offen ∧
    mitwirkung l { musterHilfe with verwerflicherBeweggrund := .ja } = .abs2 := by
  cases l <;> decide

/-- **Befund (Abs 1):** Verleiten erfüllt § 78 Abs 1 bei jeder Person ab vierzehn, auch bei einer kranken, aufgeklärten. -/
theorem verleiten_immer (l : Lesart78) (a : Nat) (h : 14 ≤ a) :
    mitwirkung l { musterHilfe with verleitet := true, physischeHilfe := false, alter := a } = .abs1 := by
  have hu : unmuendig a = false := by simp [unmuendig]; omega
  cases l <;> simp [mitwirkung, mitwirkungObjektiv, musterHilfe, hu]

/-- **Befund (Lesarten, Spannung):** Verleitet jemand eine Dreizehnjährige zur Selbsttötung, ist das nach dem Wortlaut § 78
    Abs 1, nach der Rechtsprechung Mord. -/
theorem lesarten_unmuendig_verschieden :
    mitwirkung .wortlaut { musterHilfe with verleitet := true, alter := 13 } = .abs1 ∧
    mitwirkung .rechtsprechung { musterHilfe with verleitet := true, alter := 13 } = .mordNachRechtsprechung := by decide

/-- **Befund:** Ab dem vierzehnten Geburtstag stimmen die Lesarten überein. -/
theorem lesarten_ab_vierzehn_gleich (m : Mitwirkung) (h : 14 ≤ m.alter) :
    mitwirkung .wortlaut m = mitwirkung .rechtsprechung m := by
  have hu : unmuendig m.alter = false := by simp [unmuendig]; omega
  simp [mitwirkung, mitwirkungObjektiv, hu]

/-- **Befund:** Ohne Verleiten und ohne physische Hilfe ist § 78 nicht erfüllt. -/
theorem ohne_handlung_nicht (l : Lesart78) (m : Mitwirkung) (h1 : m.verleitet = false) (h2 : m.physischeHilfe = false) :
    mitwirkung l m = .nichtErfuellt := by
  simp [mitwirkung, mitwirkungObjektiv, h1, h2]

/-- Nicht-Leerheit: Vorsatz offen und Vorsatz fehlend. -/
theorem beispiel_mitwirkung_vorsatz :
    mitwirkung .wortlaut { musterHilfe with vorsatz := none } = .nichtErfuellt ∧
    mitwirkung .wortlaut { musterHilfe with vorsatz := none, alter := 16 } = .offen ∧
    mitwirkung .wortlaut { musterHilfe with vorsatz := some false, verwerflicherBeweggrund := .offen } = .nichtErfuellt ∧
    mitwirkung .wortlaut { musterHilfe with vorsatz := some false, alter := 16 } = .nichtErfuellt := by decide

/-- **Befund:** § 78 ist ein Verbrechen (Höchstmaß fünf Jahre). -/
theorem mitwirkung_verbrechen : deliktsart true rahmen78.alsStrafdrohung = .verbrechen := by decide

/-! ## Schnittstelle für Offen-Ausgänge -/

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen`. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Hilfssatz zur Monotonie in ausgeschriebener Form (alle 729 Belegungen). -/
theorem privilegierung_verfeinert (a b c a' b' c' : Wertung) (ha : a = .offen ∨ a = a') (hb : b = .offen ∨ b = b')
    (hc : c = .offen ∨ c = c') :
    privilegierung a b c = .offen ∨ privilegierung a b c = privilegierung a' b' c' := by
  revert ha hb hc
  cases a <;> cases b <;> cases c <;> cases a' <;> cases b' <;> cases c' <;> decide

/-- **Satz (Monotonie):** Wer offene Privilegierungen entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem privilegierung_monoton :
    Monoton (fun p : Wertung × Wertung × Wertung => privilegierung p.1 p.2.1 p.2.2) := by
  intro ⟨a, b, c⟩ ⟨a', b', c'⟩ h
  obtain ⟨ha, hb, hc⟩ := h
  exact privilegierung_verfeinert a b c a' b' c' ha hb hc

/-- **Befund:** § 78 droht dieselbe Strafe an wie § 77: sechs Monate bis fünf Jahre, nicht lebenslang. -/
theorem rahmen78_wie_77 : rahmen78 = rahmen .toetungAufVerlangen ∧ rahmen78 = ⟨6, 60, false⟩ := by decide

/-- **Befund:** Der Strafrahmen folgt dem festgestellten Delikt; ohne festgestelltes Delikt gibt es keinen. -/
theorem strafrahmen_je_delikt :
    (Ergebnis.tatbestand .totschlag).strafrahmen = some ⟨60, 120, false⟩ ∧
    (Ergebnis.tatbestand .kindestoetung).strafrahmen = some ⟨6, 60, false⟩ ∧ Ergebnis.offen.strafrahmen = none := by decide

end AustrianLawLean.StGB.Toetung
