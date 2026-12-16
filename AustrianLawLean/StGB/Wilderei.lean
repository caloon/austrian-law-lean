import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen

/-!
# Eingriff in fremdes Jagd- oder Fischereirecht: Ermächtigung und Gewalt eines Wilderers (§§ 139, 140 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 139 (`NOR12029683`), § 140 (`NOR12029684`).

Dieses Modul ergänzt die Eingriffe in fremdes Jagd- und Fischereirecht (§§ 137, 138, nicht in diesem Modul) um zwei Vorschriften:
die Verfolgungsvoraussetzung des § 139 (Ermächtigung des Berechtigten) und die Gewalt eines Wilderers (§ 140).

Zitate:
* **§ 139 StGB:** „Begeht der Täter den Eingriff in fremdes Jagdrecht an einem Ort, wo er die Jagd, oder den Eingriff in fremdes Fischereirecht an einem Ort, wo er die Fischerei in beschränktem Umfang ausüben darf, so ist er wegen der nach den §§ 137 und 138 strafbaren Handlungen nur mit Ermächtigung des Jagd- oder Fischereiberechtigten zu verfolgen.“
* **§ 140 StGB:** „Wer, bei einem Eingriff in fremdes Jagd- oder Fischereirecht auf frischer Tat betreten, Gewalt gegen eine Person anwendet oder sie mit einer gegenwärtigen Gefahr für Leib oder Leben (§ 89) bedroht, um sich oder einem Dritten die Beute zu erhalten, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, wenn die Gewaltanwendung jedoch eine Körperverletzung mit schweren Dauerfolgen (§ 85) oder den Tod eines Menschen zur Folge hat, mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 139 und § 140 je 0 Treffer. Nicht abgefragt: VwGH und VfGH.
Es gibt keine Rechtssätze zu diesen Paragraphen im Zwischenspeicher.

## Spannungen

Keine. Keine Rechtsprechung zu diesen Paragraphen gefunden.

**Wortlautfragen:**
* § 139 nennt für die Ermächtigung zwei Fälle: Jagd „an einem Ort, wo er die Jagd“ ausüben darf, Fischerei „in beschränktem Umfang“.
  Wann die Fischerei „in beschränktem Umfang“ ausgeübt wird, sagt der Text nicht; das Modell nimmt es als Tatsache des Aufrufers
  (`fischereiInBeschraenktemUmfang`).

## Befunde

* **Die Ermächtigung ändert nichts am Tatbestand (`verfolgung139_unabhaengig_vom_tatbestand`):** § 139 regelt nur, wie verfolgt
  wird; ob §§ 137, 138 erfüllt sind, steht nicht darin.
* **Todesfolge und schwere Dauerfolgen heben die Strafdrohung (`gewaltWilderer_folge`):** Von sechs Monaten bis zu fünf Jahren auf
  fünf bis zu fünfzehn Jahre.
* **Auch die leichte Gewalt des Wilderers ist ein Verbrechen (`rahmen140_immer_verbrechen`):** Die Obergrenze fünf Jahre
  übersteigt die Verbrechensgrenze (mehr als drei Jahre, § 17 Abs 1).

**Annahmen:**
* Der Eingriff in fremdes Jagd- oder Fischereirecht (§§ 137, 138), das Betreten auf frischer Tat und die gegenwärtige Gefahr nach
  § 89 sind Wertungen des Aufrufers.

## Nicht modelliert

* Die Tatbestände der §§ 137, 138 selbst (nicht in diesem Paket).
* Beteiligung (§ 12) und Versuch (§ 15).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 139, 140 StGB | `verfolgung139_unabhaengig_vom_tatbestand`, `rahmen140_immer_verbrechen`, `gewaltWilderer_folge`, `gewaltWilderer_ohne_beuteabsicht`

namespace AustrianLawLean.StGB.Wilderei

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis Verfolgung aus)

/-! ## § 139: Ermächtigung -/

/-- § 139: Ermächtigung. Begeht der Täter den Eingriff in fremdes Jagdrecht an einem Ort, wo er die Jagd ausüben darf, oder den
    Eingriff in fremdes Fischereirecht an einem Ort, wo er die Fischerei in beschränktem Umfang ausüben darf, ist er wegen §§ 137
    und 138 nur mit Ermächtigung des Berechtigten zu verfolgen. Der Parameter `jagdAmOrtErlaubt` sagt, dass der Täter am Ort die Jagd
    ausüben darf (Eingriff in Jagdrecht), `fischereiInBeschraenktemUmfang`, dass er am Ort die Fischerei in beschränktem Umfang
    ausüben darf (Eingriff in Fischereirecht).
    @key p139/t1 -/
def verfolgung139 (eingriffInJagdrecht eingriffInFischereirecht jagdAmOrtErlaubt fischereiInBeschraenktemUmfang : Bool) :
    Verfolgung :=
  if (eingriffInJagdrecht && jagdAmOrtErlaubt) || (eingriffInFischereirecht && fischereiInBeschraenktemUmfang) then
    .nurMitErmaechtigung
  else .allgemein

/-- **Satz (Ausgang unabhängig vom Tatbestand):** Die Verfolgungsvoraussetzung hängt nur von Ort und Art des Eingriffs ab. Ein
    Eingriff in Jagdrecht an einem Ort, wo der Täter jagen darf, braucht die Ermächtigung; ohne Jagdberechtigung am Ort nicht. -/
theorem verfolgung139_unabhaengig_vom_tatbestand :
    verfolgung139 true false true false = .nurMitErmaechtigung ∧
    verfolgung139 true false false false = .allgemein ∧
    verfolgung139 false true false true = .nurMitErmaechtigung ∧
    verfolgung139 false true true false = .allgemein ∧
    verfolgung139 false false true true = .allgemein := by decide

/-! ## § 140: Gewalt eines Wilderers -/

/-- Folge der Gewaltanwendung (§ 140). -/
inductive Folge where
  | keine
  /-- Körperverletzung mit schweren Dauerfolgen (§ 85). -/
  | schwereDauerfolgen
  | tod
  deriving DecidableEq, Repr

/-- Sachverhalt für § 140 StGB. -/
structure GewaltWilderer where
  /-- Eingriff in fremdes Jagd- oder Fischereirecht, auf frischer Tat betreten. -/
  eingriffBetreten : Wertung
  /-- Gewalt gegen eine Person oder Drohung mit gegenwärtiger Gefahr für Leib oder Leben (§ 89). -/
  gewaltOderDrohung : Wertung
  /-- Absicht, sich oder einem Dritten die Beute zu erhalten. -/
  beuteAbsicht : Wertung
  /-- Folge der Gewaltanwendung. -/
  folge : Folge

/-- § 140: Tatbestand.
    @key p140/t1 -/
def tatbestand140 (t : GewaltWilderer) : Wertung :=
  Wertung.und t.eingriffBetreten (Wertung.und t.gewaltOderDrohung t.beuteAbsicht)

/-- § 140: sechs Monate bis zu fünf Jahren, bei schweren Dauerfolgen oder Tod fünf bis zu fünfzehn Jahren. -/
def rahmen140 (t : GewaltWilderer) : Rahmen :=
  match t.folge with
  | .keine => Rahmen.vonBis 6 60
  | _ => Rahmen.vonBis 60 180

/-- § 140: Prüfausgang. -/
def gewaltWilderer (t : GewaltWilderer) : Ergebnis := aus (tatbestand140 t) (rahmen140 t)

/-- **Befund:** Jede Strafdrohung des § 140 übersteigt drei Jahre. -/
theorem rahmen140_immer_verbrechen (t : GewaltWilderer) : (rahmen140 t).mehrAls 36 = true := by
  cases h : t.folge <;> simp [rahmen140, h, Rahmen.mehrAls, Rahmen.vonBis]

/-- Beispiel: Wilderer wird auf frischer Tat betreten und bedroht den Jäger mit dem Tod, um die Beute zu behalten. -/
def beispiel : GewaltWilderer :=
  { eingriffBetreten := .ja, gewaltOderDrohung := .ja, beuteAbsicht := .ja, folge := .keine }

/-- **Satz (Folge hebt die Strafdrohung):** Mit schweren Dauerfolgen oder Tod fünf bis fünfzehn Jahre, sonst sechs Monate bis fünf
    Jahre. -/
theorem gewaltWilderer_folge :
    gewaltWilderer beispiel = .strafbar (Rahmen.vonBis 6 60) ∧
    gewaltWilderer { beispiel with folge := .schwereDauerfolgen } = .strafbar (Rahmen.vonBis 60 180) ∧
    gewaltWilderer { beispiel with folge := .tod } = .strafbar (Rahmen.vonBis 60 180) := by decide

/-- **Satz (feststehend schlägt offen):** Fehlt die Beuteabsicht, ist der Tatbestand nicht erfüllt, auch wenn die Gewalt offen ist;
    ist die Beuteabsicht gegeben und die Gewalt offen, ist der Ausgang offen. -/
theorem gewaltWilderer_ohne_beuteabsicht :
    gewaltWilderer { beispiel with beuteAbsicht := .nein, gewaltOderDrohung := .offen } = .nichtErfuellt ∧
    gewaltWilderer { beispiel with gewaltOderDrohung := .offen } = .offen := by decide

/-- **Satz (jedes Merkmal des § 140 nötig):** Ohne Betreten auf frischer Tat, ohne Gewalt oder Drohung und ohne Beuteabsicht ist der
    Tatbestand jeweils nicht erfüllt. -/
theorem gewaltWilderer_jedes_merkmal :
    gewaltWilderer { beispiel with eingriffBetreten := .nein } = .nichtErfuellt ∧
    gewaltWilderer { beispiel with gewaltOderDrohung := .nein } = .nichtErfuellt ∧
    gewaltWilderer { beispiel with beuteAbsicht := .nein } = .nichtErfuellt ∧
    gewaltWilderer { beispiel with eingriffBetreten := .offen } = .offen := by decide

end AustrianLawLean.StGB.Wilderei
