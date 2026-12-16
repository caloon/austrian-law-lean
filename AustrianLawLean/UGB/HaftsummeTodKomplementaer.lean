import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.OGAufloesung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
import AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden

/-!
# Kommanditgesellschaft: Haftsumme, Tod des Kommanditisten, Ausscheiden des einzigen Komplementärs (§§ 174, 175, 177, 178 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 174 (`NOR40069914`), § 175 (`NOR40069915`), § 177 (`NOR40069917`), § 178 (`NOR40165293`).

Zitate:
* **§ 174 UGB:**
  * § 174: „Eine Herabsetzung der Haftsumme eines Kommanditisten ist, solange sie nicht in das Firmenbuch eingetragen ist, den Gläubigern gegenüber unwirksam; Gläubiger, deren Forderungen zur Zeit der Eintragung begründet waren, brauchen die Herabsetzung nicht gegen sich gelten zu lassen.“
* **§ 175 UGB:**
  * § 175 Satz 1: „Die Erhöhung sowie die Herabsetzung einer Haftsumme sind durch sämtliche Gesellschafter zur Eintragung in das Firmenbuch anzumelden.“
  * § 175 Satz 2: „§ 24 FBG ist nicht anzuwenden.“
* **§ 177 UGB:**
  * § 177: „Der Tod eines Kommanditisten hat die Auflösung der Gesellschaft nicht zur Folge.“
* **§ 178 UGB:**
  * § 178 Satz 1: „Würde der einzige Komplementär aufgrund einer Bestimmung des Gesellschaftsvertrags oder durch die Ausübung eines ihm im Gesellschaftsvertrag eingeräumten Kündigungsrechts aus der Gesellschaft ausscheiden, so tritt diese Rechtsfolge nur ein, wenn die verbleibenden Kommanditisten vereinbaren, dass sie die Gesellschaft fortsetzen und wenigstens einer von ihnen die Stellung eines Komplementärs übernimmt, oder wenn der einzige verbleibende Kommanditist erklärt, das Gesellschaftsvermögen im Weg der Gesamtrechtsnachfolge (§ 142) zu übernehmen.“
  * § 178 Satz 2: „Ansonsten ist die Gesellschaft stattdessen aufgelöst und wird unter Beteiligung des Komplementärs abgewickelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 174 (0 Treffer), § 175 (0), § 177 (3), § 178 (0). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 177, OGH **RS0109667** (`ECLI:AT:OGH0002:1998:RS0109667`, 3Ob2135/96h; 4Ob51/07i; 6Ob258/08x; 6Ob55/18h; 2019-01-24): »§ 177 HGB ist nicht zwingend; anstatt der dort vorgesehenen Rechtsfolgen kann unter anderem auch ein bloßes Eintrittsrecht eines oder mehrerer Erben oder Dritter vereinbart werden.« Das Modell setzt es um (`folgeDesWegfalls`, Ergebnis `nachVertrag`).
* § 177, OGH **RS0122219** (`ECLI:AT:OGH0002:2007:RS0122219`, 4Ob51/07i; 2007-05-22): »Wird eine Kapitalgesellschaft, die Kommanditistin einer Personengesellschaft ist, in eine andere Kapitalgesellschaft (insbesondere in eine Europäische Aktiengesellschaft) hineinverschmolzen, so ist § 177 HGB (UGB) entsprechend anzuwenden. Mangels abweichender Vereinbarung wird daher die Kommanditgesellschaft mit dem Rechtsnachfolger fortgesetzt.« Das Modell setzt es als Analogie um (`Wegfall.verschmelzungDesKommanditisten`).
* § 177, OGH **RS0124996** (`ECLI:AT:OGH0002:2009:RS0124996`, 6Ob258/08x; 2009-03-26): betrifft die Auslegung einer Klausel eines bestimmten Gesellschaftsvertrags (gemeinsamer Bevollmächtigter der Rechtsnachfolger); nicht modelliert, weil sie vom Vertragsinhalt abhängt.
* § 174, § 175 und § 178: keine Treffer unter den Normen „UGB §174“, „UGB §175“ und „UGB §178“; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 174 spricht von Gläubigern, deren Forderungen „zur Zeit der Eintragung begründet waren“. Wird die Forderung am Tag der Eintragung selbst begründet, lässt der Wortlaut offen, ob sie vor oder nach der Eintragung entstand; das Modell gibt dann `Haftsumme.zwischen` beide Haftsummen. Für Forderungen, die erst nach der Eintragung begründet werden, sagt Satz 2 nichts; das Modell liest Satz 1 so, dass die Herabsetzung ab der Eintragung wirkt (Annahme).
* § 175 Satz 2: § 24 FBG ist nicht abgebildet; das Modell führt nur, dass er bei Erhöhung und Herabsetzung der Haftsumme nicht anzuwenden ist. Für andere Änderungen sagt die Vorschrift nichts.
* § 177 nennt nur den Tod eines Kommanditisten; für den Tod eines Komplementärs sagt die Vorschrift nichts. Das Modell wendet darauf über § 161 Abs 2 die Regel der offenen Gesellschaft an (§ 131 Z 4, `OGAufloesung.aufloesung`, Annahme): Auflösung, sofern der Gesellschaftsvertrag nichts anderes bestimmt (`Wegfallfolge177.aufgeloestNachP131Z4`).
* § 178 Satz 1 verbindet zwei Wege („vereinbaren ... oder ... erklärt“) mit „oder“; was gilt, wenn beide vorliegen, sagt die Vorschrift nicht; in beiden Fällen tritt das Ausscheiden ein. Ob die „Vereinbarung“ mit nur einem verbleibenden Kommanditisten möglich ist, ist eine Wortlautfrage; das Modell nimmt die Vereinbarung als Tatsache und verlangt mindestens einen Verbleibenden.
* § 178 Satz 2 „Ansonsten“ erfasst nach dem Wortlaut alle Fälle, in denen keiner der beiden Wege vorliegt; für ein Ausscheiden aus anderen Gründen als Gesellschaftsvertrag oder Kündigungsrecht sagt Satz 1 nichts (`Ausscheidensfolge178.nichtVon178Geregelt`).

## Befunde

* **Herabsetzung (`haftsumme`, `haftsumme_beispiele`):** Ohne Eintragung gilt gegenüber Gläubigern die bisherige Haftsumme, mit Eintragung für vor der Eintragung begründete Forderungen ebenfalls, für spätere die herabgesetzte, am Tag der Eintragung ist es offen.
* **Anmeldung (`anmeldekreisHaftsumme`):** Erhöhung und Herabsetzung melden sämtliche Gesellschafter an, § 24 FBG ist nicht anzuwenden (`fbg24Anwendbar`).
* **Tod (`folgeDesWegfalls`):** Beim Kommanditisten keine Auflösung; vertraglich abweichend (etwa Eintrittsrecht) nach Vertrag; bei Verschmelzung des Kommanditisten entsprechend (Analogie, RS0122219); beim Komplementär nach § 131 Z 4 (Annahme, über § 161 Abs 2).
* **Einziger Komplementär (`ausscheidenDesEinzigenKomplementaers`, `komplementaer_beispiele`):** Das Ausscheiden tritt nur ein, wenn die verbleibenden Kommanditisten fortsetzen und einer Komplementär wird oder der einzige verbleibende Kommanditist das Vermögen übernimmt (§ 142, `uebernahme_nach_142`); sonst ist die Gesellschaft aufgelöst und wird unter Beteiligung des Komplementärs abgewickelt.

**Annahmen:**
* Haftsummen in ganzen Cent; die Herabsetzung ist eine Verringerung der Haftsumme (`neu ≤ alt`), sonst ist es keine Herabsetzung.
* Eintragung und Begründung der Forderung werden als Kalendertage gerechnet.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 26 Mutanten, 26 gültig, 25 getötet, 1 überlebt, 0 ungültig.
* Überlebender, gleichwertig: der `.offen`-Zweig in `folgeDesWegfalls` ist nicht erreichbar (alle Fälle davor sind erschöpfend), seine Änderung bleibt ohne Wirkung.
* Satz ohne brechenden Mutanten: `uebernahme_nach_142` (Gleichheit über eine Definition ohne gültigen Mutanten; nicht weiter untersucht).
* Definition `anmeldekreisHaftsumme` ohne gültigen automatischen Mutanten; Handmutant getötet.

## Nicht modelliert

* Die Erhöhung der Haftsumme und ihre Wirkung (§ 172 Abs 1 ist bei `Personengesellschaften` beschrieben), das Verfahren der Eintragung und der Inhalt des § 24 FBG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 174, 175, 177, 178 UGB (Haftsumme, Tod des Kommanditisten, Ausscheiden des einzigen Komplementärs), OGH RS0109667, RS0122219, RS0124996 | `haftsumme_beispiele`, `ohne_eintragung_bisherige`, `haftsumme_anmeldung_beispiele`, `haftsumme_tod_wegfall_beispiele`, `komplementaer_beispiele`, `uebernahme_nach_142`

namespace AustrianLawLean.UGB.HaftsummeTodKomplementaer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden (Anmeldekreis)
open AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter (Rechtsfolge142 nachVerbleibenEinesGesellschafters)

/-! ## § 174: Herabsetzung der Haftsumme -/

/-- Die gegenüber einem Gläubiger maßgebende Haftsumme. -/
inductive Haftsumme where
  /-- Die Haftsumme steht fest (Cent). -/
  | betrag (n : Nat)
  /-- Es liegt zwischen zwei Beträgen (die herabgesetzte und die bisherige Haftsumme). -/
  | zwischen (herabgesetzt bisherige : Nat)
  /-- Der neue Betrag ist höher als der bisherige: keine Herabsetzung, § 174 ist nicht einschlägig. -/
  | keineHerabsetzung
  deriving DecidableEq, Repr

/-- § 174: Eine Herabsetzung der Haftsumme eines Kommanditisten ist, solange sie nicht in das Firmenbuch eingetragen ist, den Gläubigern gegenüber unwirksam (Satz 1: bisherige Haftsumme); Gläubiger, deren Forderungen zur Zeit der Eintragung begründet waren,
    brauchen die Herabsetzung nicht gegen sich gelten zu lassen (Satz 2: bisherige Haftsumme); für später begründete Forderungen gilt die herabgesetzte (Annahme). Wird die Forderung am Tag der Eintragung begründet, ist es `zwischen`.
    @key p174/t1 -/
def haftsumme (bisherige herabgesetzt : Nat) (eintragung : Option Datum) (forderungBegruendet : Datum) : Haftsumme :=
  if bisherige < herabgesetzt then .keineHerabsetzung
  else match eintragung with
    | none => .betrag bisherige
    | some e =>
      if Datum.lt forderungBegruendet e then .betrag bisherige
      else if forderungBegruendet = e then .zwischen herabgesetzt bisherige
      else .betrag herabgesetzt

/-! ## § 175: Anmeldung der Änderung einer Haftsumme -/

/-- Art der Änderung. -/
inductive Aenderung where
  /-- Erhöhung der Haftsumme. -/
  | erhoehung
  /-- Herabsetzung der Haftsumme. -/
  | herabsetzung
  /-- Eine andere Änderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 175 Satz 1: Die Erhöhung sowie die Herabsetzung einer Haftsumme sind durch sämtliche Gesellschafter zur Eintragung in das Firmenbuch anzumelden; für andere Änderungen sagt die Vorschrift nichts.
    @key p175/t1/satz1 -/
def anmeldekreisHaftsumme (a : Aenderung) : Anmeldekreis :=
  match a with
  | .erhoehung | .herabsetzung => .saemtlicheGesellschafter
  | .sonstige => .keineAnmeldungNachDieserNorm

/-- § 175 Satz 2: § 24 FBG ist nicht anzuwenden (`some false`), bei der Erhöhung und der Herabsetzung; für andere Änderungen sagt die Vorschrift nichts (`none`).
    @key p175/t1/satz2 -/
def fbg24Anwendbar (a : Aenderung) : Option Bool :=
  match a with
  | .erhoehung | .herabsetzung => some false
  | .sonstige => none

/-! ## § 177: Tod des Kommanditisten -/

/-- Art der Beteiligung. -/
inductive Beteiligungsart where
  /-- Kommanditist. -/
  | kommanditist
  /-- Komplementär. -/
  | komplementaer
  deriving DecidableEq, Repr

/-- Ereignis, das die Beteiligung betrifft. -/
inductive Wegfall where
  /-- Tod. -/
  | tod
  /-- Verschmelzung einer Kapitalgesellschaft, die Kommanditistin ist, in eine andere (RS0122219, entsprechende Anwendung). -/
  | verschmelzungDesKommanditisten
  deriving DecidableEq, Repr

/-- Folge für die Gesellschaft. -/
inductive Wegfallfolge177 where
  /-- Die Gesellschaft wird nicht aufgelöst. -/
  | keineAufloesung
  /-- Nach dem Gesellschaftsvertrag (RS0109667: § 177 ist nicht zwingend). -/
  | nachVertrag
  /-- Die Gesellschaft ist nach § 131 Z 4 (über § 161 Abs 2) aufgelöst: Tod eines Komplementärs ohne abweichende Bestimmung des Gesellschaftsvertrags. -/
  | aufgeloestNachP131Z4
  /-- Die Vorschrift sagt nichts. -/
  | nichtVon177Geregelt
  deriving DecidableEq, Repr

/-- § 177 und RS0109667, RS0122219: Der Tod eines Kommanditisten hat die Auflösung der Gesellschaft nicht zur Folge; abweichende Vereinbarung (etwa bloßes Eintrittsrecht) geht vor; bei Verschmelzung des Kommanditisten gilt § 177 entsprechend (Analogie).
    Für den Tod eines Komplementärs sagt § 177 nichts; nach § 161 Abs 2 gelten die Vorschriften der offenen Gesellschaft, soweit nichts anderes bestimmt ist (Annahme): Er löst nach § 131 Z 4 (`OGAufloesung.aufloesung`) auf, sofern der Gesellschaftsvertrag nichts anderes bestimmt (`nachVertrag`).
    Die Verschmelzung eines Komplementärs ist nicht geregelt.
    @key p177/t1 -/
def folgeDesWegfalls (a : Beteiligungsart) (g : Wegfall) (vertraglichAbweichend : Bool) : Wegfallfolge177 :=
  match a, g with
  | .kommanditist, _ => if vertraglichAbweichend then .nachVertrag else .keineAufloesung
  | .komplementaer, .tod =>
    match AustrianLawLean.UGB.OGAufloesung.aufloesung (.todEinesGesellschafters vertraglichAbweichend) with
    | .aufgeloest => .aufgeloestNachP131Z4
    | .keinGrundNachP131 => .nachVertrag
    | .offen => .nichtVon177Geregelt
  | .komplementaer, .verschmelzungDesKommanditisten => .nichtVon177Geregelt

/-! ## § 178: Ausscheiden des einzigen Komplementärs -/

/-- Anlass des Ausscheidens des einzigen Komplementärs. -/
inductive Anlass178 where
  /-- Aufgrund einer Bestimmung des Gesellschaftsvertrags. -/
  | gesellschaftsvertrag
  /-- Durch die Ausübung eines im Gesellschaftsvertrag eingeräumten Kündigungsrechts. -/
  | kuendigungsrecht
  /-- Aus einem anderen Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Die Lage der verbleibenden Kommanditisten. -/
structure Lage where
  /-- Zahl der verbleibenden Kommanditisten. -/
  verbleibendeKommanditisten : Nat
  /-- Die verbleibenden Kommanditisten vereinbaren, die Gesellschaft fortzusetzen. -/
  fortsetzungVereinbart : Bool
  /-- Wenigstens einer von ihnen übernimmt die Stellung eines Komplementärs. -/
  einerUebernimmtKomplementaer : Bool
  /-- Der einzige verbleibende Kommanditist erklärt, das Gesellschaftsvermögen im Weg der Gesamtrechtsnachfolge (§ 142) zu übernehmen. -/
  einzigerErklaertUebernahme : Bool
  deriving DecidableEq, Repr

/-- Folge für die Gesellschaft. -/
inductive Ausscheidensfolge178 where
  /-- Das Ausscheiden tritt ein. -/
  | ausscheidenTritEin
  /-- Die Gesellschaft ist aufgelöst und wird unter Beteiligung des Komplementärs abgewickelt. -/
  | aufgeloestAbwicklungMitKomplementaer
  /-- Die Vorschrift sagt nichts (anderer Ausscheidensgrund). -/
  | nichtVon178Geregelt
  deriving DecidableEq, Repr

/-- § 178 Satz 1 und 2: Würde der einzige Komplementär aufgrund einer Bestimmung des Gesellschaftsvertrags oder durch ein vertragliches Kündigungsrecht ausscheiden, tritt die Folge nur ein, wenn die verbleibenden Kommanditisten fortsetzen und wenigstens einer Komplementär wird,
    oder wenn der einzige verbleibende Kommanditist die Übernahme erklärt; ansonsten ist die Gesellschaft aufgelöst und wird unter Beteiligung des Komplementärs abgewickelt.
    @key p178/t1/satz1
    @key p178/t1/satz2 -/
def ausscheidenDesEinzigenKomplementaers (a : Anlass178) (l : Lage) : Ausscheidensfolge178 :=
  match a with
  | .andererGrund => .nichtVon178Geregelt
  | _ =>
    if (1 ≤ l.verbleibendeKommanditisten && l.fortsetzungVereinbart && l.einerUebernimmtKomplementaer)
        || (l.verbleibendeKommanditisten = 1 && l.einzigerErklaertUebernahme)
    then .ausscheidenTritEin
    else .aufgeloestAbwicklungMitKomplementaer

/-! ## Sätze -/

/-- § 174 (Grenzfälle beidseitig): Ohne Eintragung die bisherige Haftsumme; Forderung vor der Eintragung die bisherige; am Tag der Eintragung zwischen beiden; danach die herabgesetzte; Erhöhung ist keine Herabsetzung. -/
theorem haftsumme_beispiele :
    haftsumme 10000 4000 none ⟨2027, 5, 1⟩ = .betrag 10000 ∧ haftsumme 10000 4000 (some ⟨2027, 6, 1⟩) ⟨2027, 5, 31⟩ = .betrag 10000 ∧
    haftsumme 10000 4000 (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩ = .zwischen 4000 10000 ∧ haftsumme 10000 4000 (some ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = .betrag 4000 ∧
    haftsumme 10000 10000 (some ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = .betrag 10000 ∧ haftsumme 10000 12000 (some ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = .keineHerabsetzung := by decide

/-- § 174 Satz 1: Vor der Eintragung ist die Herabsetzung den Gläubigern gegenüber nie wirksam: Die bisherige Haftsumme gilt für jede Forderung. -/
theorem ohne_eintragung_bisherige (b h : Nat) (f : Datum) (hh : h ≤ b) : haftsumme b h none f = .betrag b := by
  have : ¬ b < h := by omega
  simp [haftsumme, this]

/-- § 175: Erhöhung und Herabsetzung durch sämtliche Gesellschafter, ohne § 24 FBG; für andere Änderungen nichts geregelt. -/
theorem haftsumme_anmeldung_beispiele :
    anmeldekreisHaftsumme .erhoehung = .saemtlicheGesellschafter ∧ anmeldekreisHaftsumme .herabsetzung = .saemtlicheGesellschafter ∧
    anmeldekreisHaftsumme .sonstige = .keineAnmeldungNachDieserNorm ∧
    fbg24Anwendbar .erhoehung = some false ∧ fbg24Anwendbar .herabsetzung = some false ∧ fbg24Anwendbar .sonstige = none := by decide

/-- § 177: Kein Auflösungsgrund beim Tod und bei der Verschmelzung des Kommanditisten, es sei denn, der Vertrag weicht ab; beim Komplementär nichts geregelt. -/
theorem haftsumme_tod_wegfall_beispiele :
    folgeDesWegfalls .kommanditist .tod false = .keineAufloesung ∧ folgeDesWegfalls .kommanditist .tod true = .nachVertrag ∧
    folgeDesWegfalls .kommanditist .verschmelzungDesKommanditisten false = .keineAufloesung ∧ folgeDesWegfalls .kommanditist .verschmelzungDesKommanditisten true = .nachVertrag ∧
    folgeDesWegfalls .komplementaer .tod false = .aufgeloestNachP131Z4 ∧ folgeDesWegfalls .komplementaer .tod true = .nachVertrag ∧
    folgeDesWegfalls .komplementaer .verschmelzungDesKommanditisten false = .nichtVon177Geregelt ∧
    folgeDesWegfalls .kommanditist .tod false ≠ .aufgeloestNachP131Z4 := by decide

/-- § 178 (Grenzfälle): Fortsetzung mit neuem Komplementär; Übernahme durch den einzigen Verbleibenden; ohne beides aufgelöst; Fortsetzung ohne Komplementär reicht nicht; Übernahmeerklärung bei zwei Verbleibenden reicht nicht; anderer Grund nicht geregelt. -/
theorem komplementaer_beispiele :
    ausscheidenDesEinzigenKomplementaers .gesellschaftsvertrag ⟨2, true, true, false⟩ = .ausscheidenTritEin ∧
    ausscheidenDesEinzigenKomplementaers .kuendigungsrecht ⟨1, false, false, true⟩ = .ausscheidenTritEin ∧
    ausscheidenDesEinzigenKomplementaers .gesellschaftsvertrag ⟨2, false, false, false⟩ = .aufgeloestAbwicklungMitKomplementaer ∧
    ausscheidenDesEinzigenKomplementaers .gesellschaftsvertrag ⟨2, true, false, false⟩ = .aufgeloestAbwicklungMitKomplementaer ∧
    ausscheidenDesEinzigenKomplementaers .gesellschaftsvertrag ⟨2, false, false, true⟩ = .aufgeloestAbwicklungMitKomplementaer ∧
    ausscheidenDesEinzigenKomplementaers .gesellschaftsvertrag ⟨0, true, true, false⟩ = .aufgeloestAbwicklungMitKomplementaer ∧
    ausscheidenDesEinzigenKomplementaers .andererGrund ⟨2, true, true, true⟩ = .nichtVon178Geregelt := by decide

/-- § 178 Satz 1: Die Übernahme durch den einzigen verbleibenden Kommanditisten führt zu § 142: Es verbleibt ein Gesellschafter, die Gesellschaft erlischt mit Gesamtrechtsnachfolge. -/
theorem uebernahme_nach_142 : nachVerbleibenEinesGesellschafters 1 = Rechtsfolge142.erloschenMitGesamtrechtsnachfolge := by decide

/-- § 178 Satz 1 (Grenze beidseitig): Auch ein einziger verbleibender Kommanditist genügt für die Fortsetzung mit neuem Komplementär; ohne verbleibenden Kommanditisten genügt die Übernahmeerklärung nicht. -/
theorem komplementaer_ein_verbleibender :
    ausscheidenDesEinzigenKomplementaers .gesellschaftsvertrag ⟨1, true, true, false⟩ = .ausscheidenTritEin ∧
    ausscheidenDesEinzigenKomplementaers .gesellschaftsvertrag ⟨0, false, false, true⟩ = .aufgeloestAbwicklungMitKomplementaer ∧
    ausscheidenDesEinzigenKomplementaers .kuendigungsrecht ⟨1, false, true, false⟩ = .aufgeloestAbwicklungMitKomplementaer := by decide

end AustrianLawLean.UGB.HaftsummeTodKomplementaer
