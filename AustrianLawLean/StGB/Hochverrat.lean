import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Hochverrat, Tätige Reue und Vorbereitung eines Hochverrats (§§ 242 bis 245 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 242 (`NOR12029791`), § 243 (`NOR12029792`), § 244 (`NOR12029793`), § 245 (`NOR12029794`).

Das Modul prüft das Unternehmen des Hochverrats (§ 242, Abs 2: schon der Versuch ist ein Unternehmen), die Vorbereitung (§ 244) und die Tätige Reue (§§ 243, 245) als
eigene Stufe nach dem Tatbestand. „Tatbestand nicht erfüllt“ ist nie „straflos“, eine fehlende Eingabe (Vorsatz, Grundlegendheit der Verfassungsänderung) gibt `offen`.
Die Nötigung von Staatsorganen (§§ 249 bis 251) steht in `StGB.AngriffeStaatsorgane`.

Zitate:
* **§ 242 StGB:** Abs 1: „Wer es unternimmt, mit Gewalt oder durch Drohung mit Gewalt die Verfassung der Republik Österreich oder eines ihrer Bundesländer zu ändern oder ein zur Republik Österreich gehörendes Gebiet abzutrennen, ist mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“ Abs 2: „Ein Unternehmen im Sinn des Abs. 1 liegt auch schon bei einem Versuch vor.“
* **§ 243 StGB:** Abs 1: „Der Täter ist wegen Hochverrats nicht zu bestrafen, wenn er freiwillig die Ausführung aufgibt oder diese, falls mehrere an dem Vorhaben beteiligt sind, verhindert oder wenn er freiwillig den Erfolg abwendet.“ Abs 2: „Der Täter ist auch dann nicht zu bestrafen, wenn die Ausführung oder der Erfolg ohne sein Zutun unterbleibt, er sich jedoch in Unkenntnis dessen freiwillig und ernstlich bemüht, die Ausführung zu verhindern oder den Erfolg abzuwenden.“
* **§ 244 StGB:** Abs 1: „Wer mit einem anderen die gemeinsame Begehung eines Hochverrats verabredet, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“ Abs 2: „Ebenso ist zu bestrafen, wer einen Hochverrat in anderer Weise vorbereitet und dadurch die Gefahr eines hochverräterischen Unternehmens herbeiführt oder erheblich vergrößert oder wer einen Hochverrat im Zusammenwirken mit einer ausländischen Macht vorbereitet.“
* **§ 245 StGB:** Abs 1: „Der Täter ist wegen Vorbereitung eines Hochverrats nicht zu bestrafen, wenn er freiwillig seine Tätigkeit aufgibt oder, falls mehrere an der Vorbereitung beteiligt sind, den Hochverrat verhindert.“ Abs 2: „§ 243 Abs. 2 gilt entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 242 (2 Treffer), § 243 (0), § 244 (0), § 245 (0). Nicht abgefragt: VwGH und VfGH. Im Wortlaut:
* § 242, OGH **RS0133005** (`ECLI:AT:OGH0002:2020:RS0133005`, 14Os98/19x; 2020-01-14): »Tatbildlich ist (von einer Gebietsabtrennung abgesehen) eine gewaltsame - zumindest faktische - Änderung grundlegender Bestimmungen der Verfassung des Bundes oder eines Bundeslandes. Die bloße (wenn auch gewaltsame) Hinderung der Bundesregierung oder von Landesregierungen oder einzelner ihrer Mitglieder, ihre Befugnisse auszuüben, ist - wenn sie ohne Intention einer Verfassungsänderung erfolgt - von §§ 250 f StGB erfasst.« Einordnung: Tatbildlich ist die gewaltsame, zumindest faktische Änderung grundlegender Bestimmungen der Verfassung (oder eine Gebietsabtrennung); die bloße Hinderung der Regierung ohne diese Absicht fällt unter die §§ 250 f. Das Modell führt die Grundlegendheit als Wertung (Feld grundlegend) und prüft die Hinderung ohne Verfassungsänderung in `StGB.AngriffeStaatsorgane`.
* § 242, OGH **RS0103923** (`ECLI:AT:AUSL000:1991:RS0103923`, 2StR376/91; 1991-11-22): »Die Entnahme von Geld aus einem Bankautomaten mit Hilfe einer gefälschten Codekarte ist nicht als Diebstahl oder Unterschlagung, sondern als Computerbetrug strafbar. Veröff: JR 1993,512« Einordnung: Gelesen und gestrichen: Entscheidung eines deutschen Gerichts zum Bankautomaten (Computerbetrug), ohne Bezug zu § 242.
Zu §§ 243 bis 245 wurde kein Rechtssatz gefunden.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **„die Ausführung aufgibt oder diese, falls mehrere an dem Vorhaben beteiligt sind, verhindert“ (§ 243 Abs 1, ebenso § 245 Abs 1):** Der Wortlaut lässt offen, ob bei mehreren Beteiligten das bloße Aufgeben genügt oder die Ausführung verhindert werden muss. Das Modell führt beide Lesarten (Lesart) und beweist den Unterschied (`lesarten_unterscheiden_sich`). Rechtsprechung dazu wurde nicht gelesen.
* **„Unternehmen“ (§ 242 Abs 2):** Abs 2 sagt, dass schon der Versuch ein Unternehmen ist; die bloße Vorbereitung ist es nicht, sie ist nach § 244 strafbar. Das Modell prüft § 242 für Versuch und Vollendung, nicht für die Vorbereitung (`vorbereitung_ist_kein_unternehmen`).
* **„Drohung mit Gewalt“:** § 242 verlangt Gewalt oder Drohung mit Gewalt; die gefährliche Drohung im weiteren Sinn (§ 74 Z 5) genügt hier nicht (anders als bei § 249 und § 251, siehe `StGB.AngriffeStaatsorgane`).

## Befunde

* **Zehn bis zwanzig Jahre, Verbrechen (`p242_beispiele`, `verbrechen_vergehen`):** § 242 droht Freiheitsstrafe von zehn bis zu zwanzig Jahren (120 bis 240 Monate); § 244 einem bis zu zehn Jahren. Beides sind Verbrechen.
* **Versuch ist ein Unternehmen, Vorbereitung nicht (`versuch_ist_unternehmen`, `vorbereitung_ist_kein_unternehmen`):** Im Stadium der Vorbereitung gibt das Modell für § 242 keinen Tatbestand aus (das heißt nicht straflos: § 244 kann erfüllt sein).
* **Gewalt oder Drohung mit Gewalt (`mittel_gewalt`):** Ohne eines der beiden Mittel gibt es keinen Hochverrat; eine bloß „gefährliche“ Drohung genügt nicht.
* **Gebietsabtrennung braucht keine Grundlegendheit (`abtrennung_ohne_grundlegend`):** Das Merkmal „grundlegend“ (RS0133005) betrifft die Verfassungsänderung; bei der Abtrennung eines Gebiets ist es ohne Wirkung.
* **Tätige Reue (`reue243_beispiele`, `reue_abs2`):** Freiwilliges Aufgeben der Ausführung (allein) oder Verhindern (mehrere Beteiligte) oder freiwilliges Abwenden des Erfolgs hebt die Strafe auf; ebenso nach Abs 2 das freiwillige und ernstliche Bemühen, wenn Ausführung oder Erfolg ohne Zutun unterbleibt. Bei der Vorbereitung gibt es kein Abwenden eines Erfolgs (`erfolg_bei_245_ohne_wirkung`).

**Annahmen:**
* Strafrahmen in ganzen Monaten; „von … bis“ ohne Obergrenze lebenslang: hier nur „zehn bis zu zwanzig Jahren“ (§ 242 Abs 1), also 120 bis 240 Monate.
* Vorsatz (§ 7 Abs 1) als Wertung; „es unternimmt, … zu ändern“ setzt den Vorsatz zur Verfassungsänderung oder Abtrennung voraus.
* „Gefahr eines hochverräterischen Unternehmens herbeiführt oder erheblich vergrößert“ (§ 244 Abs 2) ist eine Wertung des Aufrufers.
* Die Verfassung von Bund oder Land und das zur Republik gehörende Gebiet sind Tatsachen des Aufrufers (Ziel).

## Nicht modelliert

* Beteiligung (§ 12), Versuch der Vorbereitung, Konkurrenzen (etwa mit Mord oder Nötigung), Verjährung (§ 57), Strafbemessung.
* Die Frage, was zur Verfassung gehört und wann eine Änderung „grundlegend“ ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 242 bis 245 StGB (Hochverrat, Tätige Reue) | `beurteile242`, `beurteile244`, `aufhebung243`, `aufhebung245`

namespace AustrianLawLean.StGB.Hochverrat

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ heißt nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten. -/
  | strafbar (vonMonate bisMonate : Nat)
  /-- Der Tatbestand ist erfüllt, aber der Täter ist nach der Tätigen Reue nicht zu bestrafen. -/
  | strafaufgehoben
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

/-- Das Ziel des Unternehmens. -/
inductive Ziel where
  /-- Die Verfassung der Republik Österreich oder eines Bundeslandes ändern. -/
  | verfassungAendern
  /-- Ein zur Republik Österreich gehörendes Gebiet abtrennen. -/
  | gebietAbtrennen
  /-- Ein anderes Ziel (etwa die Hinderung der Regierung: dann §§ 250 f). -/
  | anderes
  deriving DecidableEq, Repr

/-- Das Mittel. -/
inductive Mittel where
  /-- Gewalt. -/
  | gewalt
  /-- Drohung mit Gewalt. -/
  | drohungMitGewalt
  /-- Eine sonstige gefährliche Drohung (§ 74 Z 5), keine Drohung mit Gewalt. -/
  | sonstigeGefaehrlicheDrohung
  /-- Kein Zwangsmittel. -/
  | keines
  deriving DecidableEq, Repr

/-- Gewalt oder Drohung mit Gewalt (§ 242 Abs 1). -/
def Mittel.gewaltOderDrohungMitGewalt : Mittel → Bool
  | .gewalt => true
  | .drohungMitGewalt => true
  | _ => false

/-- Das Stadium der Tat. -/
inductive Stadium where
  /-- Bloße Vorbereitung (§ 244). -/
  | vorbereitung
  /-- Versuch (§ 242 Abs 2: schon ein Unternehmen). -/
  | versuch
  /-- Vollendet. -/
  | vollendet
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 242. Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Das Ziel. -/
  ziel : Ziel
  /-- Das Mittel. -/
  mittel : Mittel
  /-- Das Stadium. -/
  stadium : Stadium
  /-- Nur bei der Verfassungsänderung: Die Änderung betrifft grundlegende Bestimmungen der Verfassung (RS0133005; Wertung). Bei der Gebietsabtrennung ohne Wirkung. -/
  grundlegend : Wertung := .offen
  /-- Der Vorsatz zur Verfassungsänderung oder Abtrennung liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Prüfung des § 242 mit der Gleichstellung des Versuchs im Abs 2.

    @key p242/abs1, p242/abs2

    Zuerst die feststehenden Ausschlüsse (kein Gewaltmittel, bloße Vorbereitung, anderes Ziel), dann Grundlegendheit und Vorsatz nach Kleene; `nein` schlägt `offen`. Rahmen:
    zehn bis zu zwanzig Jahre. -/
def beurteile242 (s : Sachverhalt) : Ergebnis :=
  if !s.mittel.gewaltOderDrohungMitGewalt then .keinTatbestand
  else if s.stadium = .vorbereitung then .keinTatbestand
  else
    let zielW : Wertung :=
      match s.ziel with
      | .verfassungAendern => s.grundlegend
      | .gebietAbtrennen => ja
      | .anderes => nein
    match und zielW s.vorsatz with
    | nein => .keinTatbestand
    | offen => .offen
    | ja => .strafbar 120 240

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): gewaltsamer Versuch, die Verfassung grundlegend zu ändern. -/
def vollerSachverhalt : Sachverhalt :=
  { ziel := .verfassungAendern, mittel := .gewalt, stadium := .versuch, grundlegend := .ja, vorsatz := .ja }

/-- Befund (§ 242): Gewalt und Drohung mit Gewalt, Versuch und Vollendung, Verfassungsänderung und Abtrennung haben den Rahmen von zehn bis zu zwanzig Jahren. -/
theorem p242_beispiele :
    beurteile242 vollerSachverhalt = .strafbar 120 240 ∧
    beurteile242 { vollerSachverhalt with mittel := .drohungMitGewalt } = .strafbar 120 240 ∧
    beurteile242 { vollerSachverhalt with stadium := .vollendet } = .strafbar 120 240 ∧
    beurteile242 { vollerSachverhalt with ziel := .gebietAbtrennen } = .strafbar 120 240 ∧
    beurteile242 { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile242 { vollerSachverhalt with vorsatz := .offen } = .offen ∧
    beurteile242 { vollerSachverhalt with grundlegend := .nein } = .keinTatbestand ∧
    beurteile242 { vollerSachverhalt with grundlegend := .offen } = .offen ∧
    beurteile242 { vollerSachverhalt with ziel := .anderes } = .keinTatbestand := by
  decide

/-- **Satz (§ 242 Abs 2):** Schon der Versuch ist ein Unternehmen: Versuch und Vollendung haben dasselbe Ergebnis. -/
theorem versuch_ist_unternehmen (s : Sachverhalt) : beurteile242 { s with stadium := .versuch } = beurteile242 { s with stadium := .vollendet } := by
  simp [beurteile242]

/-- **Satz (Wortlautfrage):** Die bloße Vorbereitung ist kein Unternehmen nach § 242: kein Tatbestand dieser Norm, gleich wie die übrigen Eingaben sind (§ 244 kann erfüllt sein). -/
theorem vorbereitung_ist_kein_unternehmen (s : Sachverhalt) : beurteile242 { s with stadium := .vorbereitung } = .keinTatbestand := by
  simp [beurteile242]

/-- **Satz (Mittel):** Ohne Gewalt oder Drohung mit Gewalt gibt es keinen Tatbestand des § 242; die bloß gefährliche Drohung genügt nicht. -/
theorem mittel_gewalt :
    beurteile242 { vollerSachverhalt with mittel := .sonstigeGefaehrlicheDrohung } = .keinTatbestand ∧
    beurteile242 { vollerSachverhalt with mittel := .keines } = .keinTatbestand := by
  decide

/-- **Satz (RS0133005):** Bei der Gebietsabtrennung ist die Grundlegendheit ohne Wirkung. -/
theorem abtrennung_ohne_grundlegend (s : Sachverhalt) (g : Wertung) (h : s.ziel = .gebietAbtrennen) :
    beurteile242 { s with grundlegend := g } = beurteile242 s := by
  simp [beurteile242, h]

/-- **Satz (Feststehend schlägt offen):** Ein feststehender Ausschluss durch das Mittel oder die Vorbereitung bestimmt das Ergebnis, auch wenn Grundlegendheit und Vorsatz offen sind. -/
theorem ausschluss_vor_offen :
    beurteile242 { ziel := .verfassungAendern, mittel := .keines, stadium := .versuch } = .keinTatbestand ∧
    beurteile242 { ziel := .verfassungAendern, mittel := .gewalt, stadium := .vorbereitung } = .keinTatbestand ∧
    beurteile242 { ziel := .anderes, mittel := .gewalt, stadium := .versuch } = .keinTatbestand := by
  decide

/-! ## § 244: Vorbereitung -/

/-- Die Art der Vorbereitung. -/
inductive Vorbereitung where
  /-- Mit einem anderen die gemeinsame Begehung eines Hochverrats verabreden (Abs 1). -/
  | verabredung
  /-- Einen Hochverrat in anderer Weise vorbereiten; die Wertung sagt, ob dadurch die Gefahr eines hochverräterischen Unternehmens herbeigeführt oder erheblich vergrößert wird (Abs 2). -/
  | andereVorbereitung (gefahrHerbeigefuehrtOderVergroessert : Wertung)
  /-- Einen Hochverrat im Zusammenwirken mit einer ausländischen Macht vorbereiten (Abs 2). -/
  | zusammenwirkenMitAuslaendischerMacht
  /-- Keine Vorbereitung. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Prüfung des § 244: Rahmen einem bis zu zehn Jahren (12 bis 120 Monate) bei Verabredung, bei gefahrbegründender anderer Vorbereitung und bei Zusammenwirken mit einer
    ausländischen Macht; der Vorsatz (§ 7 Abs 1, auf den Hochverrat) ist eine Wertung.

    @key p244/abs1, p244/abs2 -/
def beurteile244 (v : Vorbereitung) (vorsatz : Wertung) : Ergebnis :=
  let w : Wertung :=
    match v with
    | .verabredung => ja
    | .andereVorbereitung g => g
    | .zusammenwirkenMitAuslaendischerMacht => ja
    | .keine => nein
  match und w vorsatz with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar 12 120

/-- Befund (§ 244): Alle Arten, der Rahmen und die Ausgänge bei verneinter und offener Wertung. -/
theorem p244_beispiele :
    beurteile244 .verabredung ja = .strafbar 12 120 ∧
    beurteile244 (.andereVorbereitung ja) ja = .strafbar 12 120 ∧
    beurteile244 (.andereVorbereitung nein) ja = .keinTatbestand ∧
    beurteile244 (.andereVorbereitung offen) ja = .offen ∧
    beurteile244 .zusammenwirkenMitAuslaendischerMacht ja = .strafbar 12 120 ∧
    beurteile244 .keine ja = .keinTatbestand ∧
    beurteile244 .verabredung nein = .keinTatbestand ∧
    beurteile244 .verabredung offen = .offen ∧
    beurteile244 .keine offen = .keinTatbestand := by
  decide

/-! ## §§ 243, 245: Tätige Reue -/

/-- Lesart der Wendung, die Ausführung aufzugeben oder, falls mehrere an dem Vorhaben beteiligt sind, zu verhindern. -/
inductive Lesart where
  /-- Bei mehreren Beteiligten genügt das bloße Aufgeben nicht, die Ausführung muss verhindert werden; ein Alleintäter gibt auf. -/
  | beiMehrerenVerhindern
  /-- Das Aufgeben genügt immer; bei mehreren Beteiligten genügt auch das Verhindern. -/
  | aufgebenGenuegt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Strafaufhebung. -/
inductive Strafaufhebung where
  /-- Der Täter ist nicht zu bestrafen. -/
  | aufgehoben
  /-- Kein Aufhebungsgrund (das heißt nicht: strafbar). -/
  | nichtGegeben
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Umstände der Tätigen Reue. -/
structure Reue where
  /-- Die Reue geschah freiwillig (Wertung). -/
  freiwillig : Wertung := .offen
  /-- Es sind mehrere an dem Vorhaben (der Vorbereitung) beteiligt. -/
  mehrereBeteiligt : Bool
  /-- Der Täter hat die Ausführung (die Tätigkeit) aufgegeben. -/
  aufgegeben : Bool
  /-- Der Täter hat die Ausführung (den Hochverrat) verhindert. -/
  verhindert : Bool
  /-- Nur § 243: Der Täter hat den Erfolg abgewendet. Bei § 245 ohne Wirkung. -/
  erfolgAbgewendet : Bool
  /-- Abs 2: Die Ausführung oder der Erfolg unterbleibt ohne Zutun des Täters. -/
  unterbleibtOhneZutun : Bool
  /-- Abs 2: Der Täter hat sich in Unkenntnis dessen freiwillig und ernstlich bemüht (Wertung). -/
  ernstlichBemueht : Wertung := .offen
  deriving Repr

/-- Genügt das Verhalten, die Ausführung aufzugeben oder, falls mehrere beteiligt sind, zu verhindern? -/
def ausfuehrungAbgehalten (l : Lesart) (r : Reue) : Bool :=
  match l with
  | .beiMehrerenVerhindern => if r.mehrereBeteiligt then r.verhindert else r.aufgegeben
  | .aufgebenGenuegt => r.aufgegeben || (r.mehrereBeteiligt && r.verhindert)

/-- Abs 2 (von § 245 Abs 2 entsprechend angewandt): Ausführung oder Erfolg unterbleibt ohne Zutun, und der Täter bemüht sich freiwillig und ernstlich. -/
def abs2 (r : Reue) : Wertung :=
  und r.freiwillig (und (ofBool r.unterbleibtOhneZutun) r.ernstlichBemueht)

/-- Die Tätige Reue beim Hochverrat: freiwillig die Ausführung aufgeben oder verhindern, oder freiwillig den Erfolg abwenden; oder nach Abs 2.

    @key p243/abs1, p243/abs2 -/
def aufhebung243 (l : Lesart) (r : Reue) : Strafaufhebung :=
  match oder (und r.freiwillig (ofBool (ausfuehrungAbgehalten l r || r.erfolgAbgewendet))) (abs2 r) with
  | ja => .aufgehoben
  | nein => .nichtGegeben
  | offen => .offen

/-- Die Tätige Reue bei der Vorbereitung: freiwillig die Tätigkeit aufgeben oder, falls mehrere beteiligt sind, den Hochverrat verhindern; Abs 2 gilt entsprechend (§ 243 Abs 2). Ein
    Abwenden des Erfolgs gibt es hier nicht.

    @key p245/abs1, p245/abs2 -/
def aufhebung245 (l : Lesart) (r : Reue) : Strafaufhebung :=
  match oder (und r.freiwillig (ofBool (ausfuehrungAbgehalten l r))) (abs2 r) with
  | ja => .aufgehoben
  | nein => .nichtGegeben
  | offen => .offen

/-- Wendet die Strafaufhebung an. Beim erfüllten Tatbestand gilt sie wie festgestellt. Ist der Tatbestand offen und steht die Aufhebung fest, ist der Täter nach dieser Bestimmung so oder so
    nicht zu bestrafen: `strafaufgehoben` (feststehend schlägt offen); fehlender Tatbestand bleibt fehlender Tatbestand. -/
def Ergebnis.mitAufhebung (e : Ergebnis) (a : Strafaufhebung) : Ergebnis :=
  match e with
  | .strafbar v b =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | .nichtGegeben => .strafbar v b
    | .offen => .offen
  | .offen =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | _ => .offen
  | e => e

/-- Die Tat, auf die sich die Tätige Reue bezieht: das Unternehmen (§ 242, Reue nach § 243) oder die Vorbereitung (§ 244, Reue nach § 245). -/
inductive Tat where
  /-- Das hochverräterische Unternehmen (§ 242). -/
  | unternehmen (s : Sachverhalt)
  /-- Die Vorbereitung eines Hochverrats (§ 244) mit dem Vorsatz. -/
  | vorbereitung (v : Vorbereitung) (vorsatz : Wertung)

/-- Die Prüfung der Tat mit der zu ihr gehörenden Tätigen Reue: § 243 beim Unternehmen, § 245 bei der Vorbereitung; die Reue einer Norm wirkt nicht auf die Tat der anderen. -/
def beurteileMitReue (t : Tat) (l : Lesart) (r : Reue) : Ergebnis :=
  match t with
  | .unternehmen s => (beurteile242 s).mitAufhebung (aufhebung243 l r)
  | .vorbereitung v w => (beurteile244 v w).mitAufhebung (aufhebung245 l r)

/-- Eine Reue des Alleintäters (Beispiel). -/
def alleinReue : Reue :=
  { freiwillig := .ja, mehrereBeteiligt := false, aufgegeben := true, verhindert := false, erfolgAbgewendet := false, unterbleibtOhneZutun := false, ernstlichBemueht := .nein }

/-- Befund (§ 243 Abs 1): Der Alleintäter gibt freiwillig auf; bei mehreren Beteiligten verhindert er; er kann den Erfolg abwenden; ohne all das ist nichts aufgehoben; ohne Freiwilligkeit
    nicht, bei offener Freiwilligkeit offen. -/
theorem reue243_beispiele (l : Lesart) :
    aufhebung243 l alleinReue = .aufgehoben ∧
    aufhebung243 l { alleinReue with aufgegeben := false } = .nichtGegeben ∧
    aufhebung243 l { alleinReue with aufgegeben := false, erfolgAbgewendet := true } = .aufgehoben ∧
    aufhebung243 l { alleinReue with mehrereBeteiligt := true, aufgegeben := false, verhindert := true } = .aufgehoben ∧
    aufhebung243 l { alleinReue with freiwillig := .nein } = .nichtGegeben ∧
    aufhebung243 l { alleinReue with freiwillig := .offen } = .offen := by
  cases l <;> decide

/-- **Satz (Wortlautfrage):** Bei mehreren Beteiligten genügt das bloße Aufgeben nach der einen Lesart nicht, nach der anderen schon; das Verhindern genügt nach beiden. -/
theorem lesarten_unterscheiden_sich :
    aufhebung243 .beiMehrerenVerhindern { alleinReue with mehrereBeteiligt := true } = .nichtGegeben ∧
    aufhebung243 .aufgebenGenuegt { alleinReue with mehrereBeteiligt := true } = .aufgehoben ∧
    aufhebung243 .beiMehrerenVerhindern { alleinReue with mehrereBeteiligt := true, aufgegeben := false, verhindert := true } = .aufgehoben ∧
    aufhebung243 .aufgebenGenuegt { alleinReue with mehrereBeteiligt := true, aufgegeben := false, verhindert := true } = .aufgehoben := by
  decide

/-- **Satz (Abs 2):** Unterbleibt die Ausführung oder der Erfolg ohne Zutun, genügt das freiwillige und ernstliche Bemühen; ohne Bemühen nicht; offenes Bemühen lässt es offen. -/
theorem reue_abs2 (l : Lesart) :
    aufhebung243 l { alleinReue with aufgegeben := false, unterbleibtOhneZutun := true, ernstlichBemueht := .ja } = .aufgehoben ∧
    aufhebung243 l { alleinReue with aufgegeben := false, unterbleibtOhneZutun := true, ernstlichBemueht := .nein } = .nichtGegeben ∧
    aufhebung243 l { alleinReue with aufgegeben := false, unterbleibtOhneZutun := true, ernstlichBemueht := .offen } = .offen ∧
    aufhebung243 l { alleinReue with aufgegeben := false, unterbleibtOhneZutun := true, ernstlichBemueht := .ja, freiwillig := .nein } = .nichtGegeben ∧
    aufhebung245 l { alleinReue with aufgegeben := false, unterbleibtOhneZutun := true, ernstlichBemueht := .ja } = .aufgehoben := by
  cases l <;> decide

/-- **Satz (§ 245 Abs 1):** Bei der Vorbereitung gibt es kein Abwenden eines Erfolgs; das Feld ist ohne Wirkung. -/
theorem erfolg_bei_245_ohne_wirkung (l : Lesart) (r : Reue) (b : Bool) : aufhebung245 l { r with erfolgAbgewendet := b } = aufhebung245 l r := rfl

/-- **Satz (§ 245 Abs 1):** Der Vorbereitende gibt seine Tätigkeit auf (Alleintäter) oder verhindert den Hochverrat (mehrere Beteiligte). -/
theorem reue245_beispiele (l : Lesart) :
    aufhebung245 l alleinReue = .aufgehoben ∧
    aufhebung245 l { alleinReue with aufgegeben := false } = .nichtGegeben ∧
    aufhebung245 l { alleinReue with aufgegeben := false, erfolgAbgewendet := true } = .nichtGegeben ∧
    aufhebung245 l { alleinReue with mehrereBeteiligt := true, aufgegeben := false, verhindert := true } = .aufgehoben := by
  cases l <;> decide

/-- **Beispiel:** Die Tätige Reue hebt die Strafbarkeit eines Hochverrats auf; ohne sie bleibt der Rahmen; ist sie offen, bleibt das Ergebnis offen. -/
theorem reue_wirkt_auf_tatbestand (l : Lesart) :
    (beurteile242 vollerSachverhalt).mitAufhebung (aufhebung243 l alleinReue) = .strafaufgehoben ∧
    (beurteile242 vollerSachverhalt).mitAufhebung (aufhebung243 l { alleinReue with aufgegeben := false }) = .strafbar 120 240 ∧
    (beurteile242 vollerSachverhalt).mitAufhebung (aufhebung243 l { alleinReue with freiwillig := .offen }) = .offen ∧
    (beurteile244 .verabredung ja).mitAufhebung (aufhebung245 l alleinReue) = .strafaufgehoben ∧
    (beurteile242 { vollerSachverhalt with vorsatz := .nein }).mitAufhebung (aufhebung243 l alleinReue) = .keinTatbestand := by
  cases l <;> decide

/-- **Satz (Bindung der Reue an die Tat):** Das Abwenden des Erfolgs hebt beim Unternehmen (§ 243) auf, bei der Vorbereitung (§ 245) nicht; die Reue wird je Tat nach der richtigen Norm geprüft. -/
theorem reue_gebunden_an_tat (l : Lesart) :
    beurteileMitReue (.unternehmen vollerSachverhalt) l { alleinReue with aufgegeben := false, erfolgAbgewendet := true } = .strafaufgehoben ∧
    beurteileMitReue (.vorbereitung .verabredung ja) l { alleinReue with aufgegeben := false, erfolgAbgewendet := true } = .strafbar 12 120 ∧
    beurteileMitReue (.vorbereitung .verabredung ja) l alleinReue = .strafaufgehoben ∧
    beurteileMitReue (.unternehmen { vollerSachverhalt with vorsatz := .offen }) l alleinReue = .strafaufgehoben ∧
    beurteileMitReue (.unternehmen { vollerSachverhalt with vorsatz := .offen }) l { alleinReue with aufgegeben := false } = .offen ∧
    beurteileMitReue (.vorbereitung .verabredung offen) l alleinReue = .strafaufgehoben ∧
    beurteileMitReue (.unternehmen { vollerSachverhalt with vorsatz := .nein }) l alleinReue = .keinTatbestand := by
  cases l <;> decide

/-- **Satz (§ 242 Abs 2, RS0133005):** Bei der Gebietsabtrennung entfällt die Grundlegendheit; bei der Verfassungsänderung ist sie erforderlich. Hier zeigt die tatsächliche Lage die Wirkung. -/
theorem abtrennung_beispiele :
    beurteile242 { vollerSachverhalt with ziel := .gebietAbtrennen, grundlegend := .nein } = .strafbar 120 240 ∧
    beurteile242 { vollerSachverhalt with ziel := .gebietAbtrennen, grundlegend := .offen } = .strafbar 120 240 ∧
    beurteile242 { vollerSachverhalt with ziel := .verfassungAendern, grundlegend := .nein } = .keinTatbestand := by
  decide

/-- Befund (§ 17): Hochverrat (zehn bis zwanzig Jahre) und Vorbereitung (einem bis zehn Jahre) sind Verbrechen. -/
theorem verbrechen_vergehen :
    (beurteile242 vollerSachverhalt).deliktsart = some .verbrechen ∧
    (beurteile244 .verabredung ja).deliktsart = some .verbrechen ∧
    (beurteile242 { vollerSachverhalt with vorsatz := .nein }).deliktsart = none := by
  decide

/-- Befund (§ 243 Abs 1, Lesart `aufgebenGenuegt`): Wer nur aufgibt, genügt auch bei mehreren Beteiligten; wer weder aufgibt noch verhindert, nicht; bloßes Mehrere-Beteiligte ohne Verhindern genügt nicht. -/
theorem abgehalten_aufgebenGenuegt :
    ausfuehrungAbgehalten .aufgebenGenuegt { alleinReue with mehrereBeteiligt := true } = true ∧
    ausfuehrungAbgehalten .aufgebenGenuegt { alleinReue with aufgegeben := false, mehrereBeteiligt := true } = false ∧
    ausfuehrungAbgehalten .aufgebenGenuegt { alleinReue with aufgegeben := false, mehrereBeteiligt := true, verhindert := true } = true ∧
    ausfuehrungAbgehalten .aufgebenGenuegt { alleinReue with aufgegeben := false, mehrereBeteiligt := false, verhindert := true } = false := by
  decide

end AustrianLawLean.StGB.Hochverrat
