import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Tonaufnahmen, Abhörgeräte und unbefugte Bildaufnahmen (§§ 120, 120a StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 120 (`NOR40173636`), § 120a (`NOR40229321`).

§ 120 schützt das nicht öffentlich gesprochene Wort: das Benützen von Tonaufnahme- oder Abhörgeräten (Abs 1), das Zugänglichmachen oder Veröffentlichen der Aufnahme (Abs 2) und das Aufzeichnen übermittelter Nachrichten (Abs 2a, nachrangig). § 120a
schützt vor unbefugten Bildaufnahmen von Intimbereichen (Abs 1) und deren Weitergabe (Abs 2). Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen)
und von der **Verfolgbarkeit** (Ermächtigungsdelikte). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden.

Zitate:
* **§ 120 Abs 1 StGB:** „Wer ein Tonaufnahmegerät oder ein Abhörgerät benützt, um sich oder einem anderen Unbefugten von einer nicht öffentlichen und nicht zu seiner Kenntnisnahme bestimmten Äußerung eines anderen Kenntnis zu verschaffen, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 120 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer ohne Einverständnis des Sprechenden die Tonaufnahme einer nicht öffentlichen Äußerung eines anderen einem Dritten, für den sie nicht bestimmt ist, zugänglich macht oder eine solche Aufnahme veröffentlicht.“
* **§ 120 Abs 2a StGB:** „Wer eine im Wege einer Telekommunikation übermittelte und nicht für ihn bestimmte Nachricht in der Absicht, sich oder einem anderen Unbefugten vom Inhalt dieser Nachricht Kenntnis zu verschaffen, aufzeichnet, einem anderen Unbefugten zugänglich macht oder veröffentlicht, ist, wenn die Tat nicht nach den vorstehenden Bestimmungen oder nach einer anderen Bestimmung mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen.“
* **§ 120 Abs 3 StGB:** „Der Täter ist nur mit Ermächtigung des Verletzten zu verfolgen.“
* **§ 120a Abs 1 StGB:** „Wer absichtlich eine Bildaufnahme der Genitalien, der Schamgegend, des Gesäßes, der weiblichen Brust oder der diese Körperstellen bedeckenden Unterwäsche einer anderen Person, die diese Bereiche gegen Anblick geschützt hat oder sich in einer Wohnstätte oder in einem gegen Einblick besonders geschützten Raum befindet, ohne deren Einwilligung herstellt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 120a Abs 2 StGB:** „Wer eine Bildaufnahme nach Abs. 1 ohne Einwilligung der abgebildeten Person einem Dritten zugänglich macht oder veröffentlicht, ist, wenn die Tat nicht nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu zwölf Monaten oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 120a Abs 3 StGB:** „Der Täter ist nur mit Ermächtigung der verletzten Person zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 120 (8 Treffer, 8 gelesen), § 120a (1 Treffer, 1 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 120, OGH RS0093553** (`ECLI:AT:OGH0002:1976:RS0093553`, 10Os22/76; 1976-10-05): »Derjenige, dessen Äußerung die Tonaufnahme enthält, ist bei einer Tat nach § 120 Abs 2 StGB Verletzter im Sinne des § 120 Abs 3 StGB.« Das trägt die Verfolgbarkeit: Wer sich äußert, ist Verletzter im Sinn des Abs 3; seine Ermächtigung ist maßgeblich (Parameter der Funktion `ermaechtigung`).
* **§ 120, OGH RS0089708** (`ECLI:AT:OGH0002:1976:RS0089708`, 10Os22/76; 1976-10-05): »Der Nachweis von Eheverfehlungen eines Elternteiles bietet für den Sohn keinen Rechtfertigungsgrund, Tonaufnahmen dieses Elternteiles entgegen § 120 Abs 2 StGB dem Gericht zum Abspielen im Scheidungsverfahren der Eltern zu übergeben.« Rechtfertigung durch Beweisinteresse im Scheidungsverfahren; nicht modelliert (Rechtswidrigkeit).
* **§ 120, OGH RS0089344** (`ECLI:AT:OGH0002:1976:RS0089344`, 10Os22/76; 1976-10-05): »Kein Vorwurf eines Rechtsirrtums, der darin besteht, daß der Angeklagte vermeinte, eine nach § 120 Abs 2 StGB verbotene Verwertung von Tonaufnahmen sei zur Abwehr der Beschuldigung, eine falsche Zeugenaussage abgelegt zu haben, zulässig.« Rechtsirrtum (§ 9); nicht modelliert.
* **§ 120, OGH RS0027216** (`ECLI:AT:OGH0002:1975:RS0027216`, 12Os143/75; 10Os22/76; 1976-10-05): »Die heimliche Abhörung von Ferngesprächen des Ehepartners zur Beweisführung im Scheidungsverfahren stellt in der Regel weder einen rechtfertigenden Notstand (im Sinne eines aus den §§ 1306 a ABGB, 97 Abs 1 Z 2 und 3 StGB und anderen Gesetzesstellen erschließbaren allgemeinen Rechtssatzes), noch auch einen entschuldigenden Notstand im Sinne des § 10 StGB dar.« Notstand (§§ 10, 3); nicht modelliert.
* **§ 120, OGH RS0093532** (`ECLI:AT:OGH0002:1992:RS0093532`, 15Os3/92; 11Os62/92 (11Os63/92); 12Os187/93 (12Os188/93, 12Os189/93); …; 2022-08-24): »Beweisverwertungsverbote sind von einem Beweisgewinnungsverbot streng zu trennen. Beweisverwertungsverbote können indes nur dort zum Tragen kommen, wo das Gesetz ein derartiges Verbot ausdrücklich statuiert; ein solches Verbot ist in Ansehung der Verwertung von - wenn auch strafgesetzwidrig gewonnenen - Tonbandaufzeichnungen (§ 120 StGB) der derzeitigen Gesetzeslage nicht zu entnehmen.« Beweisverwertungsverbot; Strafprozessrecht, nicht modelliert.
* **§ 120, OGH RS0031784** (`ECLI:AT:OGH0002:1992:RS0031784`, 9ObA215/92; 3Ob131/00m; 6Ob190/01m; …; 2025-07-03): »Die Tonbandaufnahme einer geschäftlichen Besprechung unter vier Augen ohne Zustimmung des Gesprächspartners ist rechtswidrig. Die heimliche Aufnahme eines Gespräches mit dem Arbeitgeber durch einen in einer Vertrauensposition beschäftigten Angestellten begründet Vertrauensunwürdigkeit.« Zivil- und arbeitsrechtliche Folgen der heimlichen Aufnahme; nicht modelliert.
* **§ 120, OGH RS0127498** (`ECLI:AT:OGH0002:2011:RS0127498`, 4Ob160/11z; 2011-12-20): »§ 77 UrhG ist analog auf Transkripte von heimlich angefertigten Tonaufzeichnungen vertraulicher Gespräche anzuwenden. Dabei indiziert schon die Rechtswidrigkeit der Tonaufnahme die Verletzung berechtigter Interessen der Betroffenen. Der Verletzer muss daher konkret behaupten und beweisen, dass höherrangigen Interessen ihn dennoch berechtigten, die Transkripte oder Teile davon Dritten zugänglich zu machen.« Urheberrechtliche Folge; nicht modelliert.
* **§ 120, OGH RS0104666** (`ECLI:AT:AUSL000:1977:RS0104666`, 3Ss202/77; 1977-04-20): »Ein Ehegatte, der glaubt, sein Partner unterhalte ein ehebrecherisches Verhältnis, handelt unbefugt, wenn er, um Beweismittel für ein beabsichtigtes Scheidungsverfahren zu erlangen, das Telefon des verdächtigten Dritten mit einem Abhörgerät abhört und Gespräche auf einen Tonträger aufnimmt. RS U OLG Stuttgart (D) 1977/04/20 3 Ss 202/77 Veröff: NJW 1977,1546« Rechtssatz eines deutschen Oberlandesgerichts (Abhören des Telefons zur Beweisgewinnung); nicht modelliert.
* **§ 120a, OGH RS0134944** (`ECLI:AT:OGH0002:2024:RS0134944`, 12Os60/24a; 2024-09-05): »Das Anfertigen von Bildaufnahmen von - jeweils bereits vorhandenen, im vorliegenden Fall vom Tatopfer via Videotelefonie in Echtzeit selbst hergestellten - Bildaufnahmen der in § 120a Abs 1 StGB angeführten Körperteile erfüllt den Tatbestand der genannten Norm nicht. Damit kommt auch die Subsumtion nach Abs 2 leg cit nicht in Betracht.« Das trägt das Feld `aufnahmeDesKoerpers`: Wer eine schon vorhandene Bildaufnahme (hier eine in Echtzeit selbst hergestellte Videotelefonie des Opfers) abfotografiert, erfüllt Abs 1 nicht; Abs 2 kommt dann ebenfalls nicht in Betracht, weil er eine Aufnahme nach Abs 1 voraussetzt (`ohne_abs1_kein_abs2`).

## Spannungen

* **Subsidiarität in Abs 2a (§ 120):** „nicht nach den vorstehenden Bestimmungen oder nach einer anderen Bestimmung mit strengerer Strafe bedroht“: Der Wortlaut sagt nicht, ob „strengere Strafe“ das Höchstmaß oder den Rahmen insgesamt meint; das Modell nimmt die Frage als Wertung des Aufrufers (`strengerBedroht`).
* **Subsidiarität in § 120a Abs 2:** „mit gleicher oder strengerer Strafe“: gleiche Strafe genügt für die Verdrängung; das Modell folgt dem Wortlaut und fragt ebenfalls nur eine Wertung des Aufrufers (`gleichOderStrengerBedroht`).

* **„Bildaufnahme nach Abs. 1“ in § 120a Abs 2:** Der Wortlaut verweist auf die Aufnahme nach Abs 1. Das Modell liest das als die Art der Aufnahme (Körper unmittelbar, Intimbereich, geschützt: `aufnahmeDesKoerpers`, `intimbereich`, `geschuetzt`), nicht als Absicht und Einwilligung bei der Herstellung. Eine Entscheidung dazu wurde nicht gelesen; die Einwilligung zur Weitergabe ist ein eigenes Merkmal (`ohneEinwilligungWeitergabe`), getrennt von der zur Herstellung (`ohneEinwilligungAufnahme`).

## Befunde

* **§ 120 Abs 1 und 2 haben denselben Rahmen (`rahmen_grenzen`):** bis zu einem Jahr oder bis zu 720 Tagessätzen; Abs 2a bis drei Monate oder 180 Tagessätze.
* **§ 120a Rahmen:** Abs 1 bis sechs Monate oder 360 Tagessätze, Abs 2 bis zwölf Monate oder 720 Tagessätze; beide Vergehen.
* **Verdrängung ist nie „straflos“ (`abs2a_verdraengt`, `abs2_120a_verdraengt`):** Greift die Subsidiaritätsklausel, ist das Ergebnis `verdraengt`.
* **§ 120a Abs 2 setzt die Aufnahme der Art nach Abs 1 voraus (`ohne_abs1_kein_abs2`):** Zeigt die Aufnahme nicht unmittelbar den Körper, sind weder Abs 1 noch Abs 2 noch das Ergebnis `beurteile120a` erfüllt; Abs 2 verlangt aber nicht die Absicht der Herstellung.
* **Beide Absätze zusammen (`beurteile120a_zusammen`):** `beurteile120a` wertet Abs 1 und Abs 2 aus. Ist Abs 2 erfüllt und nicht verdrängt, gilt sein Rahmen (bis zu zwölf Monaten); wer zugestimmt hat aufgenommen zu werden, kann bei fehlender Einwilligung zur Weitergabe nach Abs 2 strafbar sein. Ist Abs 2 verdrängt, bleibt Abs 1. Die echte Konkurrenz beider Taten ist nicht modelliert.
* **Verdrängung: feststehend schlägt offen (`abs2a_verdraengt_auch_offen`, `abs2_120a_verdraengt_auch_offen`):** Steht die strengere Bedrohung fest (`ja`), ist das Ergebnis `verdraengt`, auch wenn der Tatbestand noch offen ist; nur ein feststehend fehlender Tatbestand bleibt `keinTatbestand`.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (nicht öffentlich, Einverständnis, Absicht, Vorsatz bei den Abs 2 (§ 7 Abs 1), geschützter Bereich, strengere Strafe), sind Wertungen des Aufrufers; welche Person „Verletzter“ im Sinn der Ermächtigung ist, bestimmt der Aufrufer.

## Nicht modelliert

* Rechtfertigungs- und Entschuldigungsgründe (RS0089708, RS0089344, RS0027216), Beweisverwertungsverbote (RS0093532), zivil- und urheberrechtliche Folgen, Rechtswidrigkeit und Schuld, Konkurrenz, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120, 120a StGB, OGH RS0093553, RS0089708, RS0089344, RS0027216, RS0093532, RS0031784, RS0127498, RS0104666 | `rahmen_grenzen`, `rahmen_deliktsart`, `ermaechtigung_ausgaenge`, `beurteile120_ausgaenge`, `abs2a_verdraengt`, `beurteile120a_ausgaenge`

namespace AustrianLawLean.StGB.Aufnahmen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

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
  /-- Die Tat ist nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht, und die Subsidiaritätsklausel des Paragraphen greift; er ist nicht anzuwenden. Nie „straflos“. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- § 120 Abs 1 und 2: bis zu einem Jahr oder bis zu 720 Tagessätzen.
    @key p120/abs1 @key p120/abs2 -/
def rahmen120 : Strafrahmen := ⟨0, 12, some 720⟩

/-- § 120 Abs 2a: bis zu drei Monaten oder bis zu 180 Tagessätzen.
    @key p120/abs2a -/
def rahmen120Abs2a : Strafrahmen := ⟨0, 3, some 180⟩

/-- § 120a Abs 1: bis zu sechs Monaten oder bis zu 360 Tagessätzen.
    @key p120a/abs1 -/
def rahmen120aAbs1 : Strafrahmen := ⟨0, 6, some 360⟩

/-- § 120a Abs 2: bis zu zwölf Monaten oder bis zu 720 Tagessätzen.
    @key p120a/abs2 -/
def rahmen120aAbs2 : Strafrahmen := ⟨0, 12, some 720⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze (Monate, Tagessätze) zu und weder einen Monat noch einen Tagessatz darüber. -/
theorem rahmen_grenzen :
    rahmen120.zulaessig 12 = true ∧ rahmen120.zulaessig 13 = false ∧ rahmen120.geldstrafeZulaessig 720 = true ∧ rahmen120.geldstrafeZulaessig 721 = false ∧
    rahmen120Abs2a.zulaessig 3 = true ∧ rahmen120Abs2a.zulaessig 4 = false ∧ rahmen120Abs2a.geldstrafeZulaessig 180 = true ∧ rahmen120Abs2a.geldstrafeZulaessig 181 = false ∧
    rahmen120aAbs1.zulaessig 6 = true ∧ rahmen120aAbs1.zulaessig 7 = false ∧ rahmen120aAbs1.geldstrafeZulaessig 360 = true ∧ rahmen120aAbs1.geldstrafeZulaessig 361 = false ∧
    rahmen120aAbs2.zulaessig 12 = true ∧ rahmen120aAbs2.zulaessig 13 = false ∧ rahmen120aAbs2.geldstrafeZulaessig 720 = true ∧ rahmen120aAbs2.geldstrafeZulaessig 721 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen120.zulaessig 0 = true ∧ rahmen120Abs2a.zulaessig 0 = true ∧ rahmen120aAbs1.zulaessig 0 = true ∧ rahmen120aAbs2.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Alle vier Rahmen sind Vergehen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen120) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen120Abs2a) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen120aAbs1) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen120aAbs2) = .vergehen := by
  decide

/-- Die Verfolgbarkeit: Ermächtigung des Verletzten. -/
inductive Verfolgbarkeit where
  /-- Die Ermächtigung liegt vor (feststehend): Die Tat ist zu verfolgen. -/
  | verfolgbar
  /-- Die Ermächtigung fehlt (feststehend): Die Tat ist nicht zu verfolgen. Das sagt nichts über den Tatbestand. -/
  | nichtVerfolgbar
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 120 Abs 3 und § 120a Abs 3: nur mit Ermächtigung des Verletzten (bei Abs 2 ist der Sprechende Verletzter, RS0093553).
    @key p120/abs3 @key p120a/abs3 -/
def ermaechtigung : Wertung → Verfolgbarkeit
  | .ja => .verfolgbar
  | .nein => .nichtVerfolgbar
  | .offen => .offen

/-- Befund (Ermächtigung): ja, nein, offen. -/
theorem ermaechtigung_ausgaenge :
    ermaechtigung .ja = .verfolgbar ∧ ermaechtigung .nein = .nichtVerfolgbar ∧ ermaechtigung .offen = .offen := by
  decide

/-! ## § 120: Tonaufnahme- und Abhörgeräte -/

/-- Der Sachverhalt für § 120. -/
structure Ton where
  /-- Abs 1: Der Täter benützt ein Tonaufnahme- oder Abhörgerät (Wertung). -/
  benuetztGeraet : Wertung := .offen
  /-- Die Äußerung eines anderen ist nicht öffentlich und nicht zur Kenntnisnahme des Täters bestimmt (Wertung). -/
  aeusserungNichtOeffentlich : Wertung := .offen
  /-- Abs 1: Absicht, sich oder einem anderen Unbefugten Kenntnis zu verschaffen (Wertung). -/
  absichtKenntnis : Wertung := .offen
  /-- Abs 2: Der Täter macht die Aufnahme einem Dritten, für den sie nicht bestimmt ist, zugänglich oder veröffentlicht sie (Wertung). -/
  machtZugaenglich : Wertung := .offen
  /-- Abs 2: Es liegt kein Einverständnis des Sprechenden vor (Wertung). -/
  ohneEinverstaendnis : Wertung := .offen
  /-- Abs 2: Vorsatz hinsichtlich des Zugänglichmachens oder Veröffentlichens (§ 7 Abs 1; Wertung). -/
  vorsatzAbs2 : Wertung := .offen
  /-- Abs 2a: Der Täter zeichnet eine im Wege einer Telekommunikation übermittelte, nicht für ihn bestimmte Nachricht auf, macht sie zugänglich oder veröffentlicht sie, in der Absicht der Kenntnisverschaffung (Wertung). -/
  zeichnetNachrichtAuf : Wertung := .offen
  /-- Abs 2a: Die Tat ist nach den vorstehenden Bestimmungen oder nach einer anderen Bestimmung mit strengerer Strafe bedroht (Wertung). -/
  strengerBedroht : Wertung := .offen
  deriving Repr

/-- § 120 Abs 1.
    @key p120/abs1 -/
def tatbestandAbs1 (s : Ton) : Wertung := und s.benuetztGeraet (und s.aeusserungNichtOeffentlich s.absichtKenntnis)

/-- § 120 Abs 2.
    @key p120/abs2 -/
def tatbestandAbs2 (s : Ton) : Wertung := und (und s.machtZugaenglich (und s.aeusserungNichtOeffentlich s.ohneEinverstaendnis)) s.vorsatzAbs2

/-- § 120 Abs 2a (ohne die Subsidiarität).
    @key p120/abs2a -/
def tatbestandAbs2a (s : Ton) : Wertung := s.zeichnetNachrichtAuf

/-- § 120: Abs 1 oder Abs 2 mit demselben Rahmen; Abs 2a nur, wenn weder jene noch eine strengere Bestimmung erfüllt ist, sonst `verdraengt`; steht die strengere Bedrohung fest, gilt `verdraengt` auch bei offenem Tatbestand.
    @key p120/abs1 @key p120/abs2 @key p120/abs2a -/
def beurteile120 (s : Ton) : Ergebnis :=
  match oder (tatbestandAbs1 s) (tatbestandAbs2 s), tatbestandAbs2a s, s.strengerBedroht with
  | .ja, _, _ => .strafbar rahmen120
  | .nein, .nein, _ => .keinTatbestand
  | _, .nein, _ => .offen
  | _, _, .ja => .verdraengt
  | .nein, .ja, .nein => .strafbar rahmen120Abs2a
  | _, _, _ => .offen

/-- Ein Sachverhalt, in dem § 120 Abs 1 voll erfüllt ist (Beispiel). -/
def voll120 : Ton :=
  { benuetztGeraet := .ja, aeusserungNichtOeffentlich := .ja, absichtKenntnis := .ja, machtZugaenglich := .nein, ohneEinverstaendnis := .nein,
    vorsatzAbs2 := .nein, zeichnetNachrichtAuf := .nein, strengerBedroht := .nein }

/-- Das Beispiel `voll120` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll120_entschieden :
    voll120.benuetztGeraet ≠ .offen ∧ voll120.aeusserungNichtOeffentlich ≠ .offen ∧ voll120.absichtKenntnis ≠ .offen ∧ voll120.machtZugaenglich ≠ .offen ∧ voll120.ohneEinverstaendnis ≠ .offen ∧ voll120.vorsatzAbs2 ≠ .offen ∧ voll120.zeichnetNachrichtAuf ≠ .offen ∧ voll120.strengerBedroht ≠ .offen := by
  decide

/-- Befund (§ 120, alle Ausgänge): Abs 1 und Abs 2: bis zu einem Jahr; Abs 2a nur nachrangig (bis zu drei Monaten, sonst `verdraengt`); ohne Gerät, ohne nicht öffentliche Äußerung oder ohne Absicht: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile120_ausgaenge :
    beurteile120 voll120 = .strafbar rahmen120 ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, machtZugaenglich := .ja, ohneEinverstaendnis := .ja, vorsatzAbs2 := .ja } = .strafbar rahmen120 ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, machtZugaenglich := .ja, ohneEinverstaendnis := .nein, vorsatzAbs2 := .ja } = .keinTatbestand ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, machtZugaenglich := .ja, ohneEinverstaendnis := .ja, vorsatzAbs2 := .nein } = .keinTatbestand ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, machtZugaenglich := .ja, ohneEinverstaendnis := .ja, vorsatzAbs2 := .offen } = .offen ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, zeichnetNachrichtAuf := .ja } = .strafbar rahmen120Abs2a ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, zeichnetNachrichtAuf := .ja, strengerBedroht := .ja } = .verdraengt ∧
    beurteile120 { voll120 with zeichnetNachrichtAuf := .ja } = .strafbar rahmen120 ∧
    beurteile120 { voll120 with benuetztGeraet := .nein } = .keinTatbestand ∧
    beurteile120 { voll120 with aeusserungNichtOeffentlich := .nein } = .keinTatbestand ∧
    beurteile120 { voll120 with absichtKenntnis := .nein } = .keinTatbestand ∧
    beurteile120 { voll120 with benuetztGeraet := .offen } = .offen ∧
    beurteile120 { voll120 with aeusserungNichtOeffentlich := .offen } = .offen ∧
    beurteile120 { voll120 with absichtKenntnis := .offen } = .offen ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, zeichnetNachrichtAuf := .ja, strengerBedroht := .offen } = .offen ∧
    beurteile120 { voll120 with benuetztGeraet := .offen, zeichnetNachrichtAuf := .ja, strengerBedroht := .ja } = .verdraengt ∧
    beurteile120 { voll120 with benuetztGeraet := .offen, zeichnetNachrichtAuf := .ja, strengerBedroht := .nein } = .offen ∧
    beurteile120 { voll120 with benuetztGeraet := .offen, zeichnetNachrichtAuf := .nein } = .offen ∧
    beurteile120 { voll120 with benuetztGeraet := .nein, zeichnetNachrichtAuf := .offen, strengerBedroht := .nein } = .offen := by
  decide

/-- **Satz (Subsidiarität ist nie „straflos“):** Sind Abs 1 und Abs 2 nicht erfüllt, Abs 2a erfüllt und die Tat strenger bedroht, ist das Ergebnis `verdraengt`. -/
theorem abs2a_verdraengt (s : Ton) (h12 : oder (tatbestandAbs1 s) (tatbestandAbs2 s) = .nein) (h2a : tatbestandAbs2a s = .ja) (hs : s.strengerBedroht = .ja) :
    beurteile120 s = .verdraengt := by
  unfold beurteile120
  rw [h12, h2a, hs]

/-- **Satz (feststehend schlägt offen, Abs 2a):** Steht die strengere Bedrohung fest und ist Abs 2a nicht feststehend verneint, ist das Ergebnis `verdraengt`, auch wenn Abs 1 und Abs 2 noch offen sind. -/
theorem abs2a_verdraengt_auch_offen (s : Ton) (h12 : oder (tatbestandAbs1 s) (tatbestandAbs2 s) ≠ .ja) (h2a : tatbestandAbs2a s ≠ .nein)
    (hs : s.strengerBedroht = .ja) : beurteile120 s = .verdraengt := by
  unfold beurteile120
  generalize oder (tatbestandAbs1 s) (tatbestandAbs2 s) = g at *
  generalize tatbestandAbs2a s = t at *
  cases g <;> cases t <;> simp_all

/-! ## § 120a: Unbefugte Bildaufnahmen -/

/-- Der Sachverhalt für § 120a. -/
structure Bild where
  /-- Die Bildaufnahme zeigt unmittelbar den Körper der Person (nicht eine schon vorhandene Bildaufnahme; Wertung; RS0134944). -/
  aufnahmeDesKoerpers : Wertung := .offen
  /-- Die Aufnahme zeigt Genitalien, Schamgegend, Gesäß, weibliche Brust oder die bedeckende Unterwäsche (Wertung). -/
  intimbereich : Wertung := .offen
  /-- Die Person hat diese Bereiche gegen Anblick geschützt oder befindet sich in einer Wohnstätte oder einem gegen Einblick besonders geschützten Raum (Wertung). -/
  geschuetzt : Wertung := .offen
  /-- Abs 1: Die Aufnahme wird ohne Einwilligung der Person hergestellt (Wertung). -/
  ohneEinwilligungAufnahme : Wertung := .offen
  /-- Abs 1: Absicht beim Herstellen (Wertung). -/
  absicht : Wertung := .offen
  /-- Abs 2: Der Täter macht die Aufnahme einem Dritten zugänglich oder veröffentlicht sie (Wertung). -/
  machtZugaenglich : Wertung := .offen
  /-- Abs 2: Das Zugänglichmachen oder Veröffentlichen geschieht ohne Einwilligung der abgebildeten Person (Wertung; getrennt von der Einwilligung zur Herstellung). -/
  ohneEinwilligungWeitergabe : Wertung := .offen
  /-- Abs 2: Vorsatz hinsichtlich des Zugänglichmachens oder Veröffentlichens (§ 7 Abs 1; Wertung). -/
  vorsatzWeitergabe : Wertung := .offen
  /-- Abs 2: Die Tat ist nach einer anderen Bestimmung mit gleicher oder strengerer Strafe bedroht (Wertung). -/
  gleichOderStrengerBedroht : Wertung := .offen
  deriving Repr

/-- § 120a Abs 1: absichtlich herstellen, ohne Einwilligung (Kleene-„und“).
    @key p120a/abs1 -/
def tatbestand120aAbs1 (s : Bild) : Wertung :=
  und (und s.aufnahmeDesKoerpers s.intimbereich) (und s.geschuetzt (und s.ohneEinwilligungAufnahme s.absicht))

/-- § 120a Abs 2 (Tatbestand): Eine Aufnahme der Art nach Abs 1 (Körper, Intimbereich, geschützt) wird ohne Einwilligung der abgebildeten Person einem Dritten zugänglich gemacht oder veröffentlicht, vorsätzlich (Kleene-„und“).
    @key p120a/abs2 -/
def tatbestand120aAbs2 (s : Bild) : Wertung :=
  und (und s.aufnahmeDesKoerpers (und s.intimbereich s.geschuetzt)) (und (und s.ohneEinwilligungWeitergabe s.machtZugaenglich) s.vorsatzWeitergabe)

/-- § 120a Abs 1: der Tatbestand, dann der Rahmen bis zu sechs Monaten oder 360 Tagessätzen.
    @key p120a/abs1 -/
def beurteile120aAbs1 (s : Bild) : Ergebnis :=
  match tatbestand120aAbs1 s with
  | .ja => .strafbar rahmen120aAbs1
  | .offen => .offen
  | .nein => .keinTatbestand

/-- § 120a Abs 2: der Tatbestand; nachrangig gegenüber anderen Bestimmungen mit gleicher oder strengerer Strafe (`verdraengt`; steht das fest, auch bei offenem Tatbestand).
    @key p120a/abs2 -/
def beurteile120aAbs2 (s : Bild) : Ergebnis :=
  match tatbestand120aAbs2 s, s.gleichOderStrengerBedroht with
  | .nein, _ => .keinTatbestand
  | _, .ja => .verdraengt
  | .offen, _ => .offen
  | .ja, .offen => .offen
  | .ja, .nein => .strafbar rahmen120aAbs2

/-- § 120a: Abs 1 und Abs 2 zusammen. Ist Abs 2 erfüllt und nicht verdrängt, gilt sein Rahmen (der höhere); ist er verdrängt, gilt Abs 1, wenn dieser erfüllt ist, sonst `verdraengt`; ist Abs 2 offen,
    ist bei erfülltem Abs 1 der Rahmen offen (`rahmenOffen`); sonst entscheidet Abs 1. Die echte Konkurrenz beider Taten ist nicht modelliert.
    @key p120a/abs1 @key p120a/abs2 -/
def beurteile120a (s : Bild) : Ergebnis :=
  match beurteile120aAbs2 s, beurteile120aAbs1 s with
  | .strafbar r, _ => .strafbar r
  | .verdraengt, .strafbar r => .strafbar r
  | .verdraengt, .keinTatbestand => .verdraengt
  | .verdraengt, _ => .offen
  | .offen, .strafbar _ => .rahmenOffen
  | .offen, _ => .offen
  | _, e => e

/-- Ein Sachverhalt, in dem § 120a Abs 1 voll erfüllt ist (Beispiel). -/
def voll120a : Bild :=
  { aufnahmeDesKoerpers := .ja, intimbereich := .ja, geschuetzt := .ja, ohneEinwilligungAufnahme := .ja, absicht := .ja, machtZugaenglich := .nein,
    ohneEinwilligungWeitergabe := .ja, vorsatzWeitergabe := .ja, gleichOderStrengerBedroht := .nein }

/-- Das Beispiel `voll120a` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll120a_entschieden :
    voll120a.aufnahmeDesKoerpers ≠ .offen ∧ voll120a.intimbereich ≠ .offen ∧ voll120a.geschuetzt ≠ .offen ∧ voll120a.ohneEinwilligungAufnahme ≠ .offen ∧ voll120a.absicht ≠ .offen ∧ voll120a.machtZugaenglich ≠ .offen ∧ voll120a.ohneEinwilligungWeitergabe ≠ .offen ∧ voll120a.vorsatzWeitergabe ≠ .offen ∧ voll120a.gleichOderStrengerBedroht ≠ .offen := by
  decide

/-- Befund (§ 120a Abs 1, alle Ausgänge, `beurteile120aAbs1`): bis sechs Monate; ohne Aufnahme des Körpers, ohne Intimbereich, ohne Schutz, mit Einwilligung oder ohne Absicht: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile120a_ausgaenge :
    beurteile120aAbs1 voll120a = .strafbar rahmen120aAbs1 ∧
    beurteile120aAbs1 { voll120a with aufnahmeDesKoerpers := .nein } = .keinTatbestand ∧
    beurteile120aAbs1 { voll120a with intimbereich := .nein } = .keinTatbestand ∧
    beurteile120aAbs1 { voll120a with geschuetzt := .nein } = .keinTatbestand ∧
    beurteile120aAbs1 { voll120a with ohneEinwilligungAufnahme := .nein } = .keinTatbestand ∧
    beurteile120aAbs1 { voll120a with absicht := .nein } = .keinTatbestand ∧
    beurteile120aAbs1 { voll120a with aufnahmeDesKoerpers := .offen } = .offen ∧
    beurteile120aAbs1 { voll120a with intimbereich := .offen } = .offen ∧
    beurteile120aAbs1 { voll120a with geschuetzt := .offen } = .offen ∧
    beurteile120aAbs1 { voll120a with ohneEinwilligungAufnahme := .offen } = .offen ∧
    beurteile120aAbs1 { voll120a with absicht := .offen } = .offen := by
  decide

/-- Befund (§ 120a Abs 2, alle Ausgänge): bis zwölf Monate; gleich oder strenger bedroht: `verdraengt`; ohne Zugänglichmachen oder mit Einwilligung: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile120aAbs2_ausgaenge :
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja } = .strafbar rahmen120aAbs2 ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, gleichOderStrengerBedroht := .ja } = .verdraengt ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, gleichOderStrengerBedroht := .offen } = .offen ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .nein } = .keinTatbestand ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, ohneEinwilligungWeitergabe := .nein } = .keinTatbestand ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, vorsatzWeitergabe := .nein } = .keinTatbestand ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, vorsatzWeitergabe := .offen } = .offen ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, intimbereich := .nein } = .keinTatbestand ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, geschuetzt := .nein } = .keinTatbestand ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, absicht := .nein } = .strafbar rahmen120aAbs2 ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .ja, ohneEinwilligungAufnahme := .nein } = .strafbar rahmen120aAbs2 ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .offen } = .offen ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .offen, gleichOderStrengerBedroht := .ja } = .verdraengt ∧
    beurteile120aAbs2 { voll120a with machtZugaenglich := .nein, gleichOderStrengerBedroht := .ja } = .keinTatbestand := by
  decide

/-- Befund (§ 120a, beide Absätze, `beurteile120a`): Abs 1 allein: sechs Monate; Weitergabe ohne Einwilligung zur Weitergabe: zwölf Monate, auch wenn in die Herstellung eingewilligt wurde; verdrängter Abs 2: Abs 1 bleibt, sonst `verdraengt`;
    offener Abs 2 bei erfülltem Abs 1: `rahmenOffen`; ohne Aufnahme des Körpers: kein Tatbestand. -/
theorem beurteile120a_zusammen :
    beurteile120a voll120a = .strafbar rahmen120aAbs1 ∧
    beurteile120a { voll120a with machtZugaenglich := .ja } = .strafbar rahmen120aAbs2 ∧
    beurteile120a { voll120a with machtZugaenglich := .ja, ohneEinwilligungAufnahme := .nein } = .strafbar rahmen120aAbs2 ∧
    beurteile120a { voll120a with machtZugaenglich := .ja, ohneEinwilligungAufnahme := .nein, ohneEinwilligungWeitergabe := .nein } = .keinTatbestand ∧
    beurteile120a { voll120a with machtZugaenglich := .ja, gleichOderStrengerBedroht := .ja } = .strafbar rahmen120aAbs1 ∧
    beurteile120a { voll120a with machtZugaenglich := .ja, gleichOderStrengerBedroht := .ja, absicht := .nein } = .verdraengt ∧
    beurteile120a { voll120a with machtZugaenglich := .ja, gleichOderStrengerBedroht := .ja, absicht := .offen } = .offen ∧
    beurteile120a { voll120a with machtZugaenglich := .offen } = .rahmenOffen ∧
    beurteile120a { voll120a with machtZugaenglich := .offen, absicht := .nein } = .offen ∧
    beurteile120a { voll120a with absicht := .offen } = .offen ∧
    beurteile120a { voll120a with absicht := .nein } = .keinTatbestand ∧
    beurteile120a { voll120a with aufnahmeDesKoerpers := .offen, machtZugaenglich := .ja } = .offen := by
  decide

/-- **Satz (RS0134944):** Zeigt die Aufnahme nicht unmittelbar den Körper (sondern eine vorhandene Bildaufnahme), sind weder Abs 1 noch Abs 2 noch beide zusammen erfüllt. -/
theorem ohne_abs1_kein_abs2 (s : Bild) (h : s.aufnahmeDesKoerpers = .nein) :
    beurteile120a s = .keinTatbestand ∧ beurteile120aAbs1 s = .keinTatbestand ∧ beurteile120aAbs2 s = .keinTatbestand := by
  unfold beurteile120a beurteile120aAbs1 beurteile120aAbs2 tatbestand120aAbs1 tatbestand120aAbs2
  simp [h, und]

/-- **Satz (Subsidiarität ist nie „straflos“):** Ist Abs 2 erfüllt und die Tat gleich oder strenger bedroht, ist das Ergebnis `verdraengt`. -/
theorem abs2_120a_verdraengt (s : Bild) (ht : tatbestand120aAbs2 s = .ja)
    (hs : s.gleichOderStrengerBedroht = .ja) : beurteile120aAbs2 s = .verdraengt := by
  unfold beurteile120aAbs2
  rw [ht, hs]

/-- **Satz (feststehend schlägt offen, Abs 2):** Steht die gleiche oder strengere Bedrohung fest und ist der Tatbestand nicht feststehend verneint, ist das Ergebnis `verdraengt`, auch wenn er offen ist. -/
theorem abs2_120a_verdraengt_auch_offen (s : Bild) (ht : tatbestand120aAbs2 s ≠ .nein) (hs : s.gleichOderStrengerBedroht = .ja) :
    beurteile120aAbs2 s = .verdraengt := by
  unfold beurteile120aAbs2
  rw [hs]
  cases hg : tatbestand120aAbs2 s <;> simp_all

/-- **Satz (Einwilligungen getrennt):** Die Einwilligung zur Herstellung ändert nichts an Abs 2; die Einwilligung zur Weitergabe ändert nichts an Abs 1. -/
theorem einwilligungen_getrennt (s : Bild) (w : Wertung) :
    tatbestand120aAbs2 { s with ohneEinwilligungAufnahme := w } = tatbestand120aAbs2 s ∧
    tatbestand120aAbs1 { s with ohneEinwilligungWeitergabe := w } = tatbestand120aAbs1 s := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.StGB.Aufnahmen
