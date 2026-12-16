import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kauf auf Probe (§§ 1080 bis 1082 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Vierundzwanzigsten Hauptstück „Von dem Kaufvertrage“: § 1080 (`NOR12018809`, Überschrift „Kauf auf die Probe.“), § 1081 (`NOR12018810`), § 1082 (`NOR40070128`). Zum Kaufvertrag siehe `ABGB.Kauf`, zur Bedingung `ABGB.Bedingung`, zum Vorbehalt eines besseren Käufers `ABGB.BessererKaeufer`.

Zitate:
* **§ 1080 ABGB:** „Der Kauf auf Probe ist unter der im Belieben des Käufers stehenden Bedingung geschlossen, daß er die Ware genehmige. Die Bedingung ist im Zweifel eine aufschiebende; der Käufer ist vor der Genehmigung an den Kauf nicht gebunden, der Verkäufer hört auf, gebunden zu sein, wenn der Käufer bis zum Ablaufe der Probezeit nicht genehmigt.“
* **§ 1081 ABGB:** „Ist die Sache zum Zwecke der Besichtigung oder Probe bereits übergeben, so gilt Stillschweigen des Käufers bis nach Ablauf der Probezeit als Genehmigung.“
* **§ 1082 ABGB:** „Ist bei einem Kauf auf Probe keine Probezeit vereinbart worden, so kann der Verkäufer dem Käufer eine angemessene Frist als Probezeit setzen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §1080" --text --anzahl 10` (20 Treffer, die ersten zehn gelesen), `"ABGB §1081"` (3 Treffer, alle gelesen), `"ABGB §1082"` (2 Treffer, beide gelesen). Nicht abgefragt: die übrigen zehn Treffer zu § 1080, VwGH und VfGH.
* **§ 1080, OGH RS0020273** (`ECLI:AT:OGH0002:1954:RS0020273`, 2 Entscheidungen, zuletzt 1989): »Beim Kauf auf Probe ist der Käufer nicht gezwungen, die verkauften Sachen zu probieren; es genügt, daß er, woferne die Sache nicht übergeben wurde, innerhalb der Probezeit nicht genehmigt hat.« **RS0020268** (`ECLI:AT:OGH0002:1962:RS0020268`, 3 Entscheidungen, zuletzt 1989): Der Käufer könne »ohne Prüfung der Ware und ohne die Gründe nachzuweisen, die Genehmigung verweigern« und könne dann auf Übernahme oder Zahlung nicht belangt werden. **RS0020279** (`ECLI:AT:OGH0002:1992:RS0020279`, 1 Entscheidung, 1992): Der Verkäufer werde »sofort und unbedingt gebunden« und könne den Vertragspartner nur durch dessen Nichtgenehmigung aus dem Vertrag entlassen; ihm stehe nicht einmal mehr die Geltendmachung einer aufschiebenden Bedingung offen. **RS0020023** (`ECLI:AT:OGH0002:1970:RS0020023`, 5 Entscheidungen, zuletzt 1993): Wurde bei Überlassung auf Probe weder ein bestimmter Kaufpreis noch eine bestimmte Probezeit vereinbart, liege kein Kauf auf Probe vor, sondern eine unentgeltliche Überlassung zur probeweisen Benützung.
* **§ 1080, OGH RS0020281** (`ECLI:AT:OGH0002:1982:RS0020281`, 2 Entscheidungen, zuletzt 1986) und **RS0020277** (`ECLI:AT:OGH0002:1982:RS0020277`, 3 Entscheidungen, zuletzt 1986), auch bei § 1081: Der Kauf mit Vorbehalt der Rückgabe (Konditionsgeschäft) sei ein Sonderfall des Kaufs auf Probe; die bloß einseitige Erklärung des Käufers, die Ware rückstellen zu wollen, ersetze nicht die tatsächliche Rückgabe. **RS0020264** (`ECLI:AT:OGH0002:1993:RS0020264`, 1 Entscheidung, 1993, auch bei § 1081): »Beim Prüfungskauf ist eine Nichtgenehmigung aus anderen Gründen als einem negativen Prüfungsresultat einem Stillschweigen gleichzuhalten.« **RS0020266** (Unterscheidung Kauf auf Probe und Prüfungskauf; der Rechtssatz lautet nur so) und **RS0024810** (Kauf mit Umtauschvorbehalt), **RS0011070** (Nebenpflicht bei Überlassung zu Musterstücken): nicht modelliert.
* **§ 1082, OGH RS0018183** (`ECLI:AT:OGH0002:1982:RS0018183`, 1 Entscheidung, 1982): Wird zur Erprobung eines Geräts in einem Geschäftsbetrieb eine Frist von drei Tagen vereinbart, seien darunter »drei Arbeitstage zu verstehen«. **RS0024833** (`ECLI:AT:OGH0002:1960:RS0024833`, 1 Entscheidung, 1960): Beim Handelskauf auf Probe gelte hinsichtlich der Probezeit nicht die bürgerlich-rechtliche Vorschrift des § 1082. Beide Rechtssätze nennen Handelsrecht in der Fassung vor der Handelsrechtsreform („EVHGB“) und sind nicht modelliert.

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt, weil Wortlaut und Rechtsprechung nicht belegt auseinandergehen):
* § 1080 Satz 2 sagt, der Käufer sei „vor der Genehmigung an den Kauf nicht gebunden“ und der Verkäufer höre auf, „gebunden zu sein“. Dass der Verkäufer bis dahin gebunden ist, folgt aus dieser Wendung nur mittelbar; RS0020279 nennt ihn „sofort und unbedingt“ gebunden. Das Modell lässt den Verkäufer bis zum Ablauf der Probezeit gebunden sein (`verkaeuferGebunden1080`).
* § 1081 knüpft die Genehmigung an „Stillschweigen“. Eine ausdrückliche Ablehnung innerhalb der Probezeit ist nicht Stillschweigen; das Modell lässt sie die Bindung entfallen (siehe Annahme 2). RS0020264 stellt beim Prüfungskauf eine Nichtgenehmigung aus anderen Gründen als einem negativen Prüfungsergebnis dem Stillschweigen gleich; das betrifft den Prüfungskauf und ist nicht modelliert.
* § 1080 verlangt eine Genehmigung „bis zum Ablaufe der Probezeit“, § 1081 Stillschweigen „bis nach Ablauf“. Das Modell zählt den letzten Tag der Probezeit noch zur Probezeit (Annahme 3).
* § 1082 verlangt eine „angemessene“ Frist. Die Angemessenheit ist eine Wertung (`wirksam1082`); eine Mindest- oder Höchstdauer nennt weder der Wortlaut noch ein gelesener Rechtssatz.
* § 1080 Satz 2 sagt „im Zweifel“ aufschiebend. Das Modell nimmt die Art der Bedingung als Eingabe und lässt sie bei fehlender Angabe aufschiebend sein (`bedingungsart1080`); was bei einer vereinbarten auflösenden Bedingung gilt, regelt § 1080 nicht.

## Befunde

* **§ 1080: Wird der Kauf auf Probe bis zum Ablauf der Probezeit genehmigt, ist der Käufer gebunden; wird nicht genehmigt, entfällt die Bindung des Verkäufers (`genehmigung_rechtzeitig_bindend`, `genehmigung_zu_spaet_ohne_uebergabe`, `ablehnung_in_frist_entfaellt`, `schwebend_bis_ablauf`, `ohne_uebergabe_ohne_genehmigung_entfaellt`).**
* **§ 1081: Ist die Sache zur Besichtigung oder Probe übergeben, gilt Stillschweigen bis nach Ablauf der Probezeit als Genehmigung (`schweigen_nach_uebergabe_gilt_als_genehmigung`, `lage1080_beispiele`).**
* **§ 1080 Satz 2: Vor der Genehmigung ist der Käufer nicht gebunden, der Verkäufer aber bis zum Ablauf gebunden (`schwebend_kaeufer_frei_verkaeufer_gebunden`).**
* **§ 1080, im Zweifel: Die Bedingung ist aufschiebend (`im_zweifel_aufschiebend`).**
* **§ 1082: Eine vereinbarte Probezeit geht vor; sonst kann der Verkäufer eine Frist setzen, die wirksam ist, wenn sie angemessen ist (`vereinbarte_probezeit_geht_vor`, `gesetzte_frist_angemessen`, `ohne_probezeit_keine_frist`).**
* **Rechtsprechung (RS0020023):** Ohne vereinbarten Preis und ohne vereinbarte Probezeit liegt kein Kauf auf Probe vor (`kein_kauf_auf_probe_ohne_preis_und_probezeit`).

**Annahmen:** (1) Der Kauf ist ein Kauf auf Probe mit der Bedingung des § 1080; ob die Vereinbarung ein Kauf auf Probe (und nicht etwa ein Prüfungskauf) ist, ist Eingabe. (2) Die Erklärung des Käufers ist Eingabe: keine, Genehmigung (mit Tag) oder ausdrückliche Ablehnung (mit Tag). Eine Ablehnung innerhalb der Probezeit lässt die Bindung entfallen (RS0020268: Der Käufer kann die Genehmigung ohne Gründe verweigern); eine Ablehnung nach Ablauf der Probezeit wirkt wie Stillschweigen. (3) Die Probezeit endet nach ihrem letzten Tag; der letzte Tag gehört noch zur Probezeit (§ 1080 „bis zum Ablaufe“). Probezeit und Stichtag sind gültige Kalendertage. (4) `entfallen` heißt: Der Käufer ist nicht gebunden und der Verkäufer hat aufgehört, gebunden zu sein; Rückabwicklung und Ansprüche aus der Überlassung sind nicht modelliert. (5) Eine verspätete Genehmigung ohne Übergabe lässt der Verkäufer nicht gelten; ob er sie als neues Angebot annehmen kann, regelt § 1080 nicht.

## Nicht modelliert

* § 1080: Der Prüfungskauf und seine Abgrenzung (RS0020266, RS0020264), der Kauf mit Vorbehalt der Rückgabe (RS0020281, RS0020277), der Kauf mit Umtauschvorbehalt (RS0024810), die Nebenpflichten bei Musterstücken (RS0011070), die Wirkung der auflösenden Bedingung.
* § 1081: Was als „Besichtigung oder Probe“ gilt, die Haftung für die übergebene Sache.
* § 1082: Die Zählung der Probezeit in Arbeitstagen (RS0018183), das Handelsrecht (RS0024833), die Angemessenheit im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1080 bis 1082 ABGB, OGH RS0020023, RS0020264, RS0024833 | `im_zweifel_aufschiebend`, `genehmigung_rechtzeitig_bindend`, `genehmigung_zu_spaet_ohne_uebergabe`, `ablehnung_in_frist_entfaellt`, `schwebend_bis_ablauf`

namespace AustrianLawLean.ABGB.KaufAufProbe

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Art der Bedingung (§ 1080 Satz 2) -/

/-- Art der Bedingung beim Kauf auf Probe. -/
inductive Bedingungsart where
  /-- Aufschiebend: Der Vertrag wird erst mit der Genehmigung wirksam. -/
  | aufschiebend
  /-- Auflösend: Der Vertrag gilt zunächst und endet bei Nichtgenehmigung. -/
  | aufloesend
  deriving DecidableEq, Repr

/-- § 1080 Satz 2: Die Bedingung ist im Zweifel eine aufschiebende; ist etwas anderes vereinbart, gilt dieses. -/
def bedingungsart1080 (vereinbart : Option Bedingungsart) : Bedingungsart :=
  match vereinbart with
  | some a => a
  | none => .aufschiebend

/-- **Befund (§ 1080):** Ohne Vereinbarung ist die Bedingung aufschiebend; eine vereinbarte Art geht vor. -/
theorem im_zweifel_aufschiebend :
    bedingungsart1080 none = .aufschiebend ∧ bedingungsart1080 (some .aufloesend) = .aufloesend ∧
    bedingungsart1080 (some .aufschiebend) = .aufschiebend := by
  decide

/-! ## Genehmigung und Probezeit (§§ 1080, 1081) -/

/-- Erklärung des Käufers zum Kauf auf Probe. -/
inductive Erklaerung where
  /-- Der Käufer hat nichts erklärt (Stillschweigen). -/
  | keine
  /-- Der Käufer hat am angegebenen Tag genehmigt. -/
  | genehmigt (am : Datum)
  /-- Der Käufer hat am angegebenen Tag die Genehmigung ausdrücklich verweigert. -/
  | abgelehnt (am : Datum)
  deriving DecidableEq, Repr

/-- Lage des Kaufs auf Probe. -/
inductive Lage where
  /-- Die Probezeit läuft; der Käufer ist nicht gebunden, der Verkäufer ist gebunden. -/
  | schwebend
  /-- Der Käufer ist gebunden (genehmigt, ausdrücklich oder nach § 1081 durch Stillschweigen). -/
  | bindend
  /-- Der Käufer ist nicht gebunden und der Verkäufer hat aufgehört, gebunden zu sein. -/
  | entfallen
  deriving DecidableEq, Repr

/-- Lage nach Ablauf der Probezeit ohne rechtzeitige Genehmigung: Ist die Sache bereits übergeben, gilt das Stillschweigen als Genehmigung (§ 1081), sonst hört der Verkäufer auf, gebunden zu sein (§ 1080). -/
def nachAblauf (uebergeben : Bool) : Lage :=
  if uebergeben then .bindend else .entfallen

/-- §§ 1080, 1081: Lage des Kaufs auf Probe. `ende`: letzter Tag der Probezeit; `stichtag`: Tag der Betrachtung; `uebergeben`: Die Sache wurde zum Zweck der Besichtigung oder Probe bereits übergeben; `e`: Erklärung des Käufers (Annahme 2). -/
def lage1080 (ende stichtag : Datum) (uebergeben : Bool) (e : Erklaerung) : Lage :=
  match e with
  | .genehmigt d => if Datum.le d ende then .bindend else nachAblauf uebergeben
  | .abgelehnt d => if Datum.le d ende then .entfallen else nachAblauf uebergeben
  | .keine => if Datum.le stichtag ende then .schwebend else nachAblauf uebergeben

/-- Ist der Käufer gebunden? -/
def kaeuferGebunden1080 (l : Lage) : Bool := l == .bindend

/-- Ist der Verkäufer gebunden? Bis zum Ablauf der Probezeit ja (Wortlautfrage), danach nur bei Genehmigung. -/
def verkaeuferGebunden1080 (l : Lage) : Bool := l != .entfallen

/-- **Befund (§ 1080):** Wird bis zum Ablauf der Probezeit genehmigt, ist der Käufer gebunden, mit und ohne Übergabe. -/
theorem genehmigung_rechtzeitig_bindend (ende s d : Datum) (u : Bool) (h : Datum.le d ende = true) :
    lage1080 ende s u (.genehmigt d) = .bindend := by
  simp [lage1080, h]

/-- **Befund (§ 1080):** Wird erst nach Ablauf der Probezeit genehmigt und war die Sache nicht übergeben, hat der Verkäufer aufgehört, gebunden zu sein. -/
theorem genehmigung_zu_spaet_ohne_uebergabe (ende s d : Datum) (h : Datum.lt ende d = true) :
    lage1080 ende s false (.genehmigt d) = .entfallen := by
  have h' : Datum.le d ende = false := Datum.le_eq_false_of_lt d _ h
  simp [lage1080, h', nachAblauf]

/-- **Befund (§ 1080):** Eine ausdrückliche Ablehnung innerhalb der Probezeit lässt die Bindung entfallen, auch wenn die Sache übergeben war (Annahme 2). -/
theorem ablehnung_in_frist_entfaellt (ende s d : Datum) (u : Bool) (h : Datum.le d ende = true) :
    lage1080 ende s u (.abgelehnt d) = .entfallen := by
  simp [lage1080, h]

/-- **Befund (§ 1080):** Ohne Erklärung läuft die Probezeit bis zu ihrem letzten Tag; der Käufer ist nicht gebunden, der Verkäufer ist gebunden. -/
theorem schwebend_bis_ablauf (ende s : Datum) (u : Bool) (h : Datum.le s ende = true) :
    lage1080 ende s u .keine = .schwebend := by
  simp [lage1080, h]

/-- **Befund (§ 1080):** Hat der Käufer bis zum Ablauf der Probezeit nicht genehmigt und war die Sache nicht übergeben, hat der Verkäufer aufgehört, gebunden zu sein. -/
theorem ohne_uebergabe_ohne_genehmigung_entfaellt (ende s : Datum) (h : Datum.lt ende s = true) :
    lage1080 ende s false .keine = .entfallen := by
  have h' : Datum.le s ende = false := Datum.le_eq_false_of_lt s _ h
  simp [lage1080, h', nachAblauf]

/-- **Befund (§ 1081):** Ist die Sache übergeben, gilt Stillschweigen bis nach Ablauf der Probezeit als Genehmigung. -/
theorem schweigen_nach_uebergabe_gilt_als_genehmigung (ende s : Datum) (h : Datum.lt ende s = true) :
    lage1080 ende s true .keine = .bindend := by
  have h' : Datum.le s ende = false := Datum.le_eq_false_of_lt s _ h
  simp [lage1080, h', nachAblauf]

/-- **Befund (§ 1080 Satz 2):** Vor der Genehmigung ist der Käufer nicht gebunden, der Verkäufer ist es. -/
theorem schwebend_kaeufer_frei_verkaeufer_gebunden :
    kaeuferGebunden1080 .schwebend = false ∧ verkaeuferGebunden1080 .schwebend = true ∧
    verkaeuferGebunden1080 .entfallen = false ∧ kaeuferGebunden1080 .bindend = true := by
  decide

/-- Beispiele (Grenzen): Probezeit bis 31. 3. 2027. Genehmigung am 31. 3. bindend, am 1. 4. ohne Übergabe entfallen, mit Übergabe bindend; Stillschweigen am 31. 3. schwebend, am 1. 4. ohne Übergabe entfallen, mit Übergabe bindend; Ablehnung am 31. 3. entfallen. -/
theorem lage1080_beispiele :
    lage1080 ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ false (.genehmigt ⟨2027, 3, 31⟩) = .bindend ∧
    lage1080 ⟨2027, 3, 31⟩ ⟨2027, 4, 5⟩ false (.genehmigt ⟨2027, 4, 1⟩) = .entfallen ∧
    lage1080 ⟨2027, 3, 31⟩ ⟨2027, 4, 5⟩ true (.genehmigt ⟨2027, 4, 1⟩) = .bindend ∧
    lage1080 ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ true .keine = .schwebend ∧
    lage1080 ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ false .keine = .entfallen ∧
    lage1080 ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ true .keine = .bindend ∧
    lage1080 ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ true (.abgelehnt ⟨2027, 3, 31⟩) = .entfallen := by
  decide +kernel

/-! ## Probezeit (§ 1082) -/

/-- Welche Probezeit gilt? -/
inductive Probezeit where
  /-- Vereinbarte Probezeit mit letztem Tag. -/
  | vereinbart (ende : Datum)
  /-- Vom Verkäufer gesetzte Frist; angemessen oder nicht (Wertung). -/
  | gesetzt (ende : Datum) (angemessen : Wertung)
  /-- Weder vereinbart noch gesetzt. -/
  | keine
  deriving DecidableEq, Repr

/-- § 1082: Ist keine Probezeit vereinbart worden, kann der Verkäufer eine angemessene Frist setzen. Eine vereinbarte Probezeit geht vor. -/
def probezeit1082 (vereinbart : Option Datum) (gesetzt : Option (Datum × Wertung)) : Probezeit :=
  match vereinbart, gesetzt with
  | some e, _ => .vereinbart e
  | none, some (e, a) => .gesetzt e a
  | none, none => .keine

/-- Wirkt die Probezeit? Vereinbart: ja; gesetzt: nach der Angemessenheit (`nein` heißt: eine unangemessene Frist wirkt nach § 1082 nicht); keine: nein. -/
def wirksam1082 (p : Probezeit) : Wertung :=
  match p with
  | .vereinbart _ => .ja
  | .gesetzt _ a => a
  | .keine => .nein

/-- **Befund (§ 1082):** Eine vereinbarte Probezeit geht der vom Verkäufer gesetzten Frist vor, gleich wie diese lautet. -/
theorem vereinbarte_probezeit_geht_vor (e : Datum) (g : Option (Datum × Wertung)) :
    probezeit1082 (some e) g = .vereinbart e ∧ wirksam1082 (probezeit1082 (some e) g) = .ja := by
  cases g <;> simp [probezeit1082, wirksam1082]

/-- **Befund (§ 1082):** Ist keine Probezeit vereinbart, wirkt eine vom Verkäufer gesetzte Frist genau dann, wenn sie angemessen ist; über die Angemessenheit kann offen sein. -/
theorem gesetzte_frist_angemessen (e : Datum) (a : Wertung) :
    wirksam1082 (probezeit1082 none (some (e, a))) = a := by
  simp [probezeit1082, wirksam1082]

/-- **Befund (§ 1082):** Ohne vereinbarte und ohne gesetzte Probezeit gibt es keine wirksame Probezeit. -/
theorem ohne_probezeit_keine_frist : wirksam1082 (probezeit1082 none none) = .nein := by decide

/-! ## Abgrenzung (RS0020023) -/

/-- RS0020023: Ist weder ein bestimmter Kaufpreis noch eine bestimmte Probezeit vereinbart, liegt kein Kauf auf Probe vor (Überlassung zur probeweisen Benützung). `true`: Der Rechtssatz schließt den Kauf auf Probe aus; `false`: Der Rechtssatz sagt dazu nichts. -/
def kaufAufProbeAusgeschlossen (preisVereinbart probezeitVereinbart : Bool) : Bool :=
  !preisVereinbart && !probezeitVereinbart

/-- **Befund (RS0020023, Rechtsprechungssatz):** Nur wenn beides fehlt, schließt der Rechtssatz den Kauf auf Probe aus; fehlt nur die Probezeit (dann greift § 1082) oder nur der Preis, trifft er keine Aussage. -/
theorem kein_kauf_auf_probe_ohne_preis_und_probezeit :
    kaufAufProbeAusgeschlossen false false = true ∧ kaufAufProbeAusgeschlossen true false = false ∧
    kaufAufProbeAusgeschlossen false true = false ∧ kaufAufProbeAusgeschlossen true true = false := by
  decide

end AustrianLawLean.ABGB.KaufAufProbe
