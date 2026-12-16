import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zwingende Bewährungshilfe bei der bedingten Entlassung: gilt „In den Fällen der Z 1 bis 2“ auch für die Z 2a? (§ 50 Abs 2 StGB)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 50 (`NOR40105130`), § 52 (`NOR40105132`). Die Z 2a hat das Zweite
Gewaltschutzgesetz (BGBl. I Nr. 40/2009, ErläutRV 678 BlgNR 23. GP) mit Wirkung vom 1. Juni 2009 eingefügt.

Zitate:
* **§ 50 Abs 2 StGB:** „Bewährungshilfe ist stets anzuordnen, wenn ein Verurteilter 1. vor Verbüßung von zwei Dritteln einer Freiheitsstrafe (§ 46 Abs. 1), 2. aus einer Freiheitsstrafe wegen einer vor Vollendung des
  einundzwanzigsten Lebensjahres begangenen Tat, 2a. aus einer Freiheitsstrafe wegen einer strafbaren Handlung gegen die sexuelle Integrität und Selbstbestimmung, 3. aus einer mehr als fünfjährigen Freiheitsstrafe oder 4. aus lebenslanger
  Freiheitsstrafe bedingt entlassen wird. In den Fällen der Z 1 bis 2 ist von der Anordnung der Bewährungshilfe nur abzusehen, wenn nach der Art der Tat, der Person des Rechtsbrechers und seiner Entwicklung angenommen werden kann, dass er auch
  ohne eine solche Anordnung keine weiteren strafbaren Handlungen begehen werde.“
* **§ 52 Abs 3 Satz 2 StGB:** „In den Fällen des § 50 Abs. 2 Z 1 bis 3 ist jedenfalls nach Ablauf eines Jahres seit der Entlassung nach Einholung eines Berichtes des Bewährungshelfers und einer Stellungnahme des Leiters der zuständigen
  Geschäftsstelle für Bewährungshilfe zu entscheiden, ob die Anordnung der Bewährungshilfe weiterhin notwendig oder zweckmäßig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung und Materialien

Abfragen am 14. 12. 2026: `ris.py judikatur "StGB §50" --gericht Justiz --text` (19 Treffer, die ersten zehn gelesen), `ris.py judikatur "StGB §50 Abs2 Z2a" --gericht Justiz --text` (1 Treffer), der Entscheidungstext 11 Os 154/17g im RIS
(`JJT_20180130_OGH0002_0110OS00154_17G0000_000`) und die ErläutRV 678 BlgNR 23. GP (parlament.gv.at, im Original gelesen). **Die Frage ist vom OGH ausdrücklich entschieden:**
* **OGH 11 Os 154/17g** (30. 1. 2018, Nichtigkeitsbeschwerde zur Wahrung des Gesetzes; Rechtssatz **RS0131914** mit Beisatz T1): „Nach § 50 Abs 2 Z 2a StGB ist Bewährungshilfe stets anzuordnen, wenn ein Verurteilter aus einer Freiheitsstrafe
  wegen einer strafbaren Handlung gegen die sexuelle Integrität und Selbstbestimmung bedingt entlassen wird. Ein spezialpräventiv motiviertes (§ 50 Abs 2 letzter Satz StGB) Absehen davon sieht das Gesetz – anders als in den Fällen des § 50 Abs 2
  Z 1, Z 2 StGB – nicht vor.“ Der Beisatz des Rechtssatzes lautet gleich („anders als in den Fällen des § 50 Abs 2 Z 1, Z 2 StGB“). Das Gericht verweist dort auf WK² StGB § 50 Rz 6b f (im Original nicht nachgelesen). Der Beschluss des
  Oberlandesgerichts, der die Bewährungshilfe unterlassen hatte, verletzte nach dem Spruch ausdrücklich § 50 Abs 2 Z 2a StGB.
* **Materialien (ErläutRV 678 BlgNR 23. GP, zu Z 3, 5 und 6, § 50 Abs 2 Z 2a):** „Dazu soll in diesen Fällen eine engere und intensivere Kontrolle durch die obligatorisch anzuordnende Bewährungshilfe sowie die Anordnung von Weisungen […] dienen.“
  Von einer Möglichkeit, bei günstiger Prognose abzusehen, ist dort nicht die Rede.
* **Gesetzessystematik:** § 52 Abs 3 Satz 2 spricht von „§ 50 Abs. 2 Z 1 bis 3“; diese Reihe umfasst die Z 2a, weil sie zwischen Z 2 und Z 3 steht. In § 50 Abs 2 letzter Satz endet die Reihe bei der Z 2; die Z 2a folgt nach ihr. Auch vor
  der Einfügung der Z 2a (Fassung bis 31. 5. 2009) lautete der Satz „In den Fällen der Z 1 bis 2“; der Gesetzgeber hat ihn 2009 nicht geändert.

## Lesarten: reicht „Z 1 bis 2“ bis zur Z 2a?

Zwei Möglichkeiten (`Lesart`):
* **`nurZ1undZ2`:** Die Reihe „Z 1 bis 2“ umfasst die Ziffern 1 und 2. Bei der Z 2a ist die Bewährungshilfe ausnahmslos anzuordnen.
* **`bisZ2a`:** Die Z 2a steht in der Zählung zwischen Z 2 und Z 3 und ist von „Z 1 bis 2“ mitgemeint; auch bei der Z 2a ist bei günstiger Prognose von der Anordnung abzusehen.
Die Plattform Offenes Recht hat dieselbe Frage unabhängig als Mehrdeutigkeit gemeldet (https://offenesrecht.at/#/code/befund/9). **Ergebnis der Prüfung:** Der Wortlaut allein lässt die zweite Lesart nur zu, wenn man „bis 2“ als „bis einschließlich der
Einschaltung 2a“ liest, was dem Sprachgebrauch widerspricht; vor allem aber ist die Frage entschieden: Der OGH folgt der ersten Lesart (11 Os 154/17g, RS0131914). Die zweite Lesart bleibt im Modell als Gegenprobe und zeigt, was die Entscheidung
ausschließt. **Keine echte Mehrdeutigkeit mehr** (Wortlaut formal offen, geklärt durch den OGH).

## Befunde

* **Mehrdeutigkeit, vom OGH entschieden (`lesarten_weichen_ab_gdw`, `beispiel_sexualdelikt`):** Die Lesarten gehen genau dann verschieden aus, wenn die Entlassung unter die Z 2a fällt und die Prognose nicht feststehend ungünstig ist
  (günstig oder offen). Bei günstiger Prognose gilt: `nurZ1undZ2` ordnet an, `bisZ2a` sieht ab. Bei allen anderen Ziffern stimmen sie überein (`andere_ziffern_gleich`).
* **Nach der Entscheidung des OGH ist die Z 2a nie abzusehen (`ogh_z2a_zwingend`):** `nurZ1undZ2` ordnet bei der Z 2a bei jeder Prognose an, auch bei offener (`z2a_nie_offen`).
* **Abgesehen wird nur bei günstiger Prognose (`abzusehen_nur_bei_guenstiger_prognose`):** Bei ungünstiger Prognose ist stets anzuordnen (`unguenstig_stets_anordnen`); Z 3 und Z 4 kennen kein Absehen (`z3_z4_nie_abzusehen`).
* **Offene Prognose bleibt offen, nur wo Absehen möglich ist (`bewaehrungshilfe_monoton`, `bewaehrungshilfe_exakt`):** Das Ergebnis `offen` entsteht nur bei offener Prognose in einer Ziffer, die Absehen kennt; jede Verfeinerung der Prognose entscheidet es.

**Annahmen:** Das Modell prüft genau eine Ziffer; das Zusammentreffen mehrerer Ziffern (etwa eine Entlassung nach einem Sexualdelikt aus einer mehr als fünfjährigen Strafe, Z 2a und Z 3) ist nicht modelliert. Die Prognose („angenommen
werden kann, dass er auch ohne eine solche Anordnung keine weiteren strafbaren Handlungen begehen werde“) ist ein unbestimmter Rechtsbegriff und daher eine `Wertung` (Parameter), nie eine Voreinstellung.

## Nicht modelliert

* Die Voraussetzungen der bedingten Entlassung selbst (§ 46), Weisungen (§ 51), die Dauer der Anordnung (§ 50 Abs 3, mindestens ein Jahr bei Z 3, drei Jahre bei Z 4), die nachträgliche Anordnung und Aufhebung (§ 52 Abs 3), die gerichtliche Aufsicht
  bei Sexualstraftätern (§ 52a) und die bedingte Nachsicht (Abs 1).
* Die Anordnung bei einer Entlassung, die nicht unter eine Ziffer des Abs 2 fällt (dann Abs 1: nach Notwendigkeit oder Zweckmäßigkeit; das Modell sagt dazu nichts).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 50 Abs 2 Z 1 bis 4, § 52 Abs 3 StGB (Bewährungshilfe), OGH 11 Os 154/17g, RS0131914, ErläutRV 678 BlgNR 23. GP | `lesarten_weichen_ab_gdw`, `ogh_z2a_zwingend`, `z2a_nie_offen`, `unguenstig_stets_anordnen`, `bewaehrungshilfe_monoton`

namespace AustrianLawLean.StGB.Bewaehrungshilfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)

/-! ## Die Ziffern und die zwei Lesarten -/

/-- Die Ziffern des § 50 Abs 2 StGB, bei denen die Bewährungshilfe „stets“ anzuordnen ist. -/
inductive Ziffer where
  /-- Z 1: vor Verbüßung von zwei Dritteln einer Freiheitsstrafe bedingt entlassen. -/
  | z1
  /-- Z 2: aus einer Freiheitsstrafe wegen einer vor Vollendung des einundzwanzigsten Lebensjahres begangenen Tat. -/
  | z2
  /-- Z 2a: aus einer Freiheitsstrafe wegen einer strafbaren Handlung gegen die sexuelle Integrität und Selbstbestimmung. -/
  | z2a
  /-- Z 3: aus einer mehr als fünfjährigen Freiheitsstrafe. -/
  | z3
  /-- Z 4: aus lebenslanger Freiheitsstrafe. -/
  | z4
  deriving DecidableEq, Repr

/-- Die Lesarten zu „In den Fällen der Z 1 bis 2“ in § 50 Abs 2 letzter Satz StGB (siehe Dateikopf). -/
inductive Lesart where
  /-- „Z 1 bis 2“ sind die Ziffern 1 und 2; die Z 2a ist nicht erfasst (so der OGH, 11 Os 154/17g). -/
  | nurZ1undZ2
  /-- „Z 1 bis 2“ reicht auch über die eingeschaltete Z 2a (Gegenprobe, vom OGH nicht vertreten). -/
  | bisZ2a
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 50 Abs 2: Die Bewährungshilfe ist anzuordnen, ist nicht anzuordnen (Absehen), oder es steht nicht fest (offene Prognose). -/
inductive Ergebnis where
  /-- Die Bewährungshilfe ist anzuordnen. -/
  | anzuordnen
  /-- Von der Anordnung ist abzusehen. -/
  | abzusehen
  /-- Es steht nicht fest: Absehen ist vorgesehen, die Prognose ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 50 Abs 2 letzter Satz StGB: Kennt die Ziffer die Möglichkeit abzusehen? Z 1 und Z 2 immer; die Z 2a nur nach der Lesart `bisZ2a`; Z 3 und Z 4 nie. -/
def absehenVorgesehen (l : Lesart) (z : Ziffer) : Bool :=
  match z with
  | .z1 => true
  | .z2 => true
  | .z2a => decide (l = .bisZ2a)
  | .z3 => false
  | .z4 => false

/-- § 50 Abs 2 StGB: Das Ergebnis für eine Entlassung in einer Ziffer, je nach Lesart und Prognose. `prognose` ist `ja`, wenn „angenommen werden kann, dass er auch ohne eine solche Anordnung keine weiteren strafbaren Handlungen begehen werde“, `nein`,
    wenn das nicht angenommen werden kann, `offen`, wenn das nicht feststeht. Wo kein Absehen vorgesehen ist, ist die Anordnung zwingend, auch bei offener Prognose. -/
def bewaehrungshilfe (l : Lesart) (z : Ziffer) (prognose : Wertung) : Ergebnis :=
  if absehenVorgesehen l z then
    match prognose with
    | .ja => .abzusehen
    | .nein => .anzuordnen
    | .offen => .offen
  else .anzuordnen

/-- Die Lesart, der der OGH folgt (11 Os 154/17g, RS0131914). -/
def rechtsprechung : Lesart := .nurZ1undZ2

/-! ## Wann die Lesarten abweichen -/

/-- **Befund (Mehrdeutigkeit, entschieden):** Die Lesarten gehen genau dann verschieden aus, wenn die Entlassung unter die Z 2a fällt und die Prognose nicht feststehend ungünstig ist. -/
theorem lesarten_weichen_ab_gdw (z : Ziffer) (p : Wertung) :
    bewaehrungshilfe .nurZ1undZ2 z p ≠ bewaehrungshilfe .bisZ2a z p ↔ (z = .z2a ∧ p ≠ .nein) := by
  cases z <;> cases p <;> decide

/-- **Befund (Beispiel):** Bedingte Entlassung nach einem Sexualdelikt (Z 2a) bei günstiger Prognose: nach `nurZ1undZ2` ist die Bewährungshilfe anzuordnen, nach `bisZ2a` ist abzusehen. Bei der Z 1 und der Z 2 gehen beide gleich aus. -/
theorem beispiel_sexualdelikt :
    bewaehrungshilfe .nurZ1undZ2 .z2a .ja = .anzuordnen ∧ bewaehrungshilfe .bisZ2a .z2a .ja = .abzusehen ∧
    bewaehrungshilfe .nurZ1undZ2 .z1 .ja = .abzusehen ∧ bewaehrungshilfe .bisZ2a .z1 .ja = .abzusehen ∧
    bewaehrungshilfe .nurZ1undZ2 .z2 .ja = .abzusehen ∧ bewaehrungshilfe .bisZ2a .z2 .ja = .abzusehen := by
  decide

/-- **Befund (andere Ziffern):** Außer bei der Z 2a stimmen beide Lesarten überein. -/
theorem andere_ziffern_gleich (z : Ziffer) (p : Wertung) (h : z ≠ .z2a) :
    bewaehrungshilfe .nurZ1undZ2 z p = bewaehrungshilfe .bisZ2a z p := by
  cases z <;> cases p <;> simp_all [bewaehrungshilfe, absehenVorgesehen]

/-- **Befund (Entscheidung des OGH, 11 Os 154/17g):** Nach der Lesart des OGH ist die Bewährungshilfe bei der Z 2a bei jeder Prognose anzuordnen. -/
theorem ogh_z2a_zwingend (p : Wertung) : bewaehrungshilfe rechtsprechung .z2a p = .anzuordnen := by
  cases p <;> decide

/-- Nach der Lesart des OGH ist das Ergebnis bei der Z 2a nie offen. -/
theorem z2a_nie_offen (p : Wertung) : bewaehrungshilfe rechtsprechung .z2a p ≠ .offen := by
  rw [ogh_z2a_zwingend]
  decide

/-- Die Lesart `bisZ2a` behandelt die Z 2a wie die Z 1. -/
theorem bisZ2a_wie_z1 (p : Wertung) : bewaehrungshilfe .bisZ2a .z2a p = bewaehrungshilfe .bisZ2a .z1 p := by
  cases p <;> decide

/-! ## Absehen, Z 3 und Z 4 -/

/-- **Befund:** Abgesehen wird nur bei günstiger Prognose (in jeder Lesart und Ziffer). -/
theorem abzusehen_nur_bei_guenstiger_prognose (l : Lesart) (z : Ziffer) (p : Wertung)
    (h : bewaehrungshilfe l z p = .abzusehen) : p = .ja := by
  cases l <;> cases z <;> cases p <;> simp_all [bewaehrungshilfe, absehenVorgesehen]

/-- **Befund:** Bei feststehend ungünstiger Prognose ist stets anzuordnen. -/
theorem unguenstig_stets_anordnen (l : Lesart) (z : Ziffer) : bewaehrungshilfe l z .nein = .anzuordnen := by
  cases l <;> cases z <;> decide

/-- **Befund (Z 3 und Z 4):** Bei Entlassung aus einer mehr als fünfjährigen oder lebenslangen Freiheitsstrafe ist die Bewährungshilfe in jeder Lesart und bei jeder Prognose anzuordnen; „Feststehend schlägt offen“. -/
theorem z3_z4_nie_abzusehen (l : Lesart) (z : Ziffer) (hz : z = .z3 ∨ z = .z4) (p : Wertung) :
    bewaehrungshilfe l z p = .anzuordnen := by
  rcases hz with rfl | rfl <;> cases l <;> cases p <;> decide

/-! ## Schnittstelle für Offen-Ausgänge -/

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen`. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- **Satz (Monotonie):** Wer die Prognose entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem bewaehrungshilfe_monoton (l : Lesart) (z : Ziffer) : Monoton (bewaehrungshilfe l z) := by
  intro a a' h
  show bewaehrungshilfe l z a = .offen ∨ bewaehrungshilfe l z a = bewaehrungshilfe l z a'
  rcases h with rfl | rfl
  · cases l <;> cases z <;> simp [bewaehrungshilfe, absehenVorgesehen]
  · exact Or.inr rfl

/-- **Satz (Exaktheit):** Ist das Ergebnis offen, entscheiden zwei Verfeinerungen der Prognose (günstig, ungünstig) verschieden. -/
theorem bewaehrungshilfe_exakt (l : Lesart) (z : Ziffer) : Exakt (bewaehrungshilfe l z) := by
  intro a ha
  have hoffen : bewaehrungshilfe l z a = .offen := Decidable.of_not_not ha
  have hja : bewaehrungshilfe l z .ja ≠ .offen := by cases l <;> cases z <;> simp_all [bewaehrungshilfe, absehenVorgesehen]
  have hnein : bewaehrungshilfe l z .nein ≠ .offen := by cases l <;> cases z <;> simp_all [bewaehrungshilfe, absehenVorgesehen]
  have ha' : a = .offen := by
    cases a
    · exact absurd hoffen (by cases l <;> cases z <;> simp [bewaehrungshilfe, absehenVorgesehen])
    · exact absurd hoffen (by cases l <;> cases z <;> simp [bewaehrungshilfe, absehenVorgesehen])
    · rfl
  subst ha'
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, hja, hnein, ?_⟩
  show ¬ (bewaehrungshilfe l z .ja = .offen ∨ bewaehrungshilfe l z .ja = bewaehrungshilfe l z .nein)
  cases l <;> cases z <;> simp_all [bewaehrungshilfe, absehenVorgesehen]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Jeder Ausgang wird erreicht: anzuordnen (Z 3), abzusehen (Z 1, günstige Prognose), offen (Z 2, offene Prognose); bei der Z 2a nach der Lesart des OGH nie offen. -/
theorem beispiele_ausgaenge :
    bewaehrungshilfe rechtsprechung .z3 .ja = .anzuordnen ∧
    bewaehrungshilfe rechtsprechung .z1 .ja = .abzusehen ∧
    bewaehrungshilfe rechtsprechung .z2 .offen = .offen ∧
    bewaehrungshilfe rechtsprechung .z2a .offen = .anzuordnen ∧
    bewaehrungshilfe .bisZ2a .z2a .offen = .offen := by
  decide

end AustrianLawLean.StGB.Bewaehrungshilfe
