import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VfGG.Amtspflichten

/-!
# Ablehnung und Ausschluss von Mitgliedern des Verfassungsgerichtshofes (§ 12 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 12 (`NOR40166286`).

Das Modul erfasst, wann ein Mitglied (Ersatzmitglied) von der Ausübung seines Amtes ausgeschlossen ist: die allgemeinen Gründe (Abs 2: Richterausschluss nach § 20 JN oder den
verwiesenen Prozessgesetzen, Mitwirkung im vorangegangenen Verfahren, sonstige wichtige Gründe), die besonderen Gründe bei der Wahlanfechtung (Abs 3), bei der Prüfung von
Verordnungen, Wiederverlautbarungen, Gesetzen und Staatsverträgen (Abs 4) und nach der Art des Antrags (Abs 5). Eine Ablehnung ist nicht zulässig (Abs 1); über das Vorliegen eines
Ausschließungsgrundes entscheidet der Gerichtshof selbst in nichtöffentlicher Sitzung (Abs 6). Die Gründe, die der Text nur durch Wertung fasst (Richterausschluss, Zweifel an der
Unbefangenheit), sind **Wertungen** mit offenem Ausgang; ein feststehender Grund entscheidet gegen offene andere (feststehend schlägt offen). Die Wertung `JN § 20` beurteilt das Modell nicht
selbst (das ist Sache der Jurisdiktionsnorm).

Zitate:
* **§ 12 VfGG:**
  * § 12 Abs 1: „Die Ablehnung eines Mitgliedes (Ersatzmitgliedes) in einer vor dem Verfassungsgerichtshof zur Verhandlung gelangenden Angelegenheit ist nicht zulässig.“
  * § 12 Abs 2 Satz 1: „Mitglieder (Ersatzmitglieder) des Verfassungsgerichtshofes sind von der Ausübung ihres Amtes ausgeschlossen:“
  * § 12 Abs 2 Z 1: „in den Fällen, in denen ein Richter gemäß § 20 der Jurisdiktionsnorm – JN, RGBl. Nr. 111/1895, oder nach den in diesem Gesetz verwiesenen Prozessgesetzen ausgeschlossen wäre;“
  * § 12 Abs 2 Z 2: „wenn sie in einem dem Verfahren vor dem Verfassungsgerichtshof vorangegangenen Gerichts- oder Verwaltungsverfahren mitgewirkt haben;“
  * § 12 Abs 2 Z 3: „wenn sonstige wichtige Gründe vorliegen, die geeignet sind, in ihre volle Unbefangenheit Zweifel zu setzen.“
  * § 12 Abs 3: „Von der Verhandlung und Entscheidung über eine Wahlanfechtung sind die Mitglieder (Ersatzmitglieder) ausgeschlossen, die in der Sache an der Entscheidung einer Wahlbehörde teilgenommen haben.“
  * § 12 Abs 4 Satz 1: „Bei Prüfung der Gesetzmäßigkeit von Verordnungen oder Kundmachungen über die Wiederverlautbarung eines Gesetzes (Staatsvertrages) sind die Mitglieder (Ersatzmitglieder) ausgeschlossen, die im Zeitpunkt der Erlassung der Verordnung oder Kundmachung der Bundesregierung oder der jeweiligen Landesregierung angehört haben.“
  * § 12 Abs 4 Satz 2: „Bei Prüfung der Verfassungsmäßigkeit von Gesetzen sind die Mitglieder (Ersatzmitglieder) ausgeschlossen, die der gesetzgebenden Körperschaft, die das Gesetz beschlossen hat, im Zeitpunkt des Gesetzesbeschlusses angehört haben.“
  * § 12 Abs 4 Satz 3: „Ebenso sind bei Prüfung der Verfassungsmäßigkeit von Bundesgesetzen auch die Mitglieder (Ersatzmitglieder) ausgeschlossen, die dem Bundesrat im Zeitpunkt der Abstimmung über den Gesetzesbeschluss des Nationalrates angehört haben.“
  * § 12 Abs 4 Satz 4: „Bei Prüfung der Rechtmäßigkeit von Staatsverträgen sind die Bestimmungen des ersten Satzes, und, soweit es sich um politische, gesetzändernde oder gesetzesergänzende Staatsverträge oder Staatsverträge, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, handelt, auch die Bestimmungen des zweiten und dritten Satzes sinngemäß anzuwenden.“
  * § 12 Abs 5 Satz 1: „Bei Prüfung der Gesetzmäßigkeit von Verordnungen, der Gesetzmäßigkeit von Kundmachungen über die Wiederverlautbarung eines Gesetzes (Staatsvertrages), der Verfassungsmäßigkeit von Gesetzen oder der Rechtmäßigkeit von Staatsverträgen sind ausgeschlossen:“
  * § 12 Abs 5 Z 1: „wenn die Prüfung auf Antrag eines Gerichtes durchzuführen ist, die Mitglieder (Ersatzmitglieder), die dem antragstellenden Gericht angehören;“
  * § 12 Abs 5 Z 2: „wenn die Prüfung auf Antrag einer Person durchzuführen ist, die als Partei einer von einem ordentlichen Gericht in erster Instanz entschiedenen Rechtssache in ihren Rechten verletzt zu sein behauptet, die Mitglieder (Ersatzmitglieder), die dem ordentlichen Gericht angehören, das die Rechtssache in erster Instanz entschieden hat oder das über das gegen die Entscheidung erhobene Rechtsmittel zu entscheiden hat.“
  * § 12 Abs 6: „Ob ein Ausschließungsgrund vorliegt, entscheidet der Verfassungsgerichtshof selbst, und zwar in nichtöffentlicher Sitzung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer): § 12 VfGG ohne Treffer. Das heißt nur, dass unter der Norm „VfGG §12“ im RIS
(Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat keinen Treffer; die Rechtsprechung des VfGH und des VwGH wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* **Abs 4 Satz 4 und der Staatsvertrag:** Satz 1 (Mitgliedschaft in der Regierung bei Erlassung) gilt „sinngemäß“ für Staatsverträge; was bei einem Staatsvertrag der „Zeitpunkt der Erlassung“ ist
  (Abschluss, Genehmigung oder Kundmachung), sagt der Text nicht. Das Modell nimmt eine Eingabe gehörte im maßgeblichen Zeitpunkt der Regierung an, ohne den Zeitpunkt zu bestimmen.
* **Abs 5 und die Antragsteller:** Die Z 1 und 2 betreffen Anträge eines Gerichts und einer Person, die Partei einer vom ordentlichen Gericht entschiedenen Rechtssache ist. Für Anträge anderer
  Antragsteller (etwa von Landesregierungen) nennt Abs 5 keinen Grund; das ist kein Ausspruch, dass keiner besteht, nur dass Abs 5 nicht greift (`andere`).
* **Die Gründe des Abs 2 Z 3 („sonstige wichtige Gründe“)** sind eine reine Wertung; das Modell kann sie nur als Eingabe führen.

## Befunde

* **Ablehnung nie, Ausschluss von Amts wegen (`ablehnungZulaessig`, `ausgeschlossen`):** Eine Partei kann ein Mitglied nicht ablehnen; der Ausschluss richtet sich allein nach den Gründen des § 12.
* **Die Gründe hängen an der Verfahrensart (`ausgeschlossen`):** Verordnung und Wiederverlautbarung: Regierungsmitgliedschaft; Gesetz: Mitgliedschaft in der beschließenden Körperschaft,
  beim Bundesgesetz auch im Bundesrat; Staatsvertrag: wie bei Verordnungen, bei qualifizierten Verträgen auch wie beim Gesetz; Wahlanfechtung: Teilnahme an der Wahlbehörde.
* **Ein feststehender Grund beendet die Frage (`ausgeschlossen_ja_schlaegt_offen`):** Steht ein Ausschlussgrund fest, ist das Mitglied ausgeschlossen, auch wenn Zweifel an der Unbefangenheit offen bleiben;
  stehen alle Gründe als nein fest, ist es nicht ausgeschlossen; sonst offen.
* **Die Gründe nach Abs 4 gelten nicht für jedes Verfahren (`regierung_nur_bei_verordnungen`):** Bei einer Beschwerde (Verfahren `sonstiges`) greifen nur die Gründe des Abs 2.
* **Der Antrag eines Gerichts schließt dessen Mitglieder aus (Abs 5 Z 1), der Antrag einer Partei die Mitglieder des erst- oder rechtsmittelentscheidenden ordentlichen Gerichts (Z 2),** aber nur bei der Prüfung von
  Verordnungen, Wiederverlautbarungen, Gesetzen und Staatsverträgen.

**Annahmen:**

* Die Tatsachen („gehörte der Regierung an“) liefert der Aufrufer für den jeweils maßgeblichen Zeitpunkt.
* Für ein Gesetz bedeutet „der gesetzgebenden Körperschaft, die das Gesetz beschlossen hat“ den Nationalrat beim Bundesgesetz und den Landtag beim Landesgesetz; der Aufrufer gibt die Zugehörigkeit zur beschließenden Körperschaft ein.

## Mutationstest

`tools/mutiere.py`: 32 Mutanten, 29 gültig, 28 getötet, 1 überlebt, 3 ungültig. Der Überlebende vertauscht die Argumente von `Wertung.oder` in `ausgeschlossen` (gleichwertig). `abs6_nichtoeffentlich` hat keinen brechenden Mutanten (Satz über eine Konstante). `entscheidetUeberAusschluss` hat keinen gültigen Mutanten (die Definition besteht aus einer einzigen Konstruktoranwendung).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 VfGG (Ausschluss und Ablehnung von Mitgliedern) | `keine_ablehnung`, `ausgeschlossen_ja_schlaegt_offen`, `abs5_beispiele`

namespace AustrianLawLean.VfGG.Ausschluss

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VfGG.Amtspflichten (Sitzung)

/-- Die Art des Verfahrens, in dem das Mitglied mitwirken soll. -/
inductive Verfahren where
  /-- Prüfung der Gesetzmäßigkeit einer Verordnung. -/
  | verordnung
  /-- Prüfung der Gesetzmäßigkeit einer Kundmachung über die Wiederverlautbarung eines Gesetzes (Staatsvertrages). -/
  | wiederverlautbarung
  /-- Prüfung der Verfassungsmäßigkeit eines Gesetzes (`bundesgesetz`: Bundesgesetz, sonst Landesgesetz). -/
  | gesetz (bundesgesetz : Bool)
  /-- Prüfung der Rechtmäßigkeit eines Staatsvertrages (`qualifiziert`: politisch, gesetzändernd, gesetzesergänzend oder Änderung der vertraglichen Grundlagen der Union). -/
  | staatsvertrag (qualifiziert : Bool)
  /-- Wahlanfechtung. -/
  | wahlanfechtung
  /-- Jedes andere Verfahren. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt (für Abs 5). -/
inductive Antragsteller where
  /-- Ein Gericht. -/
  | gericht
  /-- Eine Person, die Partei einer vom ordentlichen Gericht in erster Instanz entschiedenen Rechtssache ist und sich in ihren Rechten verletzt behauptet. -/
  | partei
  /-- Ein anderer Antragsteller. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen zur Person des Mitgliedes (alle Pflichtfelder). -/
structure Lage where
  /-- Gehörte im maßgeblichen Zeitpunkt der Bundes- oder der jeweiligen Landesregierung an. -/
  gehoerteRegierungAn : Bool
  /-- Gehörte im Zeitpunkt des Gesetzesbeschlusses der beschließenden gesetzgebenden Körperschaft an. -/
  gehoerteBeschliessenderKoerperschaftAn : Bool
  /-- Gehörte im Zeitpunkt der Abstimmung über den Gesetzesbeschluss des Nationalrates dem Bundesrat an. -/
  gehoerteBundesratAn : Bool
  /-- Gehört dem antragstellenden Gericht an. -/
  gehoertAntragstellendemGerichtAn : Bool
  /-- Gehört dem Gericht an, das die Rechtssache in erster Instanz entschieden hat oder über das Rechtsmittel zu entscheiden hat. -/
  gehoertErstOderRechtsmittelGerichtAn : Bool
  /-- Hat in der Sache an der Entscheidung einer Wahlbehörde teilgenommen. -/
  nahmAnWahlbehoerdeTeil : Bool
  /-- Hat in einem vorangegangenen Gerichts- oder Verwaltungsverfahren mitgewirkt. -/
  wirkteVorherMit : Bool
  /-- Wäre nach § 20 JN oder den verwiesenen Prozessgesetzen als Richter ausgeschlossen (Wertung). -/
  richterAusgeschlossenNachJN : Wertung
  /-- Es liegen sonstige wichtige Gründe vor, die Zweifel an der vollen Unbefangenheit begründen (Wertung). -/
  sonstigeZweifelAnUnbefangenheit : Wertung
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1:** Die Ablehnung eines Mitgliedes (Ersatzmitgliedes) ist nicht zulässig.
@key p12/abs1 -/
def ablehnungZulaessig : Bool := false

/-- **§ 12 Abs 4:** Besondere Ausschlussgründe nach der Verfahrensart: Verordnungen und Wiederverlautbarungen: Zugehörigkeit zur Regierung (Satz 1); Gesetze: zur beschließenden Körperschaft (Satz 2), beim
Bundesgesetz auch zum Bundesrat (Satz 3); Staatsverträge: Satz 1, bei qualifizierten Verträgen auch Sätze 2 und 3 sinngemäß (Satz 4).
@key p12/abs4/satz1
@key p12/abs4/satz2
@key p12/abs4/satz3
@key p12/abs4/satz4 -/
def grundAbs4 (v : Verfahren) (l : Lage) : Bool :=
  match v with
  | .verordnung => l.gehoerteRegierungAn
  | .wiederverlautbarung => l.gehoerteRegierungAn
  | .gesetz bundesgesetz => l.gehoerteBeschliessenderKoerperschaftAn || (bundesgesetz && l.gehoerteBundesratAn)
  | .staatsvertrag qualifiziert =>
      l.gehoerteRegierungAn || (qualifiziert && (l.gehoerteBeschliessenderKoerperschaftAn || l.gehoerteBundesratAn))
  | .wahlanfechtung => false
  | .sonstiges => false

/-- **§ 12 Abs 5:** Bei der Prüfung von Verordnungen, Wiederverlautbarungen, Gesetzen und Staatsverträgen sind ausgeschlossen: bei Antrag eines Gerichts die Mitglieder des antragstellenden Gerichts (Z 1), bei Antrag
einer Partei die Mitglieder des erst- oder rechtsmittelentscheidenden ordentlichen Gerichts (Z 2).
@key p12/abs5/satz1
@key p12/abs5/z1
@key p12/abs5/z2 -/
def grundAbs5 (v : Verfahren) (a : Antragsteller) (l : Lage) : Bool :=
  match v with
  | .verordnung | .wiederverlautbarung | .gesetz _ | .staatsvertrag _ =>
    match a with
    | .gericht => l.gehoertAntragstellendemGerichtAn
    | .partei => l.gehoertErstOderRechtsmittelGerichtAn
    | .andere => false
  | .wahlanfechtung => false
  | .sonstiges => false

/-- **§ 12 Abs 3:** Von der Verhandlung und Entscheidung über eine Wahlanfechtung sind ausgeschlossen, die in der Sache an der Entscheidung einer Wahlbehörde teilgenommen haben.
@key p12/abs3 -/
def grundAbs3 (v : Verfahren) (l : Lage) : Bool :=
  match v with
  | .wahlanfechtung => l.nahmAnWahlbehoerdeTeil
  | _ => false

/-- **§ 12 Abs 2:** Ausgeschlossen sind Mitglieder (Ersatzmitglieder), die nach § 20 JN oder den verwiesenen Prozessgesetzen als Richter ausgeschlossen wären (Z 1, Wertung), die im vorangegangenen
Verfahren mitgewirkt haben (Z 2) oder bei denen sonstige wichtige Gründe Zweifel an der vollen Unbefangenheit begründen (Z 3, Wertung). Dazu die Gründe der Abs 3 bis 5: Ein feststehender Grund
entscheidet gegen offene andere.
@key p12/abs2/satz1
@key p12/abs2/z1
@key p12/abs2/z2
@key p12/abs2/z3 -/
def ausgeschlossen (v : Verfahren) (a : Antragsteller) (l : Lage) : Wertung :=
  Wertung.oder (Wertung.ofBool (l.wirkteVorherMit || grundAbs3 v l || grundAbs4 v l || grundAbs5 v a l))
    (Wertung.oder l.richterAusgeschlossenNachJN l.sonstigeZweifelAnUnbefangenheit)

/-- **§ 12 Abs 6:** Ob ein Ausschließungsgrund vorliegt, entscheidet der Verfassungsgerichtshof selbst, und zwar in nichtöffentlicher Sitzung.
@key p12/abs6 -/
def entscheidetUeberAusschluss : Sitzung := .nichtoeffentlich

/-! ## Sätze und Beispiele -/

/-- Eine Lage ohne jeden Grund: alles `false`, Wertungen `nein`. -/
def lageOhneGrund : Lage := ⟨false, false, false, false, false, false, false, .nein, .nein⟩

/-- Ablehnung nie zulässig. -/
theorem keine_ablehnung : ablehnungZulaessig = false := rfl

/-- Verordnungen und Wiederverlautbarungen: nur die Regierungsmitgliedschaft schließt aus; die Körperschaft und der Bundesrat sind dort ohne Bedeutung. -/
theorem regierung_nur_bei_verordnungen :
    grundAbs4 .verordnung { lageOhneGrund with gehoerteRegierungAn := true } = true ∧
    grundAbs4 .wiederverlautbarung { lageOhneGrund with gehoerteRegierungAn := true } = true ∧
    grundAbs4 .verordnung { lageOhneGrund with gehoerteBeschliessenderKoerperschaftAn := true, gehoerteBundesratAn := true } = false ∧
    grundAbs4 .wiederverlautbarung { lageOhneGrund with gehoerteBeschliessenderKoerperschaftAn := true } = false ∧
    grundAbs4 .sonstiges { lageOhneGrund with gehoerteRegierungAn := true, gehoerteBeschliessenderKoerperschaftAn := true, gehoerteBundesratAn := true } = false ∧
    grundAbs4 .wahlanfechtung { lageOhneGrund with gehoerteRegierungAn := true } = false := by decide

/-- Gesetze: die beschließende Körperschaft schließt aus; der Bundesrat nur bei Bundesgesetzen; die Regierung nicht. -/
theorem gesetze_beispiele :
    grundAbs4 (.gesetz true) { lageOhneGrund with gehoerteBeschliessenderKoerperschaftAn := true } = true ∧
    grundAbs4 (.gesetz false) { lageOhneGrund with gehoerteBeschliessenderKoerperschaftAn := true } = true ∧
    grundAbs4 (.gesetz true) { lageOhneGrund with gehoerteBundesratAn := true } = true ∧
    grundAbs4 (.gesetz false) { lageOhneGrund with gehoerteBundesratAn := true } = false ∧
    grundAbs4 (.gesetz true) { lageOhneGrund with gehoerteRegierungAn := true } = false := by decide

/-- Staatsverträge: die Regierung immer, die Körperschaft und der Bundesrat nur bei qualifizierten Verträgen. -/
theorem staatsvertrag_beispiele :
    grundAbs4 (.staatsvertrag false) { lageOhneGrund with gehoerteRegierungAn := true } = true ∧
    grundAbs4 (.staatsvertrag true) { lageOhneGrund with gehoerteRegierungAn := true } = true ∧
    grundAbs4 (.staatsvertrag false) { lageOhneGrund with gehoerteBeschliessenderKoerperschaftAn := true } = false ∧
    grundAbs4 (.staatsvertrag true) { lageOhneGrund with gehoerteBeschliessenderKoerperschaftAn := true } = true ∧
    grundAbs4 (.staatsvertrag false) { lageOhneGrund with gehoerteBundesratAn := true } = false ∧
    grundAbs4 (.staatsvertrag true) { lageOhneGrund with gehoerteBundesratAn := true } = true := by decide

/-- Abs 5: Gericht und Partei; andere Antragsteller und andere Verfahren nie. -/
theorem abs5_beispiele :
    grundAbs5 .verordnung .gericht { lageOhneGrund with gehoertAntragstellendemGerichtAn := true } = true ∧
    grundAbs5 .verordnung .gericht { lageOhneGrund with gehoertErstOderRechtsmittelGerichtAn := true } = false ∧
    grundAbs5 (.gesetz true) .partei { lageOhneGrund with gehoertErstOderRechtsmittelGerichtAn := true } = true ∧
    grundAbs5 (.gesetz true) .partei { lageOhneGrund with gehoertAntragstellendemGerichtAn := true } = false ∧
    grundAbs5 (.staatsvertrag true) .andere { lageOhneGrund with gehoertAntragstellendemGerichtAn := true, gehoertErstOderRechtsmittelGerichtAn := true } = false ∧
    grundAbs5 .wiederverlautbarung .gericht { lageOhneGrund with gehoertAntragstellendemGerichtAn := true } = true ∧
    grundAbs5 .wahlanfechtung .gericht { lageOhneGrund with gehoertAntragstellendemGerichtAn := true } = false ∧
    grundAbs5 .sonstiges .partei { lageOhneGrund with gehoertErstOderRechtsmittelGerichtAn := true } = false := by decide

/-- Wahlanfechtung: nur die Teilnahme an der Wahlbehörde. -/
theorem abs3_beispiele :
    grundAbs3 .wahlanfechtung { lageOhneGrund with nahmAnWahlbehoerdeTeil := true } = true ∧
    grundAbs3 .verordnung { lageOhneGrund with nahmAnWahlbehoerdeTeil := true } = false ∧
    grundAbs3 .wahlanfechtung lageOhneGrund = false := by decide

/-- Gesamtausgang: kein Grund nein; ein feststehender Grund ja; offene Gründe offen; ein feststehender Grund schlägt offene. -/
theorem ausgeschlossen_beispiele :
    ausgeschlossen .sonstiges .andere lageOhneGrund = .nein ∧
    ausgeschlossen .sonstiges .andere { lageOhneGrund with wirkteVorherMit := true } = .ja ∧
    ausgeschlossen .sonstiges .andere { lageOhneGrund with richterAusgeschlossenNachJN := .ja } = .ja ∧
    ausgeschlossen .sonstiges .andere { lageOhneGrund with sonstigeZweifelAnUnbefangenheit := .ja } = .ja ∧
    ausgeschlossen .sonstiges .andere { lageOhneGrund with sonstigeZweifelAnUnbefangenheit := .offen } = .offen ∧
    ausgeschlossen .sonstiges .andere { lageOhneGrund with richterAusgeschlossenNachJN := .offen, sonstigeZweifelAnUnbefangenheit := .nein } = .offen ∧
    ausgeschlossen .wahlanfechtung .andere { lageOhneGrund with nahmAnWahlbehoerdeTeil := true } = .ja ∧
    ausgeschlossen .verordnung .andere { lageOhneGrund with gehoerteRegierungAn := true } = .ja ∧
    ausgeschlossen .verordnung .gericht { lageOhneGrund with gehoertAntragstellendemGerichtAn := true } = .ja ∧
    ausgeschlossen .verordnung .partei { lageOhneGrund with gehoertErstOderRechtsmittelGerichtAn := true } = .ja ∧
    ausgeschlossen .sonstiges .partei { lageOhneGrund with gehoertErstOderRechtsmittelGerichtAn := true } = .nein := by decide

/-- Ein feststehender Ausschlussgrund schlägt offene Wertungen. -/
theorem ausgeschlossen_ja_schlaegt_offen (v : Verfahren) (a : Antragsteller) (l : Lage) (h : l.wirkteVorherMit = true) :
    ausgeschlossen v a l = .ja := by
  unfold ausgeschlossen
  simp [h, Wertung.oder, Wertung.ofBool]

/-- Der Ausschluss wird nichtöffentlich entschieden. -/
theorem abs6_nichtoeffentlich : entscheidetUeberAusschluss = .nichtoeffentlich := rfl

end AustrianLawLean.VfGG.Ausschluss
