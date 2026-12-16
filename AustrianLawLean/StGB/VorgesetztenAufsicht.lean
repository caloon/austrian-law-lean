import AustrianLawLean.Grundlagen.Wertung

/-!
# Verletzung der Aufsichtspflicht, Unterlassen der Meldung, Handeln auf Befehl (§§ 321h, 321i, 321j StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgerufen am 15. Dezember 2026), CC BY 4.0. StGB (Gesetzesnummer `10002296`): § 321h `NOR40166572`, § 321i `NOR40166573`, § 321j `NOR40166574`.

Die drei Paragraphen verweisen auf „diesen Abschnitt“ (den fünfundzwanzigsten Abschnitt des Besonderen Teils, den § 325 StGB nennt). Sie bauen auf § 321g Abs. 2 (Begriff „Vorgesetzter“) auf, den ein anderes Paket behandelt; dieses Modul importiert ihn nicht und führt „Vorgesetzter“ als Wertung des Aufrufers. Das Verhältnis zum Allgemeinen Teil (§ 7 Abs. 1: nur vorsätzliches Handeln ist strafbar, wenn das Gesetz nichts anderes bestimmt) ist ein Parameter (`Handeln`, `vorsatz`), keine stille Annahme.

Zitate:
* **§ 321h Abs. 1 StGB:** „Ein Vorgesetzter (§ 321g Abs. 2), der es unterlässt, einen Untergebenen, der seiner tatsächlichen Befehls- oder Führungsgewalt und Kontrolle untersteht, gehörig zu beaufsichtigen, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen, wenn der Untergebene eine Tat nach diesem Abschnitt begeht, deren Bevorstehen dem Vorgesetzten erkennbar war und die er hätte verhindern können.“
* **§ 321h Abs. 2 StGB:** „Wer als Vorgesetzter (§ 321g Abs. 2) eine im Abs. 1 mit Strafe bedrohte Handlung fahrlässig begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 321i StGB:** „Ein Vorgesetzter (§ 321g Abs. 2), der es unterlässt, eine Tat nach diesem Abschnitt, die ein Untergebener begangen hat, unverzüglich den für die Untersuchung oder Verfolgung solcher Taten zuständigen Stellen zur Kenntnis zu bringen, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 321j StGB:** „Der Täter ist wegen einer Tat nach den §§ 321b bis 321i nicht zu bestrafen, wenn er die Tat in Ausführung eines militärischen Befehls oder einer sonstigen Anordnung von vergleichbarer Bindungswirkung begeht, sofern der Täter nicht erkennt, dass der Befehl oder die Anordnung rechtswidrig ist und deren Rechtswidrigkeit auch nicht offensichtlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026 (`tools/paket_vorbereiten.py`, je Paragraph die ersten zehn Treffer, mit Text): § 321h 0 Treffer, § 321i 0 Treffer, § 321j 0 Treffer. Es gibt also keinen Rechtssatz, der zu den drei Paragraphen etwas sagt; das Modell folgt allein dem Wortlaut. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung vorliegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt, das Modell entscheidet sie nicht):
* § 321h Abs. 1 „gehörig zu beaufsichtigen“, „erkennbar“, „hätte verhindern können“: unbestimmte Rechtsbegriffe. Sie sind Wertungen des Aufrufers (Voreinstellung `.offen`); ein Maßstab steht weder im Wortlaut noch in einem gelesenen Rechtssatz.
* § 321h Abs. 2 „fahrlässig begeht“: Der Wortlaut verweist auf die „im Abs. 1 mit Strafe bedrohte Handlung“ und senkt nur die Schuldform. Das Modell liest daher denselben objektiven Tatbestand wie in Abs. 1 (Lesart des Wortlauts; Abs. 1 nennt weder Vorsatz noch Fahrlässigkeit, zum Vorsatz siehe § 7 Abs. 1 StGB im Modul `StGB.AllgemeinerTeil`).
* § 321i „unverzüglich“ und „zuständigen Stellen“: Wer rechtzeitig und bei der richtigen Stelle meldet, verwirklicht den Tatbestand nicht; ob eine Meldung unverzüglich war, ist eine Wertung (`gemeldet`). Eine Frist in Tagen nennt der Wortlaut nicht.
* § 321j „sofern“: Der Satz hat die Form: nicht zu bestrafen, wenn A, sofern B und C nicht. Das Modell liest A und die beiden Verneinungen als gemeinsame Voraussetzung des Strafausschlusses. Fehlt eine, sagt § 321j nichts über die Strafbarkeit (`keineWirkung`), weder „strafbar“ noch „straflos“.
* § 321j „§§ 321b bis 321i“: Die Bereichsangabe schließt § 321a und § 321k aus (Grenzfälle `bereich_grenzen`). Für § 321k siehe `StGB.VerbrechenAggression`.

## Befunde

* **§ 321h Abs. 1 (`aufsicht_beispiele`, `strafrahmen_abs1`):** Strafbar ist die Aufsichtspflichtverletzung nur, wenn alle sechs Merkmale zusammentreffen (Vorgesetzter, Untergebener untersteht, nicht gehörig beaufsichtigt, Tat eines Untergebenen nach dem Abschnitt, Bevorstehen erkennbar, Verhinderung möglich) und vorsätzlich gehandelt wird; Rahmen sechs Monate bis fünf Jahre Freiheitsstrafe (6 und 60 Monate).
* **§ 321h Abs. 2 (`abs2_beispiele`, `abs2_milder_als_abs1`, `abs2_ohne_untergrenze`):** Fahrlässig begangen gilt Freiheitsstrafe „bis zu drei Jahren“ (36 Monate); der Wortlaut nennt keine Untergrenze (`vonMonate = none`, kein Umkehrschluss auf 0 oder auf die Untergrenze von Abs. 1). Das Höchstmaß ist niedriger als in Abs. 1.
* **Feststehend schlägt offen (`fehlendes_merkmal_schlaegt_offen`):** Steht ein Merkmal fest nicht vor, ist das Ergebnis „kein Tatbestand“, auch wenn andere Wertungen offen sind; „kein Tatbestand“ heißt nicht „straflos“, die Frage der Strafbarkeit nach anderen Normen bleibt außerhalb dieses Moduls.
* **§ 321i (`meldung_beispiele`, `meldung_erfolgt_kein_tatbestand`):** Der Tatbestand setzt voraus, dass die Tat eines Untergebenen vorliegt und nicht gemeldet wurde; wer die Meldung (unverzüglich, an zuständige Stellen) erstattet hat, erfüllt ihn nicht. Rahmen wie Abs. 1 von § 321h.
* **§ 321j (`befehl_beispiele`, `bereich_grenzen`, `erkennt_ja_keine_wirkung`, `offensichtlich_ja_keine_wirkung`):** Straflosigkeit setzt den Befehl und beide Verneinungen voraus; es gelten die Grenzfälle § 321a und § 321k (außerhalb), § 321b und § 321i (innerhalb des Bereichs). Weil § 321h und § 321i im Bereich liegen, kann auch eine Aufsichtspflichtverletzung auf Befehl straflos sein (`befehl_gilt_auch_fuer_321h`).

**Annahmen:** (1) „Vorgesetzter“, „untersteht“, „gehörig“, „erkennbar“, „verhindern können“, „unverzüglich“, Befehl oder Anordnung von vergleichbarer Bindungswirkung, „erkennt“ und „offensichtlich“ sind Wertungen des Aufrufers. (2) Die Schuldform ist Eingabe: § 321h Abs. 1 setzt Vorsatz voraus (§ 7 Abs. 1 StGB), Abs. 2 Fahrlässigkeit; wer weder vorsätzlich noch fahrlässig handelt, erfüllt § 321h nicht (kein Tatbestand). (3) Strafrahmen in ganzen Monaten (ein Jahr gleich zwölf Monate), nur Freiheitsstrafe: Der Wortlaut nennt keine Geldstrafe. (4) Der Strafausschluss nach § 321j ist als eigener Ausgang geführt; ob er Rechtfertigung, Entschuldigung oder bloßer Strafausschluss ist, sagt der Wortlaut („nicht zu bestrafen“) nicht, und das Modell entscheidet es nicht.

## Nicht modelliert

* Der Begriff „Vorgesetzter“ (§ 321g Abs. 2), die Tatbestände der §§ 321 bis 321g und der Begriff „Tat nach diesem Abschnitt“ im Einzelnen (Eingabe als Wertung).
* Strafzumessung im Rahmen, Versuch, Beteiligung, Konkurrenz zu § 321g, Verjährung (§ 57 StGB, im Modul `StGB.AllgemeinerTeil` für den fünfundzwanzigsten Abschnitt) und die Frage, ob Geldstrafe oder bedingte Nachsicht in Betracht kommen.
* Die Behörden, die für Untersuchung oder Verfolgung zuständig sind (§ 321i), und der Inhalt der Meldung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 321h bis 321j StGB (Verletzung der Aufsichtspflicht, Unterlassen der Meldung einer Straftat, Strafausschluss außerhalb des Anwendungsbereichs), Strafrahmen in Monaten, keine Rechtsprechung gefunden | `beurteile321h`, `beurteile321i`, `wirkung321j`, `fehlendes_merkmal_schlaegt_offen`

namespace AustrianLawLean.StGB.VorgesetztenAufsicht

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen einer Freiheitsstrafe in ganzen Monaten (lokal und schmal gehalten). `vonMonate = none`: Der Wortlaut nennt keine Untergrenze („bis zu …“). -/
structure Rahmen where
  /-- Untergrenze in Monaten, wenn der Wortlaut eine nennt. -/
  vonMonate : Option Nat
  /-- Höchstmaß in Monaten. -/
  bisMonate : Nat
  deriving DecidableEq, Repr

/-- Ganze Jahre als Monate. -/
def jahre (n : Nat) : Nat := 12 * n

/-- § 321h Abs. 1: Freiheitsstrafe von sechs Monaten bis zu fünf Jahren.
    @key p321h/abs1/satz1 -/
def rahmenAbs1 : Rahmen := ⟨some 6, jahre 5⟩

/-- § 321h Abs. 2: Freiheitsstrafe bis zu drei Jahren, ohne genannte Untergrenze.
    @key p321h/abs2 -/
def rahmenAbs2 : Rahmen := ⟨none, jahre 3⟩

/-- § 321i: Freiheitsstrafe von sechs Monaten bis zu fünf Jahren.
    @key p321i/t1/satz1 -/
def rahmen321i : Rahmen := ⟨some 6, jahre 5⟩

/-- Die Schuldform des Täters (Eingabe; § 321h Abs. 1 vorsätzlich, Abs. 2 fahrlässig). -/
inductive Handeln where
  /-- Vorsätzlich (Abs. 1). -/
  | vorsaetzlich
  /-- Fahrlässig (Abs. 2). -/
  | fahrlaessig
  /-- Weder vorsätzlich noch fahrlässig. -/
  | keines
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von § 321h oder § 321i. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das ist keine Aussage über die Strafbarkeit nach anderen Normen. -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt; Absatz der Strafdrohung und Strafrahmen. -/
  | strafbar (abs : Nat) (rahmen : Rahmen)
  /-- Mindestens eine Wertung ist offen und kein Merkmal fehlt feststehend. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Merkmale von § 321h Abs. 1 (Wertungen haben die Voreinstellung `.offen`). -/
structure Aufsicht where
  /-- Der Täter ist Vorgesetzter im Sinn des § 321g Abs. 2 (Wertung). -/
  vorgesetzter : Wertung := .offen
  /-- Der Untergebene untersteht der tatsächlichen Befehls- oder Führungsgewalt und Kontrolle des Täters (Wertung). -/
  untersteht : Wertung := .offen
  /-- Der Täter hat den Untergebenen gehörig beaufsichtigt (Wertung; `ja` heißt: kein Unterlassen). -/
  gehoerigBeaufsichtigt : Wertung := .offen
  /-- Der Untergebene begeht eine Tat nach dem fünfundzwanzigsten Abschnitt (Wertung). -/
  untergebenerBegehtTat : Wertung := .offen
  /-- Das Bevorstehen der Tat war dem Vorgesetzten erkennbar (Wertung). -/
  bevorstehenErkennbar : Wertung := .offen
  /-- Der Vorgesetzte hätte die Tat verhindern können (Wertung). -/
  haetteVerhindernKoennen : Wertung := .offen
  /-- Schuldform des Täters. -/
  handeln : Handeln
  deriving Repr

/-- Der objektive Tatbestand von § 321h Abs. 1 als Kleene-Konjunktion der sechs Merkmale; `nein` schlägt `offen`. -/
def objektiv (s : Aufsicht) : Wertung :=
  und (und (und s.vorgesetzter s.untersteht) (und (nicht s.gehoerigBeaufsichtigt) s.untergebenerBegehtTat))
    (und s.bevorstehenErkennbar s.haetteVerhindernKoennen)

/-- § 321h: Fehlt ein Merkmal feststehend, ist der Tatbestand nicht erfüllt; sonst ist bei offenen Wertungen das Ergebnis offen. Sind alle Merkmale erfüllt, gilt bei Vorsatz Abs. 1 (sechs Monate bis fünf Jahre), bei Fahrlässigkeit Abs. 2 (bis drei Jahre); ohne Verschulden kein Tatbestand, bei offener Schuldform offen.
    @key p321h/abs1/satz1, p321h/abs2 -/
def beurteile321h (s : Aufsicht) : Ergebnis :=
  match objektiv s with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match s.handeln with
    | .vorsaetzlich => .strafbar 1 rahmenAbs1
    | .fahrlaessig => .strafbar 2 rahmenAbs2
    | .keines => .keinTatbestand
    | .offen => .offen

/-- Ein Sachverhalt, in dem alle Merkmale erfüllt sind und der Täter vorsätzlich handelt (Beispiel). -/
def vollAufsicht : Aufsicht :=
  { vorgesetzter := .ja, untersteht := .ja, gehoerigBeaufsichtigt := .nein, untergebenerBegehtTat := .ja, bevorstehenErkennbar := .ja,
    haetteVerhindernKoennen := .ja, handeln := .vorsaetzlich }

/-- **Befund (§ 321h Abs. 1):** Alle Merkmale und Vorsatz: Abs. 1; fehlt ein Merkmal feststehend: kein Tatbestand; ist eines offen: offen. -/
theorem aufsicht_beispiele :
    beurteile321h vollAufsicht = .strafbar 1 ⟨some 6, 60⟩ ∧
    beurteile321h { vollAufsicht with vorgesetzter := .nein } = .keinTatbestand ∧
    beurteile321h { vollAufsicht with untersteht := .nein } = .keinTatbestand ∧
    beurteile321h { vollAufsicht with gehoerigBeaufsichtigt := .ja } = .keinTatbestand ∧
    beurteile321h { vollAufsicht with untergebenerBegehtTat := .nein } = .keinTatbestand ∧
    beurteile321h { vollAufsicht with bevorstehenErkennbar := .nein } = .keinTatbestand ∧
    beurteile321h { vollAufsicht with haetteVerhindernKoennen := .nein } = .keinTatbestand ∧
    beurteile321h { vollAufsicht with vorgesetzter := .offen } = .offen ∧
    beurteile321h { vollAufsicht with gehoerigBeaufsichtigt := .offen } = .offen ∧
    beurteile321h { vollAufsicht with haetteVerhindernKoennen := .offen } = .offen := by
  decide

/-- **Befund (§ 321h Abs. 1, Strafrahmen):** Sechs Monate bis fünf Jahre sind 6 und 60 Monate. -/
theorem strafrahmen_abs1 : rahmenAbs1 = ⟨some 6, 60⟩ := by decide

/-- **Befund (§ 321h Abs. 2):** Fahrlässig begangen gilt bis zu drei Jahren (36 Monate); ohne Verschulden kein Tatbestand; bei offener Schuldform offen. -/
theorem abs2_beispiele :
    beurteile321h { vollAufsicht with handeln := .fahrlaessig } = .strafbar 2 ⟨none, 36⟩ ∧
    beurteile321h { vollAufsicht with handeln := .keines } = .keinTatbestand ∧
    beurteile321h { vollAufsicht with handeln := .offen } = .offen := by
  decide

/-- **Befund (§ 321h Abs. 2, Untergrenze):** Der Wortlaut nennt keine Untergrenze; das Modell setzt keine (weder 0 noch die von Abs. 1). -/
theorem abs2_ohne_untergrenze : rahmenAbs2.vonMonate = none := rfl

/-- **Satz (Abs. 2 milder als Abs. 1):** Das Höchstmaß der Fahrlässigkeitsstrafe liegt unter dem der vorsätzlichen Tat (36 gegen 60 Monate). -/
theorem abs2_milder_als_abs1 : rahmenAbs2.bisMonate < rahmenAbs1.bisMonate := by decide

/-- **Satz (feststehend schlägt offen):** Ist ein Merkmal feststehend nicht erfüllt, ist das Ergebnis „kein Tatbestand“, auch wenn alle anderen Wertungen offen sind und die Schuldform offen ist. -/
theorem fehlendes_merkmal_schlaegt_offen (s : Aufsicht) (h : s.untersteht = .nein) : beurteile321h s = .keinTatbestand := by
  unfold beurteile321h objektiv
  cases s.vorgesetzter <;> cases s.gehoerigBeaufsichtigt <;> cases s.untergebenerBegehtTat <;> cases s.bevorstehenErkennbar <;>
    cases s.haetteVerhindernKoennen <;> simp [h, und, nicht]

/-- Nicht-Leerheit von `fehlendes_merkmal_schlaegt_offen`: Ein Sachverhalt mit offenen Wertungen und `untersteht = nein`. -/
example : beurteile321h { handeln := .offen, untersteht := .nein } = .keinTatbestand := by decide

/-- Die Merkmale von § 321i (Wertungen haben die Voreinstellung `.offen`). -/
structure Meldung where
  /-- Der Täter ist Vorgesetzter im Sinn des § 321g Abs. 2 (Wertung). -/
  vorgesetzter : Wertung := .offen
  /-- Ein Untergebener hat eine Tat nach dem fünfundzwanzigsten Abschnitt begangen (Wertung). -/
  untergebenerHatTatBegangen : Wertung := .offen
  /-- Die Tat wurde unverzüglich den für Untersuchung oder Verfolgung zuständigen Stellen zur Kenntnis gebracht (Wertung; `ja` heißt: kein Unterlassen). -/
  gemeldet : Wertung := .offen
  /-- Der Täter handelt vorsätzlich (Wertung; § 7 Abs. 1 StGB, der Wortlaut nennt keine Fahrlässigkeit). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- § 321i: Vorgesetzter, Tat eines Untergebenen, keine unverzügliche Meldung an die zuständigen Stellen, Vorsatz: Freiheitsstrafe von sechs Monaten bis zu fünf Jahren. Ein feststehend fehlendes Merkmal ergibt „kein Tatbestand“ (auch bei Fahrlässigkeit, die der Wortlaut nicht nennt), sonst offen.
    @key p321i/t1/satz1 -/
def beurteile321i (m : Meldung) : Ergebnis :=
  match und (und m.vorgesetzter m.untergebenerHatTatBegangen) (und (nicht m.gemeldet) m.vorsatz) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar 1 rahmen321i

/-- Ein Sachverhalt, in dem alle Merkmale von § 321i erfüllt sind (Beispiel). -/
def vollMeldung : Meldung :=
  { vorgesetzter := .ja, untergebenerHatTatBegangen := .ja, gemeldet := .nein, vorsatz := .ja }

/-- **Befund (§ 321i):** Voller Sachverhalt: sechs Monate bis fünf Jahre; Meldung erstattet, keine Tat, kein Vorgesetzter oder kein Vorsatz: kein Tatbestand; offene Wertung: offen. -/
theorem meldung_beispiele :
    beurteile321i vollMeldung = .strafbar 1 ⟨some 6, 60⟩ ∧
    beurteile321i { vollMeldung with gemeldet := .ja } = .keinTatbestand ∧
    beurteile321i { vollMeldung with untergebenerHatTatBegangen := .nein } = .keinTatbestand ∧
    beurteile321i { vollMeldung with vorgesetzter := .nein } = .keinTatbestand ∧
    beurteile321i { vollMeldung with vorsatz := .nein } = .keinTatbestand ∧
    beurteile321i { vollMeldung with gemeldet := .offen } = .offen ∧
    beurteile321i { vollMeldung with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Meldung erstattet):** Wer die Tat unverzüglich den zuständigen Stellen zur Kenntnis gebracht hat, erfüllt § 321i nicht, gleich wie die übrigen Wertungen ausfallen. -/
theorem meldung_erfolgt_kein_tatbestand (m : Meldung) (h : m.gemeldet = .ja) : beurteile321i m = .keinTatbestand := by
  unfold beurteile321i
  cases m.vorgesetzter <;> cases m.untergebenerHatTatBegangen <;> cases m.vorsatz <;> simp [h, und, nicht]

/-- Nicht-Leerheit von `meldung_erfolgt_kein_tatbestand`: Der volle Sachverhalt mit erstatteter Meldung. -/
example : beurteile321i { vollMeldung with gemeldet := .ja } = .keinTatbestand := by decide

/-- Die Tatnormen des fünfundzwanzigsten Abschnitts, die für die Bereichsangabe „§§ 321b bis 321i“ in § 321j von Belang sind (`andere`: jede übrige Norm). -/
inductive Tatnorm where
  /-- § 321a. -/
  | p321a
  /-- § 321b. -/
  | p321b
  /-- § 321c. -/
  | p321c
  /-- § 321d. -/
  | p321d
  /-- § 321e. -/
  | p321e
  /-- § 321f. -/
  | p321f
  /-- § 321g. -/
  | p321g
  /-- § 321h. -/
  | p321h
  /-- § 321i. -/
  | p321i
  /-- § 321k (Verbrechen der Aggression). -/
  | p321k
  /-- Jede andere Norm. -/
  | andere
  deriving DecidableEq, Repr

/-- Liegt die Norm in der Bereichsangabe „§§ 321b bis 321i“ von § 321j?
    @key p321j/t1/satz1 -/
def imBereich321j : Tatnorm → Bool
  | .p321b | .p321c | .p321d | .p321e | .p321f | .p321g | .p321h | .p321i => true
  | .p321a | .p321k | .andere => false

/-- Wirkung von § 321j. -/
inductive Wirkung where
  /-- Der Täter ist wegen der Tat nicht zu bestrafen. -/
  | nichtZuBestrafen
  /-- § 321j greift nicht: Er schließt die Strafe nicht aus. Das heißt nicht, dass der Täter strafbar ist; darüber sagt § 321j nichts. -/
  | keineWirkung
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 321j: Für eine Tat nach §§ 321b bis 321i ist der Täter nicht zu bestrafen, wenn er in Ausführung eines militärischen Befehls oder einer Anordnung von vergleichbarer Bindungswirkung handelt (Parameter befehl), sofern er die Rechtswidrigkeit nicht erkennt (Parameter erkennt) und sie auch nicht offensichtlich ist (Parameter offensichtlich). Fehlt eine Voraussetzung feststehend oder liegt die Norm außerhalb des Bereichs: `keineWirkung`; sonst bei offener Wertung `offen`.
    @key p321j/t1/satz1 -/
def wirkung321j (norm : Tatnorm) (befehl erkennt offensichtlich : Wertung) : Wirkung :=
  if imBereich321j norm then
    match und befehl (und (nicht erkennt) (nicht offensichtlich)) with
    | ja => .nichtZuBestrafen
    | nein => .keineWirkung
    | offen => .offen
  else .keineWirkung

/-- **Befund (§ 321j):** Befehl ohne Erkennen und ohne Offensichtlichkeit: nicht zu bestrafen; fehlt eine Voraussetzung feststehend: keine Wirkung; eine offene Wertung ohne feststehendes Fehlen: offen. -/
theorem befehl_beispiele :
    wirkung321j .p321g .ja .nein .nein = .nichtZuBestrafen ∧
    wirkung321j .p321g .nein .nein .nein = .keineWirkung ∧
    wirkung321j .p321g .ja .ja .nein = .keineWirkung ∧
    wirkung321j .p321g .ja .nein .ja = .keineWirkung ∧
    wirkung321j .p321g .offen .nein .nein = .offen ∧
    wirkung321j .p321g .ja .offen .nein = .offen ∧
    wirkung321j .p321g .ja .nein .offen = .offen ∧
    wirkung321j .p321g .ja .ja .offen = .keineWirkung ∧
    wirkung321j .p321g .nein .offen .offen = .keineWirkung := by
  decide

/-- **Befund (§ 321j, Bereich):** § 321b und § 321i liegen im Bereich, § 321a, § 321k und jede andere Norm nicht. -/
theorem bereich_grenzen :
    imBereich321j .p321a = false ∧ imBereich321j .p321b = true ∧ imBereich321j .p321i = true ∧
    imBereich321j .p321k = false ∧ imBereich321j .andere = false := by
  decide

/-- **Befund (§ 321j, Aufsichtspflicht):** Weil § 321h und § 321i im Bereich liegen, ist auch wegen dieser Taten ein Strafausschluss auf Befehl möglich. -/
theorem befehl_gilt_auch_fuer_321h :
    wirkung321j .p321h .ja .nein .nein = .nichtZuBestrafen ∧ wirkung321j .p321i .ja .nein .nein = .nichtZuBestrafen := by
  decide

/-- **Satz (außerhalb des Bereichs):** Für § 321a und § 321k greift § 321j nie, gleich wie die Wertungen ausfallen. -/
theorem ausserhalb_keine_wirkung (norm : Tatnorm) (h : imBereich321j norm = false) (b e o : Wertung) :
    wirkung321j norm b e o = .keineWirkung := by
  simp [wirkung321j, h]

/-- Nicht-Leerheit von `ausserhalb_keine_wirkung`: § 321k mit allen Voraussetzungen des Befehls. -/
example : wirkung321j .p321k .ja .nein .nein = .keineWirkung := by decide

/-- **Satz (Erkennen der Rechtswidrigkeit):** Erkennt der Täter, dass der Befehl rechtswidrig ist, hat § 321j keine Wirkung (innerhalb des Bereichs wie außerhalb). -/
theorem erkennt_ja_keine_wirkung (norm : Tatnorm) (b o : Wertung) : wirkung321j norm b .ja o = .keineWirkung := by
  cases norm <;> cases b <;> cases o <;> decide

/-- Nicht-Leerheit von `erkennt_ja_keine_wirkung`: § 321g mit Befehl, der Täter erkennt die Rechtswidrigkeit. -/
example : wirkung321j .p321g .ja .ja .nein = .keineWirkung := by decide

/-- **Satz (offensichtliche Rechtswidrigkeit):** Ist die Rechtswidrigkeit offensichtlich, hat § 321j keine Wirkung. -/
theorem offensichtlich_ja_keine_wirkung (norm : Tatnorm) (b e : Wertung) : wirkung321j norm b e .ja = .keineWirkung := by
  cases norm <;> cases b <;> cases e <;> decide

/-- Nicht-Leerheit von `offensichtlich_ja_keine_wirkung`: § 321g mit Befehl, die Rechtswidrigkeit ist offensichtlich. -/
example : wirkung321j .p321g .ja .nein .ja = .keineWirkung := by decide

end AustrianLawLean.StGB.VorgesetztenAufsicht
