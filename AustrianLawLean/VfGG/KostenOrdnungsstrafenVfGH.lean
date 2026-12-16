import AustrianLawLean.Grundlagen.Wertung

/-!
# Kosten des Verfahrens und Ordnungsstrafen vor dem Verfassungsgerichtshof (§§ 27 und 28 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 27 (`NOR40263285`), § 28 (`NOR40147885`).

Zitate:
* **§ 27 VfGG:**
  * § 27 Satz 1: „Der Ersatz der Kosten des Verfahrens findet nur statt, wenn er in diesem Gesetz ausdrücklich vorgesehen ist.“
  * § 27 Satz 2: „Wird der Zuspruch von Kosten beantragt, so brauchen regelmäßig anfallende Kosten, insbesondere für den Antrag (die Beschwerde) und für die Teilnahme an Verhandlungen, nicht ziffernmäßig verzeichnet zu werden.“
* **§ 28 VfGG:**
  * § 28 Abs 1 Satz 1: „Über Personen, die die Amtshandlung des Verfassungsgerichtshofes stören oder durch ungeziemendes Benehmen den Anstand verletzen, kann der Vorsitzende, wenn Ermahnung erfolglos geblieben ist, eine Ordnungsstrafe bis zur Höhe von 109 Euro und, falls diese uneinbringlich ist, Haft bis zu drei Tagen verhängen.“
  * § 28 Abs 1 Satz 2: „Bei erschwerenden Umständen ist die selbstständige oder gleichzeitige Verhängung einer Haftstrafe bis zur angegebenen Dauer zulässig.“
  * § 28 Abs 1 Satz 3: „Die gleichen Ordnungsstrafen kann der Verfassungsgerichtshof über Personen verhängen, die sich in Schriftsätzen einer beleidigenden Schreibweise bedienen.“
  * § 28 Abs 1 Satz 4: „Die Verhängung einer Ordnungsstrafe schließt die strafgerichtliche Verfolgung wegen derselben Handlung nicht aus.“
  * § 28 Abs 2: „Gegen Personen, die die Tätigkeit des Verfassungsgerichtshofes offenbar mutwillig in Anspruch nehmen oder in der Absicht einer Verschleppung der Angelegenheit unrichtige Angaben machen, kann der Verfassungsgerichtshof eine Mutwillensstrafe bis 109 Euro und im Fall der Uneinbringlichkeit Haft bis zu drei Tagen verhängen.“
  * § 28 Abs 3: „Die Ordnungs- und Mutwillensstrafen fließen dem Bund zu.“
  * § 28 Abs 4: „Zur Exekution der Beschlüsse des Vorsitzenden gemäß Abs. 1 oder des Verfassungsgerichtshofes gemäß Abs. 1 oder 2 sind die ordentlichen Gerichte berufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 27 (2 Treffer), § 28 (0 Treffer; 0 Treffer heißt nur, dass unter der Norm „VfGG §28“ im RIS (Justiz) nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH.
Beide Treffer zu § 27 sind gelesen und eingeordnet:
* **OGH RS0132387** (`ECLI:AT:OGH0002:2018:RS0132387`, 15Os140/18d; 2018-11-21): »Die Kosten des über einen Parteiantrag geführten Normenkontrollverfahrens sind Sonderkosten, die im gerichtlichen Anlassverfahren nach Maßgabe des dort anzuwendenden Prozessrechts bei der Kostenbestimmung zu berücksichtigen sind.« Einordnung: Ergänzung, nicht Auslegung des Wortlauts: Der Rechtssatz sagt, wo die Kosten eines Normenkontrollverfahrens über Parteiantrag abgerechnet werden (im Anlassverfahren), nicht, ob § 27 sie selbst zuspricht. Das Modell prüft nur § 27; der Rechtssatz ist nicht modelliert.
* **RFE0100035** (Landesgericht, `ECLI:AT:LG00929:2017:RFE0100035`, 2R35/17p; 2017-02-14): »Die Kosten der Normenkontrollverfahrens über Parteiantrag sind nebenprozessuale Kosten, über die im gerichtlichen Anlassverfahren abzusprechen ist. Die Frist zur Antragstellung nach § 54 Abs 2 ZPO für im Normenkontrollverfahren entstandene Vertretungskosten beginnt mit der Zustellung der Entscheidung des VfGH an die Parteien zu laufen. Nur eine über Auftrag des VfGH eingebrachte Stellungnahme des Verfahrensgegners ist als zur zweckentsprechenden Rechtsverfolgung notwendig anzusehen.« Einordnung: Entscheidung eines Landesgerichts (Rechtsmittelgericht), keine Rechtsprechung des VfGH; wie RS0132387 zur Abrechnung im Anlassverfahren; die Fristen nach § 54 Abs 2 ZPO sind nicht modelliert.

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Ob § 27 Satz 1 auch für Gebühren gilt:** Die Eingabengebühr (§ 17a VfGG) ist keine Kostenart des § 27, ihr Ersatz „im Fall des Obsiegens“ wird in `AustrianLawLean.VfGG.Eingabengebuehr` als nicht modelliert geführt; ob die Gebühr zu den „Kosten des Verfahrens“ gehört, sagt der Text nicht.
* **„regelmäßig anfallende Kosten“ (§ 27 Satz 2):** Die Aufzählung („insbesondere“) ist nicht abschließend; was sonst regelmäßig anfällt, ist eine Wertung (Eingabe).
* **Ermahnung bei beleidigenden Schriftsätzen (§ 28 Abs 1 Satz 3):** „Die gleichen Ordnungsstrafen“ verweist auf Art und Höhe der Strafen, nicht ausdrücklich auf das Erfordernis einer erfolglosen Ermahnung (Satz 1). Das Modell verlangt sie dort nicht (`verhaengungMoeglich_ermahnung_nur_bei_stoerung`).
* **Wer bei Störungen bestraft:** Satz 1 nennt den Vorsitzenden, nicht den Gerichtshof; das Modell lässt die Strafe des Gerichtshofes bei Störungen `offen`, nicht `nein`.
* **Haft neben der Geldstrafe (§ 28 Abs 1 Satz 2):** „bis zur angegebenen Dauer“ meint nach dem Satzbau die drei Tage aus Satz 1; ob bei gleichzeitiger Verhängung zusätzlich die Ersatzhaft möglich bleibt, sagt der Text nicht. Das Modell prüft beide Grenzen einzeln (je höchstens drei Tage).

## Befunde

* **Kostenersatz nur mit ausdrücklicher Vorschrift (`kostenersatzMoeglich_nie_ja`, `kostenersatz_faelle`):** § 27 Satz 1 allein liefert nie ein „ja“; ohne ausdrückliche Bestimmung ist der Ersatz ausgeschlossen, mit ihr hängt er von dieser Bestimmung ab (etwa § 41 VfGG, `AustrianLawLean.VfGG.KlageVermoegensrechtlichVfGH`).
* **Keine ziffernmäßige Verzeichnung für Regelkosten (`verzeichnung_faelle`):** Antrag, Beschwerde und Teilnahme an Verhandlungen brauchen keine; bei anderen Kosten sagt der Satz nichts.
* **Grenzen der Strafen (`strafeImRahmen_grenzen`):** 109 Euro und drei Tage sind erlaubt, 110 Euro und vier Tage nicht; selbständige oder gleichzeitige Haft nur als Ordnungsstrafe bei erschwerenden Umständen, nie neben der Mutwillensstrafe.
* **Wer wann bestraft (`verhaengung_faelle`):** Der Vorsitzende bei Störung nur nach erfolgloser Ermahnung; der Gerichtshof bei beleidigender Schreibweise und bei Mutwillen.
* **Bund, Exekution, Strafverfolgung (`strafe_fliesst_dem_bund_zu`, `exekution_ordentliche_gerichte`, `strafverfolgung_faelle`):** Beide Strafarten fließen dem Bund zu; die ordentlichen Gerichte führen Exekution; die Ordnungsstrafe schließt die strafgerichtliche Verfolgung nicht aus.

**Annahmen:**
* Beträge in ganzen Euro, Haft in ganzen Tagen. Die Höchstgrenzen sind die Zahlen des Textes (109 Euro, drei Tage).
* „Erschwerende Umstände“ und „erfolglose Ermahnung“ sind Eingaben (Tatsachen), keine Wertung des Modells.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 42 Mutanten, 42 gültig, 42 getötet, 0 überlebt, 0 ungültig.
* Satz ohne brechenden Mutanten: `verhaengungMoeglich_ermahnung_nur_bei_stoerung` (Aussage über die Gesamtheit der Fälle, die Einzelfälle werden von `strafart_faelle` getötet).
* Definitionen ohne Killer: keine.

## Nicht modelliert

* Die Höhe der Strafe im Einzelfall (Ermessen innerhalb der Grenzen), die Dauer der Ersatzhaft bei Teilzahlung, Rechtsmittel gegen Beschlüsse nach § 28, die Zuständigkeit der ordentlichen Gerichte im Einzelnen (Exekutionsordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 und 28 VfGG (Kostenersatz nur bei ausdrücklicher Vorschrift, Ordnungs- und Mutwillensstrafen), OGH RS0132387, LG RFE0100035 | `kostenersatzMoeglich_nie_ja`, `verzeichnung_faelle`, `verhaengung_faelle`, `strafeImRahmen_grenzen`, `strafe_fliesst_dem_bund_zu`, `exekution_ordentliche_gerichte`

namespace AustrianLawLean.VfGG.KostenOrdnungsstrafenVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 27: Kosten des Verfahrens -/

/-- § 27 Satz 1 VfGG: Der Ersatz der Kosten des Verfahrens findet nur statt, wenn er in diesem Gesetz ausdrücklich vorgesehen ist. Eingang: ausdrücklich vorgesehen. `nein`: Ersatz findet nicht statt;
    `offen`: das Erfordernis ist erfüllt, ob und wie weit ersetzt wird, regelt die ausdrückliche Vorschrift (§ 27 Satz 1 allein liefert nie ein „ja“).
    @key p27/t1/satz1 -/
def kostenersatzMoeglich : Bool → Wertung
  | true => .offen
  | false => .nein

/-- **Satz (beide Fälle):** Vorgesehen: offen; nicht vorgesehen: nein. -/
theorem kostenersatz_faelle : kostenersatzMoeglich true = .offen ∧ kostenersatzMoeglich false = .nein := by decide

/-- **Satz (nie „ja“ aus § 27 allein):** Für jeden Eingang ist das Ergebnis kein „ja“. -/
theorem kostenersatzMoeglich_nie_ja (b : Bool) : kostenersatzMoeglich b ≠ .ja := by
  cases b <;> simp [kostenersatzMoeglich]

/-- Die Art der Kosten, soweit § 27 Satz 2 sie nennt. -/
inductive Kostenart where
  /-- Kosten für den Antrag. -/
  | antrag
  /-- Kosten für die Beschwerde. -/
  | beschwerde
  /-- Kosten für die Teilnahme an Verhandlungen. -/
  | teilnahmeVerhandlung
  /-- Andere Kosten; die Wertung sagt, ob sie regelmäßig anfallen. -/
  | sonstige (regelmaessigAnfallend : Wertung)
  deriving DecidableEq, Repr

/-- Fallen die Kosten regelmäßig an? Die drei genannten Arten ja („insbesondere“), bei anderen entscheidet die Eingabe. -/
def regelmaessigAnfallend : Kostenart → Wertung
  | .antrag | .beschwerde | .teilnahmeVerhandlung => .ja
  | .sonstige w => w

/-- § 27 Satz 2 VfGG: Regelmäßig anfallende Kosten brauchen nicht ziffernmäßig verzeichnet zu werden. `nein`: nicht nötig; sonst sagt der Satz nichts (`offen`).
    @key p27/t1/satz2 -/
def verzeichnungNoetig (k : Kostenart) : Wertung :=
  match regelmaessigAnfallend k with
  | .ja => .nein
  | _ => .offen

/-- **Satz (Fälle, beidseitig):** Antrag, Beschwerde und Verhandlungsteilnahme: nicht nötig; andere Kosten: offen, auch wenn sie als nicht regelmäßig oder offen gelten. -/
theorem verzeichnung_faelle :
    verzeichnungNoetig .antrag = .nein ∧ verzeichnungNoetig .beschwerde = .nein ∧ verzeichnungNoetig .teilnahmeVerhandlung = .nein ∧
    verzeichnungNoetig (.sonstige .ja) = .nein ∧ verzeichnungNoetig (.sonstige .nein) = .offen ∧ verzeichnungNoetig (.sonstige .offen) = .offen := by
  decide

/-! ## § 28: Ordnungs- und Mutwillensstrafen -/

/-- Das Verhalten, das die Strafe auslösen kann. -/
inductive Verhalten where
  /-- Störung der Amtshandlung oder ungeziemendes Benehmen, das den Anstand verletzt (Abs 1 Satz 1). -/
  | stoerungOderUngeziemend
  /-- Beleidigende Schreibweise in Schriftsätzen (Abs 1 Satz 3). -/
  | beleidigendeSchreibweise
  /-- Offenbar mutwillige Inanspruchnahme des Gerichtshofes oder unrichtige Angaben in Verschleppungsabsicht (Abs 2). -/
  | mutwilleOderVerschleppung
  deriving DecidableEq, Repr

/-- Die Stelle, die straft. -/
inductive Organ where
  /-- Der Vorsitzende. -/
  | vorsitzender
  /-- Der Verfassungsgerichtshof. -/
  | gerichtshof
  deriving DecidableEq, Repr

/-- Die Art der Strafe. -/
inductive Strafart where
  /-- Ordnungsstrafe (Abs 1). -/
  | ordnungsstrafe
  /-- Mutwillensstrafe (Abs 2). -/
  | mutwillensstrafe
  deriving DecidableEq, Repr

/-- Die Strafart zum Verhalten: Ordnungsstrafe bei Störung und beleidigender Schreibweise, Mutwillensstrafe bei Mutwillen und Verschleppung. -/
def strafartFuer : Verhalten → Strafart
  | .stoerungOderUngeziemend | .beleidigendeSchreibweise => .ordnungsstrafe
  | .mutwilleOderVerschleppung => .mutwillensstrafe

/-- § 28 Abs 1 Satz 1 und 3, Abs 2 VfGG: Kann die Stelle für das Verhalten strafen? Bei Störung der Vorsitzende, wenn die Ermahnung erfolglos geblieben ist (sonst `nein`); bei beleidigender Schreibweise und bei Mutwillen
    der Gerichtshof. Zuordnungen, die der Text nicht nennt, sind `offen`. Die Ermahnung spielt nur bei Störung eine Rolle.
    @key p28/abs1/satz1
    @key p28/abs1/satz3
    @key p28/abs2 -/
def verhaengungMoeglich (v : Verhalten) (o : Organ) (ermahnungErfolglos : Bool) : Wertung :=
  match v, o with
  | .stoerungOderUngeziemend, .vorsitzender => Wertung.ofBool ermahnungErfolglos
  | .stoerungOderUngeziemend, .gerichtshof => .offen
  | .beleidigendeSchreibweise, .gerichtshof => .ja
  | .beleidigendeSchreibweise, .vorsitzender => .offen
  | .mutwilleOderVerschleppung, .gerichtshof => .ja
  | .mutwilleOderVerschleppung, .vorsitzender => .offen

/-- **Satz (Fälle, beidseitig):** Vorsitzender bei Störung: ja nach erfolgloser Ermahnung, nein ohne; Gerichtshof bei Störung offen; beleidigende Schreibweise und Mutwille: Gerichtshof ja, Vorsitzender offen. -/
theorem verhaengung_faelle :
    verhaengungMoeglich .stoerungOderUngeziemend .vorsitzender true = .ja ∧ verhaengungMoeglich .stoerungOderUngeziemend .vorsitzender false = .nein ∧
    verhaengungMoeglich .stoerungOderUngeziemend .gerichtshof true = .offen ∧ verhaengungMoeglich .beleidigendeSchreibweise .gerichtshof false = .ja ∧
    verhaengungMoeglich .beleidigendeSchreibweise .vorsitzender true = .offen ∧ verhaengungMoeglich .mutwilleOderVerschleppung .gerichtshof false = .ja ∧
    verhaengungMoeglich .mutwilleOderVerschleppung .vorsitzender false = .offen := by
  decide

/-- **Satz (Ermahnung nur bei Störung):** Bei beleidigender Schreibweise und bei Mutwille hängt das Ergebnis nicht von der Ermahnung ab; bei Störung durch den Vorsitzenden schon. -/
theorem verhaengungMoeglich_ermahnung_nur_bei_stoerung (o : Organ) :
    verhaengungMoeglich .beleidigendeSchreibweise o true = verhaengungMoeglich .beleidigendeSchreibweise o false ∧
    verhaengungMoeglich .mutwilleOderVerschleppung o true = verhaengungMoeglich .mutwilleOderVerschleppung o false ∧
    verhaengungMoeglich .stoerungOderUngeziemend .vorsitzender true ≠ verhaengungMoeglich .stoerungOderUngeziemend .vorsitzender false := by
  cases o <;> decide

/-- Höchstbetrag der Geldstrafe in ganzen Euro (Abs 1 Satz 1, Abs 2: „bis 109 Euro“). -/
def hoechstbetragEuro : Nat := 109

/-- Höchstdauer der Haft in Tagen (Abs 1 Satz 1, Abs 2: „Haft bis zu drei Tagen“). -/
def hoechstHaftTage : Nat := 3

/-- Eine verhängte Strafe. -/
structure Strafe where
  /-- Geldstrafe in ganzen Euro. -/
  geldEuro : Nat
  /-- Haft für den Fall der Uneinbringlichkeit der Geldstrafe, in Tagen (0: keine). -/
  ersatzhaftTage : Nat
  /-- Selbständige oder gleichzeitige Haftstrafe, in Tagen (0: keine). -/
  haftTage : Nat
  deriving DecidableEq, Repr

/-- § 28 Abs 1 Satz 1 und 2, Abs 2 VfGG: Die Strafe hält die Grenzen ein: Geldstrafe höchstens 109 Euro; Ersatzhaft höchstens drei Tage und nur neben einer Geldstrafe; eine selbständige oder gleichzeitige Haftstrafe
    nur als Ordnungsstrafe bei erschwerenden Umständen und höchstens drei Tage (die Mutwillensstrafe kennt nur die Ersatzhaft).
    @key p28/abs1/satz1
    @key p28/abs1/satz2
    @key p28/abs2 -/
def strafeImRahmen (art : Strafart) (erschwerendeUmstaende : Bool) (s : Strafe) : Bool :=
  decide (s.geldEuro ≤ hoechstbetragEuro) && decide (s.ersatzhaftTage ≤ hoechstHaftTage) &&
    (decide (s.ersatzhaftTage = 0) || decide (0 < s.geldEuro)) &&
    (decide (s.haftTage = 0) || (art == .ordnungsstrafe && erschwerendeUmstaende && decide (s.haftTage ≤ hoechstHaftTage)))

/-- **Satz (Grenzen, beidseitig):** 109 Euro und drei Tage Ersatzhaft sind erlaubt, 110 Euro und vier Tage nicht; Haft ohne Geldstrafe nur als Ordnungsstrafe bei erschwerenden Umständen (drei Tage ja, vier nein);
    Haftstrafe neben der Mutwillensstrafe und ohne erschwerende Umstände nicht; Ersatzhaft ohne Geldstrafe nicht. -/
theorem strafeImRahmen_grenzen :
    strafeImRahmen .ordnungsstrafe false ⟨109, 3, 0⟩ = true ∧ strafeImRahmen .ordnungsstrafe false ⟨110, 0, 0⟩ = false ∧
    strafeImRahmen .ordnungsstrafe false ⟨109, 4, 0⟩ = false ∧ strafeImRahmen .ordnungsstrafe true ⟨0, 0, 3⟩ = true ∧
    strafeImRahmen .ordnungsstrafe true ⟨0, 0, 4⟩ = false ∧ strafeImRahmen .ordnungsstrafe true ⟨50, 2, 3⟩ = true ∧
    strafeImRahmen .ordnungsstrafe false ⟨0, 0, 1⟩ = false ∧ strafeImRahmen .mutwillensstrafe true ⟨0, 0, 1⟩ = false ∧
    strafeImRahmen .mutwillensstrafe false ⟨109, 3, 0⟩ = true ∧ strafeImRahmen .ordnungsstrafe false ⟨0, 1, 0⟩ = false ∧
    strafeImRahmen .ordnungsstrafe false ⟨1, 1, 0⟩ = true := by
  decide

/-- **Satz (Strafart zum Verhalten):** Störung und beleidigende Schreibweise: Ordnungsstrafe; Mutwille und Verschleppung: Mutwillensstrafe. -/
theorem strafart_faelle :
    strafartFuer .stoerungOderUngeziemend = .ordnungsstrafe ∧ strafartFuer .beleidigendeSchreibweise = .ordnungsstrafe ∧
    strafartFuer .mutwilleOderVerschleppung = .mutwillensstrafe := by
  decide

/-- Wem die Strafe zufließt. -/
inductive Empfaenger where
  /-- Dem Bund. -/
  | bund
  /-- Einem Land. -/
  | land
  deriving DecidableEq, Repr

/-- § 28 Abs 3 VfGG: Die Ordnungs- und Mutwillensstrafen fließen dem Bund zu.
    @key p28/abs3 -/
def strafeFliesstZu : Strafart → Empfaenger
  | .ordnungsstrafe => .bund
  | .mutwillensstrafe => .bund

/-- **Satz:** Beide Strafarten fließen dem Bund zu. -/
theorem strafe_fliesst_dem_bund_zu (a : Strafart) : strafeFliesstZu a = .bund := by
  cases a <;> rfl

/-- Der Beschluss, der zu vollstrecken ist (Abs 4). -/
inductive Beschlussart where
  /-- Beschluss des Vorsitzenden nach Abs 1. -/
  | vorsitzenderAbs1
  /-- Beschluss des Gerichtshofes nach Abs 1. -/
  | gerichtshofAbs1
  /-- Beschluss des Gerichtshofes nach Abs 2. -/
  | gerichtshofAbs2
  deriving DecidableEq, Repr

/-- Die Stelle, die vollstreckt. -/
inductive Exekutionsstelle where
  /-- Die ordentlichen Gerichte. -/
  | ordentlicheGerichte
  /-- Der Verfassungsgerichtshof selbst. -/
  | gerichtshof
  deriving DecidableEq, Repr

/-- § 28 Abs 4 VfGG: Zur Exekution der Beschlüsse des Vorsitzenden nach Abs 1 oder des Gerichtshofes nach Abs 1 oder 2 sind die ordentlichen Gerichte berufen.
    @key p28/abs4 -/
def exekutionsstelle : Beschlussart → Exekutionsstelle
  | .vorsitzenderAbs1 | .gerichtshofAbs1 | .gerichtshofAbs2 => .ordentlicheGerichte

/-- **Satz:** Für jeden der drei Beschlüsse die ordentlichen Gerichte. -/
theorem exekution_ordentliche_gerichte (b : Beschlussart) : exekutionsstelle b = .ordentlicheGerichte := by
  cases b <;> rfl

/-- § 28 Abs 1 Satz 4 VfGG: Die Verhängung einer Ordnungsstrafe schließt die strafgerichtliche Verfolgung wegen derselben Handlung nicht aus. Eingang: Ordnungsstrafe verhängt. `nein`: schließt nicht aus;
    ohne verhängte Strafe sagt der Satz nichts (`offen`).
    @key p28/abs1/satz4 -/
def verfolgungAusgeschlossen : Bool → Wertung
  | true => .nein
  | false => .offen

/-- **Satz (beide Fälle).** -/
theorem strafverfolgung_faelle : verfolgungAusgeschlossen true = .nein ∧ verfolgungAusgeschlossen false = .offen := by decide

end AustrianLawLean.VfGG.KostenOrdnungsstrafenVfGH
