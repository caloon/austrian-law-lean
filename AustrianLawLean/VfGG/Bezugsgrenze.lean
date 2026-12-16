import AustrianLawLean.Grundlagen.Wertung

/-!
# Höchstgrenze der Bezüge der Mitglieder des Verfassungsgerichtshofes (§ 5i VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 5i (`NOR40263282`).

Das Modul erfasst die Obergrenze für die Summe aus der Geldentschädigung nach § 4 und den sonstigen Bezügen, Ruhebezügen und Entgelten von
Rechtsträgern, die der Kontrolle des Rechnungshofes unterliegen: Sie darf den Bezug eines Bundesministers nicht übersteigen (Abs 1), gilt für ehemalige Mitglieder mit
dem Ruhebezug und der Zulage anstelle der Geldentschädigung (Abs 2) und für Hinterbliebene (Abs 6). Übersteigt die Summe die Grenze, wird der Bezug nach § 4 gekürzt
(Abs 3); bei Ansprüchen gegen Organe der Europäischen Union gilt abweichend die Auszahlung nur im Ausmaß, um das die Summe der Unionsansprüche hinter der Grenze
zurückbleibt (Abs 4). Die Meldepflicht (Abs 5) ist als Wertung modelliert. Der Bezug eines Bundesministers ist ein **Parameter** (er wechselt und steht nicht im
Paragraphen). Die Stufen der Geldentschädigung stehen in `AustrianLawLean.VfGG.Geldentschaedigung`, Ruhebezug und Zulage in `AustrianLawLean.VfGG.Ruhebezug`.

Zitate:
* **§ 5i VfGG:**
  * § 5i Satz 1: „(Verfassungsbestimmung) (1) Die Geldentschädigung nach § 4 und die sonstigen Bezüge, Ruhebezüge und Entgelte, die ein Mitglied des Verfassungsgerichtshofes von einem Rechtsträger, der der Kontrolle des Rechnungshofes unterliegt, erhält, dürfen insgesamt den Bezug eines Bundesministers nicht übersteigen.“
  * § 5i Abs 2: „Für ehemalige Mitglieder des Verfassungsgerichtshofes ist Abs. 1 mit der Maßgabe anzuwenden, daß an die Stelle der Geldentschädigung nach § 4 der Ruhebezug (Zulage) nach den §§ 5b und 5c zu treten hat.“
  * § 5i Abs 3: „Übersteigt die Summe der Ansprüche nach Abs. 1 oder 2 die dort genannten Grenzen, so ist der Bezug nach § 4 entsprechend zu kürzen.“
  * § 5i Abs 4: „Hat ein Mitglied oder ehemaliges Mitglied des Verfassungsgerichtshofes einen Anspruch auf Geldleistungen auf Grund einer Tätigkeit oder früheren Tätigkeit in einem Organ der Europäischen Union, sind abweichend von Abs. 3 die Ansprüche nach den Abs. 1 oder 2 nur in dem Ausmaß auszuzahlen, um das die Summe der Ansprüche auf Geldleistungen (ausgenommen jene, die ausdrücklich als Abgeltung für durch den Wohnsitz am Dienstort entstehende Aufwendungen gewährt werden) von diesen Organen der Europäischen Union hinter der in den Abs. 1 oder 2 angeführten Höchstgrenze zurückbleibt.“
  * § 5i Abs 5: „Das Mitglied oder ehemalige Mitglied des Verfassungsgerichtshofes hat sämtliche der in den Abs. 1 bis 4 angeführten Ansprüche auf Geldleistungen sowie Änderungen derselben allen auszahlenden Stellen unverzüglich zu melden.“
  * § 5i Abs 6: „Die Abs. 1 bis 5 sind auch auf die Versorgungsbezüge der Hinterbliebenen von ehemaligen Mitgliedern des Verfassungsgerichtshofes anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer): § 5i VfGG ohne Treffer. Das heißt nur, dass unter der Norm „VfGG §5i“ im RIS
(Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat keinen Treffer; die Rechtsprechung des VfGH und des VwGH wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* **Verfassungsrang:** Der Text von Abs 1 beginnt im RIS mit dem Zusatz „(Verfassungsbestimmung)“; die Abs 2 bis 6 tragen ihn nicht. Das Modell unterscheidet den Rang nicht
  (es rechnet nur); ob die Kürzung nach Abs 3 und die Auszahlungsregel nach Abs 4 Verfassungsrang haben, sagt der Text nur für Abs 1.
* **Abs 6 und die Versorgungsbezüge:** Abs 2 ersetzt für ehemalige Mitglieder die Geldentschädigung durch den Ruhebezug (Zulage); für Hinterbliebene sagt Abs 6 nur, dass die
  Abs 1 bis 5 „auch auf die Versorgungsbezüge“ anzuwenden sind. Das Modell setzt den Versorgungsbezug an die Stelle des Bezuges nach § 4 (Annahme).
* **Abs 4 und die Geldleistungen der Union:** „Ausgenommen“ sind Leistungen, die ausdrücklich als Abgeltung für Aufwendungen am Dienstort durch den Wohnsitz gewährt werden; wann
  eine Leistung „ausdrücklich“ so gewährt wird, ist eine Tatsache des Einzelfalls und Eingabe des Modells (die Summe ohne diese Leistungen).

## Befunde

* **Die Grenze ist ein Höchstbetrag, kein Ziel (`grenzeEingehalten`):** Eine Summe genau in Höhe des Bezuges eines Bundesministers ist zulässig, ein Cent mehr nicht
  (`grenze_grenzen`).
* **Die Kürzung trifft nur den Bezug nach § 4 (`gekuerzterHauptbezug`):** Der Hauptbezug sinkt um den Überschuss, höchstens auf null; die sonstigen Bezüge bleiben unberührt, und
  übersteigen sie die Grenze schon allein, bleibt vom Hauptbezug nichts (`kuerzung_aequivalent`, `kuerzung_beispiele`).
* **Bei Unionsansprüchen gilt eine andere Rechnung (`auszahlbarMitUnion`):** Auszahlbar ist nur, was die Unionsansprüche (ohne Wohnsitzabgeltung) von der Grenze übrig lassen, nicht
  mehr als der Anspruch; erreichen die Unionsansprüche die Grenze, wird nichts ausgezahlt (`union_beispiele`).
* **Die Meldung hat zwei Voraussetzungen (`meldungErfuellt`):** an alle auszahlenden Stellen und unverzüglich (Wertung); eine fehlende Stelle macht sie feststehend unerfüllt.
* **Der Hauptbezug hängt am Kreis (`hauptbezug`):** aktives Mitglied: Geldentschädigung; ehemaliges: Ruhebezug und Zulage; Hinterbliebene: Versorgungsbezug.

**Annahmen:**

* Beträge in ganzen Cent; der Bezug eines Bundesministers ist ein Parameter.
* Die „sonstigen Bezüge, Ruhebezüge und Entgelte“ von kontrollierten Rechtsträgern sind als eine Summe eingegeben; ob ein Rechtsträger der Kontrolle des Rechnungshofes unterliegt,
  prüft das Modell nicht.

## Mutationstest

`tools/mutiere.py`: 12 Mutanten, 12 gültig, 11 getötet, 1 überlebt. Der Überlebende vertauscht die Argumente von `Wertung.und` in `meldungErfuellt` (gleichwertig).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5i VfGG (Bezugsgrenze für Hauptbezug und Ruhebezug, Kürzung, Meldung) | `grenze_grenzen`, `kuerzung_aequivalent`, `kuerzung_haelt_grenze`

namespace AustrianLawLean.VfGG.Bezugsgrenze

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer den Bezug erhält. -/
inductive Bezieher where
  /-- Ein aktives Mitglied. -/
  | aktivesMitglied
  /-- Ein ehemaliges Mitglied. -/
  | ehemaligesMitglied
  /-- Ein Hinterbliebener eines ehemaligen Mitgliedes. -/
  | hinterbliebener
  deriving DecidableEq, Repr

/-- Der Hauptbezug, der gekürzt wird. -/
inductive Hauptbezug where
  /-- Die Geldentschädigung nach § 4. -/
  | geldentschaedigung
  /-- Der Ruhebezug (Zulage) nach den §§ 5b und 5c. -/
  | ruhebezugZulage
  /-- Der Versorgungsbezug der Hinterbliebenen. -/
  | versorgungsbezug
  deriving DecidableEq, Repr

/-- **§ 5i Abs 2 und 6:** Für aktive Mitglieder die Geldentschädigung nach § 4, für ehemalige Mitglieder der Ruhebezug (Zulage) nach den §§ 5b und 5c an ihrer Stelle, für
Hinterbliebene der Versorgungsbezug (Annahme, siehe Spannungen).
@key p5i/abs2
@key p5i/abs6 -/
def hauptbezug : Bezieher → Hauptbezug
  | .aktivesMitglied => .geldentschaedigung
  | .ehemaligesMitglied => .ruhebezugZulage
  | .hinterbliebener => .versorgungsbezug

/-- **§ 5i Abs 1:** Die Geldentschädigung nach § 4 und die sonstigen Bezüge, Ruhebezüge und Entgelte von Rechtsträgern, die der Kontrolle des Rechnungshofes unterliegen, dürfen
insgesamt den Bezug eines Bundesministers nicht übersteigen: erlaubt ist die Summe bis einschließlich der Grenze.
@key p5i/t1/satz1 -/
def grenzeEingehalten (bundesministerbezug hauptbezug sonstigeBezuege : Nat) : Bool :=
  decide (hauptbezug + sonstigeBezuege ≤ bundesministerbezug)

/-- **§ 5i Abs 3:** Übersteigt die Summe die Grenze, ist der Bezug nach § 4 (bei ehemaligen Mitgliedern der Ruhebezug) entsprechend zu kürzen: um den Überschuss, nicht unter
null; die sonstigen Bezüge bleiben unberührt.
@key p5i/abs3 -/
def gekuerzterHauptbezug (bundesministerbezug hauptbezug sonstigeBezuege : Nat) : Nat :=
  min hauptbezug (bundesministerbezug - sonstigeBezuege)

/-- **§ 5i Abs 4:** Hat ein Mitglied Ansprüche auf Geldleistungen aus einer Tätigkeit in einem Organ der Union, sind abweichend von Abs 3 die Ansprüche nach den Abs 1 oder 2 nur in
dem Ausmaß auszuzahlen, um das die Summe der Unionsansprüche (ohne Wohnsitzabgeltung) hinter der Höchstgrenze zurückbleibt.
@key p5i/abs4 -/
def auszahlbarMitUnion (bundesministerbezug anspruch unionsansprueche : Nat) : Nat :=
  min anspruch (bundesministerbezug - unionsansprueche)

/-- **§ 5i Abs 5:** Das Mitglied hat sämtliche Ansprüche sowie Änderungen allen auszahlenden Stellen unverzüglich zu melden: erfüllt, wenn alle Stellen gemeldet sind und die
Meldung unverzüglich war (Wertung).
@key p5i/abs5 -/
def meldungErfuellt (anAlleAuszahlendenStellen : Bool) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool anAlleAuszahlendenStellen) unverzueglich

/-! ## Sätze und Beispiele -/

/-- Die Grenze ist ein Höchstbetrag: bis einschließlich zulässig, ein Cent mehr nicht (Grenze 1 000 000 Cent). -/
theorem grenze_grenzen :
    grenzeEingehalten 1000000 800000 200000 = true ∧ grenzeEingehalten 1000000 800000 200001 = false ∧
    grenzeEingehalten 1000000 800001 200000 = false ∧ grenzeEingehalten 1000000 0 0 = true ∧
    grenzeEingehalten 1000000 1000000 0 = true ∧ grenzeEingehalten 1000000 0 1000001 = false := by decide

/-- Kürzung: unter der Grenze unverändert, am Rand unverändert, einen Cent darüber um einen Cent, sonstige Bezüge allein über der Grenze: nichts mehr vom Hauptbezug. -/
theorem kuerzung_beispiele :
    gekuerzterHauptbezug 1000000 900000 0 = 900000 ∧ gekuerzterHauptbezug 1000000 800000 200000 = 800000 ∧
    gekuerzterHauptbezug 1000000 800000 200001 = 799999 ∧ gekuerzterHauptbezug 1000000 900000 200000 = 800000 ∧
    gekuerzterHauptbezug 1000000 900000 1000000 = 0 ∧ gekuerzterHauptbezug 1000000 900000 1200000 = 0 ∧
    gekuerzterHauptbezug 1000000 0 100 = 0 := by decide

/-- Äquivalenz zur Formulierung des Textes (Summe übersteigt Grenze, Bezug entsprechend kürzen): Ist die Grenze eingehalten, bleibt der Hauptbezug, sonst sinkt er um den
Überschuss (nicht unter null). -/
theorem kuerzung_aequivalent (g h s : Nat) :
    gekuerzterHauptbezug g h s = if h + s ≤ g then h else h - (h + s - g) := by
  unfold gekuerzterHauptbezug
  split <;> omega

/-- Nach der Kürzung ist die Grenze eingehalten, wenn die sonstigen Bezüge allein sie nicht überschreiten. -/
theorem kuerzung_haelt_grenze (g h s : Nat) (hs : s ≤ g) :
    grenzeEingehalten g (gekuerzterHauptbezug g h s) s = true := by
  unfold grenzeEingehalten gekuerzterHauptbezug
  simp only [decide_eq_true_eq]
  omega

/-- Union: Grenze 1 000 000, Anspruch 900 000. Union 0: voll ausgezahlt; Union 100 000: 900 000; Union 200 000: 800 000; Union 1 000 000: nichts; Union über der Grenze: nichts. -/
theorem union_beispiele :
    auszahlbarMitUnion 1000000 900000 0 = 900000 ∧ auszahlbarMitUnion 1000000 900000 100000 = 900000 ∧
    auszahlbarMitUnion 1000000 900000 200000 = 800000 ∧ auszahlbarMitUnion 1000000 900000 1000000 = 0 ∧
    auszahlbarMitUnion 1000000 900000 1500000 = 0 := by decide

/-- Meldung: nur mit allen Stellen und unverzüglich ja; eine fehlende Stelle ist ein feststehendes Nein, auch bei offener Unverzüglichkeit. -/
theorem meldung_beispiele :
    meldungErfuellt true .ja = .ja ∧ meldungErfuellt true .offen = .offen ∧ meldungErfuellt true .nein = .nein ∧
    meldungErfuellt false .ja = .nein ∧ meldungErfuellt false .offen = .nein := by decide

/-- Hauptbezug je Bezieher. -/
theorem hauptbezug_beispiele :
    hauptbezug .aktivesMitglied = .geldentschaedigung ∧ hauptbezug .ehemaligesMitglied = .ruhebezugZulage ∧
    hauptbezug .hinterbliebener = .versorgungsbezug := by decide

end AustrianLawLean.VfGG.Bezugsgrenze
