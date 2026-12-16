import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Delikte

/-!
# Geldwucher und Sachwucher (§§ 154, 155 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 154 (`NOR40173663`), § 155 (`NOR40173664`).

Das Modul prüft den Geldwucher (§ 154) und den Sachwucher (§ 155) und gibt den Prüfausgang `Vermoegensrahmen.Ergebnis` aus:
„Tatbestand nicht erfüllt“ ist nie „straflos“, eine fehlende Wertung führt zu `offen`. Die Ausbeutung eines Schwächemerkmals
(Zwangslage, Leichtsinn, Unerfahrenheit, Mangel an Urteilsvermögen) gegen einen Vermögensvorteil im auffallenden Missverhältnis ist
beiden gemeinsam (`Ausbeutung`). Beteiligung (§ 12), Versuch (§ 15) und Schuld prüft der Aufrufer getrennt. Die Wertgrenze der
schweren Schädigung (§ 155 Abs 1) ist die erste Wertgrenze der Vermögensdelikte aus `StGB.Delikte` (5 000 Euro, streng).

Zitate:
* **§ 154 StGB Abs 1:** „Wer die Zwangslage, den Leichtsinn, die Unerfahrenheit oder den Mangel an Urteilsvermögen eines anderen dadurch ausbeutet, daß er sich oder einem Dritten für eine Leistung, die der Befriedigung eines Geldbedürfnisses dient, insbesondere für die Gewährung oder Vermittlung eines Darlehens oder für die Stundung einer Geldforderung oder die Vermittlung einer solchen Stundung einen Vermögensvorteil versprechen oder gewähren läßt, der in auffallendem Mißverhältnis zum Wert der eigenen Leistung steht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 154 StGB Abs 2:** „Ebenso ist zu bestrafen, wer eine solche Forderung, die auf ihn übergegangen ist, wucherisch verwertet.“
* **§ 154 StGB Abs 3:** „Wer Geldwucher gewerbsmäßig begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 155 StGB Abs 1:** „Wer außer den Fällen des § 154 gewerbsmäßig die Zwangslage, den Leichtsinn, die Unerfahrenheit oder den Mangel an Urteilsvermögen eines anderen dadurch ausbeutet, daß er sich oder einem Dritten für eine Ware oder eine andere Leistung einen Vermögensvorteil versprechen oder gewähren läßt, der in auffallendem Mißverhältnis zum Wert der eigenen Leistung steht, ist mit Freiheitsstrafe bis zu drei Jahren, wenn er jedoch durch die Tat eine größere Zahl von Menschen schwer geschädigt hat, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 155 StGB Abs 2:** „Ebenso ist zu bestrafen, wer eine solche Forderung, die auf ihn übergegangen ist, gewerbsmäßig wucherisch verwertet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 154 (10 Treffer, alle gelesen), § 155 (6 Treffer, alle gelesen).
Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* **Schwächemerkmale:** OGH RS0016896: »Zwangslage ist eine wirtschaftliche Bedrängnis - wozu auch eine augenblickliche Geldverlegenheit ohne Gefährdung des Lebensunterhaltes genügt -, welcher der Kreditnehmer nicht anders beizukommen vermag als durch Eingehen des Wuchergeschäftes, zu dem er sich außer dieser Situation nicht verstanden hätte.« OGH RS0016875: »Leichtsinnig handelt, wer sich zwar der Folge seiner Handlungsweise bewusst ist, aber aus Sorglosigkeit oder mangelnder Überlegung den eingegangenen (durchaus bewußt gewordenen) drückenden Bedingungen die ihnen zukommende Bedeutung nicht beimißt.« OGH RS0016874: »Unter Leichtsinn ist bei einem Kreditnehmer die unüberlegte Benützung von Kredit, namentlich unbekümmert um die Folge, zu verstehen.« Ob eines dieser Merkmale vorliegt, ist je eine Wertung (`zwangslage`, `leichtsinn`, `unerfahrenheit`, `urteilsmangel`); das Modell entscheidet sie nicht.
* **Ausbeutung:** OGH RS0094571: »Ausbeutung ist rücksichtslose Ausnützung.« OGH RS0089583: »Die Zustimmung zur Ausbeutung ist rechtlich bedeutungslos bei §§ 154, 155, 216, 217 StGB.« Deshalb gibt es kein Feld „Einwilligung“ (die Eingabe kennt keine).
* **Auffallendes Missverhältnis:** OGH RS0094573: »Bei der Beurteilung, ob Leistung und Gegenleistung in einem auffallendem Mißverhältnis stehen, ist ein objektiver Maßstab anzulegen und grundsätzlich von den wirtschaftlichen Gegebenheiten des konkreten Falles auszugehen, wobei die dem Gläubiger gegebene Sicherheit, das von ihm zu tragende Risiko sowie Dauer und Zweck des Geschäftes maßgebende Bedeutung haben.« OGH RS0038793: »Das tatsächliche Risiko der Uneinbringlichkeit, in das sich fast jeder Wucherer bei Kreditgeschäften mit unerfahrenen, leichtsinnigen, verstandesschwachen und bedrängten Personen einläßt, kann nicht dazu dienen, das von ihm in Anspruch genommene übermäßige Entgelt als gerechtfertigte Risikoprämie erscheinen zu lassen.« OGH RS0096842: Fehlt ein objektiver Maßstab für den Wertvergleich, »läßt« das Merkmal des auffallenden Missverhältnisses eine Beurteilung als Sachwucher nicht zu; im Modell ist das ein `nein` oder `offen` der Wertung `missverhaeltnis`. OGH RS0103909 (Mietwucher: auffälliges Überschreiten der üblichen Entgelte) und RS0103904, RS0016911 (Einzelfälle: Gestehungskosten, Pfandbestellung) sind Auslegung derselben Wertung.
* **Vollendung (§ 154):** OGH RS0094574: »Im Fall des "Gewähren-lassens" ist das Delikt erst mit der Leistung (durch das Opfer)) vollendet.« Das Feld `vorteil` unterscheidet das Versprechen (vollendet mit dem Versprechen) vom Gewährenlassen (vollendet erst mit der Leistung); das ist nach dem Rechtssatz, der Wortlaut sagt dazu nichts (siehe Spannungen).
* **Bereicherung (§ 155):** OGH RS0094543: »Die erstrebte Bereicherung muß also die Kehrseite des Schadens sein, den der Täter zufügt« (Stoffgleichheit); nicht eigens modelliert, weil § 155 den Vermögensvorteil, nicht eine Bereicherungsabsicht verlangt.
* **Größere Zahl schwer geschädigt (§ 155 Abs 1):** OGH RS0129650: »Die Deliktsqualifikation, auf welche sich der Vorsatz erstrecken muss, kommt dann zur Anwendung, wenn eine größere Zahl von Menschen, somit zumindest zehn Personen, eine schwere Schädigung erleidet.« Das Modell setzt bei mindestens zehn Personen mit schwerem Schaden die Qualifikation (`groessereZahlSchwer`); darunter ist sie nicht erfüllt (nach dem Rechtssatz ist zehn die Mindestzahl). Die Wertgrenze der schweren Schädigung nennt der Rechtssatz mit 3.000 Euro (siehe Spannungen).

## Spannungen

**Wortlautfragen:**
* § 154 Abs 1 nennt „versprechen oder gewähren läßt“; wann die Tat vollendet ist, sagt der Wortlaut nicht. Das Modell folgt OGH RS0094574 (`Vorteil.vollendet`).
* § 155 Abs 1 verlangt „gewerbsmäßig“ (§ 70) schon für den Grundtatbestand, anders als § 154, wo die Gewerbsmäßigkeit erst Abs 3 qualifiziert.

### Der Rechtssatz zur schweren Schädigung nennt noch die Wertgrenze von 3 000 Euro
**Art:** Höchstgericht

**Wortlaut:** § 153 Abs 3 (NOR40177265, ebenso § 164 Abs 3, NOR40173669): „Wer durch die Tat einen 5 000 Euro übersteigenden Schaden herbeiführt“; die erste Wertgrenze der Vermögensdelikte beträgt heute 5 000 Euro.

**Rechtsprechung:** OGH RS0129650 (25. September 2014): »Eine solche liegt dann vor, wenn der Schaden des Einzelnen die erste der beiden bei Vermögensdelikten festgelegten Wertgrenzen von 3.000 Euro (vgl § 126 Abs 1 Z 7 StGB) übersteigt.«

**Modell:** Das Modell rechnet mit der heute geltenden ersten Wertgrenze (`Delikte.wertgrenzeKleinCent`, 5 000 Euro), weil der Rechtssatz die erste der beiden bei Vermögensdelikten festgelegten Wertgrenzen nennt und nicht eine Zahl. Ob eine neuere Entscheidung die Grenze bestätigt, wurde nicht abgefragt; `schwerGeschaedigt_grenze` zeigt die Grenzfälle der gewählten Lesart. Ob die Abweichung auf eine Änderung der Wertgrenze zurückgeht, ist nicht belegt (die Fassungen wurden nicht abgefragt).

## Befunde

* **Geldwucher: Gewerbsmäßigkeit hebt die Strafdrohung (`geldwucher_gewerbsmaessig`):** Bis drei Jahre, gewerbsmäßig sechs
  Monate bis fünf Jahre.
* **Gewährenlassen erst mit der Leistung vollendet (`geldwucher_vollendung`).**
* **Sachwucher braucht Gewerbsmäßigkeit (`sachwucher_gewerbsmaessigkeit`):** Ohne Gewerbsmäßigkeit ist § 155 nicht erfüllt (nicht
  straflos: § 154 oder andere Tatbestände können gelten).
* **Sachwucher: zehn Geschädigte, 5 000 Euro (`schwerGeschaedigt_grenze`):** Neun Geschädigte genügen nicht, zehn schon; bei
  genau 5 000 Euro Schaden ist der Einzelne nicht „schwer geschädigt“, bei einem Cent mehr schon.

**Annahmen:**
* Die Schwächemerkmale, die Ausbeutung, das Missverhältnis und die Gewerbsmäßigkeit (§ 70) sind Eingaben des Aufrufers.
* Geld in Cent; `schaeden` führt je Geschädigten den Schaden.

## Nicht modelliert

* Die Beispiele für das Geldbedürfnis (Darlehen, Stundung, Vermittlung) sind nicht einzeln abgebildet, nur die Wertung `geldbeduerfnis`.
* Beteiligung, Versuch, Konkurrenzen, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 154, 155 StGB, OGH RS0016896, RS0016875, RS0016874, RS0094571, RS0089583, RS0094573, RS0038793, RS0096842 | `geldwucher_gewerbsmaessig`, `geldwucher_vollendung`, `geldwucher_schwaeche`, `geldwucher_forderungsverwertung`

namespace AustrianLawLean.StGB.Wucher

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis aus uebersteigt)

/-- Wie ist der Vermögensvorteil erlangt? (OGH RS0094574) -/
inductive Vorteil where
  /-- Versprechen lassen: vollendet mit dem Versprechen. -/
  | versprochen
  /-- Gewähren lassen: vollendet erst mit der Leistung des Opfers (`geleistet`). -/
  | gewaehrenLassen (geleistet : Bool)
  deriving DecidableEq, Repr

/-- Ist die Tat im Merkmal „versprechen oder gewähren läßt“ vollendet? -/
def Vorteil.vollendet : Vorteil → Bool
  | .versprochen => true
  | .gewaehrenLassen geleistet => geleistet

/-- Gemeinsame Merkmale der Ausbeutung (§ 154 Abs 1, § 155 Abs 1). -/
structure Ausbeutung where
  zwangslage : Wertung
  leichtsinn : Wertung
  unerfahrenheit : Wertung
  urteilsmangel : Wertung
  /-- Das Opfer wird ausgebeutet (rücksichtslose Ausnützung, OGH RS0094571). -/
  ausgebeutet : Wertung
  vorteil : Vorteil
  /-- Der Vermögensvorteil steht in auffallendem Missverhältnis zum Wert der eigenen Leistung (objektiver Maßstab). -/
  missverhaeltnis : Wertung

/-- Mindestens eines der vier Schwächemerkmale. -/
def schwaeche (a : Ausbeutung) : Wertung :=
  Wertung.oder a.zwangslage (Wertung.oder a.leichtsinn (Wertung.oder a.unerfahrenheit a.urteilsmangel))

/-- Die Ausbeutung ist erfüllt: ein Schwächemerkmal, Ausbeutung, vollendeter Vorteil und Missverhältnis. -/
def ausbeutungErfuellt (a : Ausbeutung) : Wertung :=
  Wertung.und (schwaeche a)
    (Wertung.und a.ausgebeutet (Wertung.und (Wertung.ofBool a.vorteil.vollendet) a.missverhaeltnis))

/-! ## § 154: Geldwucher -/

/-- Sachverhalt des Geldwuchers. -/
structure Geldwucher where
  ausbeutung : Ausbeutung
  /-- Leistung, die der Befriedigung eines Geldbedürfnisses dient (Darlehen, Stundung, Vermittlung). -/
  geldbeduerfnis : Wertung
  /-- Abs 2: Der Täter verwertet eine auf ihn übergegangene Forderung wucherisch (statt der Ausbeutung nach Abs 1). -/
  forderungVerwertung : Bool
  /-- Wucherische Verwertung der übergegangenen Forderung (nur bei `forderungVerwertung`). -/
  wucherischVerwertet : Wertung
  /-- Abs 3: gewerbsmäßig (§ 70). -/
  gewerbsmaessig : Wertung

/-- § 154 Abs 1 und 2: Tatbestand. Abs 2 gilt „ebenso“ für den, der eine übergegangene Forderung wucherisch verwertet.
    @key p154/abs1 p154/abs2 -/
def tatbestand154 (t : Geldwucher) : Wertung :=
  if t.forderungVerwertung then t.wucherischVerwertet
  else Wertung.und t.geldbeduerfnis (ausbeutungErfuellt t.ausbeutung)

/-- § 154 Abs 1 und 3: bis drei Jahre; gewerbsmäßig sechs Monate bis fünf Jahre.
    @key p154/abs3 -/
def geldwucher (t : Geldwucher) : Ergebnis :=
  match tatbestand154 t with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match t.gewerbsmaessig with
    | .ja => .strafbar (Rahmen.vonBis 6 60)
    | .nein => .strafbar (Rahmen.bis' 36)
    | .offen => .offen

/-- Beispiel: Ein Darlehen mit überhöhtem Entgelt für einen in Geldnot geratenen Kreditnehmer. -/
def beispielGeld : Geldwucher :=
  { ausbeutung := ⟨.ja, .nein, .nein, .nein, .ja, .versprochen, .ja⟩, geldbeduerfnis := .ja, forderungVerwertung := false,
    wucherischVerwertet := .nein, gewerbsmaessig := .nein }

/-- **Satz (Gewerbsmäßigkeit hebt die Strafdrohung):** bis drei Jahre, gewerbsmäßig sechs Monate bis fünf Jahre; ist die
    Gewerbsmäßigkeit offen, ist der Ausgang offen. -/
theorem geldwucher_gewerbsmaessig :
    geldwucher beispielGeld = .strafbar (Rahmen.bis' 36) ∧
    geldwucher { beispielGeld with gewerbsmaessig := .ja } = .strafbar (Rahmen.vonBis 6 60) ∧
    geldwucher { beispielGeld with gewerbsmaessig := .offen } = .offen := by decide

/-- **Satz (Vollendung):** Beim Gewährenlassen ist das Delikt erst mit der Leistung vollendet; das Versprechen genügt sofort.
    Fehlt die Vollendung, ist der Tatbestand als vollendete Tat nicht erfüllt (ein Versuch ist nicht Gegenstand). -/
theorem geldwucher_vollendung :
    geldwucher { beispielGeld with ausbeutung := ⟨.ja, .nein, .nein, .nein, .ja, .gewaehrenLassen false, .ja⟩ } = .nichtErfuellt ∧
    geldwucher { beispielGeld with ausbeutung := ⟨.ja, .nein, .nein, .nein, .ja, .gewaehrenLassen true, .ja⟩ } =
      .strafbar (Rahmen.bis' 36) := by decide

/-- **Satz (kein Schwächemerkmal, kein Missverhältnis, feststehend schlägt offen):** Ohne jedes Schwächemerkmal ist § 154 nicht
    erfüllt, auch bei offenem Missverhältnis; sind die Schwächemerkmale offen, ist der Ausgang offen. -/
theorem geldwucher_schwaeche :
    geldwucher { beispielGeld with ausbeutung := ⟨.nein, .nein, .nein, .nein, .ja, .versprochen, .offen⟩ } = .nichtErfuellt ∧
    geldwucher { beispielGeld with ausbeutung := ⟨.offen, .nein, .nein, .nein, .ja, .versprochen, .ja⟩ } = .offen ∧
    geldwucher { beispielGeld with ausbeutung := ⟨.ja, .nein, .nein, .nein, .ja, .versprochen, .nein⟩ } = .nichtErfuellt := by decide

/-- **Satz (Forderungsverwertung, Abs 2):** Wer eine übergegangene Forderung wucherisch verwertet, ist ebenso zu bestrafen, auch
    ohne eigene Ausbeutung. -/
theorem geldwucher_forderungsverwertung :
    geldwucher { beispielGeld with forderungVerwertung := true, wucherischVerwertet := .ja,
                                   ausbeutung := ⟨.nein, .nein, .nein, .nein, .nein, .versprochen, .nein⟩ } =
      .strafbar (Rahmen.bis' 36) ∧
    geldwucher { beispielGeld with forderungVerwertung := true, wucherischVerwertet := .nein } = .nichtErfuellt := by decide

/-! ## § 155: Sachwucher -/

/-- Eine Schädigung ist schwer, wenn der Schaden des Einzelnen die erste Wertgrenze (5 000 Euro) übersteigt (OGH RS0129650, dort
    noch mit 3 000 Euro genannt, siehe Spannungen). -/
def schwerGeschaedigt (schadenCent : Nat) : Bool := uebersteigt schadenCent Delikte.wertgrenzeKleinCent

/-- „Größere Zahl“: mindestens zehn Personen mit schwerer Schädigung. Der Rechtssatz RS0129650 nennt zehn als Mindestzahl
    („zumindest zehn Personen“, notwendig); darunter ist die Qualifikation nicht erfüllt (`false`, nicht „offen“). Das weicht
    von § 153e ab (`StGB.Untreue`, `groessereZahl153e`): dort nennt RS0127943 zehn nur als Richtwert, darunter bleibt es offen.
    @key p155/abs1 -/
def groessereZahlSchwer (schaeden : List Nat) : Bool :=
  decide (10 ≤ (schaeden.filter schwerGeschaedigt).length)

/-- Sachverhalt des Sachwuchers. -/
structure Sachwucher where
  ausbeutung : Ausbeutung
  /-- Gewerbsmäßig (§ 70); Voraussetzung schon des Abs 1. -/
  gewerbsmaessig : Wertung
  /-- Der Fall des § 154 liegt vor („außer den Fällen des § 154“). -/
  fall154 : Bool
  /-- Abs 2: Der Täter verwertet eine auf ihn übergegangene Forderung gewerbsmäßig wucherisch. -/
  forderungVerwertung : Bool
  wucherischVerwertet : Wertung
  /-- Schaden je Geschädigtem in Cent. -/
  schaeden : List Nat

/-- § 155 Abs 1 und 2: Tatbestand. @key p155/abs2 -/
def tatbestand155 (t : Sachwucher) : Wertung :=
  if t.fall154 then .nein
  else if t.forderungVerwertung then Wertung.und t.gewerbsmaessig t.wucherischVerwertet
  else Wertung.und t.gewerbsmaessig (ausbeutungErfuellt t.ausbeutung)

/-- § 155 Abs 1: bis drei Jahre; wenn eine größere Zahl von Menschen schwer geschädigt wurde, sechs Monate bis fünf Jahre. -/
def sachwucher (t : Sachwucher) : Ergebnis :=
  aus (tatbestand155 t) (if groessereZahlSchwer t.schaeden then Rahmen.vonBis 6 60 else Rahmen.bis' 36)

/-- Beispiel: Gewerbsmäßig überhöhter Preis für eine Ware gegenüber einem Unerfahrenen. -/
def beispielSache : Sachwucher :=
  { ausbeutung := ⟨.nein, .nein, .ja, .nein, .ja, .versprochen, .ja⟩, gewerbsmaessig := .ja, fall154 := false,
    forderungVerwertung := false, wucherischVerwertet := .nein, schaeden := [] }

/-- **Satz (Sachwucher braucht Gewerbsmäßigkeit):** Ohne Gewerbsmäßigkeit ist § 155 nicht erfüllt; im Fall des § 154 gilt § 155
    nicht; ist die Gewerbsmäßigkeit offen, ist der Ausgang offen. -/
theorem sachwucher_gewerbsmaessigkeit :
    sachwucher beispielSache = .strafbar (Rahmen.bis' 36) ∧
    sachwucher { beispielSache with gewerbsmaessig := .nein } = .nichtErfuellt ∧
    sachwucher { beispielSache with fall154 := true } = .nichtErfuellt ∧
    sachwucher { beispielSache with gewerbsmaessig := .offen } = .offen := by decide

/-- **Satz (Grenzfälle der größeren Zahl und der schweren Schädigung):** Neun Geschädigte mit schwerem Schaden genügen nicht, zehn
    schon; genau 5 000 Euro sind keine schwere Schädigung, ein Cent mehr schon. -/
theorem schwerGeschaedigt_grenze :
    schwerGeschaedigt Delikte.wertgrenzeKleinCent = false ∧ schwerGeschaedigt (Delikte.wertgrenzeKleinCent + 1) = true ∧
    groessereZahlSchwer (List.replicate 9 (Delikte.wertgrenzeKleinCent + 1)) = false ∧
    groessereZahlSchwer (List.replicate 10 (Delikte.wertgrenzeKleinCent + 1)) = true ∧
    groessereZahlSchwer (List.replicate 10 Delikte.wertgrenzeKleinCent) = false ∧
    sachwucher { beispielSache with schaeden := List.replicate 10 (Delikte.wertgrenzeKleinCent + 1) } =
      .strafbar (Rahmen.vonBis 6 60) := by decide

/-- **Satz (Forderungsverwertung, Abs 2):** Die gewerbsmäßige wucherische Verwertung einer übergegangenen Forderung ist ebenso zu
    bestrafen. -/
theorem sachwucher_forderungsverwertung :
    sachwucher { beispielSache with forderungVerwertung := true, wucherischVerwertet := .ja } = .strafbar (Rahmen.bis' 36) ∧
    sachwucher { beispielSache with forderungVerwertung := true, wucherischVerwertet := .ja, gewerbsmaessig := .nein } =
      .nichtErfuellt := by decide

/-- **Satz (Geldbedürfnis, § 154 Abs 1):** Ohne Leistung zur Befriedigung eines Geldbedürfnisses ist § 154 nicht erfüllt, auch wenn
    die Ausbeutung feststeht; ist das Geldbedürfnis offen, ist der Ausgang offen. -/
theorem geldwucher_geldbeduerfnis :
    geldwucher { beispielGeld with geldbeduerfnis := .nein } = .nichtErfuellt ∧
    geldwucher { beispielGeld with geldbeduerfnis := .offen } = .offen := by decide

/-- **Satz (Sachwucher, Ausbeutung vollständig):** Bei § 155 braucht es wie bei § 154 auch den vollendeten Vorteil, das Missverhältnis
    und die Ausbeutung; fehlt eines davon, ist § 155 nicht erfüllt, auch bei feststehendem Schwächemerkmal. -/
theorem sachwucher_ausbeutung_vollstaendig :
    sachwucher { beispielSache with ausbeutung := ⟨.nein, .nein, .ja, .nein, .ja, .gewaehrenLassen false, .ja⟩ } = .nichtErfuellt ∧
    sachwucher { beispielSache with ausbeutung := ⟨.nein, .nein, .ja, .nein, .ja, .versprochen, .nein⟩ } = .nichtErfuellt ∧
    sachwucher { beispielSache with ausbeutung := ⟨.nein, .nein, .ja, .nein, .nein, .versprochen, .ja⟩ } = .nichtErfuellt := by decide

end AustrianLawLean.StGB.Wucher
