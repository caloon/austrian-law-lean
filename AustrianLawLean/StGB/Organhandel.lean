import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Organhandel und verwandte strafbare Handlungen (§§ 110a, 110b, 110c StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 110a (`NOR40281274`), § 110b (`NOR40281275`), § 110c (`NOR40281276`).

Der 3a. Abschnitt des Besonderen Teils (Organhandel und verwandte strafbare Handlungen) beginnt mit dem Geltungsbereich (§ 110a: menschliche Organe im Sinn des § 3 Z 6 OTPG; der Organspender ist nicht zu bestrafen),
dann die finanziell motivierte Entnahme und das Anwerben gegen Vermögensvorteil (§ 110b) und der Handel mit unerlaubt entnommenen Organen (§ 110c). Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`,
Kleene-Verknüpfung, das Organ im Sinn des OTPG als Wertung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen) und prüft den Strafausschließungsgrund des Spenders (§ 110a Abs 2) getrennt vom Tatbestand. Rechtswidrigkeit
und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden.

Zitate:
* **§ 110a Abs 1 StGB:** „Die Bestimmungen dieses Abschnitts gelten für menschliche Organe im Sinn von § 3 Z 6 OTPG.“
* **§ 110a Abs 2 StGB:** „Der Organspender ist nach den Bestimmungen dieses Abschnitts nicht zu bestrafen.“
* **§ 110b Abs 1 StGB:** „Wer einer lebenden oder verstorbenen Person ein Organ entnimmt, für das dem Organspender oder einem Dritten ein Vermögensvorteil angeboten, versprochen oder gewährt wurde, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 110b Abs 2 StGB:** „Wer mit dem Vorsatz, sich oder einem Dritten einen Vermögensvorteil zu verschaffen, einen Spender oder Empfänger eines Organs anwirbt, ist, wenn er nicht als an einer Handlung nach Abs. 1 oder nach § 110c Abs. 1 Beteiligter (§ 12) mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 110b Abs 3 StGB:** „Entschädigungen 1. lebender Spender für Verdienstentgang und andere berechtigte Aufwendungen, die durch die Organentnahme oder die damit verbundenen medizinischen Untersuchungen verursacht werden, 2. im Fall des Eintritts eines Schadens, der nicht unausweichlich mit der Organentnahme verbunden ist, sind kein Vermögensvorteil nach Abs. 1 und 2.“
* **§ 110b Abs 4 StGB:** „Wer die Tat nach Abs. 1 als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 110b Abs 5 StGB:** „Wer die Tat nach Abs. 2 als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 110c Abs 1 StGB:** „Wer ein Organ, das ohne Einwilligung des lebenden Spenders entnommen wurde oder das aus einer nach § 110b oder § 190 Abs. 1a mit Strafe bedrohten Handlung herrührt, auf einen anderen transplantiert oder das Organ zu anderen Zwecken als für eine Transplantation verwendet, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 110c Abs 2 StGB:** „Ebenso ist zu bestrafen, wer ein im Abs. 1 bezeichnetes Organ für die Zwecke einer Tat nach Abs. 1 1. präpariert, konserviert oder aufbewahrt, 2. befördert, einführt oder ausführt, annimmt oder einem anderen überträgt.“
* **§ 110c Abs 3 StGB:** „Wer die Tat (Abs. 1 oder 2) als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 110a (0 Treffer), § 110b (0 Treffer), § 110c (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen drei Paragraphen liegt im RIS keine Rechtsprechung vor; das Modell stützt sich allein auf den Wortlaut.

## Spannungen

Keine belegt. Offene Wortlautfragen:

* **Subsidiaritätsklausel des Abs 2 (§ 110b):** „wenn er nicht als an einer Handlung nach Abs. 1 oder nach § 110c Abs. 1 Beteiligter (§ 12) mit strengerer Strafe bedroht ist“: Der Wortlaut sagt nicht, ob „strengere Strafe“ nach dem Höchstmaß oder nach dem Rahmen insgesamt zu vergleichen ist. Das Modell nimmt die Frage als Wertung des Aufrufers (`strengerAlsBeteiligter`).
* **„Ebenso“ in § 110c Abs 2:** bezieht sich auf die vorangehende Strafdrohung des Abs 1 (bis zu drei Jahren); eine andere Bezugsstelle gibt es im Paragraphen nicht.
* **Reichweite des Abs 2 von § 110a:** „nach den Bestimmungen dieses Abschnitts“: Das Modell wendet den Ausschluss auf alle drei Paragraphen an; andere Straftatbestände (etwa § 190 Abs 1a, nicht abgefragt) sind nicht erfasst.

## Befunde

* **Spender ist nie zu bestrafen (`spender_nie_strafbar`):** Steht fest, dass der Täter der Organspender ist, ergibt jeder erfüllte oder offene Tatbestand `nichtZuBestrafenSpender`, nie einen Rahmen; das ist kein „kein Tatbestand“.
* **Entschädigungen sind kein Vermögensvorteil (`entschaedigung_kein_vorteil`):** Eine Entschädigung nach § 110b Abs 3 (Verdienstentgang und berechtigte Aufwendungen, Schaden, der nicht unausweichlich mit der Entnahme verbunden ist) nimmt dem Vorteil die Eigenschaft eines Vermögensvorteils; ohne Vermögensvorteil fehlt Abs 1.
* **Rahmen (`rahmen_grenzen`, `rahmen_deliktsart`):** § 110b Abs 1 bis drei Jahre, Abs 2 bis zwei Jahre, Abs 4 sechs Monate bis fünf Jahre, Abs 5 bis drei Jahre; § 110c Abs 1 und 2 bis drei Jahre, Abs 3 sechs Monate bis fünf Jahre. Nur die Rahmen mit Höchststrafe von fünf Jahren (§ 110b Abs 4, § 110c Abs 3) sind Verbrechen (§ 17 Abs 1).
* **Mitgliedschaft in einer kriminellen Vereinigung hebt den Rahmen (`beurteile110b_ausgaenge`, `beurteile110c_ausgaenge`):** ohne Mitgliedschaft Abs 1 und 2, mit Mitgliedschaft Abs 4 und 5 beziehungsweise Abs 3.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Organ im Sinn des § 3 Z 6 OTPG, Vermögensvorteil, Anwerben, Entnahme, Einwilligung, Herrühren, strengere Strafe, Vorsatz), sind Wertungen des Aufrufers. Die Mitgliedschaft in einer kriminellen Vereinigung (§ 278) ist eine Tatsache. Dass § 190 Abs 1a die Herkunftstat nennt, wurde nicht gelesen;
  das Modell trägt die Herkunft des Organs als Wertung `organUnerlaubt`.

## Nicht modelliert

* Der Begriff des Organs (§ 3 Z 6 OTPG), die Entnahme- und Einwilligungsregeln des OTPG, § 190 Abs 1a, Konkurrenz, Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12) und Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 110a, 110b, 110c StGB | `rahmen_grenzen`, `rahmen_deliktsart`, `beurteileEntnahme_ausgaenge`, `entschaedigung_kein_vorteil`, `spender_nie_strafbar`, `beurteileAnwerbung_ausgaenge`

namespace AustrianLawLean.StGB.Organhandel

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen. -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob die Mitgliedschaft in einer kriminellen Vereinigung (höherer Rahmen) vorliegt, ist offen; hier eine Tatsache, daher nie verwendet; der Rahmen wird nur offen, wenn eine Wertung offen ist. -/
  | rahmenOffen
  /-- § 110a Abs 2: Der Täter ist der Organspender; er ist nach den Bestimmungen des Abschnitts nicht zu bestrafen (Strafausschließungsgrund; der Tatbestand kann erfüllt sein). -/
  | nichtZuBestrafenSpender
  /-- § 110b Abs 2: Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht; der Paragraph tritt zurück. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- § 110b Abs 1 und Abs 5: bis zu drei Jahren, keine Geldstrafe.
    @key p110b/abs1 @key p110b/abs5 -/
def rahmenDreiJahre : Strafrahmen := ⟨0, 36, none⟩

/-- § 110b Abs 2: bis zu zwei Jahren.
    @key p110b/abs2 -/
def rahmenZweiJahre : Strafrahmen := ⟨0, 24, none⟩

/-- § 110b Abs 4 und § 110c Abs 3: sechs Monate bis fünf Jahre.
    @key p110b/abs4 @key p110c/abs3 -/
def rahmenVereinigung : Strafrahmen := ⟨6, 60, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze zu und weder einen Monat darüber; die Untergrenze des Rahmens für die Vereinigung liegt bei sechs Monaten; Geldstrafe gibt es nirgends. -/
theorem rahmen_grenzen :
    rahmenDreiJahre.zulaessig 36 = true ∧ rahmenDreiJahre.zulaessig 37 = false ∧ rahmenZweiJahre.zulaessig 24 = true ∧ rahmenZweiJahre.zulaessig 25 = false ∧
    rahmenVereinigung.zulaessig 6 = true ∧ rahmenVereinigung.zulaessig 5 = false ∧ rahmenVereinigung.zulaessig 60 = true ∧ rahmenVereinigung.zulaessig 61 = false ∧
    rahmenDreiJahre.geldstrafeZulaessig 1 = false ∧ rahmenZweiJahre.geldstrafeZulaessig 1 = false ∧ rahmenVereinigung.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmenDreiJahre.zulaessig 0 = true ∧ rahmenZweiJahre.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Bis zwei und bis drei Jahre sind Vergehen, bis fünf Jahre ein Verbrechen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenZweiJahre) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenDreiJahre) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenVereinigung) = .verbrechen := by
  decide

/-- Hilfssatz: Ein verneintes rechtes Glied macht das Kleene-„und“ zu `nein`, gleich wie das linke ausfällt. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by
  cases a <;> rfl

/-- Das Ergebnis nach dem Strafausschließungsgrund des Spenders (§ 110a Abs 2): Steht der Tatbestand nicht fest (`nein`), ist es `keinTatbestand`; sonst, wenn der Täter feststehend der Spender ist, `nichtZuBestrafenSpender`;
    ist das offen, `offen`; sonst das übergebene Ergebnis (das der Aufrufer für einen offenen Tatbestand als `offen` übergibt). -/
def mitSpender (spender : Wertung) (tatbestand : Wertung) (e : Ergebnis) : Ergebnis :=
  match tatbestand with
  | .nein => .keinTatbestand
  | _ =>
    match spender with
    | .ja => .nichtZuBestrafenSpender
    | .offen => .offen
    | .nein => e

/-! ## § 110b Abs 1 und 4: finanziell motivierte Organentnahme -/

/-- Der Sachverhalt für § 110b Abs 1 und 4. Wertungen haben die Voreinstellung `offen`, Tatsachen sind Pflichtfelder. -/
structure Entnahme where
  /-- Es handelt sich um ein menschliches Organ im Sinn des § 3 Z 6 OTPG (§ 110a Abs 1; Wertung). -/
  organImSinnOTPG : Wertung := .offen
  /-- Der Täter entnimmt einer lebenden oder verstorbenen Person ein Organ (Wertung). -/
  entnimmtOrgan : Wertung := .offen
  /-- Dem Organspender oder einem Dritten wurde ein Vermögensvorteil angeboten, versprochen oder gewährt (Wertung). -/
  vorteilAngebotenVersprochenGewaehrt : Wertung := .offen
  /-- Der Vorteil ist eine Entschädigung im Sinn des Abs 3 (Verdienstentgang und berechtigte Aufwendungen oder ein nicht unausweichlich verbundener Schaden; Wertung): Dann ist er kein Vermögensvorteil. -/
  entschaedigungNachAbs3 : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 4: Der Täter ist Mitglied einer kriminellen Vereinigung (Tatsache). -/
  mitgliedKrimVereinigung : Bool
  /-- § 110a Abs 2: Der Täter ist der Organspender (Wertung). -/
  taeterIstOrganspender : Wertung := .offen
  deriving Repr

/-- Der Vorteil ist ein Vermögensvorteil im Sinn der Abs 1 und 2: ein Vorteil, der keine Entschädigung nach Abs 3 ist.
    @key p110b/abs3 -/
def vermoegensvorteil (v entschaedigung : Wertung) : Wertung := und v (nicht entschaedigung)

/-- § 110b Abs 1: Organentnahme, für die ein Vermögensvorteil angeboten, versprochen oder gewährt wurde, an einem Organ im Sinn des OTPG, vorsätzlich (Kleene-„und“).
    @key p110b/abs1 @key p110a/abs1 -/
def tatbestandAbs1 (s : Entnahme) : Wertung :=
  und (und s.organImSinnOTPG s.entnimmtOrgan) (und (vermoegensvorteil s.vorteilAngebotenVersprochenGewaehrt s.entschaedigungNachAbs3) s.vorsatz)

/-- § 110b Abs 1 und 4 mit dem Ausschluss des Spenders (§ 110a Abs 2): drei Jahre, als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre.
    @key p110b/abs1 @key p110b/abs4 @key p110a/abs2 -/
def beurteileEntnahme (s : Entnahme) : Ergebnis :=
  mitSpender s.taeterIstOrganspender (tatbestandAbs1 s)
    (match tatbestandAbs1 s with
     | .ja => if s.mitgliedKrimVereinigung then .strafbar rahmenVereinigung else .strafbar rahmenDreiJahre
     | _ => .offen)

/-- Ein Sachverhalt, in dem § 110b Abs 1 voll erfüllt ist (Beispiel). -/
def vollEntnahme : Entnahme :=
  { organImSinnOTPG := .ja, entnimmtOrgan := .ja, vorteilAngebotenVersprochenGewaehrt := .ja, entschaedigungNachAbs3 := .nein, vorsatz := .ja,
    mitgliedKrimVereinigung := false, taeterIstOrganspender := .nein }

/-- Das Beispiel `vollEntnahme` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem vollEntnahme_entschieden :
    vollEntnahme.organImSinnOTPG ≠ .offen ∧ vollEntnahme.entnimmtOrgan ≠ .offen ∧ vollEntnahme.vorteilAngebotenVersprochenGewaehrt ≠ .offen ∧ vollEntnahme.entschaedigungNachAbs3 ≠ .offen ∧ vollEntnahme.vorsatz ≠ .offen ∧ vollEntnahme.taeterIstOrganspender ≠ .offen := by
  decide

/-- Befund (§ 110b Abs 1 und 4, alle Ausgänge): Voller Sachverhalt: bis drei Jahre; als Mitglied einer Vereinigung: sechs Monate bis fünf Jahre; ohne Organ im Sinn des OTPG, ohne Entnahme, ohne Vermögensvorteil oder ohne Vorsatz: kein Tatbestand;
    Entschädigung: kein Vorteil; Organspender: `nichtZuBestrafenSpender`; offene Wertungen: `offen`. -/
theorem beurteileEntnahme_ausgaenge :
    beurteileEntnahme vollEntnahme = .strafbar rahmenDreiJahre ∧
    beurteileEntnahme { vollEntnahme with mitgliedKrimVereinigung := true } = .strafbar rahmenVereinigung ∧
    beurteileEntnahme { vollEntnahme with organImSinnOTPG := .nein } = .keinTatbestand ∧
    beurteileEntnahme { vollEntnahme with entnimmtOrgan := .nein } = .keinTatbestand ∧
    beurteileEntnahme { vollEntnahme with vorteilAngebotenVersprochenGewaehrt := .nein } = .keinTatbestand ∧
    beurteileEntnahme { vollEntnahme with entschaedigungNachAbs3 := .ja } = .keinTatbestand ∧
    beurteileEntnahme { vollEntnahme with vorsatz := .nein } = .keinTatbestand ∧
    beurteileEntnahme { vollEntnahme with taeterIstOrganspender := .ja } = .nichtZuBestrafenSpender ∧
    beurteileEntnahme { vollEntnahme with taeterIstOrganspender := .offen } = .offen ∧
    beurteileEntnahme { vollEntnahme with taeterIstOrganspender := .ja, entnimmtOrgan := .nein } = .keinTatbestand ∧
    beurteileEntnahme { vollEntnahme with taeterIstOrganspender := .ja, entnimmtOrgan := .offen } = .nichtZuBestrafenSpender ∧
    beurteileEntnahme { vollEntnahme with entnimmtOrgan := .offen } = .offen ∧
    beurteileEntnahme { vollEntnahme with organImSinnOTPG := .offen } = .offen ∧
    beurteileEntnahme { vollEntnahme with entschaedigungNachAbs3 := .offen } = .offen ∧
    beurteileEntnahme { vollEntnahme with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Abs 3):** Ist der Vorteil eine Entschädigung im Sinn des Abs 3, ist er kein Vermögensvorteil und Abs 1 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem entschaedigung_kein_vorteil (s : Entnahme) (h : s.entschaedigungNachAbs3 = .ja) :
    tatbestandAbs1 s = .nein := by
  unfold tatbestandAbs1 vermoegensvorteil
  have hn : nicht s.entschaedigungNachAbs3 = .nein := by simp [h, nicht]
  have hl : ∀ a : Wertung, und .nein a = .nein := by intro a; cases a <;> rfl
  rw [hn, und_nein_rechts, hl, und_nein_rechts]

/-- **Satz (§ 110a Abs 2):** Steht fest, dass der Täter der Organspender ist, ist das Ergebnis nie ein Rahmen: `keinTatbestand` oder `nichtZuBestrafenSpender`. -/
theorem spender_nie_strafbar (s : Entnahme) (h : s.taeterIstOrganspender = .ja) :
    beurteileEntnahme s = .keinTatbestand ∨ beurteileEntnahme s = .nichtZuBestrafenSpender := by
  unfold beurteileEntnahme mitSpender
  cases tatbestandAbs1 s <;> simp [h]

/-! ## § 110b Abs 2 und 5: Anwerben gegen Vermögensvorteil -/

/-- Der Sachverhalt für § 110b Abs 2 und 5. -/
structure Anwerbung where
  /-- Es handelt sich um ein menschliches Organ im Sinn des § 3 Z 6 OTPG (§ 110a Abs 1; Wertung). -/
  organImSinnOTPG : Wertung := .offen
  /-- Der Täter wirbt einen Spender oder Empfänger eines Organs an (Wertung). -/
  wirbtAn : Wertung := .offen
  /-- Der Täter handelt mit dem Vorsatz, sich oder einem Dritten einen Vermögensvorteil zu verschaffen (Wertung). -/
  vorsatzVermoegensvorteil : Wertung := .offen
  /-- Der Täter ist als an einer Handlung nach Abs 1 oder § 110c Abs 1 Beteiligter (§ 12) mit strengerer Strafe bedroht (Wertung). -/
  strengerAlsBeteiligter : Wertung := .offen
  /-- Abs 5: Der Täter ist Mitglied einer kriminellen Vereinigung (Tatsache). -/
  mitgliedKrimVereinigung : Bool
  /-- § 110a Abs 2: Der Täter ist der Organspender (Wertung). -/
  taeterIstOrganspender : Wertung := .offen
  deriving Repr

/-- § 110b Abs 2: Anwerben mit dem Vorsatz, sich oder einem Dritten einen Vermögensvorteil zu verschaffen, an einem Organ im Sinn des OTPG (Kleene-„und“).
    @key p110b/abs2 -/
def tatbestandAbs2 (s : Anwerbung) : Wertung := und (und s.organImSinnOTPG s.wirbtAn) s.vorsatzVermoegensvorteil

/-- § 110b Abs 2 und 5 mit dem Ausschluss des Spenders: bis zwei Jahre, als Mitglied einer Vereinigung bis drei Jahre; ist der Täter als Beteiligter strenger bedroht, tritt der Paragraph zurück (`verdraengt`).
    @key p110b/abs2 @key p110b/abs5 @key p110a/abs2 -/
def beurteileAnwerbung (s : Anwerbung) : Ergebnis :=
  mitSpender s.taeterIstOrganspender (tatbestandAbs2 s)
    (match tatbestandAbs2 s with
     | .ja =>
       match s.strengerAlsBeteiligter with
       | .ja => .verdraengt
       | .offen => .offen
       | .nein => if s.mitgliedKrimVereinigung then .strafbar rahmenDreiJahre else .strafbar rahmenZweiJahre
     | _ => .offen)

/-- Ein Sachverhalt, in dem § 110b Abs 2 voll erfüllt ist (Beispiel). -/
def vollAnwerbung : Anwerbung :=
  { organImSinnOTPG := .ja, wirbtAn := .ja, vorsatzVermoegensvorteil := .ja, strengerAlsBeteiligter := .nein,
    mitgliedKrimVereinigung := false, taeterIstOrganspender := .nein }

/-- Das Beispiel `vollAnwerbung` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem vollAnwerbung_entschieden :
    vollAnwerbung.organImSinnOTPG ≠ .offen ∧ vollAnwerbung.wirbtAn ≠ .offen ∧ vollAnwerbung.vorsatzVermoegensvorteil ≠ .offen ∧ vollAnwerbung.strengerAlsBeteiligter ≠ .offen ∧ vollAnwerbung.taeterIstOrganspender ≠ .offen := by
  decide

/-- Befund (§ 110b Abs 2 und 5, alle Ausgänge): Voller Sachverhalt: bis zwei Jahre; als Mitglied einer Vereinigung bis drei Jahre; als Beteiligter strenger bedroht: `verdraengt`; ohne Organ, ohne Anwerben oder ohne Vermögensvorteilsvorsatz: kein Tatbestand;
    Organspender: `nichtZuBestrafenSpender`; offene Wertungen: `offen`. -/
theorem beurteileAnwerbung_ausgaenge :
    beurteileAnwerbung vollAnwerbung = .strafbar rahmenZweiJahre ∧
    beurteileAnwerbung { vollAnwerbung with mitgliedKrimVereinigung := true } = .strafbar rahmenDreiJahre ∧
    beurteileAnwerbung { vollAnwerbung with strengerAlsBeteiligter := .ja } = .verdraengt ∧
    beurteileAnwerbung { vollAnwerbung with strengerAlsBeteiligter := .offen } = .offen ∧
    beurteileAnwerbung { vollAnwerbung with organImSinnOTPG := .nein } = .keinTatbestand ∧
    beurteileAnwerbung { vollAnwerbung with wirbtAn := .nein } = .keinTatbestand ∧
    beurteileAnwerbung { vollAnwerbung with vorsatzVermoegensvorteil := .nein } = .keinTatbestand ∧
    beurteileAnwerbung { vollAnwerbung with taeterIstOrganspender := .ja } = .nichtZuBestrafenSpender ∧
    beurteileAnwerbung { vollAnwerbung with wirbtAn := .offen } = .offen ∧
    beurteileAnwerbung { vollAnwerbung with organImSinnOTPG := .offen } = .offen ∧
    beurteileAnwerbung { vollAnwerbung with vorsatzVermoegensvorteil := .offen } = .offen ∧
    beurteileAnwerbung { vollAnwerbung with taeterIstOrganspender := .offen } = .offen := by
  decide

/-- **Satz (Subsidiarität ist nie „straflos“):** Ist der Tatbestand erfüllt und der Täter feststehend nicht der Spender, ist bei strengerer Bedrohung als Beteiligter das Ergebnis `verdraengt`, nie `keinTatbestand`. -/
theorem anwerbung_verdraengt (s : Anwerbung) (ht : tatbestandAbs2 s = .ja) (hs : s.strengerAlsBeteiligter = .ja) (hn : s.taeterIstOrganspender = .nein) :
    beurteileAnwerbung s = .verdraengt := by
  unfold beurteileAnwerbung mitSpender
  rw [ht, hs, hn]

/-! ## § 110c: Handel mit oder Verwendung von unerlaubt entnommenen Organen -/

/-- Der Sachverhalt für § 110c. -/
structure Handel where
  /-- Es handelt sich um ein menschliches Organ im Sinn des § 3 Z 6 OTPG (§ 110a Abs 1; Wertung). -/
  organImSinnOTPG : Wertung := .offen
  /-- Das Organ wurde ohne Einwilligung des lebenden Spenders entnommen oder rührt aus einer nach § 110b oder § 190 Abs 1a mit Strafe bedrohten Handlung her (Wertung). -/
  organUnerlaubt : Wertung := .offen
  /-- Abs 1: Der Täter transplantiert das Organ auf einen anderen oder verwendet es zu anderen Zwecken als einer Transplantation (Wertung). -/
  transplantiertOderVerwendet : Wertung := .offen
  /-- Abs 2: Der Täter präpariert, konserviert oder bewahrt das Organ auf, befördert, führt ein oder aus, nimmt an oder überträgt es einem anderen, und zwar für die Zwecke einer Tat nach Abs 1 (Wertung). -/
  vorbereitungFuerAbs1 : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 3: Der Täter ist Mitglied einer kriminellen Vereinigung (Tatsache). -/
  mitgliedKrimVereinigung : Bool
  /-- § 110a Abs 2: Der Täter ist der Organspender (Wertung). -/
  taeterIstOrganspender : Wertung := .offen
  deriving Repr

/-- § 110c Abs 1 oder Abs 2: unerlaubt entnommenes Organ, das der Täter verwendet oder für diese Zwecke vorbereitet oder weitergibt, vorsätzlich (Kleene-„und“ mit „oder“ der beiden Handlungen).
    @key p110c/abs1 @key p110c/abs2/satz1 @key p110c/abs2/z1 @key p110c/abs2/z2 -/
def tatbestand110c (s : Handel) : Wertung :=
  und (und s.organImSinnOTPG s.organUnerlaubt) (und (oder s.transplantiertOderVerwendet s.vorbereitungFuerAbs1) s.vorsatz)

/-- § 110c mit dem Ausschluss des Spenders: bis drei Jahre (Abs 1 und 2), als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre (Abs 3).
    @key p110c/abs1 @key p110c/abs3 @key p110a/abs2 -/
def beurteile110c (s : Handel) : Ergebnis :=
  mitSpender s.taeterIstOrganspender (tatbestand110c s)
    (match tatbestand110c s with
     | .ja => if s.mitgliedKrimVereinigung then .strafbar rahmenVereinigung else .strafbar rahmenDreiJahre
     | _ => .offen)

/-- Ein Sachverhalt, in dem § 110c Abs 1 voll erfüllt ist (Beispiel). -/
def vollHandel : Handel :=
  { organImSinnOTPG := .ja, organUnerlaubt := .ja, transplantiertOderVerwendet := .ja, vorbereitungFuerAbs1 := .nein, vorsatz := .ja,
    mitgliedKrimVereinigung := false, taeterIstOrganspender := .nein }

/-- Das Beispiel `vollHandel` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem vollHandel_entschieden :
    vollHandel.organImSinnOTPG ≠ .offen ∧ vollHandel.organUnerlaubt ≠ .offen ∧ vollHandel.transplantiertOderVerwendet ≠ .offen ∧ vollHandel.vorbereitungFuerAbs1 ≠ .offen ∧ vollHandel.vorsatz ≠ .offen ∧ vollHandel.taeterIstOrganspender ≠ .offen := by
  decide

/-- Befund (§ 110c, alle Ausgänge): Abs 1 und Abs 2 haben denselben Rahmen (bis drei Jahre), Abs 3 hebt auf sechs Monate bis fünf Jahre; ohne erlaubnislose Herkunft, ohne Handlung oder ohne Vorsatz: kein Tatbestand;
    Organspender: `nichtZuBestrafenSpender`; offene Wertungen: `offen`. -/
theorem beurteile110c_ausgaenge :
    beurteile110c vollHandel = .strafbar rahmenDreiJahre ∧
    beurteile110c { vollHandel with transplantiertOderVerwendet := .nein, vorbereitungFuerAbs1 := .ja } = .strafbar rahmenDreiJahre ∧
    beurteile110c { vollHandel with mitgliedKrimVereinigung := true } = .strafbar rahmenVereinigung ∧
    beurteile110c { vollHandel with organUnerlaubt := .nein } = .keinTatbestand ∧
    beurteile110c { vollHandel with organImSinnOTPG := .nein } = .keinTatbestand ∧
    beurteile110c { vollHandel with transplantiertOderVerwendet := .nein } = .keinTatbestand ∧
    beurteile110c { vollHandel with vorsatz := .nein } = .keinTatbestand ∧
    beurteile110c { vollHandel with taeterIstOrganspender := .ja } = .nichtZuBestrafenSpender ∧
    beurteile110c { vollHandel with organUnerlaubt := .offen } = .offen ∧
    beurteile110c { vollHandel with organImSinnOTPG := .offen } = .offen ∧
    beurteile110c { vollHandel with vorsatz := .offen } = .offen ∧
    beurteile110c { vollHandel with taeterIstOrganspender := .offen } = .offen ∧
    beurteile110c { vollHandel with transplantiertOderVerwendet := .nein, vorbereitungFuerAbs1 := .offen } = .offen := by
  decide

/-- **Satz (nie ohne Vorsatz):** Ohne Vorsatz ist § 110c nicht erfüllt, gleich wie die übrigen Wertungen ausfallen und gleich ob der Täter Spender ist. -/
theorem ohne_vorsatz_kein_tatbestand110c (s : Handel) (h : s.vorsatz = .nein) : beurteile110c s = .keinTatbestand := by
  unfold beurteile110c tatbestand110c mitSpender
  simp [h, und_nein_rechts]

end AustrianLawLean.StGB.Organhandel
