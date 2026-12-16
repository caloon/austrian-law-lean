import AustrianLawLean.Grundlagen.Wertung

/-!
# Sittliche Gefährdung von Personen unter sechzehn Jahren und Anbahnung von Sexualkontakten zu Unmündigen (§§ 208, 208a StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 208 (`NOR40173699`), § 208a (`NOR40256406`).

Zitate:
* **§ 208 StGB:** „Wer eine Handlung, die geeignet ist, die sittliche, seelische oder gesundheitliche Entwicklung von Personen unter sechzehn Jahren zu gefährden, vor einer unmündigen Person oder einer seiner Erziehung, Ausbildung oder Aufsicht unterstehenden Person unter sechzehn Jahren vornimmt, um dadurch sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen, es sei denn, daß nach den Umständen des Falles eine Gefährdung der unmündigen oder Person unter sechzehn Jahren ausgeschlossen ist. […] Ebenso ist zu bestrafen, wer, außer dem Fall des Abs. 1, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, bewirkt, dass eine unmündige Person eine geschlechtliche Handlung wahrnimmt. […] Wer, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, bewirkt, dass eine unmündige Person eine strafbare Handlung nach den §§ 201 bis 207 oder 207b wahrnimmt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Übersteigt das Alter des Täters im ersten Fall des Abs. 1 und im Abs. 2 das Alter der unmündigen Person nicht um mehr als vier Jahre, so ist der Täter nach Abs. 1 und 2 nicht zu bestrafen, es sei denn, die unmündige Person hätte das zwölfte Lebensjahr noch nicht vollendet.“
* **§ 208a StGB:** „Wer einer unmündigen Person in der Absicht, an ihr eine strafbare Handlung nach den §§ 201 bis 207a Abs. 1 Z 1 zu begehen, […] im Wege einer Telekommunikation, unter Verwendung eines Computersystems oder […] auf sonstige Art unter Täuschung über seine Absicht […] ein persönliches Treffen vorschlägt oder ein solches mit ihr vereinbart und eine konkrete Vorbereitungshandlung zur Durchführung des persönlichen Treffens mit dieser Person setzt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Wer zu einer unmündigen Person in der Absicht, eine strafbare Handlung nach § 207a Abs. 3, 3a oder 3b in Bezug auf eine Abbildung oder Darstellung nach § 207a Abs. 4 dieser Person zu begehen, im Wege einer Telekommunikation oder unter Verwendung eines Computersystems Kontakt herstellt, ist mit Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Nach Abs. 1 und 1a ist nicht zu bestrafen, wer freiwillig und bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, sein Vorhaben aufgibt und der Behörde sein Verschulden offenbart.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul beschreibt die Tatbestände, die Strafdrohungen als `Rahmen` (lokal und schmal, kein allgemeiner Baustein), den Strafausschluss wegen ausgeschlossener Gefährdung (§ 208 Abs 1 letzter Satzteil), den Altersabstand (§ 208 Abs 4)
und die tätige Reue (§ 208a Abs 2). „Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie „straflos“; „nicht zu bestrafen“ ist ein weiterer, getrennter Ausgang. Fehlende Angaben führen zu `offen`.
Alter steht bei § 208 in vollendeten Monaten (Altersabstand), bei § 208a in Jahren. Es gibt keinen Rat zu Straftaten; das Modul bildet nur die Rechtslage ab.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 208 (20 Treffer, 10 gespeichert und gelesen), § 208a (0 Treffer). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 208, OGH **RS0132177** (`ECLI:AT:OGH0002:2018:RS0132177`, 12Os71/18k; 15Os81/20f; 15Os116/21d; 2022-01-19): »Die Erfüllung des objektiven Tatbestands des § 208 Abs 2 StGB erfordert eine unmittelbare gegenwärtige Wahrnehmbarkeit einer geschlechtlichen Handlung durch das unmündige Opfer. Eine „geschlechtliche Handlung“ liegt bei einer nach ihrem äußeren Erscheinungsbild sexualbezogenen Verhaltensweise vor, die sowohl nach ihrer Bedeutung als auch nach ihrer Intensität und Dauer von einiger Erheblichkeit ist. Die geforderte Unmittelbarkeit ist auch dann zu bejahen, wenn das Opfer etwa durch Hilfsmittel oder technische Übertragungsvorgänge in die Lage versetzt wird, das Geschehen wahrzunehmen. Es kommt dabei darauf an, dass das Geschehen „live“ abläuft.« Auslegung des Wahrnehmens in Abs 2: unmittelbare gegenwärtige Wahrnehmbarkeit und geschlechtliche Handlung nach dem äußeren Erscheinungsbild (Wertung `wahrnehmung`).
* § 208, OGH **RS0095371** (`ECLI:AT:OGH0002:1989:RS0095371`, 11Os86/89; 15Os31/21d; 2021-09-15): »Bei der Prüfung, ob nach den Umständen des Falles eine Gefährdung der sittlichen, seelischen oder gesundheitlichen Entwicklung der unmündigen oder jugendlichen Person ausgeschlossen ist, ist ein strenger Maßstab anzulegen.« Strenger Maßstab bei der Prüfung, ob die Gefährdung ausgeschlossen ist (Wertung `gefaehrdungAusgeschlossen`).
* § 208, OGH **RS0095353** (`ECLI:AT:OGH0002:1985:RS0095353`, 12Os118/85; 13Os8/05h; 13Os127/05h; 14Os87/08p; 15Os51/17i; 11Os54/21g; 2021-05-18): »Der Tatbestand des § 208 StGB erfasst nur Fälle, an denen das Opfer weder aktiv noch passiv beteiligt ist. Wird die Handlung nicht vor, sondern (am oder) mit dem Schutzobjekt (das heißt unter dessen unmittelbarer körperlicher Beteiligung) begangen, scheidet § 208 StGB aus.« Opfer weder aktiv noch passiv beteiligt: Wird die Handlung mit dem Opfer begangen, scheidet § 208 aus (Wertung `vorOpfer`).
* § 208, OGH **RS0095341** (`ECLI:AT:OGH0002:1976:RS0095341`, 10Os116/76; 12Os129/78; 13Os119/80; 12Os173/89; 13Os8/05h; 14Os42/15f; 12Os8/19x; 2019-03-04): »Zum Unterschied von § 218 StGB setzt § 208 StGB die Absicht, seinen Geschlechtstrieb oder den anderer Personen zu erregen oder zu befriedigen, voraus.« Absicht, den Geschlechtstrieb zu erregen oder zu befriedigen (Wertung `erregungsabsicht`).
* § 208, OGH **RS0095130** (`ECLI:AT:OGH0002:1978:RS0095130`, 11Os95/78; 13Os119/80; 13Os140/84; 12Os118/85; 13Os21/12f; 11Os171/13a; 2014-02-11): »Der Tatbestand des § 208 StGB stellt objektiv nicht auf Vornahme unzüchtiger Handlungen mit oder an Unmündigen, sondern schlechthin auf die Vornahme anderer, insbesondere einem pervertierten Geschlechtstrieb entspringenden, ua vor Unmündigen begangenen Handlungen ab, die geeignet sind, die sittliche seelische oder gesundheitliche Entwicklung des Tatopfers zu gefährden.« Der Tatbestand stellt auf Handlungen ab, die geeignet sind, die Entwicklung zu gefährden (Wertung `handlungGeeignet`).
* § 208, OGH **RS0095333** (`ECLI:AT:OGH0002:1976:RS0095333`, 12Os135/76; 9Os184/77; 12Os173/89; 13Os127/05h; 13Os21/12f; 2012-05-10): »Es kommt auf die abstrakte Gefährdungseignung der Tat an, nicht darauf, ob das Schutzobjekt durch die inkriminierte Handlung tatsächlich gefährdet wurde.« Abstrakte Gefährdungseignung genügt (Wertung `handlungGeeignet`).
* § 208, OGH **RS0095335** (`ECLI:AT:OGH0002:1984:RS0095335`, 11Os98/84; 13Os30/04; 2004-05-19): »§ 208 StGB verlangt in subjektiver Hinsicht Vorsatz in bezug auf das Alter des Schutzobjekts, dessen Gegenwart bei der Tathandlung, die Tathandlung selbst und ihre Eignung, das Schutzobjekt durch Wahrnehmung im konkreten Fall sittlich, seelisch oder gesundheitlich zu gefährden. Darüber hinaus muß die Tat in der Absicht (§ 5 Abs 2 StGB) geschehen, sich (oder einen Dritten) geschlechtlich zu erregen oder zu befriedigen, wobei dies durch den Umstand motiviert sein muß, daß die Tat in Gegenwart der unmündigen oder jugendlichen Person stattfindet (verbis ... vornimmt, um dadurch ...).« Vorsatz auf Alter, Gegenwart, Handlung und Eignung; zusätzlich Absicht (Wertung `vorsatz`).
* § 208, OGH **RS0095369** (`ECLI:AT:OGH0002:1989:RS0095369`, 11Os86/89; 12Os5/04; 2004-04-22): »§ 208 letzter Satz StGB normiert einen Strafausschließungsgrund.« Der letzte Satzteil von Abs 1 ist ein Strafausschließungsgrund (Wertung `gefaehrdungAusgeschlossen`, Ausgang `nichtZuBestrafen`).
* § 208, OGH **RS0095349** (`ECLI:AT:OGH0002:1976:RS0095349`, 12Os135/76; 15Os121/99; 1999-10-21): »Die Gefahr der Festigung und Vertiefung einer beim Tatopfer bereits bestehenden sexuellen Depravation genügt für das Tatbestandsmerkmal der Gefährdung in seelischer oder sittlicher Hinsicht.« Auch die Festigung einer bestehenden sexuellen Depravation ist eine Gefährdung (Wertung `handlungGeeignet`).
* § 208, OGH **RS0109690** (`ECLI:AT:OGH0002:1998:RS0109690`, 14Os145/97; 1998-03-17): »Die zur Gefährdung der sittlichen, seelischen oder gesundheitlichen Entwicklung von Personen unter sechzehn Jahren geeignete Handlung muß vor einer geschützten Person vorgenommen werden. Die Tat muß in Gegenwart des Opfers auf eine solche Art und Weise gesetzt werden, daß sie von diesem visuell oder auditiv wahrgenommen werden kann. Briefliche oder telefonische Übermittlungen erfüllen den Tatbestand nicht.« Die Tat muss in Gegenwart des Opfers so gesetzt werden, dass es sie wahrnehmen kann (Wertung `vorOpfer`).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Einige Rechtssätze nutzen den früheren Begriff der „unzüchtigen Handlung“; das Modell folgt dem geltenden Wortlaut.

## Befunde

* **§ 208 Abs 1 (`beispiele_208_abs1`):** Vor einer unmündigen oder unterstehenden Person unter sechzehn Jahren; Absicht der Erregung; Rahmen bis zu einem Jahr oder 720 Tagessätze; ausgeschlossene Gefährdung: nicht zu bestrafen.
* **§ 208 Abs 4 (`altersabstand_208`):** Bis 47 Monate Unterschied (vollendete Monate) sind sicher geschont, ab 49 Monaten sicher nicht; bei genau 48 Monaten bleibt das Ergebnis offen (der wahre Abstand kann je nach Tagen unter oder über vier Jahren liegen); unter zwölf Jahren hilft der Abstand nicht.
* **§ 208 Abs 3 (`beispiele_208_abs3`):** Zwei Jahre bei Wahrnehmung einer strafbaren Handlung nach §§ 201 bis 207 oder 207b.
* **§ 208a (`beispiele_208a`):** Anbahnung mit Vorbereitungshandlung (zwei Jahre), Kontaktherstellung zur Missbrauchsdarstellung (ein Jahr oder 720 Tagessätze), tätige Reue.

**Annahmen:**
* Alter des Täters und des Opfers (§ 208) stehen in vollendeten Monaten; „nicht um mehr als vier Jahre“ ist bei 47 Monaten Unterschied sicher erfüllt, bei 49 sicher nicht, bei 48 nicht entscheidbar (Ergebnis `offen`); das Modell entscheidet den Grenzfall nicht.
* Abs 4 nimmt nach dem Wortlaut nur den ersten Fall des Abs 1 (unmündige Person) und Abs 2 aus; ein Opfer von 14 oder 15 Jahren in Erziehung, Ausbildung oder Aufsicht ist davon nicht erfasst; Abs 3 ist nicht genannt.
* Die Wahrnehmung (Abs 2 und 3) setzt Unmündigkeit voraus (unter 14 Jahren, also unter 168 Monaten).

## Nicht modelliert

* Versuch, Beteiligung, Strafzumessung, Konkurrenz, Tagessatzhöhe (§ 19), Übergangsrecht; der Inhalt der Verweise in § 208a Abs 1 auf §§ 201 bis 207a Abs 1 Z 1 und Abs 1a auf § 207a Abs 3, 3a und 3b ist nur als Absicht (Wertung) erfasst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 208, 208a StGB (sittliche Gefährdung, Altersabstand, Anbahnung, tätige Reue), OGH RS0132177, RS0095371, RS0095353, RS0095341, RS0095130, RS0095333, RS0095335, RS0095369 | `altersabstand_208`, `beispiele_208_abs3`, `beispiele_208a`

namespace AustrianLawLean.StGB.SittlicheGefaehrdung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung. -/
inductive Ergebnis where
  /-- Kein Tatbestand erfüllt (nicht: straflos). -/
  | keinTatbestand
  /-- Tatbestand erfüllt, aber ein Strafausschluss greift ein: nicht zu bestrafen. -/
  | nichtZuBestrafen
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; eine strengere Stufe ist offen, mindestens gilt der angegebene Rahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Antwort auf „strafbar?“ als Wertung: `ja` bei jeder Strafbarkeit, `nein` bei keinem Tatbestand und Strafausschluss, sonst `offen`. -/
def Ergebnis.strafbarW : Ergebnis → Wertung
  | .strafbar _ => Wertung.ja
  | .strafbarRahmenOffen _ => Wertung.ja
  | .keinTatbestand => Wertung.nein
  | .nichtZuBestrafen => Wertung.nein
  | .offen => Wertung.offen

/-- Stufenauswahl: Die Stufen stehen von der strengsten zur mildesten; die erste erfüllte (`ja`) bestimmt den Rahmen; eine offene Stufe lässt den Rahmen offen (mindestens der Rahmen der folgenden Stufen). -/
def waehle : List (Wertung × Rahmen) → Rahmen → Rahmen × Bool
  | [], grund => (grund, false)
  | (w, r) :: rest, grund =>
    match w with
    | ja => (r, false)
    | nein => waehle rest grund
    | offen => ((waehle rest grund).1, true)

/-- Ergebnis der Stufenauswahl: genauer Rahmen oder „strafbar, Rahmen offen“. -/
def stufenErgebnis (stufen : List (Wertung × Rahmen)) (grund : Rahmen) : Ergebnis :=
  if (waehle stufen grund).2 then .strafbarRahmenOffen (waehle stufen grund).1 else .strafbar (waehle stufen grund).1

/-- Altersabstand (§ 208 Abs 4): Das Alter des Täters übersteigt das Alter der unmündigen Person nicht um mehr als vier Jahre, und die unmündige Person hat das zwölfte Lebensjahr vollendet.
    @key p208/abs4 -/
def altersabstandSchont (alterTaeterMonate alterOpferMonate : Nat) : Wertung :=
  und (ofBool (decide (144 ≤ alterOpferMonate)))
    (if alterTaeterMonate ≤ alterOpferMonate + 47 then ja
     else if alterTaeterMonate = alterOpferMonate + 48 then offen else nein)

/-- Sachverhalt zu § 208. -/
structure Sachverhalt208 where
  /-- Alter der geschützten Person in vollendeten Monaten. -/
  alterOpferMonate : Nat
  /-- Alter des Täters in vollendeten Monaten. -/
  alterTaeterMonate : Nat
  /-- Die Person untersteht der Erziehung, Ausbildung oder Aufsicht des Täters (Abs 1, zweiter Fall). -/
  untersteht : Wertung := .offen
  /-- Die Handlung ist geeignet, die sittliche, seelische oder gesundheitliche Entwicklung zu gefährden (RS0095333, RS0095349). -/
  handlungGeeignet : Wertung := .offen
  /-- Die Handlung wird vor der Person vorgenommen, ohne dass sie beteiligt ist (RS0095353, RS0109690). -/
  vorOpfer : Wertung := .offen
  /-- Absicht, sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen (RS0095341). -/
  erregungsabsicht : Wertung := .offen
  /-- Vorsatz (RS0095335). -/
  vorsatz : Wertung := .offen
  /-- Nach den Umständen des Falles ist eine Gefährdung ausgeschlossen (Strafausschließungsgrund, RS0095369; strenger Maßstab, RS0095371). -/
  gefaehrdungAusgeschlossen : Wertung := .offen
  /-- Der Täter bewirkt, dass die unmündige Person eine geschlechtliche Handlung wahrnimmt (Abs 2; RS0132177). -/
  wahrnehmungGeschlechtlicheHandlung : Wertung := .offen
  /-- Der Täter bewirkt, dass die unmündige Person eine strafbare Handlung nach den §§ 201 bis 207 oder 207b wahrnimmt (Abs 3). -/
  wahrnehmungStrafbareHandlung : Wertung := .offen
  deriving Repr

/-- Die Person ist unmündig (unter vierzehn Jahren). -/
def unmuendig (s : Sachverhalt208) : Wertung := ofBool (decide (s.alterOpferMonate < 168))

/-- Die Person ist geschützt nach Abs 1: unmündig oder unter sechzehn und der Aufsicht des Täters unterstehend. -/
def geschuetzt1 (s : Sachverhalt208) : Wertung :=
  oder (unmuendig s) (und (ofBool (decide (s.alterOpferMonate < 192))) s.untersteht)

/-- Tatbestand Abs 1.
    @key p208/abs1 -/
def tatbestand1 (s : Sachverhalt208) : Wertung :=
  und (und (und (geschuetzt1 s) s.handlungGeeignet) (und s.vorOpfer s.erregungsabsicht)) s.vorsatz

/-- Tatbestand Abs 2 (außer dem Fall des Abs 1).
    @key p208/abs2 -/
def tatbestand2 (s : Sachverhalt208) : Wertung :=
  und (und (unmuendig s) s.wahrnehmungGeschlechtlicheHandlung) (und s.erregungsabsicht s.vorsatz)

/-- Tatbestand Abs 3.
    @key p208/abs3 -/
def tatbestand3 (s : Sachverhalt208) : Wertung :=
  und (und (unmuendig s) s.wahrnehmungStrafbareHandlung) (und s.erregungsabsicht s.vorsatz)

/-- Strafbarkeit nach Abs 1: Tatbestand, kein Strafausschluss durch ausgeschlossene Gefährdung, kein Altersabstand im ersten Fall (unmündige Person).
    @key p208/abs1 -/
def strafbar1 (s : Sachverhalt208) : Wertung :=
  und (tatbestand1 s)
    (und (nicht s.gefaehrdungAusgeschlossen)
      (nicht (und (unmuendig s) (altersabstandSchont s.alterTaeterMonate s.alterOpferMonate))))

/-- Strafbarkeit nach Abs 2 (Abs 4: Altersabstand).
    @key p208/abs2
    @key p208/abs4 -/
def strafbar2 (s : Sachverhalt208) : Wertung :=
  und (tatbestand2 s) (nicht (altersabstandSchont s.alterTaeterMonate s.alterOpferMonate))

/-- Strafbarkeit nach Abs 3 (Abs 4 nennt Abs 3 nicht).
    @key p208/abs3 -/
def strafbar3 (s : Sachverhalt208) : Wertung := tatbestand3 s

/-- Strafdrohung Abs 1 und 2: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmen12 : Rahmen := ⟨12, some 720⟩

/-- Strafdrohung Abs 3: Freiheitsstrafe bis zu zwei Jahren. -/
def rahmen3 : Rahmen := ⟨24, none⟩

/-- Ergebnis § 208: kein Tatbestand; Tatbestand erfüllt, aber nicht zu bestrafen; die Strafe nach der strengsten erfüllten Stufe; sonst offen. -/
def beurteile208 (s : Sachverhalt208) : Ergebnis :=
  let tb := oder (oder (tatbestand1 s) (tatbestand2 s)) (tatbestand3 s)
  let st := oder (oder (strafbar1 s) (strafbar2 s)) (strafbar3 s)
  match tb, st with
  | nein, _ => .keinTatbestand
  | _, nein => .nichtZuBestrafen
  | _, ja => stufenErgebnis [(strafbar3 s, rahmen3)] rahmen12
  | _, _ => .offen

/-- Ein vollständig bestimmter Sachverhalt, in dem Abs 1 erfüllt ist (Beispiel): Täter 30, Opfer 10. -/
def voll208 : Sachverhalt208 :=
  { alterOpferMonate := 120, alterTaeterMonate := 360, untersteht := .nein, handlungGeeignet := .ja, vorOpfer := .ja,
    erregungsabsicht := .ja, vorsatz := .ja, gefaehrdungAusgeschlossen := .nein,
    wahrnehmungGeschlechtlicheHandlung := .nein, wahrnehmungStrafbareHandlung := .nein }

/-- Befund (Abs 1): erfüllt, mit Strafausschluss, ohne Absicht, bei 14- bis 15-Jährigen nur bei Unterstehen. -/
theorem beispiele_208_abs1 :
    beurteile208 voll208 = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with gefaehrdungAusgeschlossen := .ja } = .nichtZuBestrafen ∧
    beurteile208 { voll208 with gefaehrdungAusgeschlossen := .offen } = .offen ∧
    beurteile208 { voll208 with gefaehrdungAusgeschlossen := .ja, vorsatz := .offen } = .nichtZuBestrafen ∧
    beurteile208 { voll208 with gefaehrdungAusgeschlossen := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile208 { voll208 with erregungsabsicht := .nein } = .keinTatbestand ∧
    beurteile208 { voll208 with handlungGeeignet := .nein } = .keinTatbestand ∧
    beurteile208 { voll208 with vorOpfer := .nein } = .keinTatbestand ∧
    beurteile208 { voll208 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile208 { voll208 with alterOpferMonate := 180, untersteht := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 180, untersteht := .nein } = .keinTatbestand ∧
    beurteile208 { voll208 with alterOpferMonate := 192, untersteht := .ja } = .keinTatbestand ∧
    beurteile208 { voll208 with alterOpferMonate := 191, untersteht := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 167, untersteht := .nein } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 168, untersteht := .nein } = .keinTatbestand ∧
    beurteile208 { voll208 with alterOpferMonate := 168, untersteht := .ja, handlungGeeignet := .nein, wahrnehmungGeschlechtlicheHandlung := .ja } = .keinTatbestand ∧
    beurteile208 { voll208 with alterOpferMonate := 168, untersteht := .ja, handlungGeeignet := .nein, wahrnehmungStrafbareHandlung := .ja } = .keinTatbestand ∧
    beurteile208 { voll208 with alterOpferMonate := 167, handlungGeeignet := .nein, wahrnehmungGeschlechtlicheHandlung := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 167, handlungGeeignet := .nein, wahrnehmungStrafbareHandlung := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 156 } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 168, untersteht := .offen } = .offen := by
  decide

/-- Befund (Abs 4): Vier Jahre Unterschied werden geschont (nicht zu bestrafen), fünf nicht; unter zwölf Jahren hilft der Abstand nicht; beim zweiten Fall (14 bis 15) gilt der Altersabstand nicht. -/
theorem altersabstand_208 :
    altersabstandSchont 168 120 = nein ∧ altersabstandSchont 191 144 = ja ∧ altersabstandSchont 192 144 = offen ∧ altersabstandSchont 193 144 = nein ∧
    altersabstandSchont 143 143 = nein ∧ altersabstandSchont 144 144 = ja ∧ altersabstandSchont 150 143 = nein ∧
    beurteile208 { voll208 with alterOpferMonate := 144, alterTaeterMonate := 191 } = .nichtZuBestrafen ∧
    beurteile208 { voll208 with alterOpferMonate := 144, alterTaeterMonate := 192 } = .offen ∧
    beurteile208 { voll208 with alterOpferMonate := 144, alterTaeterMonate := 193 } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 132, alterTaeterMonate := 156 } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with alterOpferMonate := 180, untersteht := .ja, alterTaeterMonate := 192 } = .strafbar ⟨12, some 720⟩ := by
  decide

/-- Befund (Abs 2 und 3): Wahrnehmung einer geschlechtlichen Handlung, Rahmen ein Jahr; Wahrnehmung einer strafbaren Handlung, Rahmen zwei Jahre, ohne Altersabstand. -/
theorem beispiele_208_abs3 :
    beurteile208 { voll208 with handlungGeeignet := .nein, vorOpfer := .nein, wahrnehmungGeschlechtlicheHandlung := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with handlungGeeignet := .nein, vorOpfer := .nein, wahrnehmungGeschlechtlicheHandlung := .ja, alterOpferMonate := 156, alterTaeterMonate := 203 } = .nichtZuBestrafen ∧
    beurteile208 { voll208 with handlungGeeignet := .nein, vorOpfer := .nein, wahrnehmungGeschlechtlicheHandlung := .ja, alterOpferMonate := 156, alterTaeterMonate := 204 } = .offen ∧
    beurteile208 { voll208 with handlungGeeignet := .nein, vorOpfer := .nein, wahrnehmungStrafbareHandlung := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile208 { voll208 with handlungGeeignet := .nein, vorOpfer := .nein, wahrnehmungStrafbareHandlung := .ja, alterOpferMonate := 156, alterTaeterMonate := 204 } = .strafbar ⟨24, none⟩ ∧
    beurteile208 { voll208 with handlungGeeignet := .nein, vorOpfer := .nein, wahrnehmungStrafbareHandlung := .offen } = .offen ∧
    beurteile208 { voll208 with wahrnehmungStrafbareHandlung := .offen } = .strafbarRahmenOffen ⟨12, some 720⟩ ∧
    beurteile208 { voll208 with wahrnehmungStrafbareHandlung := .ja, erregungsabsicht := .nein } = .keinTatbestand := by
  decide

/-- Sachverhalt zu § 208a. -/
structure Sachverhalt208a where
  /-- Alter der Person in Jahren. -/
  alterOpfer : Nat
  /-- Absicht, an der Person eine strafbare Handlung nach den §§ 201 bis 207a Abs 1 Z 1 zu begehen (Abs 1). -/
  absichtAbs1 : Wertung := .offen
  /-- Treffen vorgeschlagen oder vereinbart im Wege einer Telekommunikation oder unter Verwendung eines Computersystems (Z 1). -/
  weg1 : Wertung := .offen
  /-- Treffen vorgeschlagen oder vereinbart auf sonstige Art unter Täuschung über die Absicht (Z 2). -/
  weg2 : Wertung := .offen
  /-- Konkrete Vorbereitungshandlung zur Durchführung des Treffens. -/
  vorbereitung : Wertung := .offen
  /-- Absicht, eine strafbare Handlung nach § 207a Abs 3, 3a oder 3b in Bezug auf eine Abbildung oder Darstellung dieser Person zu begehen (Abs 1a). -/
  absichtAbs1a : Wertung := .offen
  /-- Kontakt im Wege einer Telekommunikation oder unter Verwendung eines Computersystems hergestellt (Abs 1a). -/
  kontaktHergestellt : Wertung := .offen
  /-- Tätige Reue: freiwillig und bevor die Behörde vom Verschulden erfahren hat, Vorhaben aufgegeben und Verschulden offenbart (Abs 2). -/
  taetigeReue : Wertung := .offen
  deriving Repr

/-- Tatbestand Abs 1.
    @key p208a/abs1/satz1
    @key p208a/abs1/z1
    @key p208a/abs1/z2 -/
def tatbestand208a1 (s : Sachverhalt208a) : Wertung :=
  und (und (ofBool (decide (s.alterOpfer < 14))) s.absichtAbs1) (und (oder s.weg1 s.weg2) s.vorbereitung)

/-- Tatbestand Abs 1a.
    @key p208a/abs1a -/
def tatbestand208a1a (s : Sachverhalt208a) : Wertung :=
  und (und (ofBool (decide (s.alterOpfer < 14))) s.absichtAbs1a) s.kontaktHergestellt

/-- Strafdrohung Abs 1: Freiheitsstrafe bis zu zwei Jahren.
    @key p208a/abs1/s1 -/
def rahmen208a1 : Rahmen := ⟨24, none⟩

/-- Strafdrohung Abs 1a: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmen208a1a : Rahmen := ⟨12, some 720⟩

/-- Ergebnis § 208a: tätige Reue (Abs 2) macht straflos nur im Sinn von „nicht zu bestrafen“.
    @key p208a/abs2 -/
def beurteile208a (s : Sachverhalt208a) : Ergebnis :=
  let tb := oder (tatbestand208a1 s) (tatbestand208a1a s)
  match tb, s.taetigeReue with
  | nein, _ => .keinTatbestand
  | _, ja => .nichtZuBestrafen
  | ja, nein => stufenErgebnis [(tatbestand208a1 s, rahmen208a1)] rahmen208a1a
  | _, _ => .offen

/-- Ein vollständig bestimmter Sachverhalt zu § 208a Abs 1 (Beispiel). -/
def voll208a : Sachverhalt208a :=
  { alterOpfer := 12, absichtAbs1 := .ja, weg1 := .ja, weg2 := .nein, vorbereitung := .ja,
    absichtAbs1a := .nein, kontaktHergestellt := .nein, taetigeReue := .nein }

/-- Befund (§ 208a): Abs 1 (zwei Jahre), Abs 1a (ein Jahr oder 720 Tagessätze), tätige Reue (nicht zu bestrafen), fehlende Vorbereitungshandlung (kein Tatbestand), Alter 14 (kein Tatbestand), offene Reue. -/
theorem beispiele_208a :
    beurteile208a voll208a = .strafbar ⟨24, none⟩ ∧
    beurteile208a { voll208a with weg1 := .nein, weg2 := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile208a { voll208a with weg1 := .nein } = .keinTatbestand ∧
    beurteile208a { voll208a with vorbereitung := .nein } = .keinTatbestand ∧
    beurteile208a { voll208a with alterOpfer := 14 } = .keinTatbestand ∧
    beurteile208a { voll208a with alterOpfer := 13 } = .strafbar ⟨24, none⟩ ∧
    beurteile208a { voll208a with absichtAbs1 := .nein, absichtAbs1a := .ja, kontaktHergestellt := .ja, vorbereitung := .nein } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208a { voll208a with taetigeReue := .ja } = .nichtZuBestrafen ∧
    beurteile208a { voll208a with taetigeReue := .ja, vorbereitung := .nein } = .keinTatbestand ∧
    beurteile208a { voll208a with taetigeReue := .offen } = .offen ∧
    beurteile208a { voll208a with vorbereitung := .offen } = .offen := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`). -/
theorem strafbarW_ausgaenge :
    Ergebnis.strafbarW .keinTatbestand = Wertung.nein ∧ Ergebnis.strafbarW .nichtZuBestrafen = Wertung.nein ∧
    Ergebnis.strafbarW (.strafbar rahmen3) = Wertung.ja ∧ Ergebnis.strafbarW (.strafbarRahmenOffen rahmen12) = Wertung.ja ∧
    Ergebnis.strafbarW .offen = Wertung.offen := by
  decide

/-- Befund (Verknüpfungen): Absicht und Vorsatz sind beide nötig (Abs 2 und 3); Abs 1a allein mit Altersgrenze 13/14, Absicht und Kontakt; offene Stufen. -/
theorem verknuepfungen_208 :
    tatbestand2 { voll208 with wahrnehmungGeschlechtlicheHandlung := .ja } = ja ∧
    tatbestand2 { voll208 with wahrnehmungGeschlechtlicheHandlung := .ja, erregungsabsicht := .nein } = nein ∧
    tatbestand2 { voll208 with wahrnehmungGeschlechtlicheHandlung := .ja, vorsatz := .nein } = nein ∧
    tatbestand3 { voll208 with wahrnehmungStrafbareHandlung := .ja } = ja ∧
    tatbestand3 { voll208 with wahrnehmungStrafbareHandlung := .ja, erregungsabsicht := .nein } = nein ∧
    tatbestand3 { voll208 with wahrnehmungStrafbareHandlung := .ja, vorsatz := .nein } = nein ∧
    beurteile208a { voll208a with vorbereitung := .nein, absichtAbs1a := .ja, kontaktHergestellt := .ja, alterOpfer := 13 } = .strafbar ⟨12, some 720⟩ ∧
    beurteile208a { voll208a with vorbereitung := .nein, absichtAbs1a := .ja, kontaktHergestellt := .ja, alterOpfer := 14 } = .keinTatbestand ∧
    beurteile208a { voll208a with vorbereitung := .nein, absichtAbs1a := .nein, kontaktHergestellt := .ja, alterOpfer := 13 } = .keinTatbestand ∧
    beurteile208a { voll208a with vorbereitung := .nein, absichtAbs1a := .ja, kontaktHergestellt := .nein, alterOpfer := 13 } = .keinTatbestand ∧
    beurteile208a { voll208a with vorbereitung := .offen, absichtAbs1a := .ja, kontaktHergestellt := .ja } = .strafbarRahmenOffen ⟨12, some 720⟩ ∧
    beurteile208a { voll208a with vorbereitung := .nein, absichtAbs1a := .offen, kontaktHergestellt := .ja } = .offen ∧
    rahmen208a1a = ⟨12, some 720⟩ := by
  decide

end AustrianLawLean.StGB.SittlicheGefaehrdung
