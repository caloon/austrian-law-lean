import AustrianLawLean.StGB.VorgesetztenAufsicht

/-!
# Verbrechen der Aggression (§ 321k StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgerufen am 15. Dezember 2026), CC BY 4.0. StGB (Gesetzesnummer `10002296`): § 321k `NOR40173748`.

Das Modul prüft die drei Absätze: Abs. 1 (Einleiten oder Ausführen einer Angriffshandlung, zehn bis zu zwanzig Jahre), Abs. 2 (Planen oder Vorbereiten, fünf bis zu zehn Jahre) und Abs. 3 (Begriff „Angriffshandlung“). Es nutzt den lokalen Strafrahmen und den Ergebnistyp aus `StGB.VorgesetztenAufsicht` (beide sind dort schmal gehalten; ein allgemeiner Baustein für Strafdrohungen ist nicht Teil dieses Pakets).

Zitate:
* **§ 321k Abs. 1 StGB:** „Wer tatsächlich in der Lage ist, das politische oder militärische Handeln eines Staates zu kontrollieren oder zu lenken, und eine Angriffshandlung, die ihrer Art, ihrer Schwere und ihrem Umfang nach eine offenkundige Verletzung der Satzung der Vereinten Nationen darstellt, einleitet oder ausführt, ist mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“
* **§ 321k Abs. 2 StGB:** „Wer unter den in Abs. 1 bezeichneten Voraussetzungen eine solche Angriffshandlung plant oder vorbereitet, ist mit Freiheitsstrafe von fünf bis zu zehn Jahren zu bestrafen.“
* **§ 321k Abs. 3 StGB:** „Im Sinne des Abs. 1 bedeutet „Angriffshandlung“ eine gegen die Souveränität, die territoriale Unversehrtheit oder die politische Unabhängigkeit eines Staates gerichtete oder sonst mit der Satzung der Vereinten Nationen unvereinbare Anwendung von Waffengewalt durch einen anderen Staat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026 (`tools/paket_vorbereiten.py`, die ersten zehn Treffer, mit Text): § 321k 0 Treffer. Es liegt kein Rechtssatz vor; das Modell folgt allein dem Wortlaut. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung vorliegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt, das Modell entscheidet sie nicht):
* Abs. 1 „tatsächlich in der Lage ist, das politische oder militärische Handeln eines Staates zu kontrollieren oder zu lenken“: Der Täterkreis ist durch eine Tatsachenlage umschrieben, nicht durch ein Amt. Ob sie vorliegt, ist eine Wertung des Aufrufers.
* Abs. 1 „ihrer Art, ihrer Schwere und ihrem Umfang nach eine offenkundige Verletzung“: ein unbestimmter Rechtsbegriff, Wertung des Aufrufers. Der Wortlaut verlangt die Verletzung der Satzung der Vereinten Nationen; Abs. 3 verlangt für die Angriffshandlung selbst nur Unvereinbarkeit („sonst mit der Satzung … unvereinbar“). Beides ist also zu prüfen und wird getrennt geführt.
* Abs. 2 „unter den in Abs. 1 bezeichneten Voraussetzungen“: Das Modell liest, dass Täterlage und offenkundige Verletzung auch beim Planen oder Vorbereiten vorliegen müssen; nur die Handlung (planen oder vorbereiten statt einleiten oder ausführen) ist eine andere.
* Abs. 3 „durch einen anderen Staat“: Das Modell führt es als Tatsache (`durchAnderenStaat`); „anderer“ meint den Wortlaut nach einen anderen als den angegriffenen Staat, mehr sagt der Wortlaut nicht.
* „oder“ in Abs. 3: Ob eine Anwendung von Waffengewalt „gegen die Souveränität … gerichtet“ oder „sonst unvereinbar“ ist, genügt jeweils für sich (Lesart des Wortlauts, `unvereinbar_genuegt`).

## Befunde

* **Abs. 1 (`aggression_beispiele`, `rahmen_abs1`):** Einleiten oder Ausführen mit allen Voraussetzungen und Vorsatz: Freiheitsstrafe von zehn bis zu zwanzig Jahren (120 und 240 Monate).
* **Abs. 2 (`aggression_beispiele`, `rahmen_abs2`, `abs2_milder_als_abs1`):** Planen oder Vorbereiten unter denselben Voraussetzungen: fünf bis zu zehn Jahre (60 und 120 Monate); Unter- und Höchstgrenze liegen unter denen von Abs. 1.
* **Abs. 3 (`angriff_beispiele`, `ohne_waffengewalt_keine_angriffshandlung`, `unvereinbar_genuegt`):** Ohne Anwendung von Waffengewalt oder ohne einen anderen Staat als Handelnden gibt es keine Angriffshandlung; Waffengewalt genügt, wenn sie gegen Souveränität, territoriale Unversehrtheit oder politische Unabhängigkeit gerichtet oder sonst mit der Satzung unvereinbar ist.
* **Andere Handlungen (`andere_handlung_kein_tatbestand`):** Wer weder einleitet, ausführt, plant noch vorbereitet, erfüllt § 321k nicht, auch wenn alle anderen Wertungen offen sind. „Kein Tatbestand“ heißt nicht „straflos“.
* **Kein Befehlsschutz nach § 321j (`kein_strafausschluss_321j`):** § 321j nennt „§§ 321b bis 321i“; § 321k liegt außerhalb. Für § 321k hat § 321j also keine Wirkung (`StGB.VorgesetztenAufsicht.bereich_grenzen`).

**Annahmen:** (1) Die Wertungen (Täterlage, offenkundige Verletzung, gerichtet gegen einen Staat, unvereinbar mit der Satzung, Vorsatz) sind Eingaben mit der Voreinstellung `.offen`; Waffengewalt und Handelnder sind Tatsachen. (2) Die Schuldform ist Vorsatz (§ 7 Abs. 1 StGB); der Wortlaut nennt keine Fahrlässigkeit, ohne Vorsatz ist der Tatbestand nicht erfüllt. (3) Strafrahmen in ganzen Monaten, nur Freiheitsstrafe (lebenslange Freiheitsstrafe und Geldstrafe nennt der Wortlaut nicht). (4) Das Modell prüft nicht, ob die Tat im Inland oder im Ausland begangen wurde (Geltungsbereich, §§ 62 ff. StGB).

## Nicht modelliert

* Der Geltungsbereich (Inlands- und Auslandstaten), die Zuständigkeit der Gerichte, Verjährung und Immunität.
* Strafzumessung im Rahmen, Versuch, Beteiligung, Konkurrenz zu den übrigen Tatbeständen des Abschnitts.
* Die Satzung der Vereinten Nationen selbst und was „Souveränität“, „territoriale Unversehrtheit“ und „politische Unabhängigkeit“ bedeuten (Eingabe als Wertung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 321k StGB (Verbrechen der Aggression), Strafrahmen 10 bis 20 und 5 bis 10 Jahre, Angriffshandlung als Eingabe | `beurteile321k`, `unvereinbar_genuegt`

namespace AustrianLawLean.StGB.VerbrechenAggression

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.VorgesetztenAufsicht

/-- § 321k Abs. 1: Freiheitsstrafe von zehn bis zu zwanzig Jahren (120 bis 240 Monate).
    @key p321k/abs1 -/
def rahmenAbs1 : Rahmen := ⟨some (jahre 10), jahre 20⟩

/-- § 321k Abs. 2: Freiheitsstrafe von fünf bis zu zehn Jahren (60 bis 120 Monate).
    @key p321k/abs2 -/
def rahmenAbs2 : Rahmen := ⟨some (jahre 5), jahre 10⟩

/-- Die Handlung des Täters nach Abs. 1 und 2 (`andere`: jede nicht genannte Handlung). -/
inductive Handlung where
  /-- Einleiten einer Angriffshandlung (Abs. 1). -/
  | einleiten
  /-- Ausführen einer Angriffshandlung (Abs. 1). -/
  | ausfuehren
  /-- Planen einer Angriffshandlung (Abs. 2). -/
  | planen
  /-- Vorbereiten einer Angriffshandlung (Abs. 2). -/
  | vorbereiten
  /-- Jede andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Merkmale einer Angriffshandlung (Abs. 3). -/
structure Angriff where
  /-- Es wird Waffengewalt angewendet (Tatsache). -/
  waffengewalt : Bool
  /-- Die Anwendung geht von einem anderen Staat aus (Tatsache; „durch einen anderen Staat“). -/
  durchAnderenStaat : Bool
  /-- Die Anwendung ist gegen Souveränität, territoriale Unversehrtheit oder politische Unabhängigkeit eines Staates gerichtet (Wertung). -/
  gerichtetGegenStaat : Wertung := .offen
  /-- Die Anwendung ist sonst mit der Satzung der Vereinten Nationen unvereinbar (Wertung). -/
  unvereinbar : Wertung := .offen
  deriving Repr

/-- Abs. 3: „Angriffshandlung“ ist eine Anwendung von Waffengewalt durch einen anderen Staat, die gegen Souveränität, territoriale Unversehrtheit oder politische Unabhängigkeit eines Staates gerichtet oder sonst mit der Satzung unvereinbar ist.
    @key p321k/abs3 -/
def angriffshandlung (a : Angriff) : Wertung :=
  und (ofBool (a.waffengewalt && a.durchAnderenStaat)) (oder a.gerichtetGegenStaat a.unvereinbar)

/-- Die Merkmale von § 321k (Wertungen haben die Voreinstellung `.offen`). -/
structure Aggression where
  /-- Der Täter ist tatsächlich in der Lage, das politische oder militärische Handeln eines Staates zu kontrollieren oder zu lenken (Wertung). -/
  inFuehrungsposition : Wertung := .offen
  /-- Die Angriffshandlung stellt ihrer Art, Schwere und ihrem Umfang nach eine offenkundige Verletzung der Satzung der Vereinten Nationen dar (Wertung). -/
  offenkundigeVerletzung : Wertung := .offen
  /-- Die Merkmale der Angriffshandlung (Abs. 3). -/
  angriff : Angriff
  /-- Die Handlung des Täters. -/
  handlung : Handlung
  /-- Der Täter handelt vorsätzlich (Wertung; § 7 Abs. 1 StGB, Fahrlässigkeit nennt der Wortlaut nicht). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- § 321k: Eine Handlung, die weder einleitet, ausführt, plant noch vorbereitet, erfüllt den Tatbestand nicht. Sonst: Täterlage, Angriffshandlung (Abs. 3), offenkundige Verletzung und Vorsatz (Kleene-Konjunktion, `nein` schlägt `offen`); bei Erfüllung Abs. 1 (Einleiten, Ausführen: zehn bis zwanzig Jahre) oder Abs. 2 (Planen, Vorbereiten: fünf bis zehn Jahre).
    @key p321k/abs1, p321k/abs2 -/
def beurteile321k (s : Aggression) : Ergebnis :=
  match s.handlung with
  | .andere => .keinTatbestand
  | h =>
    match und (und s.inFuehrungsposition (angriffshandlung s.angriff)) (und s.offenkundigeVerletzung s.vorsatz) with
    | nein => .keinTatbestand
    | offen => .offen
    | ja => if h = .einleiten ∨ h = .ausfuehren then .strafbar 1 rahmenAbs1 else .strafbar 2 rahmenAbs2

/-- Eine Angriffshandlung mit allen Merkmalen (Beispiel). -/
def vollerAngriff : Angriff :=
  { waffengewalt := true, durchAnderenStaat := true, gerichtetGegenStaat := .ja, unvereinbar := .nein }

/-- Ein Sachverhalt, in dem alle Voraussetzungen erfüllt sind und der Täter einleitet (Beispiel). -/
def vollAggression : Aggression :=
  { inFuehrungsposition := .ja, offenkundigeVerletzung := .ja, angriff := vollerAngriff, handlung := .einleiten, vorsatz := .ja }

/-- **Befund (Abs. 3):** Waffengewalt durch einen anderen Staat, gerichtet gegen einen Staat: Angriffshandlung; ohne Waffengewalt oder ohne anderen Staat: keine; sonst offen, wenn die Wertungen offen sind. -/
theorem angriff_beispiele :
    angriffshandlung vollerAngriff = .ja ∧
    angriffshandlung { vollerAngriff with waffengewalt := false } = .nein ∧
    angriffshandlung { vollerAngriff with durchAnderenStaat := false } = .nein ∧
    angriffshandlung { vollerAngriff with gerichtetGegenStaat := .nein } = .nein ∧
    angriffshandlung { vollerAngriff with gerichtetGegenStaat := .offen } = .offen ∧
    angriffshandlung { vollerAngriff with unvereinbar := .offen } = .ja := by
  decide

/-- **Satz (keine Waffengewalt):** Ohne Anwendung von Waffengewalt gibt es keine Angriffshandlung, gleich wie die Wertungen ausfallen. -/
theorem ohne_waffengewalt_keine_angriffshandlung (a : Angriff) (h : a.waffengewalt = false) : angriffshandlung a = .nein := by
  simp [angriffshandlung, h, ofBool, und]

/-- Nicht-Leerheit von `ohne_waffengewalt_keine_angriffshandlung`: Der volle Angriff ohne Waffengewalt. -/
example : angriffshandlung { vollerAngriff with waffengewalt := false } = .nein := by decide

/-- **Satz (Lesart „oder“):** Ist die Anwendung von Waffengewalt durch einen anderen Staat sonst mit der Satzung unvereinbar, ist sie Angriffshandlung, auch wenn sie nicht gegen Souveränität, territoriale Unversehrtheit oder politische Unabhängigkeit gerichtet ist. -/
theorem unvereinbar_genuegt (a : Angriff) (hw : a.waffengewalt = true) (hs : a.durchAnderenStaat = true) (hu : a.unvereinbar = .ja) :
    angriffshandlung a = .ja := by
  cases hg : a.gerichtetGegenStaat <;> simp [angriffshandlung, hw, hs, hu, hg, ofBool, und, oder]

/-- Nicht-Leerheit von `unvereinbar_genuegt`: Nicht gerichtet, aber unvereinbar. -/
example : angriffshandlung { vollerAngriff with gerichtetGegenStaat := .nein, unvereinbar := .ja } = .ja := by decide

/-- **Befund (Abs. 1 und 2):** Einleiten und Ausführen ergeben Abs. 1 (120 bis 240 Monate), Planen und Vorbereiten Abs. 2 (60 bis 120 Monate); fehlt eine Voraussetzung feststehend: kein Tatbestand; eine offene Wertung: offen. -/
theorem aggression_beispiele :
    beurteile321k vollAggression = .strafbar 1 ⟨some 120, 240⟩ ∧
    beurteile321k { vollAggression with handlung := .ausfuehren } = .strafbar 1 ⟨some 120, 240⟩ ∧
    beurteile321k { vollAggression with handlung := .planen } = .strafbar 2 ⟨some 60, 120⟩ ∧
    beurteile321k { vollAggression with handlung := .vorbereiten } = .strafbar 2 ⟨some 60, 120⟩ ∧
    beurteile321k { vollAggression with inFuehrungsposition := .nein } = .keinTatbestand ∧
    beurteile321k { vollAggression with offenkundigeVerletzung := .nein } = .keinTatbestand ∧
    beurteile321k { vollAggression with vorsatz := .nein } = .keinTatbestand ∧
    beurteile321k { vollAggression with angriff := { vollerAngriff with waffengewalt := false } } = .keinTatbestand ∧
    beurteile321k { vollAggression with inFuehrungsposition := .offen } = .offen ∧
    beurteile321k { vollAggression with offenkundigeVerletzung := .offen } = .offen ∧
    beurteile321k { vollAggression with vorsatz := .offen } = .offen ∧
    beurteile321k { vollAggression with angriff := { vollerAngriff with gerichtetGegenStaat := .offen } } = .offen := by
  decide

/-- **Befund (Abs. 1, Strafrahmen):** Zehn bis zu zwanzig Jahre sind 120 und 240 Monate. -/
theorem rahmen_abs1 : rahmenAbs1 = ⟨some 120, 240⟩ := by decide

/-- **Befund (Abs. 2, Strafrahmen):** Fünf bis zu zehn Jahre sind 60 und 120 Monate. -/
theorem rahmen_abs2 : rahmenAbs2 = ⟨some 60, 120⟩ := by decide

/-- **Satz (Abs. 2 milder als Abs. 1):** Untergrenze und Höchstmaß von Abs. 2 liegen unter denen von Abs. 1. -/
theorem abs2_milder_als_abs1 : rahmenAbs2.bisMonate < rahmenAbs1.bisMonate ∧ (rahmenAbs2.vonMonate.getD 0) < (rahmenAbs1.vonMonate.getD 0) := by
  decide

/-- **Satz (andere Handlung):** Eine Handlung, die weder einleitet, ausführt, plant noch vorbereitet, erfüllt § 321k nicht, auch wenn alle Wertungen offen sind. -/
theorem andere_handlung_kein_tatbestand (s : Aggression) (h : s.handlung = .andere) : beurteile321k s = .keinTatbestand := by
  simp [beurteile321k, h]

/-- Nicht-Leerheit von `andere_handlung_kein_tatbestand`: Der volle Sachverhalt mit einer anderen Handlung. -/
example : beurteile321k { vollAggression with handlung := .andere } = .keinTatbestand := by decide

/-- **Befund (kein Befehlsschutz):** § 321j erfasst „§§ 321b bis 321i“; § 321k liegt außerhalb, ein Befehl schließt die Strafe nach § 321k nicht aus. -/
theorem kein_strafausschluss_321j (befehl erkennt offensichtlich : Wertung) :
    wirkung321j .p321k befehl erkennt offensichtlich = .keineWirkung :=
  ausserhalb_keine_wirkung .p321k rfl befehl erkennt offensichtlich

end AustrianLawLean.StGB.VerbrechenAggression
