import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.VfGHOrganisation

/-!
# Enthebung eines Mitgliedes des Verfassungsgerichtshofes (§ 10 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 10 (`NOR40270776`).

Das Modul erfasst die vier Enthebungsgründe (Abs 1 lit a bis d), die Voraussetzungen der Einleitung des Verfahrens bei lit a bis c (Abs 2: Vernehmung, Anhörung des
Generalprokurators, nichtöffentliche Sitzung, bestimmte Bezeichnung der Anschuldigungspunkte), die vorläufige Enthebung (Abs 2 Satz 3) und die Mehrheit von
wenigstens zwei Dritteln der Mitglieder (Abs 4). Die Gründe lit a (Umstand nach Art 147 Abs 4 B-VG) und lit b (Art 147 Abs 7 B-VG, drei unentschuldigt versäumte
Einladungen) sind die der Verfassung (`AustrianLawLean.BVG.VfGHOrganisation`); die Verweisungen auf das Richterdisziplinargesetz (Abs 2 Satz 4 und 5, Abs 3) sind nur zitiert.

Zitate:
* **§ 10 VfGG:**
  * § 10 Abs 1 Satz 1: „Ein Mitglied oder Ersatzmitglied ist durch Erkenntnis des Verfassungsgerichtshofes vom Amt zu entheben:“
  * § 10 Abs 1 lit a: „wenn ein Umstand eintritt, der nach Art. 147 Abs. 4 B-VG ausschließt, dass das Mitglied (Ersatzmitglied) dem Verfassungsgerichtshof weiter angehöre,“
  * § 10 Abs 1 lit b: „wenn die Voraussetzungen des Art. 147 Abs. 7 B-VG gegeben sind,“
  * § 10 Abs 1 lit c: „wenn sich das Mitglied (Ersatzmitglied) durch sein Verhalten im Amt oder außerhalb des Amtes der Achtung und des Vertrauens, die sein Amt erfordert, unwürdig gezeigt oder seine Pflicht zur Geheimhaltung (§ 8a Abs. 1) gröblich verletzt hat, oder“
  * § 10 Abs 1 lit d: „wenn das Mitglied (Ersatzmitglied) durch körperliche oder geistige Gebrechen zur Erfüllung seiner Amtspflicht untauglich wird.“
  * § 10 Abs 2 Satz 1: „Das Verfahren zur Enthebung eines Mitgliedes (Ersatzmitgliedes) vom Amt kann in den im Abs. 1 unter lit. a bis c angeführten Fällen nur auf Grund eines nach Vernehmung dieses Mitgliedes (Ersatzmitgliedes) durch den Präsidenten oder das vom Präsidenten damit betraute Mitglied des Verfassungsgerichtshofes gefassten Beschlusses des Verfassungsgerichtshofes eingeleitet werden.“
  * § 10 Abs 2 Satz 2: „Der Beschluss wird in nichtöffentlicher Sitzung nach Anhörung des Generalprokurators gefasst und hat die Anschuldigungspunkte bestimmt zu bezeichnen.“
  * § 10 Abs 2 Satz 3: „Der Verfassungsgerichtshof kann auch in nichtöffentlicher Sitzung die vorläufige Enthebung eines Mitgliedes, gegen das das Verfahren eingeleitet wird, vom Amt verfügen.“
  * § 10 Abs 2 Satz 4: „Auf das weitere Verfahren finden die Vorschriften der §§ 15, 16, 18 bis 23 des Richterdisziplinargesetzes vom 21. Mai 1868, RGBl. Nr. 46, sinngemäß Anwendung.“
  * § 10 Abs 2 Satz 5: „Stellt eine Pflichtverletzung eine gerichtlich strafbare Handlung dar, gelten sinngemäß die Vorschriften der §§ 33 und 34 des letztbezogenen Gesetzes.“
  * § 10 Abs 3: „Auf das Verfahren im Fall des Abs. 1 lit. d finden die Bestimmungen des § 52 Abs. 2 und des § 53 des erwähnten Richterdisziplinargesetzes sinngemäß Anwendung.“
  * § 10 Abs 4 Satz 1: „Ein Erkenntnis des Verfassungsgerichtshofes nach Abs. 1 kann nur mit einer Mehrheit von wenigstens zwei Dritteln der Mitglieder beschlossen werden und hat auf Enthebung des Mitgliedes (Ersatzmitgliedes) vom Amt zu lauten.“
  * § 10 Abs 4 Satz 2: „Im Fall des Abs. 1 lit. b hat sich der Verfassungsgerichtshof auf die Feststellung zu beschränken, dass das Mitglied (Ersatzmitglied) drei aufeinanderfolgenden Einladungen zu einer Verhandlung des Verfassungsgerichtshofes ohne genügende Entschuldigung keine Folge geleistet hat; diese Feststellung steht einem Erkenntnis auf Enthebung vom Amt gleich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer): § 10 VfGG ohne Treffer. Das heißt nur, dass unter der Norm „VfGG §10“ im RIS
(Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat keinen Treffer; die Rechtsprechung des VfGH und des VwGH wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* **Wovon sind „zwei Dritteln der Mitglieder“ zu rechnen (Abs 4 Satz 1)?** Vom Gerichtshof mit allen 14 Mitgliedern oder von den an der Entscheidung mitwirkenden Stimmführern (mit Ersatzmitgliedern)?
  Der Text sagt „der Mitglieder“; das Modell rechnet beide Lesarten (`mehrheitAllerMitglieder`, `mehrheitMitwirkender`) und sagt `offen`, wo sie auseinandergehen
  (`mehrheitErreicht`; Beispiel: neun von dreizehn Mitwirkenden).
* **Gilt die Zweidrittelmehrheit auch für die Feststellung nach lit b?** Satz 1 spricht von einem Erkenntnis „nach Abs. 1“; Satz 2 sagt, die Feststellung nach lit b „steht einem Erkenntnis auf
  Enthebung vom Amt gleich“. Ob damit auch das Mehrheitserfordernis gilt, sagt der Text nicht ausdrücklich (`mehrheitErforderlich`: `offen` für lit b).
* **Abs 2 Satz 1 nennt die Fälle lit a bis c, nicht lit d:** Für lit d verweist Abs 3 nur auf Vorschriften des Richterdisziplinargesetzes; die Einleitungsvoraussetzungen stehen also nicht in diesem Gesetz
  (`einleitungZulaessig` gibt dort `offen`).

## Befunde

* **Vier Gründe, jeder für sich (`enthebungsgrundVorhanden`):** lit a (Umstand nach Art 147 Abs 4 B-VG), lit b (drei aufeinanderfolgende Einladungen ohne genügende Entschuldigung), lit c (unwürdiges Verhalten oder
  gröbliche Verletzung der Geheimhaltung) und lit d (Gebrechen); ein feststehender Grund entscheidet gegen offene andere (`grund_beispiele`). Lit b stimmt mit Art 147 Abs 7 B-VG überein
  (`litB_wie_art147`).
* **Das Verfahren braucht vier Schritte (`einleitungZulaessig`):** Vernehmung, Anhörung des Generalprokurators, nichtöffentliche Sitzung, bestimmte Bezeichnung der Anschuldigungspunkte; fehlt einer, steht das Nein fest,
  auch wenn der Grund offen ist.
* **Zwei Drittel von 14 sind zehn (`zweidrittel_beispiele`):** neun Stimmen genügen nicht (27 < 28), zehn genügen; bei dreizehn Mitwirkenden genügen neun von dreizehn nach der zweiten Lesart.
* **Die Folge einer Feststellung nach lit b (`inhalt`):** sie beschränkt sich auf die Feststellung und steht der Enthebung gleich (`feststellung_wirkt_wie_enthebung`).
* **Die vorläufige Enthebung (`vorlaeufigeEnthebungMoeglich`):** nur nach eingeleitetem Verfahren und in nichtöffentlicher Sitzung.

**Annahmen:**

* Die Zahl der Einladungen zählt aufeinanderfolgende Einladungen, die ohne Entschuldigung unbefolgt blieben; ob sie „genügend entschuldigt“ waren, ist die Wertung.
* „Mitglieder“ zählt der Aufrufer (alle 14, ohne Ersatzmitglieder, oder die mitwirkenden Stimmführer).

## Mutationstest

`tools/mutiere.py`: 54 Mutanten, 53 gültig, 48 getötet, 5 überlebt, 1 ungültig. Zwei Überlebende vertauschen Argumente von `Wertung.oder` (gleichwertig). In `mehrheitErreicht` ersetzen zwei Mutanten `mehrheitAllerMitglieder` durch `mehrheitMitwirkender` und `mehrheitMitwirkender` durch `zweidrittel`; die drei Funktionen sind dieselbe Rechnung unter verschiedenen Namen (bewusst, jede Lesart hat ihren Namen), die Mutanten sind gleichwertig. `lageOffen` mit einer Einladung statt keiner bleibt unter der Grenze von drei und ändert nichts. `mitglieder_vierzehn` hat keinen brechenden Mutanten (Satz über eine Konstante des Moduls `AustrianLawLean.BVG.VfGHOrganisation`). Der Satz `enthebungsgrund_beispiele` ist wegen früherer Überlebender in `enthebungsgrundVorhanden` entstanden.

## Nicht modelliert

* @nicht-modelliert p10/abs2/satz4: Verweisung auf die §§ 15, 16, 18 bis 23 des Richterdisziplinargesetzes (sinngemäß); der Inhalt steht in einem anderen, nicht erfassten Gesetz.
* @nicht-modelliert p10/abs2/satz5: Verweisung auf die §§ 33 und 34 des Richterdisziplinargesetzes bei gerichtlich strafbaren Pflichtverletzungen; der Inhalt steht im Richterdisziplinargesetz.
* @nicht-modelliert p10/abs3: Verweisung auf § 52 Abs 2 und § 53 des Richterdisziplinargesetzes für das Verfahren bei lit d; der Inhalt steht im Richterdisziplinargesetz (`einleitungZulaessig` sagt dazu `offen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VfGG.Enthebung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BVG.VfGHOrganisation (mitgliederzahl sollStellen feststellungVerlust)

/-- Die Enthebungsgründe des § 10 Abs 1. -/
inductive Enthebungsgrund where
  /-- Lit a: Ein Umstand tritt ein, der nach Art 147 Abs 4 B-VG die weitere Zugehörigkeit ausschließt. -/
  | litA
  /-- Lit b: Die Voraussetzungen des Art 147 Abs 7 B-VG liegen vor. -/
  | litB
  /-- Lit c: Unwürdigkeit durch Verhalten oder gröbliche Verletzung der Geheimhaltung. -/
  | litC
  /-- Lit d: Untauglichkeit durch körperliche oder geistige Gebrechen. -/
  | litD
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen, aus denen sich die Gründe ergeben (alle Pflichtfelder). -/
structure Lage where
  /-- Lit a: Ein Umstand nach Art 147 Abs 4 B-VG ist eingetreten (Wertung). -/
  umstandArt147Abs4 : Wertung
  /-- Lit b: Zahl der aufeinanderfolgenden Einladungen zu einer Verhandlung, denen das Mitglied keine Folge geleistet hat. -/
  versaeumteEinladungen : Nat
  /-- Lit b: ohne genügende Entschuldigung (Wertung). -/
  ohneGenuegendeEntschuldigung : Wertung
  /-- Lit c: Das Mitglied hat sich im Amt oder außerhalb der Achtung und des Vertrauens unwürdig gezeigt (Wertung). -/
  unwuerdig : Wertung
  /-- Lit c: Die Pflicht zur Geheimhaltung (§ 8a Abs 1) wurde gröblich verletzt (Wertung). -/
  geheimhaltungGroeblichVerletzt : Wertung
  /-- Lit d: Das Mitglied ist durch Gebrechen zur Erfüllung der Amtspflicht untauglich (Wertung). -/
  untauglichDurchGebrechen : Wertung
  deriving DecidableEq, Repr

/-- **§ 10 Abs 1:** Ob der einzelne Grund vorliegt. Lit b verlangt drei aufeinanderfolgende Einladungen ohne genügende Entschuldigung.
@key p10/abs1/satz1
@key p10/abs1/lita
@key p10/abs1/litb
@key p10/abs1/litc
@key p10/abs1/litd -/
def grundVorhanden (g : Enthebungsgrund) (l : Lage) : Wertung :=
  match g with
  | .litA => l.umstandArt147Abs4
  | .litB => Wertung.und (Wertung.ofBool (decide (3 ≤ l.versaeumteEinladungen))) l.ohneGenuegendeEntschuldigung
  | .litC => Wertung.oder l.unwuerdig l.geheimhaltungGroeblichVerletzt
  | .litD => l.untauglichDurchGebrechen

/-- Ob irgendein Grund des Abs 1 vorliegt (ein feststehender Grund entscheidet gegen offene andere). -/
def enthebungsgrundVorhanden (l : Lage) : Wertung :=
  Wertung.oder (grundVorhanden .litA l) (Wertung.oder (grundVorhanden .litB l) (Wertung.oder (grundVorhanden .litC l) (grundVorhanden .litD l)))

/-- **§ 10 Abs 2 Satz 1 und 2:** Das Verfahren kann in den Fällen lit a bis c nur auf Grund eines Beschlusses eingeleitet werden, der nach Vernehmung des Mitgliedes durch den Präsidenten
oder das betraute Mitglied in nichtöffentlicher Sitzung nach Anhörung des Generalprokurators gefasst wird und die Anschuldigungspunkte bestimmt bezeichnet. Für lit d regelt Abs 3 das
Verfahren durch Verweisung (`offen`).
@key p10/abs2/satz1
@key p10/abs2/satz2 -/
def einleitungZulaessig (g : Enthebungsgrund) (vernommen generalprokuratorAngehoert nichtoeffentlich anschuldigungspunkteBezeichnet : Bool) : Wertung :=
  match g with
  | .litD => .offen
  | _ => Wertung.ofBool (vernommen && generalprokuratorAngehoert && nichtoeffentlich && anschuldigungspunkteBezeichnet)

/-- **§ 10 Abs 2 Satz 3:** Der Gerichtshof kann in nichtöffentlicher Sitzung die vorläufige Enthebung eines Mitgliedes verfügen, gegen das das Verfahren eingeleitet wird: möglich nur nach eingeleitetem
Verfahren und in nichtöffentlicher Sitzung (ob er es tut, steht in seinem Ermessen).
@key p10/abs2/satz3 -/
def vorlaeufigeEnthebungMoeglich (verfahrenEingeleitet nichtoeffentlich : Bool) : Bool := verfahrenEingeleitet && nichtoeffentlich

/-- Zweidrittelmehrheit: `stimmen` von `basis` genügen, wenn `stimmen / basis ≥ 2/3` (ganzzahlig: `2 * basis ≤ 3 * stimmen`). -/
def zweidrittel (basis stimmen : Nat) : Bool := decide (2 * basis ≤ 3 * stimmen)

/-- **§ 10 Abs 4 Satz 1, Lesart 1:** Zwei Drittel aller Mitglieder des Gerichtshofes (`mitglieder`, nach Art 147 Abs 1 B-VG vierzehn). -/
def mehrheitAllerMitglieder (mitglieder stimmen : Nat) : Bool := zweidrittel mitglieder stimmen

/-- **§ 10 Abs 4 Satz 1, Lesart 2:** Zwei Drittel der an der Entscheidung mitwirkenden Stimmführer. -/
def mehrheitMitwirkender (mitwirkende stimmen : Nat) : Bool := zweidrittel mitwirkende stimmen

/-- Ist die Mehrheit erreicht? Beide Lesarten einig: ja oder nein; sonst `offen`.
@key p10/abs4/satz1 -/
def mehrheitErreicht (mitglieder mitwirkende stimmen : Nat) : Wertung :=
  let a := mehrheitAllerMitglieder mitglieder stimmen
  let b := mehrheitMitwirkender mitwirkende stimmen
  if a = b then Wertung.ofBool a else .offen

/-- Ob die Zweidrittelmehrheit erforderlich ist: für lit a, c und d ja, für die Feststellung nach lit b offen (siehe Spannungen).
@key p10/abs4/satz1 -/
def mehrheitErforderlich : Enthebungsgrund → Wertung
  | .litB => .offen
  | _ => .ja

/-- Der Inhalt der Entscheidung. -/
inductive Inhalt where
  /-- Enthebung vom Amt. -/
  | enthebung
  /-- Feststellung nach lit b (dass drei Einladungen unentschuldigt unbefolgt blieben). -/
  | feststellung
  deriving DecidableEq, Repr

/-- **§ 10 Abs 4 Satz 1 und 2:** Das Erkenntnis lautet auf Enthebung; im Fall lit b beschränkt sich der Gerichtshof auf die Feststellung, die einem Erkenntnis auf Enthebung gleichsteht.
@key p10/abs4/satz2 -/
def inhalt : Enthebungsgrund → Inhalt
  | .litB => .feststellung
  | _ => .enthebung

/-- Die Wirkung der Entscheidung: Beide Inhalte beenden das Amt (`feststellung` steht der Enthebung gleich). -/
def beendetAmt : Inhalt → Bool
  | .enthebung => true
  | .feststellung => true

/-! ## Sätze und Beispiele -/

/-- Ein Beispiel für eine Lage, in der nichts feststeht. -/
def lageOffen : Lage := ⟨.offen, 0, .offen, .offen, .offen, .offen⟩

/-- Gründe: jeder Grund für sich; ein feststehender Grund entscheidet gegen offene andere; lit b nur ab drei Einladungen. -/
theorem grund_beispiele :
    grundVorhanden .litA { lageOffen with umstandArt147Abs4 := .ja } = .ja ∧ grundVorhanden .litA lageOffen = .offen ∧
    grundVorhanden .litB { lageOffen with versaeumteEinladungen := 3, ohneGenuegendeEntschuldigung := .ja } = .ja ∧
    grundVorhanden .litB { lageOffen with versaeumteEinladungen := 2, ohneGenuegendeEntschuldigung := .ja } = .nein ∧
    grundVorhanden .litB { lageOffen with versaeumteEinladungen := 3, ohneGenuegendeEntschuldigung := .nein } = .nein ∧
    grundVorhanden .litB { lageOffen with versaeumteEinladungen := 3 } = .offen ∧ grundVorhanden .litB { lageOffen with versaeumteEinladungen := 2 } = .nein ∧
    grundVorhanden .litC { lageOffen with unwuerdig := .ja } = .ja ∧ grundVorhanden .litC { lageOffen with geheimhaltungGroeblichVerletzt := .ja } = .ja ∧
    grundVorhanden .litC { lageOffen with unwuerdig := .nein, geheimhaltungGroeblichVerletzt := .nein } = .nein ∧
    grundVorhanden .litD { lageOffen with untauglichDurchGebrechen := .ja } = .ja ∧
    enthebungsgrundVorhanden { lageOffen with untauglichDurchGebrechen := .ja } = .ja ∧ enthebungsgrundVorhanden lageOffen = .offen ∧
    enthebungsgrundVorhanden ⟨.nein, 0, .nein, .nein, .nein, .nein⟩ = .nein := by decide

/-- Lit b stimmt mit Art 147 Abs 7 B-VG (nach Anhörung) überein. -/
theorem litB_wie_art147 (l : Lage) :
    grundVorhanden .litB l = feststellungVerlust l.versaeumteEinladungen l.ohneGenuegendeEntschuldigung true := by
  unfold grundVorhanden feststellungVerlust
  generalize l.ohneGenuegendeEntschuldigung = e
  generalize decide (3 ≤ l.versaeumteEinladungen) = b
  cases e <;> cases b <;> rfl

/-- Einleitung: alle vier Schritte nötig (lit a bis c), je einer fehlend nein; lit d verweist (offen). -/
theorem einleitung_beispiele :
    einleitungZulaessig .litA true true true true = .ja ∧ einleitungZulaessig .litB true true true true = .ja ∧ einleitungZulaessig .litC true true true true = .ja ∧
    einleitungZulaessig .litA false true true true = .nein ∧ einleitungZulaessig .litA true false true true = .nein ∧
    einleitungZulaessig .litC true true false true = .nein ∧ einleitungZulaessig .litC true true true false = .nein ∧
    einleitungZulaessig .litD true true true true = .offen ∧ einleitungZulaessig .litD false false false false = .offen := by decide

/-- Vorläufige Enthebung: nur nach Einleitung und nichtöffentlich. -/
theorem vorlaeufig_beispiele :
    vorlaeufigeEnthebungMoeglich true true = true ∧ vorlaeufigeEnthebungMoeglich true false = false ∧ vorlaeufigeEnthebungMoeglich false true = false ∧
    vorlaeufigeEnthebungMoeglich false false = false := by decide

/-- Zwei Drittel: von 14 zehn (neun nicht), von 13 neun (acht nicht), von 3 zwei, von 12 acht; null Mitglieder: null Stimmen genügen. -/
theorem zweidrittel_beispiele :
    zweidrittel 14 10 = true ∧ zweidrittel 14 9 = false ∧ zweidrittel 13 9 = true ∧ zweidrittel 13 8 = false ∧ zweidrittel 3 2 = true ∧ zweidrittel 3 1 = false ∧
    zweidrittel 12 8 = true ∧ zweidrittel 12 7 = false ∧ zweidrittel 0 0 = true := by decide

/-- Neun Stimmen bei vierzehn Mitgliedern und dreizehn Mitwirkenden: die Lesarten gehen auseinander (offen); zehn Stimmen genügen in beiden; acht in keiner. -/
theorem mehrheit_lesarten :
    mehrheitErreicht 14 13 9 = .offen ∧ mehrheitErreicht 14 13 10 = .ja ∧ mehrheitErreicht 14 13 8 = .nein ∧ mehrheitErreicht 14 14 9 = .nein ∧
    mehrheitErreicht 14 14 10 = .ja ∧ mehrheitErreicht 14 12 8 = .offen := by decide

/-- Die Lesart mit allen Mitgliedern verlangt nie weniger Stimmen als die mit weniger Mitwirkenden (bei höchstens vierzehn Mitwirkenden). -/
theorem lesart_alle_strenger (m w s : Nat) (h : w ≤ m) (hs : mehrheitAllerMitglieder m s = true) : mehrheitMitwirkender w s = true := by
  unfold mehrheitAllerMitglieder mehrheitMitwirkender zweidrittel at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Die vierzehn Mitglieder nach § 1 Abs 1 (Art 147 Abs 1 B-VG) sind die Bezugsgröße der ersten Lesart. -/
theorem mitglieder_vierzehn : mitgliederzahl sollStellen = 14 := by decide

/-- Mehrheitserfordernis je Grund. -/
theorem mehrheitErforderlich_beispiele :
    mehrheitErforderlich .litA = .ja ∧ mehrheitErforderlich .litB = .offen ∧ mehrheitErforderlich .litC = .ja ∧ mehrheitErforderlich .litD = .ja := by decide

/-- Inhalt je Grund; die Feststellung wirkt wie die Enthebung. -/
theorem inhalt_beispiele :
    inhalt .litA = .enthebung ∧ inhalt .litB = .feststellung ∧ inhalt .litC = .enthebung ∧ inhalt .litD = .enthebung := by decide

/-- Die Feststellung nach lit b steht der Enthebung gleich: gleiche Wirkung. -/
theorem feststellung_wirkt_wie_enthebung : beendetAmt .feststellung = beendetAmt .enthebung := rfl

/-- Irgendein Grund: jeder der vier für sich genügt (ja), ohne Umstände offen, wenn nichts feststeht, und nein, wenn alle vier ausgeschlossen sind. -/
theorem enthebungsgrund_beispiele :
    enthebungsgrundVorhanden { lageOffen with umstandArt147Abs4 := .ja } = .ja ∧
    enthebungsgrundVorhanden { lageOffen with versaeumteEinladungen := 3, ohneGenuegendeEntschuldigung := .ja } = .ja ∧
    enthebungsgrundVorhanden { lageOffen with unwuerdig := .ja } = .ja ∧
    enthebungsgrundVorhanden { lageOffen with geheimhaltungGroeblichVerletzt := .ja } = .ja ∧
    enthebungsgrundVorhanden { lageOffen with untauglichDurchGebrechen := .ja } = .ja ∧
    enthebungsgrundVorhanden lageOffen = .offen ∧
    enthebungsgrundVorhanden ⟨.nein, 0, .nein, .nein, .nein, .nein⟩ = .nein := by decide

end AustrianLawLean.VfGG.Enthebung
