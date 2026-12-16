import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Staatsgeheimnisse: Verrat, Preisgabe, Ausspähung und Begriff (§§ 252 bis 255 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 252 (`NOR12029801`), § 253 (`NOR12029802`), § 254 (`NOR12029803`), § 255 (`NOR12029804`).

Das Modul prüft die drei Tatbestände rund um das Staatsgeheimnis: Verrat (§ 252: einer fremden Macht oder der Öffentlichkeit bekannt oder zugänglich machen), Preisgabe durch einen
zur Geheimhaltung besonders Verpflichteten (§ 253) und Ausspähung (§ 254), dazu den Begriff des Staatsgeheimnisses (§ 255) und der verfassungsgefährdenden Tatsachen (§ 252 Abs 3).
Die Sonderregel für verfassungsgefährdende Tatsachen (Absicht, der Republik einen Nachteil zuzufügen, § 252 Abs 2 Satz 2, § 253 Abs 2, § 254 Abs 2) gilt nur bei der Weitergabe an die
Öffentlichkeit, bei Preisgabe und Ausspähung. „Tatbestand nicht erfüllt“ ist nie „straflos“, fehlende Eingaben ergeben `offen`. Die weiteren Tatbestände des Abschnitts
(§§ 256 bis 258) stehen in `StGB.Landesverrat`.

Zitate:
* **§ 252 StGB:** Abs 1: „Wer einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung ein Staatsgeheimnis bekannt oder zugänglich macht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“ Abs 2: „Wer der Öffentlichkeit ein Staatsgeheimnis bekannt oder zugänglich macht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Betrifft das Staatsgeheimnis verfassungsgefährdende Tatsachen (Abs. 3), so ist der Täter jedoch nur zu bestrafen, wenn er in der Absicht handelt, der Republik Österreich einen Nachteil zuzufügen. Die irrtümliche Annahme verfassungsgefährdender Tatsachen befreit den Täter nicht von Strafe.“ Abs 3: „Verfassungsgefährdende Tatsachen sind solche, die Bestrebungen offenbaren, in verfassungswidriger Weise den demokratischen, bundesstaatlichen oder rechtsstaatlichen Aufbau der Republik Österreich zu beseitigen, deren dauernde Neutralität aufzuheben oder ein verfassungsgesetzlich gewährleistetes Recht abzuschaffen oder einzuschränken oder wiederholt gegen ein solches Recht zu verstoßen.“
* **§ 253 StGB:** Abs 1: „Wer zufolge einer ihn im besonderen treffenden rechtlichen Verpflichtung dazu verhalten ist, ein Geheimnis zu wahren, von dem er weiß, daß es ein Staatsgeheimnis ist, und diese Verpflichtung unter Umständen verletzt, unter denen das Geheimnis einer fremden Macht, einer über- oder zwischenstaatlichen Einrichtung oder der Öffentlichkeit bekannt oder zugänglich werden kann, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ Abs 2: „Betrifft das Staatsgeheimnis verfassungsgefährdende Tatsachen (§ 252 Abs. 3), so ist der Täter jedoch nur zu bestrafen, wenn er in der Absicht handelt, der Republik Österreich einen Nachteil zuzufügen. Die irrtümliche Annahme verfassungsgefährdender Tatsachen befreit den Täter nicht von Strafe.“
* **§ 254 StGB:** Abs 1: „Wer ein Staatsgeheimnis mit dem Vorsatz zurückhält oder sich verschafft, es einer fremden Macht einer über- oder zwischenstaatlichen Einrichtung oder der Öffentlichkeit bekannt oder zugänglich zu machen und dadurch die Gefahr eines schweren Nachteils für die Landesverteidigung der Republik Österreich oder für die Beziehungen der Republik Österreich zu einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung herbeizuführen, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ Abs 2: „§ 253 Abs. 2 gilt entsprechend.“
* **§ 255 StGB:** „Staatsgeheimnisse im Sinn dieses Abschnitts sind Tatsachen, Gegenstände oder Erkenntnisse, insbesondere Schriften, Zeichnungen, Modelle und Formeln, und Nachrichten darüber, die nur einem begrenzten Personenkreis zugänglich sind und vor einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung geheimgehalten werden müssen, um die Gefahr eines schweren Nachteils für die Landesverteidigung der Republik Österreich oder für die Beziehungen der Republik Österreich zu einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung hintanzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 252 (1 Treffer), § 253 (0), § 254 (0), § 255 (2); alle gelesen. Nicht abgefragt: VwGH und VfGH. Im Wortlaut:
* § 252, § 255, OGH **RS0095681** (`ECLI:AT:OGH0002:1982:RS0095681`, 12Os89/82; 1982-09-02): »Die Bekanntgabe personenbezogener Daten von politischen Flüchtlingen oder Asylwerben an deren Heimatstaat kann grundsätzlich die Eignung aufweisen, die außenpolitischen Beziehungen der Republik Österreich schwer zu beeinträchtigen (hier jedoch die Gefahr eines schweren Nachteils der Beziehungen Österreichs - insbesondere auch zu UNO verneint).« Einordnung: Die Bekanntgabe personenbezogener Daten politischer Flüchtlinge an den Heimatstaat kann grundsätzlich geeignet sein, die außenpolitischen Beziehungen schwer zu beeinträchtigen; im entschiedenen Fall wurde die Gefahr eines schweren Nachteils verneint. Das Modell führt die Gefahr als Wertung des Aufrufers (Feld geheimhaltungNoetig) und entscheidet sie nicht.
* § 255, OGH **RS0095682** (`ECLI:AT:OGH0002:1982:RS0095682`, 12Os89/82; 1982-09-02): »Zum Begriff des Staatsgeheimnisses.« Einordnung: Gelesen: Der Rechtssatz verweist nur auf die Entscheidung zum Begriff des Staatsgeheimnisses und hat keinen eigenen Inhalt; er trägt nichts bei und bleibt ohne Folgerung.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **„verfassungsgefährdende Tatsachen“ und der Irrtum (§ 252 Abs 2 Satz 3):** „Die irrtümliche Annahme verfassungsgefährdender Tatsachen befreit den Täter nicht von Strafe.“ Der Wortlaut sagt nicht, ob damit der Irrtum des Täters, der Verfassungsgefährdung annimmt (und deshalb meint, nur mit Nachteilsabsicht strafbar zu sein), gemeint ist. Das Modell liest die Regel so, dass die Sonderregel des Satzes 2 nur bei tatsächlich verfassungsgefährdenden Tatsachen gilt und die bloße Annahme des Täters ohne Wirkung bleibt (`irrtum_ohne_wirkung`). Rechtsprechung dazu wurde nicht gelesen.
* **Preisgabe nach § 253 (Umstände, unter denen das Geheimnis bekannt oder zugänglich werden kann):** Wie wahrscheinlich das sein muss, sagt der Wortlaut nicht; das Modell führt das als Wertung des Aufrufers.
* **„in verfassungswidriger Weise“ (§ 252 Abs 3):** Der Wortlaut nennt die Weise nach der Aufzählung der Bestrebungen; ob sie für alle vier Fälle gilt (auch für das wiederholte Verstoßen gegen ein Recht), sagt er nicht. Das Modell wendet sie auf alle vier an (Lesart, Annahme; `abs3_beispiele`); die Rechtsprechung dazu wurde nicht gelesen.
* **Beginn des Staatsgeheimnisses:** § 255 nennt Tatsachen, Gegenstände oder Erkenntnisse „insbesondere“ Schriften, Zeichnungen, Modelle und Formeln und Nachrichten darüber; das Modell prüft nicht die Art des Gegenstands, sondern nur die beiden Merkmale (begrenzter Personenkreis, Geheimhaltungsnotwendigkeit).

## Befunde

* **Fremde Macht strenger als Öffentlichkeit (`p252_beispiele`):** § 252 Abs 1 einem bis zu zehn Jahren, Abs 2 sechs Monate bis fünf Jahre; § 253 bis zu drei Jahren; § 254 sechs Monate bis fünf Jahre.
* **Verfassungsgefährdende Tatsachen verlangen die Nachteilsabsicht (`nachteilsabsicht_bei_verfassungsgefaehrdend`):** Bei der Weitergabe an die Öffentlichkeit (§ 252 Abs 2), bei Preisgabe (§ 253) und bei Ausspähung (§ 254) ist der Täter bei verfassungsgefährdenden Tatsachen nur strafbar, wenn er in der Absicht handelt, der Republik einen Nachteil zuzufügen; bei Weitergabe an eine fremde Macht (Abs 1) gilt das nicht.
* **Irrige Annahme befreit nicht (`irrtum_ohne_wirkung`):** Das Feld, ob der Täter verfassungsgefährdende Tatsachen annimmt, ändert das Ergebnis nicht; maßgebend ist, ob die Tatsache verfassungsgefährdend ist (Abs 3).
* **Abs 3 braucht die verfassungswidrige Weise (`abs3_beispiele`):** Bestrebungen, den demokratischen, bundesstaatlichen oder rechtsstaatlichen Aufbau zu beseitigen, die Neutralität aufzuheben, ein Grundrecht abzuschaffen, einzuschränken oder wiederholt zu verletzen, sind nur verfassungsgefährdend, wenn sie in verfassungswidriger Weise geschehen.
* **Staatsgeheimnis braucht beide Merkmale (`staatsgeheimnis_beide_merkmale`):** Ohne begrenzten Personenkreis oder ohne Geheimhaltungsnotwendigkeit kein Staatsgeheimnis und damit kein Tatbestand; bei offener Notwendigkeit offen.
* **Preisgabe verlangt besondere Verpflichtung (`preisgabe_beispiele`):** Wer nicht besonders zur Geheimhaltung verpflichtet ist, erfüllt § 253 nicht (das heißt nicht straflos; § 252 oder § 254 können erfüllt sein).
* **Verbrechen und Vergehen (`verbrechen_vergehen`):** § 252 und § 254 sind Verbrechen, § 253 (bis zu drei Jahre) ein Vergehen.

**Annahmen:**
* Strafrahmen in ganzen Monaten; „bis zu“ ohne Untergrenze heißt Untergrenze 0 (§ 18 Abs 2 nicht modelliert).
* Vorsatz (§ 7 Abs 1) als Wertung; bei § 253 das Wissen, dass es ein Staatsgeheimnis ist; bei § 254 zusätzlich je eine Wertung für den Vorsatz, es weiterzugeben, und für den Vorsatz, dadurch die Gefahr eines schweren Nachteils herbeizuführen (Konstruktor Tat.ausspaehung).
* Fremde Macht oder über- oder zwischenstaatliche Einrichtung ist ein Empfänger (Empfaenger.fremdeMachtOderEinrichtung); die Öffentlichkeit ein anderer.

## Nicht modelliert

* Konkurrenzen, Versuch, Beteiligung, Verjährung, Strafbemessung; die Geheimhaltungspflichten selbst (die besondere rechtliche Verpflichtung ist ein Wahrheitswert).
* Die Prüfung, ob Gegenstände „insbesondere Schriften, Zeichnungen, Modelle und Formeln“ sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 252 bis 255 StGB (Verrat, Preisgabe, Ausspähung, Begriff), OGH RS0095681, RS0095682 | `p252_beispiele`, `nachteilsabsicht_bei_verfassungsgefaehrdend`, `irrtum_ohne_wirkung`

namespace AustrianLawLean.StGB.Staatsgeheimnisse

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ heißt nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten. -/
  | strafbar (vonMonate bisMonate : Nat)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Strafdrohung nach `AllgemeinerTeil.Strafdrohung` (nur bei erfülltem Tatbestand). -/
def Ergebnis.strafdrohung : Ergebnis → Option AllgemeinerTeil.Strafdrohung
  | .strafbar v b => some (.freiheitsstrafeMonate v b)
  | _ => none

/-- Verbrechen oder Vergehen nach § 17 (vorsätzliche Tat vorausgesetzt), nur bei erfülltem Tatbestand. -/
def Ergebnis.deliktsart (e : Ergebnis) : Option AllgemeinerTeil.Deliktsart :=
  e.strafdrohung.map (AllgemeinerTeil.deliktsart true)

/-- Das Geheimnis. -/
structure Geheimnis where
  /-- Es ist nur einem begrenzten Personenkreis zugänglich (§ 255). -/
  begrenzterPersonenkreis : Bool
  /-- Es muss vor einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung geheimgehalten werden, um die Gefahr eines schweren Nachteils für die Landesverteidigung oder die
      Beziehungen der Republik zu einer fremden Macht oder Einrichtung hintanzuhalten (§ 255; Wertung; RS0095681). -/
  geheimhaltungNoetig : Wertung := .offen
  deriving Repr

/-- @key p255/t1
    Ein Staatsgeheimnis ist eine Tatsache, ein Gegenstand oder eine Erkenntnis (oder eine Nachricht darüber), die nur einem begrenzten Personenkreis zugänglich ist und geheimgehalten werden muss,
    um die Gefahr eines schweren Nachteils hintanzuhalten. -/
def istStaatsgeheimnis (g : Geheimnis) : Wertung := und (ofBool g.begrenzterPersonenkreis) g.geheimhaltungNoetig

/-- Wovon handelt die offenbarte Bestrebung (§ 252 Abs 3)? -/
inductive Bestrebung where
  /-- Den demokratischen, bundesstaatlichen oder rechtsstaatlichen Aufbau der Republik beseitigen. -/
  | aufbauBeseitigen
  /-- Die dauernde Neutralität aufheben. -/
  | neutralitaetAufheben
  /-- Ein verfassungsgesetzlich gewährleistetes Recht abschaffen oder einschränken. -/
  | rechtAbschaffenOderEinschraenken
  /-- Wiederholt gegen ein solches Recht verstoßen. -/
  | wiederholtVerstossen
  /-- Keine Bestrebung dieser Art. -/
  | keine
  deriving DecidableEq, Repr

/-- @key p252/abs3
    Verfassungsgefährdende Tatsachen sind solche, die Bestrebungen offenbaren, in verfassungswidriger Weise den Aufbau zu beseitigen, die Neutralität aufzuheben oder ein Recht abzuschaffen oder einzuschränken
    oder wiederholt dagegen zu verstoßen. Die verfassungswidrige Weise gilt für alle Fälle. -/
def verfassungsgefaehrdend (b : Bestrebung) (verfassungswidrigeWeise : Wertung) : Wertung :=
  und verfassungswidrigeWeise (ofBool (decide (b ≠ .keine)))

/-- Der Empfänger. -/
inductive Empfaenger where
  /-- Eine fremde Macht oder eine über- oder zwischenstaatliche Einrichtung. -/
  | fremdeMachtOderEinrichtung
  /-- Die Öffentlichkeit. -/
  | oeffentlichkeit
  deriving DecidableEq, Repr

/-- Die Tat. -/
inductive Tat where
  /-- Verrat: ein Staatsgeheimnis dem Empfänger bekannt oder zugänglich machen (§ 252). -/
  | verrat (empfaenger : Empfaenger)
  /-- Preisgabe durch einen zur Geheimhaltung rechtlich im Besonderen Verpflichteten, der die Verpflichtung verletzt (§ 253); `besondereVerpflichtung`: besteht eine solche Verpflichtung (Wertung, Rechtsfrage); `umstaende`: Wertung,
      ob die Umstände so sind, dass das Geheimnis einer fremden Macht, einer Einrichtung oder der Öffentlichkeit bekannt oder zugänglich werden kann. -/
  | preisgabe (besondereVerpflichtung : Wertung) (umstaende : Wertung)
  /-- Ausspähung: das Staatsgeheimnis zurückhalten oder sich verschaffen (§ 254); `vorsatzWeitergabe`: der Vorsatz, es weiterzugeben; `vorsatzGefahr`: der Vorsatz, dadurch die Gefahr eines schweren Nachteils herbeizuführen. -/
  | ausspaehung (vorsatzWeitergabe : Wertung) (vorsatzGefahr : Wertung)
  deriving DecidableEq, Repr

/-- Der Sachverhalt. Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Die Tat. -/
  tat : Tat
  /-- Das Geheimnis. -/
  geheimnis : Geheimnis
  /-- Wovon die offenbarte Tatsache handelt (Abs 3). -/
  bestrebung : Bestrebung
  /-- Die Bestrebung geht in verfassungswidriger Weise vor (Abs 3). -/
  verfassungswidrigeWeise : Wertung := .offen
  /-- Der Täter handelt in der Absicht, der Republik Österreich einen Nachteil zuzufügen (Wertung). -/
  nachteilsabsicht : Wertung := .offen
  /-- Der Täter nimmt irrtümlich verfassungsgefährdende Tatsachen an. Ohne Wirkung (§ 252 Abs 2 Satz 3, `irrtum_ohne_wirkung`). -/
  taeterNimmtVerfassungsgefaehrdendAn : Bool
  /-- Der Vorsatz liegt vor (Wertung); bei § 253 das Wissen, dass es ein Staatsgeheimnis ist. -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Nachteilsabsicht, wo sie verlangt ist: bei verfassungsgefährdenden Tatsachen und nicht beim Verrat an eine fremde Macht. -/
def absichtGefordert (s : Sachverhalt) : Wertung :=
  match s.tat with
  | .verrat .fremdeMachtOderEinrichtung => ja
  | _ => oder (nicht (verfassungsgefaehrdend s.bestrebung s.verfassungswidrigeWeise)) s.nachteilsabsicht

/-- Die Prüfung der §§ 252 bis 254.

    @key p252/abs1, p252/abs2/satz1, p252/abs2/satz2, p252/abs2/satz3
    @key p253/abs1, p253/abs2/satz1, p253/abs2/satz2
    @key p254/abs1, p254/abs2

    Staatsgeheimnis, Vorsatz, besondere Verpflichtung und Umstände (§ 253), Vorsatz der Weitergabe und der Gefahr (§ 254) und die Nachteilsabsicht, wo sie verlangt ist, nach Kleene; `nein` schlägt `offen`. -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  let besonderes : Wertung :=
    match s.tat with
    | .verrat _ => ja
    | .preisgabe v u => und v u
    | .ausspaehung w g => und w g
  match und (und (istStaatsgeheimnis s.geheimnis) s.vorsatz) (und besonderes (absichtGefordert s)) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match s.tat with
    | .verrat .fremdeMachtOderEinrichtung => .strafbar 12 120
    | .verrat .oeffentlichkeit => .strafbar 6 60
    | .preisgabe _ _ => .strafbar 0 36
    | .ausspaehung _ _ => .strafbar 6 60

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): Verrat an eine fremde Macht, keine verfassungsgefährdende Tatsache. -/
def vollerSachverhalt : Sachverhalt :=
  { tat := .verrat .fremdeMachtOderEinrichtung, geheimnis := { begrenzterPersonenkreis := true, geheimhaltungNoetig := .ja }, bestrebung := .keine,
    verfassungswidrigeWeise := .nein, nachteilsabsicht := .nein, taeterNimmtVerfassungsgefaehrdendAn := false, vorsatz := .ja }

/-- Befund (§§ 252 bis 254): Die Rahmen; Verrat an die Öffentlichkeit, Preisgabe, Ausspähung. -/
theorem p252_beispiele :
    beurteile vollerSachverhalt = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .ja .ja } = .strafbar 0 36 ∧
    beurteile { vollerSachverhalt with tat := .ausspaehung .ja .ja } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 253): Ohne besondere Verpflichtung kein Tatbestand; bei verneinten oder offenen Umständen kein Tatbestand bzw. offen. -/
theorem preisgabe_beispiele :
    beurteile { vollerSachverhalt with tat := .preisgabe .nein .ja } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .nein .offen, vorsatz := .offen } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .ja .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .ja .offen } = .offen ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .offen .ja } = .offen ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .offen .nein } = .keinTatbestand := by
  decide

/-- Befund (§ 254): Der Vorsatz zur Weitergabe und Gefahr ist Voraussetzung; verneint: kein Tatbestand, offen: offen. -/
theorem ausspaehung_beispiele :
    beurteile { vollerSachverhalt with tat := .ausspaehung .nein .ja } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .ausspaehung .offen .ja } = .offen ∧
    beurteile { vollerSachverhalt with tat := .ausspaehung .ja .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .ausspaehung .ja .offen } = .offen ∧
    beurteile { vollerSachverhalt with tat := .ausspaehung .offen .nein } = .keinTatbestand := by
  decide

/-- Befund (§ 255): Ohne begrenzten Personenkreis oder ohne Geheimhaltungsnotwendigkeit kein Staatsgeheimnis und damit kein Tatbestand; bei offener Notwendigkeit offen. -/
theorem staatsgeheimnis_beide_merkmale :
    beurteile { vollerSachverhalt with geheimnis := { begrenzterPersonenkreis := false, geheimhaltungNoetig := .ja } } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with geheimnis := { begrenzterPersonenkreis := true, geheimhaltungNoetig := .nein } } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with geheimnis := { begrenzterPersonenkreis := true, geheimhaltungNoetig := .offen } } = .offen ∧
    beurteile { vollerSachverhalt with geheimnis := { begrenzterPersonenkreis := false, geheimhaltungNoetig := .offen } } = .keinTatbestand := by
  decide

/-- Befund (Abs 3): Jede der vier Bestrebungen ist nur in verfassungswidriger Weise verfassungsgefährdend; ohne Bestrebung nie. -/
theorem abs3_beispiele :
    verfassungsgefaehrdend .aufbauBeseitigen .ja = .ja ∧
    verfassungsgefaehrdend .neutralitaetAufheben .ja = .ja ∧
    verfassungsgefaehrdend .rechtAbschaffenOderEinschraenken .ja = .ja ∧
    verfassungsgefaehrdend .wiederholtVerstossen .ja = .ja ∧
    verfassungsgefaehrdend .aufbauBeseitigen .nein = .nein ∧
    verfassungsgefaehrdend .wiederholtVerstossen .nein = .nein ∧
    verfassungsgefaehrdend .keine .ja = .nein := by
  decide

/-- **Satz (§ 252 Abs 2 Satz 2, § 253 Abs 2, § 254 Abs 2):** Betrifft das Geheimnis verfassungsgefährdende Tatsachen, ist der Täter bei Weitergabe an die Öffentlichkeit, Preisgabe und Ausspähung nur strafbar,
    wenn er in der Absicht handelt, der Republik einen Nachteil zuzufügen; bei Verrat an eine fremde Macht (Abs 1) braucht er sie nicht. -/
theorem nachteilsabsicht_bei_verfassungsgefaehrdend :
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .ja, nachteilsabsicht := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .ja, nachteilsabsicht := .ja } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .ja, nachteilsabsicht := .offen } = .offen ∧
    beurteile { vollerSachverhalt with tat := .verrat .fremdeMachtOderEinrichtung, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .ja, nachteilsabsicht := .nein } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .ja .ja, bestrebung := .neutralitaetAufheben, verfassungswidrigeWeise := .ja, nachteilsabsicht := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .preisgabe .ja .ja, bestrebung := .neutralitaetAufheben, verfassungswidrigeWeise := .ja, nachteilsabsicht := .ja } = .strafbar 0 36 ∧
    beurteile { vollerSachverhalt with tat := .ausspaehung .ja .ja, bestrebung := .wiederholtVerstossen, verfassungswidrigeWeise := .ja, nachteilsabsicht := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .ausspaehung .ja .ja, bestrebung := .wiederholtVerstossen, verfassungswidrigeWeise := .ja, nachteilsabsicht := .ja } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .nein, nachteilsabsicht := .nein } = .strafbar 6 60 := by
  decide

/-- **Satz (§ 252 Abs 2 Satz 3):** Die irrtümliche Annahme verfassungsgefährdender Tatsachen ändert das Ergebnis nicht; maßgebend ist, ob die Tatsache verfassungsgefährdend ist. -/
theorem irrtum_ohne_wirkung (s : Sachverhalt) (b : Bool) :
    beurteile { s with taeterNimmtVerfassungsgefaehrdendAn := b } = beurteile s := rfl

/-- **Satz (Feststehend schlägt offen):** Fehlt die besondere Verpflichtung, ist das Ergebnis kein Tatbestand, auch wenn Geheimnis, Vorsatz und Umstände offen sind. -/
theorem keine_verpflichtung_kein_tatbestand (s : Sachverhalt) (u : Wertung) (h : s.tat = .preisgabe .nein u) : beurteile s = .keinTatbestand := by
  unfold beurteile
  cases (istStaatsgeheimnis s.geheimnis) <;> cases s.vorsatz <;> cases (absichtGefordert s) <;> simp [h, und]

/-- **Satz:** Ein strafbares Ergebnis gibt es nur bei feststehendem Vorsatz. -/
theorem ohne_vorsatz_kein_tatbestand (s : Sachverhalt) (h : s.vorsatz = .nein) : beurteile s = .keinTatbestand := by
  unfold beurteile
  cases s.tat with
  | preisgabe b u => cases b <;> cases u <;> cases (istStaatsgeheimnis s.geheimnis) <;> cases (absichtGefordert s) <;> simp [h, und]
  | verrat e => cases (istStaatsgeheimnis s.geheimnis) <;> cases (absichtGefordert s) <;> simp [h, und]
  | ausspaehung w g => cases w <;> cases g <;> cases (istStaatsgeheimnis s.geheimnis) <;> cases (absichtGefordert s) <;> simp [h, und]

/-- Befund (§ 252 Abs 2 Satz 3, positives Beispiel): Nimmt der Täter irrig verfassungsgefährdende Tatsachen an, die Tatsache ist es aber nicht, und handelt er ohne Nachteilsabsicht, ist er nach
    Abs 2 Satz 1 strafbar; die Annahme ändert daran nichts. Ist die Tatsache tatsächlich verfassungsgefährdend, entscheidet die Nachteilsabsicht. Ist die verfassungswidrige Weise offen, ist das
    Ergebnis ohne Nachteilsabsicht offen. -/
theorem irrtum_beispiele :
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, taeterNimmtVerfassungsgefaehrdendAn := true } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, taeterNimmtVerfassungsgefaehrdendAn := true, bestrebung := .keine, verfassungswidrigeWeise := .ja } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, taeterNimmtVerfassungsgefaehrdendAn := true, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .ja } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, taeterNimmtVerfassungsgefaehrdendAn := false, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .ja } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .offen } = .offen ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .offen, nachteilsabsicht := .ja } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit, bestrebung := .aufbauBeseitigen, verfassungswidrigeWeise := .offen, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- Befund (§ 17): Verrat (§ 252) und Ausspähung (§ 254) sind Verbrechen, die Preisgabe (§ 253, bis zu drei Jahren) ein Vergehen. -/
theorem verbrechen_vergehen :
    (beurteile vollerSachverhalt).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with tat := .verrat .oeffentlichkeit }).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with tat := .preisgabe .ja .ja }).deliktsart = some .vergehen ∧
    (beurteile { vollerSachverhalt with tat := .ausspaehung .ja .ja }).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with vorsatz := .nein }).deliktsart = none := by
  decide

end AustrianLawLean.StGB.Staatsgeheimnisse
