import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Begriffsbestimmungen

/-!
# Verlängerung und Hemmung der Verjährungsfrist, Verjährung der Vollstreckbarkeit (§§ 58 bis 60 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 58 (`NOR40234378`), § 59 (`NOR40250138`), § 60 (`NOR12029603`). Die Verjährungsfrist der Strafbarkeit (§ 57) kommt aus `StGB.AllgemeinerTeil` (`AllgemeinerTeil.verjaehrungsfrist`, `AllgemeinerTeil.Verjaehrung`), die Fristen rechnet das Modell nach § 68 wie `StGB.Begriffsbestimmungen`.

Zitate:
* **§ 58 StGB:** „Tritt ein zum Tatbild gehörender Erfolg erst ein, nachdem die mit Strafe bedrohte Tätigkeit abgeschlossen worden ist oder das mit Strafe bedrohte Verhalten aufgehört hat, so endet die Verjährungsfrist nicht, bevor sie entweder auch vom Eintritt des Erfolges ab verstrichen ist oder seit dem im § 57 Abs. 2 bezeichneten Zeitpunkt ihr Eineinhalbfaches, mindestens aber drei Jahre abgelaufen sind. … Begeht der Täter während der Verjährungsfrist neuerlich eine mit Strafe bedrohte Handlung, die auf der gleichen schädlichen Neigung beruht, so tritt die Verjährung nicht ein, bevor auch für diese Tat die Verjährungsfrist abgelaufen ist. … In die Verjährungsfrist werden nicht eingerechnet: … die Zeit, während der nach einer gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann, soweit das Bundes-Verfassungsgesetz, BGBl. Nr. 1/1930, und Abs. 4 nichts anderes bestimmen; … die Zeit zwischen der erstmaligen Vernehmung als Beschuldigter, der erstmaligen Androhung oder Ausübung von Zwang gegen den Täter wegen der Tat (§§ 93 Abs. 1, 105 Abs. 1 StPO), der ersten staatsanwaltlichen Anordnung oder Antragstellung auf Durchführung oder Bewilligung von im 8. Hauptstück der StPO geregelten Ermittlungsmaßnahmen und Beweisaufnahmen zur Aufklärung des gegen den Täter gerichteten Verdachts, der Anordnung der Fahndung oder Festnahme, des Antrags auf Verhängung der Untersuchungshaft oder der Einbringung der Anklage, einschließlich vergleichbarer Maßnahmen der Europäischen Staatsanwaltschaft, und der rechtskräftigen Beendigung des Verfahrens; … die Zeit bis zur Vollendung des 28. Lebensjahres des Opfers einer strafbaren Handlung gegen Leib und Leben, gegen die Freiheit oder gegen die sexuelle Integrität und Selbstbestimmung, wenn das Opfer zur Zeit der Tatbegehung minderjährig war; … die Probezeit nach § 203 Abs. 1 StPO, die Fristen zur Zahlung eines Geldbetrages samt allfälliger Schadensgutmachung und zur Erbringung gemeinnütziger Leistungen samt allfälligem Tatfolgenausgleich (§§ 200 Abs. 2 und 3, 201 Abs. 1 und 3 StPO), sowie die Zeit von der Stellung eines Ersuchens der Staatsanwaltschaft gemäß § 204 Abs. 3 StPO bis zur Mitteilung des Konfliktreglers über die Ausgleichsvereinbarungen und ihre Erfüllung (§ 204 Abs. 4 StPO). … Eine nach den vorstehenden Absätzen eingetretene Hemmung der Verjährung bleibt wirksam, auch wenn durch eine spätere Änderung des Gesetzes die Tat im Zeitpunkt der Hemmung nach dem neuen Recht bereits verjährt gewesen wäre. … Wird die Tat nur auf Verlangen oder mit Ermächtigung eines dazu Berechtigten verfolgt, so wird der Lauf der Verjährung nicht dadurch gehemmt, daß die Verfolgung nicht verlangt oder die Ermächtigung nicht erteilt wird.“
* **§ 59 StGB:** „Die Vollstreckbarkeit einer lebenslangen Freiheitsstrafe, einer Freiheitsstrafe von mehr als zehn Jahren, einer wegen einer strafbaren Handlung nach dem fünfundzwanzigsten Abschnitt verhängten Strafe und einer Unterbringung in einem forensisch-therapeutischen Zentrum oder in einer Anstalt oder für gefährliche Rückfallstäter verjährt nicht. … Die Vollstreckbarkeit anderer Strafen, einer Abschöpfung der Bereicherung, eines Verfalls und vorbeugender Maßnahmen erlischt durch Verjährung. Die Frist für die Verjährung beginnt mit der Rechtskraft der Entscheidung, in der auf die Strafe, den Verfall oder die vorbeugende Maßnahme erkannt worden ist. … Die Frist beträgt fünfzehn Jahre, wenn auf Freiheitsstrafe von mehr als einem Jahr, aber nicht mehr als zehn Jahren erkannt worden ist; zehn Jahre, wenn auf Freiheitsstrafe von mehr als drei Monaten, aber nicht mehr als einem Jahr oder auf eine Geldstrafe unter Festsetzung einer Ersatzfreiheitsstrafe von mehr als drei Monaten erkannt worden ist; fünf Jahre in allen übrigen Fällen. … Ist gleichzeitig auf mehrere Strafen oder vorbeugende Maßnahmen erkannt worden, so richtet sich die Verjährung der Vollstreckbarkeit aller dieser Strafen oder Maßnahmen nach der Strafe oder Maßnahme, für die die längste Verjährungsfrist vorgesehen ist. Sind eine Freiheitsstrafe und eine Geldstrafe gleichzeitig verhängt worden, so ist zur Berechnung der Verjährungsfrist die Ersatzfreiheitsstrafe zur Freiheitsstrafe hinzuzurechnen.“
* **§ 60 StGB:** „Wird gegen den Verurteilten in der Verjährungsfrist auf eine neue Strafe oder vorbeugende Maßnahme erkannt, so tritt die Verjährung der Vollstreckbarkeit nicht ein, bevor nicht auch die Vollstreckbarkeit dieser Strafe oder vorbeugenden Maßnahme erloschen ist. … In die Verjährungsfrist werden nicht eingerechnet: … die Probezeit im Fall einer bedingten Nachsicht der Strafe oder der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder im Fall einer bedingten Entlassung; … Zeiten, für die dem Verurteilten ein Aufschub des Vollzuges einer Freiheitsstrafe, es sei denn wegen Vollzugsuntauglichkeit, oder der Zahlung einer Geldstrafe gewährt worden ist; … Zeiten, in denen der Verurteilte auf behördliche Anordnung angehalten worden ist; … Zeiten, in denen sich der Verurteilte im Ausland aufgehalten hat. … Der Vollzug der Freiheitsstrafe oder der mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme unterbricht die Verjährung. Hört die Unterbrechung auf, ohne daß der Verurteilte endgültig entlassen wird, so beginnt die Verjährungsfrist unbeschadet der Bestimmungen des Abs. 2 von neuem zu laufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 58 (59 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 59 (3), § 60 (5). Nicht abgefragt: VwGH und VfGH.
* **§ 58, OGH RS0122421** (`ECLI:AT:OGH0002:2007:RS0122421`, 2026-06-30): »Die (Anlauf-)Hemmung der Verjährungsfrist gemäß der Z 3 des § 58 Abs 3 StGB gilt für die in dieser Bestimmung aufgelisteten strafbaren Handlungen, nicht aber für zeitlich spätere, dazu in (ungleichartige) Realkonkurrenz tretende strafbare Handlungen, die in der bezeichneten Vorschrift nicht aufscheinen.« Im Modell die Tatsache `opferschutzdelikt`.
* **§ 58, OGH RS0128998** (`ECLI:AT:OGH0002:2013:RS0128998`, 2026-09-22): »Bei Tatmehrheit verjähren die einzelnen Taten - abgesehen vom Fall des § 58 Abs 2 StGB - grundsätzlich jeweils für sich.« Das Modell rechnet je Tat; nur `ende58Abs2` verbindet zwei Taten.
* **§ 58, OGH RS0092129** (`ECLI:AT:OGH0002:1980:RS0092129`, 2026-06-30): »Die rechtliche Gewißheit der abermaligen Täterschaft muß in einem Richterspruch - Urteil oder Strafverfügung - verkörpert sein« Im Modell ist die neue Tat eine Eingabe.
* **§ 58:** RS0113960 (Idealkonkurrenz), RS0092145 (Gerichtsanhängigkeit, ältere Fassung), RS0086365 und RS0116876 (FinStrG), RS0118545 (Verjährung als materieller Strafaufhebungsgrund), RS0092020 (gleiche schädliche Neigung, siehe `StGB.Begriffsbestimmungen`), RS0090571 (Begriff der Tat) gelesen, nicht übernommen.
* **§ 59, OGH RS0092162** (`ECLI:AT:OGH0002:1994:RS0092162`, 2006-02-15): »Die Frist der Vollstreckbarkeitsverjährung beginnt mit der Rechtskraft des Strafurteils zu laufen; allerdings ist in die laufende Verjährungsfrist (ua) die Probezeit einer bedingten Strafnachsicht nicht einzurechnen.« Bestätigt § 59 Abs 2 und § 60 Abs 2 Z 1.
* **§ 59:** RS0091817 (nach Rechtskraft nur Vollstreckungsverjährung) und RS0086526 (FinStrG als Sonderregel) gelesen.
* **§ 60, OGH RS0120541** (`ECLI:AT:OGH0002:2006:RS0120541`, 2006-02-15): »Die Ablaufhemmung der Frist für die Vollstreckbarkeitsverjährung fällt bereits mit Ablauf der Probezeit und nicht erst einem danach gefassten Beschluss auf endgültige Strafnachsicht hinweg.« Im Modell zählt die Probezeit in Tagen (`Zeiten.probezeit`).
* **§ 60:** RS0091817, RS0092162, RS0086526 (wie § 59) und RS0091774 (Rechtssatz ohne weiteren Inhalt) gelesen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 58 Abs 3 Z 3 rechnet „die Zeit bis zur Vollendung des 28. Lebensjahres“ nicht ein. Das Modell lässt die Frist am 28. Geburtstag des Opfers beginnen (Annahme, `anlaufhemmung_grenze`).
* § 59 Abs 3 und 4 vergleichen Ersatzfreiheitsstrafen mit Monaten; das Modell nimmt Freiheitsstrafe und Ersatzfreiheitsstrafe in vollen Monaten (Annahme).
* §§ 58 Abs 3 und 60 Abs 2 sagen nicht, wie sich überlappende nicht einzurechnende Zeiten zählen; das Modell nimmt sie als getrennte Tage (Annahme).

## Befunde

* **Späterer Erfolg (`spaeterer_erfolg`):** Bei fünf Jahren Frist, Tatende 1. 1. 2020 und Erfolg 1. 1. 2024 endet die Frist am 1. 7. 2027 (siebeneinhalb Jahre nach der Tat), nicht erst 2029; bei einem Jahr Frist gilt die Mindestdauer von drei Jahren.
* **Anlaufhemmung (`anlaufhemmung_grenze`):** Opfer am 10. 5. 2010 geboren, Tat 2025: Die zehnjährige Frist beginnt am 10. 5. 2038 und endet am 10. 5. 2048.
* **Vollstreckungsfristen (`vollstreckung_grenzen`):** Zehn Jahre Freiheitsstrafe: fünfzehn Jahre Frist; zehn Jahre und ein Monat: unverjährbar. Drei Monate: fünf Jahre; drei Monate und ein Monat: zehn.
* **Zusammenrechnung (`ersatzfreiheitsstrafe_hinzu`):** Zehn Monate Freiheitsstrafe und eine Geldstrafe mit drei Monaten Ersatzfreiheitsstrafe zusammen: dreizehn Monate, fünfzehn Jahre Frist.

**Annahmen:** Daten als Kalendertage, Fristen nach § 68; nicht einzurechnende Zeiten in Tagen. Die gleiche schädliche Neigung (§ 58 Abs 2) ist eine Wertung.

## Nicht modelliert

Nichts außer den unter „Annahmen“ genannten Vereinfachungen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Verjaehrungsablauf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.AllgemeinerTeil (Verjaehrung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Das spätere zweier Daten. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Das frühere zweier Daten. -/
def frueher (a b : Datum) : Datum := if Datum.le a b then a else b

/-! ## § 58 -/

/-- § 58 Abs 1: Tritt der Erfolg nach dem Ende des Verhaltens ein, endet die Frist (`n` Jahre) nicht vor dem früheren
    Zeitpunkt aus: Frist ab Erfolg, oder eineinhalbfache Frist (mindestens drei Jahre) ab Tatende.
    @key p58/abs1 -/
def ende58Abs1 (n : Nat) (tatende erfolg : Datum) : Datum :=
  spaeter (Datum.plusJahre tatende n)
    (frueher (Datum.plusJahre erfolg n) (Datum.plusMonate tatende (max (18 * n) 36)))

/-- Ende der Frist nach § 58 Abs 2: ein Tag, oder offen, weil die gleiche schädliche Neigung offen ist und beide Enden
    verschieden sind. Eigener Typ, damit „offen“ nicht mit „unverjährbar“ (`none` in `ende`) verwechselt wird. -/
inductive Abs2Ende where
  | am (d : Datum)
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Abs2Ende := Verfeinerbar.flach Abs2Ende.offen

/-- § 58 Abs 2: Neue Tat in der Frist aus der gleichen schädlichen Neigung: keine Verjährung vor Ablauf der Frist für die
    neue Tat; offen, wenn die Neigung offen ist und die neue Frist später endet (sonst ändert die Neigung nichts).
    @key p58/abs2 -/
def ende58Abs2 (ende1 ende2 tat2 : Datum) (gleicheNeigung : Wertung) : Abs2Ende :=
  if Datum.le tat2 ende1 then
    match gleicheNeigung with
    | .ja => .am (spaeter ende1 ende2)
    | .nein => .am ende1
    | .offen => if spaeter ende1 ende2 = ende1 then .am ende1 else .offen
  else .am ende1

/-- **Satz (Monotonie):** Wer die gleiche schädliche Neigung entscheidet, ändert kein entschiedenes Ende. -/
theorem ende58Abs2_monoton (e1 e2 t : Datum) : Monoton (fun w : Wertung => ende58Abs2 e1 e2 t w) := by
  intro w w' h
  rcases h with rfl | rfl
  · show ende58Abs2 e1 e2 t .offen = .offen ∨ ende58Abs2 e1 e2 t .offen = ende58Abs2 e1 e2 t w'
    unfold ende58Abs2
    by_cases ht : Datum.le t e1 = true
    · by_cases hs : spaeter e1 e2 = e1
      · cases w' <;> simp [ht, hs]
      · cases w' <;> simp [ht, hs]
    · simp [ht]
  · exact Or.inr rfl

/-- § 58 Abs 3a: Eine nach den Abs 1 bis 3 eingetretene Hemmung bleibt wirksam, auch wenn die Tat nach einer späteren
    Gesetzesänderung im Zeitpunkt der Hemmung schon verjährt gewesen wäre.
    @key p58/abs3a -/
def hemmungBleibtWirksam (eingetreten : Bool) (_nachNeuemRechtSchonVerjaehrt : Bool) : Bool := eingetreten

/-- **Befund (Abs 3a):** Eine spätere Gesetzesänderung nimmt der eingetretenen Hemmung nichts. -/
theorem abs3a_spaetere_aenderung_unerheblich :
    hemmungBleibtWirksam true true = true ∧ hemmungBleibtWirksam true false = true ∧
    hemmungBleibtWirksam false true = false := by decide

/-- § 58 Abs 3 Z 3: Beginn der Frist bei Opfern, die zur Tatzeit minderjährig waren (Opferschutzdelikte): frühestens am
    28. Geburtstag.
    @key p58/abs3/z3 -/
def beginnZ3 (tatende geburtOpfer : Datum) (opferschutzdelikt : Bool) : Datum :=
  if opferschutzdelikt && Datum.lt tatende (Datum.plusJahre geburtOpfer 18) then
    spaeter tatende (Datum.plusJahre geburtOpfer 28)
  else tatende

/-- § 58 Abs 3 Z 1, 2, 4 und Abs 4: nicht eingerechnete Tage; Zeiten, in denen nur das Verlangen oder die Ermächtigung
    fehlt, hemmen nicht.
    @key p58/abs3/satz1, p58/abs3/z1, p58/abs3/z2, p58/abs3/z4, p58/abs4 -/
def hemmungstage (gesetzlichesHindernis davonOhneVerlangen verfahren diversion : Nat) : Nat :=
  (gesetzlichesHindernis - davonOhneVerlangen) + verfahren + diversion

/-- Ende der Verfolgungsverjährung einer Tat (`none` bei Unverjährbarkeit). -/
def ende (frist : Verjaehrung) (tatende : Datum) (erfolg : Option Datum) (geburtOpfer : Option Datum)
    (opferschutzdelikt : Bool) (tage : Nat) : Option Datum :=
  match frist with
  | .unverjaehrbar => none
  | .jahre n =>
    let b := match geburtOpfer with
      | some g => beginnZ3 tatende g opferschutzdelikt
      | none => tatende
    let e := match erfolg with
      | some x => ende58Abs1 n b x
      | none => Datum.plusJahre b n
    some (Datum.plusTage e tage)

/-- **Befund (Abs 1):** Fünf Jahre Frist, Erfolg vier Jahre nach Tatende: Ende siebeneinhalb Jahre nach der Tat; ein Jahr
    Frist: drei Jahre Mindestdauer, aber nicht über ein Jahr ab Erfolg hinaus. -/
theorem spaeterer_erfolg :
    ende58Abs1 5 ⟨2020, 1, 1⟩ ⟨2024, 1, 1⟩ = ⟨2027, 7, 1⟩ ∧ ende58Abs1 5 ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ = ⟨2026, 1, 1⟩ ∧
    ende58Abs1 1 ⟨2020, 1, 1⟩ ⟨2022, 6, 1⟩ = ⟨2023, 1, 1⟩ ∧ ende58Abs1 1 ⟨2020, 1, 1⟩ ⟨2020, 6, 1⟩ = ⟨2021, 6, 1⟩ ∧
    ende58Abs1 1 ⟨2020, 1, 1⟩ ⟨2020, 9, 1⟩ = ⟨2021, 9, 1⟩ := by decide

/-- **Befund (Abs 2):** Neue Tat in der Frist mit gleicher Neigung verlängert, nach Fristende nicht; offene Neigung offen. -/
theorem abs2_beispiel :
    ende58Abs2 ⟨2026, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2025, 1, 1⟩ .ja = .am ⟨2030, 1, 1⟩ ∧
    ende58Abs2 ⟨2026, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2025, 1, 1⟩ .nein = .am ⟨2026, 1, 1⟩ ∧
    ende58Abs2 ⟨2026, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2026, 1, 1⟩ .ja = .am ⟨2030, 1, 1⟩ ∧
    ende58Abs2 ⟨2026, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2026, 1, 2⟩ .ja = .am ⟨2026, 1, 1⟩ ∧
    ende58Abs2 ⟨2026, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2026, 1, 2⟩ .offen = .am ⟨2026, 1, 1⟩ ∧
    ende58Abs2 ⟨2026, 1, 1⟩ ⟨2025, 6, 1⟩ ⟨2025, 1, 1⟩ .offen = .am ⟨2026, 1, 1⟩ ∧
    ende58Abs2 ⟨2026, 1, 1⟩ ⟨2030, 1, 1⟩ ⟨2025, 1, 1⟩ .offen = .offen := by decide

/-- **Befund (Abs 3 Z 3, Grenzfall 18):** Opfer geboren 10. 5. 2010: Tat am 9. 5. 2028 (minderjährig) gehemmt bis
    10. 5. 2038; Tat am 10. 5. 2028 (volljährig) nicht; ohne Opferschutzdelikt nicht (RS0122421). -/
theorem anlaufhemmung_grenze :
    beginnZ3 ⟨2028, 5, 9⟩ ⟨2010, 5, 10⟩ true = ⟨2038, 5, 10⟩ ∧ beginnZ3 ⟨2028, 5, 10⟩ ⟨2010, 5, 10⟩ true = ⟨2028, 5, 10⟩ ∧
    beginnZ3 ⟨2025, 1, 1⟩ ⟨2010, 5, 10⟩ false = ⟨2025, 1, 1⟩ ∧
    ende (.jahre 10) ⟨2025, 1, 1⟩ none (some ⟨2010, 5, 10⟩) true 0 = some ⟨2048, 5, 10⟩ := by decide +kernel

/-- **Befund (Abs 3 und 4):** Hemmung verschiebt das Ende um die Tage; fehlendes Verlangen hemmt nicht. -/
theorem hemmung_beispiel :
    hemmungstage 100 100 0 0 = 0 ∧ hemmungstage 100 40 10 5 = 75 ∧
    ende (.jahre 5) ⟨2020, 1, 1⟩ none none false (hemmungstage 0 0 31 0) = some ⟨2025, 2, 1⟩ ∧
    ende .unverjaehrbar ⟨2020, 1, 1⟩ none none false 0 = none := by decide +kernel

/-! ## § 59 -/

/-- Verhängte Sanktion. -/
inductive Sanktion where
  | lebenslang
  /-- Freiheitsstrafe in Monaten -/
  | freiheitsstrafe (monate : Nat)
  /-- Geldstrafe mit Ersatzfreiheitsstrafe in Monaten -/
  | geldstrafe (ersatzMonate : Nat)
  /-- Unterbringung in einem forensisch-therapeutischen Zentrum oder in einer Anstalt für gefährliche Rückfallstäter -/
  | unterbringungUnverjaehrbar
  /-- andere vorbeugende Maßnahme, Abschöpfung der Bereicherung, Verfall -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 59 Abs 1 und 3: Vollstreckungsverjährung einer Sanktion. Unverjährbar nach dem 25. Abschnitt ist nur eine
    „Strafe“ (Abs 1); Abschöpfung, Verfall und andere vorbeugende Maßnahmen verjähren nach Abs 3 in fünf Jahren (bei
    gleichzeitiger Strafe gilt Abs 4).
    @key p59/abs1, p59/abs3 -/
def frist59 (abschnitt25 : Bool) : Sanktion → Verjaehrung
  | .lebenslang => .unverjaehrbar
  | .unterbringungUnverjaehrbar => .unverjaehrbar
  | .freiheitsstrafe m =>
    if abschnitt25 || 120 < m then .unverjaehrbar else if 12 < m then .jahre 15 else if 3 < m then .jahre 10 else .jahre 5
  | .geldstrafe e => if abschnitt25 then .unverjaehrbar else if 3 < e then .jahre 10 else .jahre 5
  | .sonstige => .jahre 5

/-- Die längere zweier Fristen. -/
def laenger : Verjaehrung → Verjaehrung → Verjaehrung
  | .unverjaehrbar, _ => .unverjaehrbar
  | _, .unverjaehrbar => .unverjaehrbar
  | .jahre a, .jahre b => .jahre (max a b)

/-- § 59 Abs 4: Bei gleichzeitig verhängten Sanktionen gilt die längste Frist; Freiheits- und Geldstrafe werden mit der
    Ersatzfreiheitsstrafe zusammengerechnet.
    @key p59/abs4/satz1, p59/abs4/satz2 -/
def fristGemeinsam (abschnitt25 : Bool) (freiheitsstrafe ersatz : Option Nat) (andere : List Sanktion) : Verjaehrung :=
  let haupt : Verjaehrung :=
    match freiheitsstrafe, ersatz with
    | some m, some e => frist59 abschnitt25 (.freiheitsstrafe (m + e))
    | some m, none => frist59 abschnitt25 (.freiheitsstrafe m)
    | none, some e => frist59 abschnitt25 (.geldstrafe e)
    | none, none => .jahre 0
  andere.foldl (fun v s => laenger v (frist59 abschnitt25 s)) haupt

/-- § 59 Abs 2: Die Frist beginnt mit der Rechtskraft; § 60 Abs 2 und 3: nicht eingerechnete Tage, Neubeginn nach einer
    Unterbrechung durch Vollzug.
    @key p59/abs2/satz1, p59/abs2/satz2, p60/abs3/satz1, p60/abs3/satz2 -/
def vollstreckbarBis (frist : Verjaehrung) (rechtskraft : Datum) (unterbrechungEnde : Option Datum) (tage : Nat) :
    Option Datum :=
  match frist with
  | .unverjaehrbar => none
  | .jahre n => some (Datum.plusTage (Datum.plusJahre (unterbrechungEnde.getD rechtskraft) n) tage)

/-- **Befund (Grenzfälle Abs 1 und 3):** -/
theorem vollstreckung_grenzen :
    frist59 false (.freiheitsstrafe 120) = .jahre 15 ∧ frist59 false (.freiheitsstrafe 121) = .unverjaehrbar ∧
    frist59 false (.freiheitsstrafe 12) = .jahre 10 ∧ frist59 false (.freiheitsstrafe 13) = .jahre 15 ∧
    frist59 false (.freiheitsstrafe 3) = .jahre 5 ∧ frist59 false (.freiheitsstrafe 4) = .jahre 10 ∧
    frist59 false (.geldstrafe 3) = .jahre 5 ∧ frist59 false (.geldstrafe 4) = .jahre 10 ∧
    frist59 true (.freiheitsstrafe 1) = .unverjaehrbar ∧ frist59 true (.geldstrafe 1) = .unverjaehrbar ∧
    frist59 false .sonstige = .jahre 5 ∧ frist59 true .sonstige = .jahre 5 ∧
    frist59 false .lebenslang = .unverjaehrbar := by decide

/-- **Befund (Abs 4 Satz 2):** Zehn Monate Freiheitsstrafe und drei Monate Ersatzfreiheitsstrafe zählen als dreizehn. -/
theorem ersatzfreiheitsstrafe_hinzu :
    fristGemeinsam false (some 10) (some 3) [] = .jahre 15 ∧ fristGemeinsam false (some 10) none [] = .jahre 10 ∧
    fristGemeinsam false (some 2) none [.geldstrafe 2, .unterbringungUnverjaehrbar] = .unverjaehrbar ∧
    fristGemeinsam false none (some 4) [.sonstige] = .jahre 10 := by decide

/-! ## § 60 -/

/-- Nicht einzurechnende Zeiten nach § 60 Abs 2, in Tagen. -/
structure Zeiten where
  /-- Z 1: Probezeit -/
  probezeit : Nat
  /-- Z 2: Aufschub des Vollzugs oder der Zahlung -/
  aufschub : Nat
  /-- davon Aufschub wegen Vollzugsuntauglichkeit (wird eingerechnet) -/
  davonVollzugsuntauglich : Nat
  /-- Z 3: behördliche Anhaltung -/
  anhaltung : Nat
  /-- Z 4: Aufenthalt im Ausland -/
  ausland : Nat
  deriving Repr

/-- § 60 Abs 2: Summe der nicht eingerechneten Tage.
    @key p60/abs2/satz1, p60/abs2/z1, p60/abs2/z2, p60/abs2/z3, p60/abs2/z4 -/
def Zeiten.tage (z : Zeiten) : Nat := z.probezeit + (z.aufschub - z.davonVollzugsuntauglich) + z.anhaltung + z.ausland

/-- § 60 Abs 1: Neue Strafe in der Frist: keine Verjährung, bevor auch die neue erloschen ist.
    @key p60/abs1 -/
def ende60Abs1 (ende1 : Option Datum) (neuErkannt : Datum) (ende2 : Option Datum) : Option Datum :=
  match ende1, ende2 with
  | none, _ => none
  | some e1, none => if Datum.le neuErkannt e1 then none else some e1
  | some e1, some e2 => if Datum.le neuErkannt e1 then some (spaeter e1 e2) else some e1

/-- **Befund (§ 60):** Aufschub wegen Vollzugsuntauglichkeit hemmt nicht; Neubeginn nach Unterbrechung; neue
    unverjährbare Strafe in der Frist hält die Vollstreckbarkeit offen. -/
theorem vollstreckung_60 :
    Zeiten.tage ⟨0, 30, 30, 0, 0⟩ = 0 ∧ Zeiten.tage ⟨10, 30, 10, 5, 3⟩ = 38 ∧
    vollstreckbarBis (.jahre 5) ⟨2020, 3, 1⟩ none 0 = some ⟨2025, 3, 1⟩ ∧
    vollstreckbarBis (.jahre 5) ⟨2020, 3, 1⟩ (some ⟨2022, 6, 30⟩) 0 = some ⟨2027, 6, 30⟩ ∧
    ende60Abs1 (some ⟨2025, 3, 1⟩) ⟨2024, 1, 1⟩ none = none ∧
    ende60Abs1 (some ⟨2025, 3, 1⟩) ⟨2024, 1, 1⟩ (some ⟨2029, 1, 1⟩) = some ⟨2029, 1, 1⟩ ∧
    ende60Abs1 (some ⟨2025, 3, 1⟩) ⟨2025, 3, 2⟩ (some ⟨2029, 1, 1⟩) = some ⟨2025, 3, 1⟩ := by decide +kernel

/-- **Befund (Abs 4, Einzelfälle):** Nur Freiheitsstrafe oder nur Geldstrafe folgen dem Abs 3; ohne Strafe bleibt nur
    die Frist der anderen Sanktionen (neutraler Wert `.jahre 0`). Neue Strafe nach Fristende ändert nichts. -/
theorem einzelstrafen_und_spaete_neue_strafe :
    fristGemeinsam false (some 13) none [] = .jahre 15 ∧ fristGemeinsam false none (some 13) [] = .jahre 10 ∧
    fristGemeinsam false none none [] = .jahre 0 ∧ fristGemeinsam false none none [.sonstige] = .jahre 5 ∧
    ende60Abs1 (some ⟨2025, 3, 1⟩) ⟨2025, 3, 2⟩ none = some ⟨2025, 3, 1⟩ := by decide +kernel

/-- **Befund (Abs 1 und 4):** Auch eine unter „andere“ genannte Strafe nach dem 25. Abschnitt verjährt nicht und zieht die
    gleichzeitigen Sanktionen mit; ohne den 25. Abschnitt bleibt es bei fünf Jahren. -/
theorem abschnitt25_in_anderen :
    fristGemeinsam true none none [.freiheitsstrafe 1] = .unverjaehrbar ∧
    fristGemeinsam false none none [.freiheitsstrafe 1] = .jahre 5 ∧
    fristGemeinsam true none none [.sonstige] = .jahre 5 := by decide

end AustrianLawLean.StGB.Verjaehrungsablauf
