import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Schranken der Verfolgung: Verschlechterungsverbot und Doppelverfolgungsverbot (§§ 16, 17 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 16 (`NOR40050475`), § 17 (`NOR40050476`).

Das Modul rechnet, ob eine Entscheidung auf ein nur zu Gunsten des Beschuldigten erhobenes Rechtsmittel den Beschuldigten schlechter stellen darf (§ 16),
und ob nach der Beendigung eines Strafverfahrens neuerlich verfolgt werden darf (§ 17).

Zitate:
* **§ 16 StPO:**
  * § 16: „Wenn ein Rechtsmittel oder ein Rechtsbehelf nur zu Gunsten des Beschuldigten erhoben wurde, darf der Beschuldigte durch den Inhalt einer darüber ergehenden gerichtlichen Entscheidung im Ermittlungsverfahren und in der Straffrage nicht schlechter gestellt werden, als wenn die Entscheidung nicht angefochten worden wäre.“
* **§ 17 StPO:**
  * § 17 Abs 1: „Nach rechtswirksamer Beendigung eines Strafverfahrens ist die neuerliche Verfolgung desselben Verdächtigen wegen derselben Tat unzulässig.“
  * § 17 Abs 2: „Die Bestimmungen über die Fortsetzung, die Fortführung, die Wiederaufnahme und die Erneuerung des Strafverfahrens sowie über die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes bleiben hievon unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 16: 34 Treffer, § 17: 8 Treffer, alle acht gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen, weil sie zur früheren Fassung (OGH als Rechtsmittelgericht nach dem früheren § 16, Rücktritt von der Anklage nach der alten StPO) oder zu anderen Gegenständen ergingen: § 16 RS0059291 (Fristsetzungsantrag nach dem Gerichtsorganisationsgesetz), RS0054028, RS0107396, RS0113208, RS0105867, RS0107057, RS0096407, RS0123974 (Übersicht); § 17 RS0124396 (Rücktritt von der Anklage nach der alten StPO), RS0133237 (Verdrängung im Suchtmittelgesetz, Zusammentreffen strafbarer Handlungen), RS0126800 (Entschädigungsantrag nach dem Mediengesetz), RS0101270 (zum früheren Recht, nur die Zahl der Fundstellen gelesen).

* **OGH RS0098900** (`ECLI:AT:OGH0002:1958:RS0098900`): »Das sogenannte Verbot der reformatio in peius bezieht sich nur auf die verhängte Strafe, nicht aber auf die rechtliche Beurteilung der Tat« Das Modell bildet das ab: Gegenstand der Prüfung ist die Strafe (`Gegenstand.strafausspruch`), die rechtliche Beurteilung steht außerhalb (`rechtliche_beurteilung_nicht_erfasst`).
* **OGH RS0130110** (`ECLI:AT:OGH0002:2015:RS0130110`): Die Teilaufhebung des Schuldspruchs und des Strafausspruchs zieht mit Blick auf das Verschlechterungsverbot nicht zwingend die Beseitigung eines unbekämpft gebliebenen Beschlusses auf Absehen vom Widerruf einer bedingten Strafnachsicht nach sich. Nicht modelliert (Widerrufsbeschlüsse stehen außerhalb dieses Moduls).
* **OGH RS0124619** (`ECLI:AT:OGH0002:2008:RS0124619`): Eine Verurteilung auf Grund desselben Sachverhalts, der schon Gegenstand eines vorhergehenden Urteils war, steht das Prozesshindernis der rechtskräftig entschiedenen Sache entgegen (`neuerlicheVerfolgung`, `verurteilung_sperrt`).
* **OGH RS0129011** (`ECLI:AT:OGH0002:2013:RS0129011`): Eine Einstellung nach § 190, deren formlose Fortführung nach § 193 Abs 2 Z 1 nicht mehr möglich ist, entfaltet Sperrwirkung; außer bei Fortführung nach § 193 Abs 2 Z 2 oder §§ 195 f (§ 17 Abs 2) ist eine neue Verfolgung desselben Beschuldigten wegen derselben Tat nicht mehr zulässig (`Ende.einstellungEndgueltig`, `einstellung_sperrt`).
* **OGH RS0127863** (`ECLI:AT:OGH0002:2012:RS0127863`): Eine Wirkung des Doppelverfolgungsverbots ist mit der Aufhebung eines nicht rechtskräftigen Schuldspruchs betreffend eine nicht angeklagte Tat nicht verbunden (`Ende.schuldspruchAufgehoben`, `aufgehobener_schuldspruch_sperrt_nicht`).
* **OGH RS0132560** (`ECLI:AT:OGH0002:2019:RS0132560`): Eine rechtskräftige endgültige Verfahrenseinstellung aus den Gründen der §§ 198 ff steht für das Doppelverfolgungsverbot des Art 4 des 7. Zusatzprotokolls zur Menschenrechtskonvention einem Freispruch gleich. Das Modell überträgt das nicht auf § 17: Der Fall bleibt offen (`Ende.einstellungDiversion`, `einstellung_diversion_offen`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Schlechter gestellt‘ (§ 16):** Der Wortlaut nennt keinen Vergleichsmaßstab. Das Modell vergleicht Freiheitsstrafe (in Tagen) und Geldstrafe (in Cent) je für sich: Ist keines von beiden höher, ist der Beschuldigte nicht schlechter gestellt; ist keines von beiden niedriger und eines höher, ist er schlechter gestellt; steigt das eine und sinkt das andere, bleibt es offen (`strafeSchlechter`, `strafe_unvergleichbar_offen`). Ob eine kürzere Freiheitsstrafe eine höhere Geldstrafe aufwiegt, sagt der Text nicht.
* **‚Derselbe Verdächtige‘ und ‚dieselbe Tat‘ (§ 17 Abs 1):** Ob dieselbe Tat vorliegt, ist eine Wertung (`neuerlicheVerfolgung`), die das Modell nicht berechnet; ‚derselbe Verdächtige‘ ist ein Tatsachenmerkmal.
* **Beendigung eines Strafverfahrens ohne Urteil (§ 17 Abs 1):** Der Text nennt nur ‚rechtswirksame Beendigung‘; welche Einstellungen darunter fallen, sagt nur die Rechtsprechung für die Einstellung nach § 190 (`Ende.einstellungEndgueltig`); bei den übrigen Einstellungen bleibt das Modell offen.

## Befunde

* **Verschlechterungsverbot (`verschlechterung_beispiele`, `nur_zu_gunsten_notwendig`, `rechtliche_beurteilung_nicht_erfasst`):** Die Schlechterstellung ist ausgeschlossen, wenn das Rechtsmittel nur zu Gunsten des Beschuldigten erhoben wurde und der Gegenstand die Strafe oder das Ermittlungsverfahren ist.
* **Doppelverfolgung (`verurteilung_sperrt`, `einstellung_sperrt`, `aufgehobener_schuldspruch_sperrt_nicht`, `ausnahmeverfahren_beruehrt`):** Nach rechtswirksamer Beendigung ist die neuerliche Verfolgung derselben Person wegen derselben Tat unzulässig; die Ausnahmeverfahren des Abs 2 bleiben unberührt.

**Annahmen:** Die Stärke der Strafe wird durch Freiheitsstrafe in Tagen und Geldstrafe in Cent erfasst; weitere Strafen, Maßnahmen und Nebenfolgen sind nicht erfasst.

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01x/`, Stand nach dem Fix vom 19. Dezember 2026): 21 Mutanten, 19 gültig, 18 getötet, 1 überlebt, 2 ungültig. Der Überlebende ist gleichwertig: Operandentausch in der kommutativen `Wertung.und` in `neuerlicheVerfolgung`.

Satz ohne brechenden Mutanten im Werkzeuglauf (1 von 10): `rechtliche_beurteilung_nicht_erfasst`. Ein Handmutant (rechtliche Beurteilung in die Schlechterstellung einbezogen) ist gültig und getötet. `ausnahmeverfahren_beruehrt` bricht jetzt einen Mutanten: Das Ausnahmeverfahren ist Parameter von `neuerlicheVerfolgung` und wirkt.

## Nicht modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17 StPO, OGH RS0098900, RS0129011 | `verschlechterung_beispiele`, `nur_zu_gunsten_notwendig`, `verurteilung_sperrt`, `einstellung_sperrt`

namespace AustrianLawLean.StPO.Rechtsmittelschranken

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 16: Verschlechterungsverbot -/

/-- Die Strafe in den beiden vergleichbaren Größen: Freiheitsstrafe in Tagen und Geldstrafe in Cent. -/
structure Strafe where
  freiheitstage : Nat
  geldCent : Nat
  deriving DecidableEq, Repr

/-- Ob die neue Strafe den Beschuldigten schlechter stellt als die alte: ja, wenn keine Größe sinkt und eine steigt; nein, wenn keine Größe steigt; offen, wenn
    eine steigt und die andere sinkt (Annahme, siehe Spannungen). -/
def strafeSchlechter (neu alt : Strafe) : Wertung :=
  if neu.freiheitstage ≤ alt.freiheitstage ∧ neu.geldCent ≤ alt.geldCent then .nein
  else if alt.freiheitstage ≤ neu.freiheitstage ∧ alt.geldCent ≤ neu.geldCent then .ja
  else .offen

/-- Steigt die eine Größe und sinkt die andere, bleibt der Vergleich offen. -/
theorem strafe_unvergleichbar_offen :
    strafeSchlechter ⟨10, 0⟩ ⟨5, 100⟩ = .offen ∧ strafeSchlechter ⟨10, 100⟩ ⟨5, 100⟩ = .ja ∧
    strafeSchlechter ⟨5, 100⟩ ⟨5, 100⟩ = .nein ∧ strafeSchlechter ⟨4, 50⟩ ⟨5, 100⟩ = .nein ∧
    strafeSchlechter ⟨5, 100⟩ ⟨5, 50⟩ = .ja ∧ strafeSchlechter ⟨6, 50⟩ ⟨5, 50⟩ = .ja := by
  decide

/-- Der Gegenstand der Entscheidung, die auf das Rechtsmittel ergeht. -/
inductive Gegenstand where
  /-- Die Entscheidung im Ermittlungsverfahren. -/
  | ermittlungsverfahren
  /-- Der Strafausspruch (die verhängte Strafe). -/
  | strafausspruch
  /-- Die rechtliche Beurteilung der Tat (Schuldspruch, rechtliche Unterstellung). -/
  | rechtlicheBeurteilung
  deriving DecidableEq, Repr

/-- § 16: Wenn ein Rechtsmittel oder ein Rechtsbehelf nur zu Gunsten des Beschuldigten erhoben wurde, darf der Beschuldigte durch den Inhalt einer darüber
    ergehenden gerichtlichen Entscheidung im Ermittlungsverfahren und in der Straffrage nicht schlechter gestellt werden. Die Voraussetzung ist notwendig:
    Wurde das Rechtsmittel auch zu Ungunsten erhoben, sagt § 16 nichts. Das Verbot erfasst die Strafe und das Ermittlungsverfahren, nicht die rechtliche
    Beurteilung (RS0098900). Liegt Schlechterstellung vor, ist die Entscheidung ausgeschlossen; liegt sie nicht vor, sagt § 16 nichts weiter (nicht geregelt).
    * @key p16/t1 -/
def schlechterstellung (nurZuGunstenErhoben : Bool) (g : Gegenstand) (schlechter : Wertung) : Ausgang :=
  if nurZuGunstenErhoben then
    match g with
    | .rechtlicheBeurteilung => .nichtGeregelt
    | _ =>
      match schlechter with
      | .ja => .ausgeschlossen
      | .nein => .nichtGeregelt
      | .offen => .offen
  else .nichtGeregelt

/-- Beispiele zu § 16: höhere Strafe ausgeschlossen, niedrigere nicht, unvergleichbare offen. -/
theorem verschlechterung_beispiele :
    schlechterstellung true .strafausspruch (strafeSchlechter ⟨10, 100⟩ ⟨5, 100⟩) = .ausgeschlossen ∧
    schlechterstellung true .strafausspruch (strafeSchlechter ⟨4, 50⟩ ⟨5, 100⟩) = .nichtGeregelt ∧
    schlechterstellung true .strafausspruch (strafeSchlechter ⟨10, 0⟩ ⟨5, 100⟩) = .offen ∧
    schlechterstellung true .ermittlungsverfahren .ja = .ausgeschlossen := by
  decide

/-- Wurde das Rechtsmittel nicht nur zu Gunsten des Beschuldigten erhoben, sagt § 16 nichts, gleich wie die Schlechterstellung ausfällt. -/
theorem nur_zu_gunsten_notwendig (g : Gegenstand) (w : Wertung) :
    schlechterstellung false g w = .nichtGeregelt := by
  cases g <;> cases w <;> rfl

/-- Die rechtliche Beurteilung der Tat fällt nicht unter das Verbot (RS0098900): Gleich wie die Schlechterstellung ausfällt, sagt § 16 nichts. -/
theorem rechtliche_beurteilung_nicht_erfasst (w : Wertung) :
    schlechterstellung true .rechtlicheBeurteilung w = .nichtGeregelt := by
  cases w <;> rfl

/-! ## § 17: Verbot der Doppelverfolgung -/

/-- Der Stand eines früheren Strafverfahrens. -/
inductive Ende where
  /-- Das Verfahren läuft noch. -/
  | nochLaufend
  /-- Rechtskräftige Verurteilung. -/
  | verurteilung
  /-- Rechtskräftiger Freispruch. -/
  | freispruch
  /-- Einstellung nach § 190, deren formlose Fortführung nach § 193 Abs 2 Z 1 nicht mehr möglich ist (RS0129011). -/
  | einstellungEndgueltig
  /-- Einstellung nach § 190, deren formlose Fortführung noch möglich ist. -/
  | einstellungFortfuehrbar
  /-- Endgültige Einstellung aus den Gründen der §§ 198 ff (RS0132560). -/
  | einstellungDiversion
  /-- Aufhebung eines nicht rechtskräftigen Schuldspruchs wegen einer nicht angeklagten Tat (RS0127863). -/
  | schuldspruchAufgehoben
  deriving DecidableEq, Repr

/-- Ob ein Strafverfahren rechtswirksam beendet ist. Bei der Einstellung mit möglicher formloser Fortführung und bei der Diversion sagt das Gesetz es nicht;
    das bleibt offen (siehe Spannungen). -/
def rechtswirksamBeendet : Ende → Wertung
  | .nochLaufend => .nein
  | .verurteilung => .ja
  | .freispruch => .ja
  | .einstellungEndgueltig => .ja
  | .einstellungFortfuehrbar => .offen
  | .einstellungDiversion => .offen
  | .schuldspruchAufgehoben => .nein

/-- § 17: Nach rechtswirksamer Beendigung eines Strafverfahrens ist die neuerliche Verfolgung desselben Verdächtigen wegen derselben Tat unzulässig (Abs 1).
    Sind alle drei Merkmale erfüllt, ist die Verfolgung ausgeschlossen; fehlt eines, sagt Abs 1 nichts (nicht geregelt). Die Bestimmungen über Fortsetzung,
    Fortführung, Wiederaufnahme, Erneuerung und die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes bleiben unberührt (Abs 2): Wird in einem dieser Verfahren
    verfolgt (`imAusnahmeverfahren`), entscheiden deren Vorschriften (nicht geregelt); welches der fünf Verfahren es ist, ändert daran nichts und ist deshalb kein Parameter.
    * @key p17/abs1
    * @key p17/abs2 -/
def neuerlicheVerfolgung (ende : Ende) (selberVerdaechtiger : Bool) (selbeTat : Wertung) (imAusnahmeverfahren : Bool) : Ausgang :=
  if imAusnahmeverfahren then .nichtGeregelt
  else if selberVerdaechtiger then
    match Wertung.und (rechtswirksamBeendet ende) selbeTat with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-- Eine rechtskräftige Verurteilung sperrt die neuerliche Verfolgung derselben Person wegen derselben Tat (RS0124619). -/
theorem verurteilung_sperrt :
    neuerlicheVerfolgung .verurteilung true .ja false = .ausgeschlossen ∧
    neuerlicheVerfolgung .freispruch true .ja false = .ausgeschlossen := by
  decide

/-- Die endgültige Einstellung nach § 190 sperrt (RS0129011); die noch fortführbare lässt die Frage offen. -/
theorem einstellung_sperrt :
    neuerlicheVerfolgung .einstellungEndgueltig true .ja false = .ausgeschlossen ∧
    neuerlicheVerfolgung .einstellungFortfuehrbar true .ja false = .offen := by
  decide

/-- Der Fall der Diversion nach §§ 198 ff bleibt offen (RS0132560 betrifft das Zusatzprotokoll, nicht § 17). -/
theorem einstellung_diversion_offen :
    neuerlicheVerfolgung .einstellungDiversion true .ja false = .offen := by
  decide

/-- Ein aufgehobener, nicht rechtskräftiger Schuldspruch beendet nichts (RS0127863); ein laufendes Verfahren auch nicht. -/
theorem aufgehobener_schuldspruch_sperrt_nicht :
    neuerlicheVerfolgung .schuldspruchAufgehoben true .ja false = .nichtGeregelt ∧
    neuerlicheVerfolgung .nochLaufend true .ja false = .nichtGeregelt := by
  decide

/-- Eine andere Person oder eine andere Tat sperrt nicht. -/
theorem andere_person_oder_tat_sperrt_nicht :
    neuerlicheVerfolgung .verurteilung false .ja false = .nichtGeregelt ∧
    neuerlicheVerfolgung .verurteilung true .nein false = .nichtGeregelt := by
  decide

/-- In einem Ausnahmeverfahren (Abs 2) entscheiden dessen Vorschriften, gleich wie Abs 1 ausfiele; Abs 1 sagt dort nichts mehr. Wer nicht im
    Ausnahmeverfahren verfolgt wird, den sperrt dieselbe Beendigung (Gegenprobe zum Parameter). Der erste Teil entfaltet die Definition. -/
theorem ausnahmeverfahren_beruehrt (e : Ende) (b : Bool) (t : Wertung) :
    neuerlicheVerfolgung e b t true = .nichtGeregelt ∧ neuerlicheVerfolgung .verurteilung true .ja false = .ausgeschlossen := ⟨rfl, rfl⟩

end AustrianLawLean.StPO.Rechtsmittelschranken
