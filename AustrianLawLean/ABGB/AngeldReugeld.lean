import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KSchG.Angeld

/-!
# Angeld und Reugeld (§§ 908, 909, 910, 911 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 908 (`NOR12018632`), § 909 (`NOR12018633`), § 910 (`NOR12018634`), § 911 (`NOR12018635`). Die Berechnung des Angeldbetrages und die Mäßigung im Verbrauchergeschäft stehen in `KSchG.Angeld` (§ 7 KSchG mit §§ 908, 909 ABGB); dieses Modul baut darauf auf, ohne sie zu wiederholen.

Zitate:
* **§ 908 ABGB** (Überschrift „4) Angeld“): „Was bey Abschließung eines Vertrages voraus gegeben wird, ist, außer dem Falle einer besondern Verabredung, nur als ein Zeichen der Abschließung, oder als eine Sicherstellung für die Erfüllung des Vertrages zu betrachten, und heißt Angeld. Wird der Vertrag durch Schuld einer Partey nicht erfüllet; so kann die schuldlose Partey das von ihr empfangene Angeld behalten, oder den doppelten Betrag des von ihr gegebenen Angeldes zurückfordern. Will sie sich aber damit nicht begnügen, so kann sie auf die Erfüllung; oder, wenn diese nicht mehr möglich ist, auf den Ersatz dringen.“
* **§ 909 ABGB** (Überschrift „5) Reugeld“): „Wird bey Schließung eines Vertrages ein Betrag bestimmt, welchen ein oder der andere Theil in dem Falle, daß er von dem Vertrage vor der Erfüllung zurücktreten will, entrichten muß; so wird der Vertrag gegen Reugeld geschlossen. In diesem Falle muß entweder der Vertrag erfüllt, oder das Reugeld bezahlet werden. Wer den Vertrag auch nur zum Theile erfüllet; oder das, was von dem Andern auch nur zum Theile zur Erfüllung geleistet worden ist, angenommen hat, kann selbst gegen Entrichtung des Reugeldes nicht mehr zurücktreten.“
* **§ 910 ABGB:** „Wenn ein Angeld gegeben, und zugleich das Befugniß des Rücktrittes ohne Bestimmung eines besondern Reugeldes bedungen wird; so vertritt das Angeld die Stelle des Reugeldes. Im Falle des Rücktrittes verliert also der Geber das Angeld; oder der Empfänger stellt das Doppelte zurück.“
* **§ 911 ABGB:** „Wer nicht durch bloßen Zufall, sondern durch sein Verschulden an der Erfüllung des Vertrages verhindert wird, muß ebenfalls das Reugeld entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §908"` (40 Treffer, die ersten zehn mit Text gelesen), `"ABGB §909"` (12 Treffer, die ersten zehn gelesen), `"ABGB §910"` (0 Treffer), `"ABGB §911"` (1 Treffer, gelesen). Nicht abgefragt: die übrigen Treffer zu §§ 908 und 909, VwGH und VfGH.
* **§ 908, OGH RS0017711** (`ECLI:AT:OGH0002:1979:RS0017711`, 4 Entscheidungen, zuletzt 2020): Ein bei Abschluss im Voraus gegebener Geldbetrag sei nicht nur als Begleichung eines Teiles der Geldschuld aufzufassen, ihm komme auch die Funktion zu, Zeichen des Abschlusses und Sicherstellung der Erfüllung zu sein; diese Absicht werde »vermutet, wenn nicht aus der Erklärung der Partei oder aus den Umständen erhellt, daß das Geleistete zu anderem Zweck gegeben wurde.« Siehe Spannungen.
* **§ 908, OGH RS0017729** (`ECLI:AT:OGH0002:1958:RS0017729`, 7 Entscheidungen, zuletzt 2020): »Was die Parteien selbst als Anzahlung bezeichnen, ist im Zweifel nicht Angeld, sondern Teilzahlung.« **RS0017734** (je gelesen): Abgrenzung von Angeld und Vorauszahlung, ohne Wortlaut im Rechtssatz.
* **§ 908, OGH RS0017696** (`ECLI:AT:OGH0002:1963:RS0017696`, 6 Entscheidungen, zuletzt 1998): »Perfektion des Vertrages ist Voraussetzung für die Rechtswirksamkeit des Angeldes.« **RS0017705** (`ECLI:AT:OGH0002:1978:RS0017705`, 4 Entscheidungen, zuletzt 1989): Ist der Vertrag von Anbeginn ungültig, sei das Angeld dem Geber zurückzuzahlen, und der Geber habe auch keinen Anspruch auf Bezahlung eines weiteren Betrages in der Höhe des Angeldes gegen den Empfänger. Das Modell führt es als `zurueckAnGeber`.
* **§ 908, OGH RS0014052, RS0017740** (je gelesen): Die Zahlung des Angeldes beseitige den Vorbehalt, Nebenpunkte noch zu regeln, nicht; eine im Hinblick auf einen erst zu schließenden Vertrag erbrachte Vorleistung sei bei Nichtzustandekommen rückforderbar (Bereicherung, § 1435 ABGB). **RS0024706**: Auch in den Anspruch auf Ersatz des Vertrauensschadens sei das Angeld einzurechnen. **RS0017694** (`ECLI:AT:OGH0002:1981:RS0017694`, 6 Ob 820/80, 6 Ob 2317/96w): Das Mäßigungsrecht des § 1336 ABGB sei auf das Angeld nach § 908 analog anzuwenden (siehe `KSchG.Angeld`). Nicht modelliert.
* **§ 909, OGH RS0017717** (`ECLI:AT:OGH0002:1968:RS0017717`, 3 Entscheidungen, zuletzt 2016): »Reugeld kann auch bei einem Vorvertrag bedungen werden.« **RS0017722** (`ECLI:AT:OGH0002:1975:RS0017722`, 8 Entscheidungen, zuletzt 2018): »Vereinbarter Stornogebühranspruch des Verkäufers bei ungerechtfertigtem Rücktritt des Käufers ist eine Vertragsstrafe und keine Reuegeldvereinbarung.« **RS0118731** (`ECLI:AT:OGH0002:2004:RS0118731`, 1 Ob 268/03y, 2004): Eine hinter dem vereinbarten Werklohn zurückbleibende vertragliche „Stornogebühr“, die der Besteller nach Abbestellung zu zahlen hat, sei Reugeld. Siehe Spannungen.
* **§ 909, OGH RS0120185** (`ECLI:AT:OGH0002:2005:RS0120185`) und **RS0118732** (`ECLI:AT:OGH0002:2004:RS0118732`): Mäßigung des Reugelds nach § 7 KSchG (siehe `KSchG.Angeld`). **RS0017735** (je gelesen): Die Klage auf Entrichtung des Reugeldes falle unter die Entschädigungsklagen nach § 1489 ABGB. **RS0125849, RS0017727, RS0017712, RS0029147** (je gelesen) (`ECLI:AT:OGH0002:2010:RS0125849`): »unechte Vertragsstrafe«, Abstandszahlung, Vertragsstrafe bei Stornierung, § 17 HVG. Nicht modelliert.
* **§ 911, OGH RS0125848** (`ECLI:AT:OGH0002:2010:RS0125848`, 7 Ob 78/10m, 2010): Die analoge Anwendung des § 7 KSchG auf Nicht-Verbrauchergeschäfte sei bei vorsätzlicher Nichterfüllung oder Ausübung des Reurechts durch einen Unternehmer abzulehnen (siehe `KSchG.Angeld`). Zu § 910 und zu § 911 Satz 1 selbst keine Rechtsprechung gefunden.

## Spannungen

* § 908 Satz 2 und § 910: Der Wortlaut ordnet das Behalten dem Empfänger und das Zurückfordern des Doppelten dem Geber zu („das von ihr empfangene Angeld behalten, oder den doppelten Betrag des von ihr gegebenen Angeldes zurückfordern“; „verliert also der Geber das Angeld; oder der Empfänger stellt das Doppelte zurück“). Das Modell liest das nach den Rollen: Der Empfänger kann behalten, der Geber das Doppelte zurückfordern; beim Rücktritt verliert der Geber das Angeld, wenn er zurücktritt, und der Empfänger stellt das Doppelte zurück, wenn er zurücktritt (`ruecktrittsfolge910`). Ob § 910 auch die Folge bei Rücktritt durch die jeweils andere Partei regelt, sagt der Wortlaut nicht.
* § 908 Satz 2: Der Wortlaut setzt „Schuld einer Partey“ und eine „schuldlose Partey“ voraus; sind beide schuld oder keine, trifft Satz 2 keine Aussage (`nichtErfasst`, `beide_schuld_nicht_erfasst`).
* § 909: Eine Zahlung, die beide Teile nach dem Wortlaut „Stornogebühr“ nennen, kann Reugeld oder Vertragsstrafe sein; die gelesenen Rechtssätze RS0017722 (Kauf, ungerechtfertigter Rücktritt: Vertragsstrafe) und RS0118731 (Werkvertrag, Abbestellung: Reugeld) betreffen verschiedene Konstellationen. Das Modell qualifiziert nicht, sondern führt `reugeldVereinbart` als Eingabe.

### § 908: „Anzahlung“ gegenüber dem Angeld
**Art:** Einschränkung

**Wortlaut:** § 908 „Was bey Abschließung eines Vertrages voraus gegeben wird, ist, außer dem Falle einer besondern Verabredung, nur als ein Zeichen der Abschließung, oder als eine Sicherstellung für die Erfüllung des Vertrages zu betrachten, und heißt Angeld.“ (`NOR12018632`)

**Rechtsprechung:** OGH RS0017729: »Was die Parteien selbst als Anzahlung bezeichnen, ist im Zweifel nicht Angeld, sondern Teilzahlung.«

**Modell:** Nach dem Wortlaut ist alles bei Abschluss Vorausgegebene Angeld, außer bei besonderer Verabredung. Nach der Rechtsprechung ist eine von den Parteien als Anzahlung bezeichnete Leistung im Zweifel Teilzahlung. Beide Lesarten sind als `LesartAngeld` geführt; sie weichen nur bei einer als Anzahlung bezeichneten Leistung ohne besondere Verabredung ab (`lesarten_angeld_weichen_nur_ab`, `angeld_beispiele`).

## Befunde

* **§ 908 Satz 1: Was bei Abschluss vorausgegeben wird, ist Angeld, außer bei besonderer Verabredung (`einordnung_wortlaut`); nach der Rechtsprechung ist eine als Anzahlung bezeichnete Leistung im Zweifel nicht Angeld (`anzahlung_im_zweifel_teilzahlung`).**
* **§ 908 Satz 2: Nicht erfüllt wird der Vertrag durch Schuld nur einer Partei: Die schuldlose Partei behält als Empfänger das empfangene Angeld oder fordert als Geber das Doppelte zurück (`empfaenger_behaelt`, `geber_fordert_doppelt`); wer schuld ist, hat daraus keinen Anspruch (`schuldiger_kein_anspruch`); sind beide schuld oder keine, trifft Satz 2 keine Aussage (`beide_schuld_nicht_erfasst`); die Beträge folgen `KSchG.Angeld.angeldBetrag` (`betrag_folgt_kschg`). Rechtsprechung: Ist der Vertrag von Anfang an ungültig, geht das Angeld zurück an den Geber (`ungueltig_zurueck_an_geber`).**
* **§ 908 Satz 3: Wer sich mit dem Angeld nicht begnügt, kann auf Erfüllung dringen, bei Unmöglichkeit der Erfüllung auf Ersatz (`behelf_erfuellung`, `behelf_ersatz`).**
* **§ 909: Ein Vertrag gegen Reugeld erlaubt den Rücktritt vor der Erfüllung gegen Zahlung des Reugeldes (`ruecktritt_gegen_reugeld`); wer den Vertrag auch nur zum Teil erfüllt oder eine Teilleistung des anderen angenommen hat, kann auch gegen Reugeld nicht mehr zurücktreten (`teilerfuellung_schliesst_ruecktritt_aus`, `reugeld_beispiele`).**
* **§ 910: Das Angeld vertritt das Reugeld; tritt der Geber zurück, verliert er das Angeld, tritt der Empfänger zurück, stellt er das Doppelte zurück, also doppelt so viel (`ruecktrittsfolge910`, `empfaenger_zahlt_doppelt`).**
* **§ 911: Wer durch sein Verschulden an der Erfüllung verhindert wird, muss das Reugeld ebenfalls entrichten; bei bloßem Zufall trifft § 911 keine Aussage (`reugeld_bei_verschulden`, `zufall_nicht_erfasst`).**

**Annahmen:** (1) Ob etwas bei Abschluss vorausgegeben wurde, ob eine besondere Verabredung besteht, ob die Parteien die Leistung Anzahlung nennen, wer schuld an der Nichterfüllung ist, ob Reugeld bestimmt wurde, ob teilweise erfüllt oder angenommen wurde, welche Partei zurücktritt und ob die Erfüllung noch möglich ist, sind Tatsachen und Eingaben. (2) „Im Zweifel“ ist eine Wertung (`ja`, `nein`, `offen`). (3) Beträge in ganzen Cent. (4) Das Modell liest „Geber“ und „Empfänger“ als die Rollen im Angeld; die Aufgabenteilung in § 908 Satz 2 und § 910 nach Rolle ist die Annahme der Spannungen oben. (5) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 908: Die Mäßigung (§ 1336 Abs 2 ABGB analog, RS0017694; § 7 KSchG), die Abgrenzung von Angeld und Vorauszahlung im Einzelnen (RS0017734), Bereicherungsansprüche bei Nichtzustandekommen (RS0014052, RS0017740), die Einrechnung des Angeldes in den Vertrauensschaden (RS0024706), Erfüllung und Ersatz im Einzelnen (§§ 918 bis 921, siehe `ABGB.Verzug`).
* § 909: Abstandszahlung und „unechte Vertragsstrafe“ (RS0017727, RS0125849), Stornogebühren (RS0017722, RS0118731), Verjährung (RS0017735), Mäßigung im Verbrauchergeschäft (`KSchG.Angeld`).
* § 910 und § 911: keine Rechtsprechung gefunden bzw. nur Verweis (RS0125848); Verschulden wird als Eingabe genommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 908, 909, 910, 911 ABGB, OGH RS0017729, RS0017711, RS0017705 | `lesarten_angeld_weichen_nur_ab`, `empfaenger_behaelt`, `ruecktritt_gegen_reugeld`, `teilerfuellung_schliesst_ruecktritt_aus`

namespace AustrianLawLean.ABGB.AngeldReugeld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KSchG.Angeld (Geltendmachung angeldBetrag)

/-! ## Begriff des Angeldes (§ 908 Satz 1 ABGB) -/

/-- Einordnung einer bei Abschluss vorausgegebenen Leistung. -/
inductive Einordnung where
  /-- Angeld. -/
  | angeld
  /-- Kein Angeld (besondere Verabredung, oder in der Lesart der Rechtsprechung: im Zweifel Teilzahlung). -/
  | keinAngeld
  /-- Es hängt an der offenen Wertung. -/
  | offen
  /-- Nichts wurde bei Abschluss vorausgegeben: § 908 Satz 1 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Lesart zu § 908 Satz 1. -/
inductive LesartAngeld where
  /-- Nur der Wortlaut: Angeld, außer bei besonderer Verabredung. -/
  | wortlaut
  /-- Mit RS0017729: eine als Anzahlung bezeichnete Leistung ist im Zweifel Teilzahlung. -/
  | mitAnzahlungsregel
  deriving DecidableEq, Repr

/-- § 908 Satz 1: Was bei Abschluss eines Vertrages vorausgegeben wird, ist, außer bei besonderer Verabredung, Angeld. `bezeichnetAlsAnzahlung`: Die Parteien nennen die Leistung
    Anzahlung; `zweifelAusgeraeumt`: Aus der Erklärung der Parteien oder den Umständen steht fest, dass das Geleistete doch als Zeichen des Abschlusses und Sicherstellung gegeben
    wurde (Wertung). -/
def einordnung (l : LesartAngeld) (vorausgegeben besondereVerabredung bezeichnetAlsAnzahlung : Bool) (zweifelAusgeraeumt : Wertung) : Einordnung :=
  if !vorausgegeben then .nichtErfasst
  else if besondereVerabredung then .keinAngeld
  else match l with
    | .wortlaut => .angeld
    | .mitAnzahlungsregel =>
      if !bezeichnetAlsAnzahlung then .angeld
      else match zweifelAusgeraeumt with
        | .ja => .angeld
        | .nein => .keinAngeld
        | .offen => .offen

/-- **Befund (§ 908 Satz 1):** Im Wortlaut ist alles bei Abschluss Vorausgegebene Angeld, außer bei besonderer Verabredung. -/
theorem einordnung_wortlaut (b a : Bool) (w : Wertung) :
    einordnung .wortlaut true false b w = .angeld ∧ einordnung .wortlaut true true a w = .keinAngeld := by
  simp [einordnung]

/-- **Rechtsprechungssatz (RS0017729):** Eine als Anzahlung bezeichnete Leistung ist im Zweifel nicht Angeld; steht fest, dass sie als Zeichen und Sicherstellung gegeben wurde,
    ist sie es doch. -/
theorem anzahlung_im_zweifel_teilzahlung :
    einordnung .mitAnzahlungsregel true false true .nein = .keinAngeld ∧ einordnung .mitAnzahlungsregel true false true .ja = .angeld ∧
    einordnung .mitAnzahlungsregel true false true .offen = .offen := by
  decide

/-- **Befund (Lesarten zu § 908 Satz 1):** Die Lesarten weichen nur ab, wenn etwas vorausgegeben wurde, keine besondere Verabredung besteht und die Parteien die Leistung Anzahlung nennen. -/
theorem lesarten_angeld_weichen_nur_ab (v s a : Bool) (z : Wertung)
    (h : einordnung .wortlaut v s a z ≠ einordnung .mitAnzahlungsregel v s a z) :
    v = true ∧ s = false ∧ a = true := by
  cases v <;> cases s <;> cases a <;> cases z <;> simp_all [einordnung]

/-- Beispiele (alle Ausgänge): Nichts vorausgegeben; besondere Verabredung; Angeld ohne Anzahlungsbezeichnung; Anzahlung im Zweifel (beide Lesarten). -/
theorem angeld_beispiele :
    einordnung .wortlaut false false false .offen = .nichtErfasst ∧ einordnung .wortlaut true true false .offen = .keinAngeld ∧
    einordnung .mitAnzahlungsregel true false false .nein = .angeld ∧ einordnung .wortlaut true false true .nein = .angeld ∧
    einordnung .mitAnzahlungsregel true false true .nein = .keinAngeld := by
  decide

/-! ## Folgen der Nichterfüllung (§ 908 Satz 2 und 3 ABGB) -/

/-- Die Rolle im Angeldgeschäft. -/
inductive Rolle where
  | geber
  | empfaenger
  deriving DecidableEq, Repr

/-- Wer die Nichterfüllung verschuldet hat. -/
inductive Schuld where
  | keinerVonBeiden
  | nurGeber
  | nurEmpfaenger
  | beide
  deriving DecidableEq, Repr

/-- Folge nach § 908 Satz 2 für eine Rolle. -/
inductive Folge908 where
  /-- Die schuldlose Partei (Empfänger) behält das empfangene Angeld. -/
  | behalten
  /-- Die schuldlose Partei (Geber) fordert den doppelten Betrag zurück. -/
  | doppeltZurueckfordern
  /-- Wer schuld ist, hat aus Satz 2 keinen Anspruch. -/
  | keinAnspruch
  /-- Der Vertrag war von Anfang an ungültig: Das Angeld geht an den Geber zurück (RS0017705). -/
  | zurueckAnGeber
  /-- Satz 2 trifft keine Aussage (Vertrag erfüllt, keine oder beide Parteien schuld). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 908 Satz 2 (mit RS0017705): Folge für die Rolle `r`. `vertragGueltig`: Der Vertrag war (von Anfang an) gültig; `nichtErfuellt`: Der Vertrag wurde nicht erfüllt. -/
def folge908 (vertragGueltig nichtErfuellt : Bool) (s : Schuld) (r : Rolle) : Folge908 :=
  if !vertragGueltig then .zurueckAnGeber
  else if !nichtErfuellt then .nichtErfasst
  else match s, r with
    | .nurGeber, .empfaenger => .behalten
    | .nurEmpfaenger, .geber => .doppeltZurueckfordern
    | .nurGeber, .geber => .keinAnspruch
    | .nurEmpfaenger, .empfaenger => .keinAnspruch
    | .keinerVonBeiden, _ => .nichtErfasst
    | .beide, _ => .nichtErfasst

/-- **Befund (§ 908 Satz 2):** Ist nur der Geber schuld, kann der (schuldlose) Empfänger das Angeld behalten. -/
theorem empfaenger_behaelt : folge908 true true .nurGeber .empfaenger = .behalten := by
  decide

/-- **Befund (§ 908 Satz 2):** Ist nur der Empfänger schuld, kann der (schuldlose) Geber das Doppelte zurückfordern. -/
theorem geber_fordert_doppelt : folge908 true true .nurEmpfaenger .geber = .doppeltZurueckfordern := by
  decide

/-- **Befund (§ 908 Satz 2):** Wer allein schuld ist, hat aus dem Angeld keinen Anspruch. -/
theorem schuldiger_kein_anspruch :
    folge908 true true .nurGeber .geber = .keinAnspruch ∧ folge908 true true .nurEmpfaenger .empfaenger = .keinAnspruch := by
  decide

/-- **Befund (§ 908 Satz 2):** Sind beide schuld oder keiner von beiden oder ist erfüllt, trifft Satz 2 keine Aussage, für beide Rollen. -/
theorem beide_schuld_nicht_erfasst (r : Rolle) :
    folge908 true true .beide r = .nichtErfasst ∧ folge908 true true .keinerVonBeiden r = .nichtErfasst ∧
    folge908 true false .nurGeber r = .nichtErfasst := by
  cases r <;> decide

/-- **Rechtsprechungssatz (RS0017705):** Ist der Vertrag von Anfang an ungültig, geht das Angeld an den Geber zurück, gleich wie die übrigen Angaben stehen. -/
theorem ungueltig_zurueck_an_geber (n : Bool) (s : Schuld) (r : Rolle) : folge908 false n s r = .zurueckAnGeber := by
  simp [folge908]

/-- Der Betrag aus dem Angeld (Cent) nach `KSchG.Angeld.angeldBetrag`: Behalten ist der empfangene Betrag, das Zurückfordern das Doppelte des gegebenen. -/
def betrag (f : Folge908) (empfangenCent gegebenCent : Nat) : Nat :=
  match f with
  | .behalten => angeldBetrag Geltendmachung.behalten empfangenCent gegebenCent
  | .doppeltZurueckfordern => angeldBetrag Geltendmachung.doppeltZurueckfordern empfangenCent gegebenCent
  | .zurueckAnGeber => gegebenCent
  | .keinAnspruch => 0
  | .nichtErfasst => 0

/-- **Befund (§ 908 Satz 2, Verbindung zu `KSchG.Angeld`):** Behalten ist der empfangene Betrag, Zurückfordern das Doppelte des gegebenen. -/
theorem betrag_folgt_kschg (e g : Nat) : betrag .behalten e g = e ∧ betrag .doppeltZurueckfordern e g = 2 * g := by
  simp [betrag, angeldBetrag]

/-- Was die Partei, die sich mit dem Angeld nicht begnügt, verlangen kann (§ 908 Satz 3). -/
inductive Behelf where
  | erfuellung
  | ersatz
  deriving DecidableEq, Repr

/-- § 908 Satz 3: Auf Erfüllung, oder, wenn diese nicht mehr möglich ist, auf Ersatz. -/
def behelf (erfuellungMoeglich : Bool) : Behelf :=
  if erfuellungMoeglich then .erfuellung else .ersatz

/-- **Befund (§ 908 Satz 3):** Ist die Erfüllung möglich, bleibt es bei der Erfüllung. -/
theorem behelf_erfuellung : behelf true = .erfuellung := by
  decide

/-- **Befund (§ 908 Satz 3):** Ist die Erfüllung nicht mehr möglich, geht es auf Ersatz. -/
theorem behelf_ersatz : behelf false = .ersatz := by
  decide

/-! ## Reugeld (§ 909 ABGB) -/

/-- Ob der Rücktritt gegen Reugeld möglich ist. -/
inductive Ruecktritt909 where
  /-- Der Rücktritt ist gegen Zahlung des Reugeldes möglich. -/
  | gegenReugeldMoeglich
  /-- Wer teilweise erfüllt oder eine Teilleistung angenommen hat, kann nicht mehr zurücktreten. -/
  | nichtMehrMoeglich
  /-- Kein Vertrag gegen Reugeld: § 909 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 909: Bei einem Vertrag gegen Reugeld kann man vor der Erfüllung zurücktreten, indem man das Reugeld zahlt; wer auch nur zum Teil erfüllt oder eine Teilleistung des anderen
    angenommen hat, kann nicht mehr zurücktreten. -/
def ruecktritt909 (reugeldVereinbart teilweiseSelbstErfuellt teilleistungAngenommen : Bool) : Ruecktritt909 :=
  if !reugeldVereinbart then .nichtErfasst
  else if teilweiseSelbstErfuellt || teilleistungAngenommen then .nichtMehrMoeglich
  else .gegenReugeldMoeglich

/-- **Befund (§ 909 Satz 2):** Ohne Teilerfüllung und ohne Annahme einer Teilleistung ist der Rücktritt gegen Reugeld möglich. -/
theorem ruecktritt_gegen_reugeld : ruecktritt909 true false false = .gegenReugeldMoeglich := by
  decide

/-- **Befund (§ 909 Satz 3):** Teilerfüllung durch den Zurücktretenden oder Annahme einer Teilleistung schließt den Rücktritt aus, gleich wie das Reugeld steht (Grenze beidseitig). -/
theorem teilerfuellung_schliesst_ruecktritt_aus (a b : Bool) (h : a = true ∨ b = true) : ruecktritt909 true a b = .nichtMehrMoeglich := by
  cases a <;> cases b <;> simp_all [ruecktritt909]

/-- Beispiele (alle Ausgänge). -/
theorem reugeld_beispiele :
    ruecktritt909 false true true = .nichtErfasst ∧ ruecktritt909 true false false = .gegenReugeldMoeglich ∧
    ruecktritt909 true true false = .nichtMehrMoeglich ∧ ruecktritt909 true false true = .nichtMehrMoeglich := by
  decide

/-! ## Angeld als Reugeld (§ 910 ABGB) -/

/-- § 910: Ist Angeld gegeben und Rücktritt ohne besonderes Reugeld bedungen, vertritt das Angeld das Reugeld. Im Rücktrittsfall verliert der Geber das Angeld
    (`behalten` durch den Empfänger), oder der Empfänger stellt das Doppelte zurück (`doppeltZurueckfordern` durch den Geber). `ruecktretender`: wer zurücktritt (Annahme 4). -/
def ruecktrittsfolge910 (ruecktretender : Rolle) : Geltendmachung :=
  match ruecktretender with
  | .geber => Geltendmachung.behalten
  | .empfaenger => Geltendmachung.doppeltZurueckfordern

/-- **Befund (§ 910):** Der Rücktritt des Empfängers kostet ihn doppelt so viel wie den Geber der Rücktritt: Bei gleichem Angeld verliert der Geber `g`, der Empfänger stellt `2 * g` zurück. -/
theorem empfaenger_zahlt_doppelt (g : Nat) :
    angeldBetrag (ruecktrittsfolge910 .geber) g g = g ∧ angeldBetrag (ruecktrittsfolge910 .empfaenger) g g = 2 * g := by
  simp [ruecktrittsfolge910, angeldBetrag]

/-! ## Verschulden an der Verhinderung der Erfüllung (§ 911 ABGB) -/

/-- Ursache, aus der jemand an der Erfüllung verhindert wird. -/
inductive Verhinderung where
  | blosserZufall
  | verschulden
  deriving DecidableEq, Repr

/-- Folge nach § 911. -/
inductive Folge911 where
  /-- Reugeld ist zu entrichten. -/
  | reugeldPflicht
  /-- § 911 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 911: Wer durch sein Verschulden an der Erfüllung eines Vertrages gegen Reugeld verhindert wird, muss das Reugeld ebenfalls entrichten. -/
def folge911 (reugeldVertrag verhindert : Bool) (v : Verhinderung) : Folge911 :=
  if reugeldVertrag && verhindert && v == .verschulden then .reugeldPflicht else .nichtErfasst

/-- **Befund (§ 911):** Wer durch Verschulden an der Erfüllung verhindert wird, muss das Reugeld entrichten. -/
theorem reugeld_bei_verschulden : folge911 true true .verschulden = .reugeldPflicht := by
  decide

/-- **Befund (§ 911):** Bei bloßem Zufall trifft § 911 keine Aussage (keine Pflicht, aber auch kein Ausschluss). -/
theorem zufall_nicht_erfasst (r h : Bool) : folge911 r h .blosserZufall = .nichtErfasst := by
  cases r <;> cases h <;> decide

/-- **Befund (§ 908 Satz 1, Betrag):** Ohne Anspruch und wo § 908 nichts sagt, ist der Betrag null; bei Ungültigkeit des Vertrages geht das Gegebene zurück an den Geber. -/
theorem betrag_ohne_anspruch (e g : Nat) : betrag .keinAnspruch e g = 0 ∧ betrag .nichtErfasst e g = 0 ∧ betrag .zurueckAnGeber e g = g := by
  simp [betrag]

end AustrianLawLean.ABGB.AngeldReugeld
