import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Verwaltungsübertretungen, Aufwandsersatz und Zufluss der Eingänge (§§ 71, 72, 73 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 6 § 71 (`NOR40053750`), Art. 6 § 72 (`NOR40013505`), Art. 6 § 73 (`NOR40013506`).

Zitate:
* **Art. 6 § 71 AlVG:**
  * Art 6 § 71 Abs 1: „Sofern die Tat weder den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, noch nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe von 200 Euro bis zu 2 000 Euro, im Wiederholungsfall von 400 Euro bis zu 4 000 Euro zu bestrafen, wer als Dienstgeber oder dessen Beauftragter die Ausstellung der im § 46 Abs. 4 vorgesehenen Bestätigungen grundlos verweigert, in diesen Bestätigungen wissentlich unwahre Angaben macht oder der ihm nach § 69 Abs. 2 obliegenden Auskunftspflicht nicht nachkommt.“
  * Art 6 § 71 Abs 2: „Sofern die Tat weder den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, noch nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe von 200 Euro bis zu 2 000 Euro, im Wiederholungsfall von 400 Euro bis zu 4 000 Euro zu bestrafen, wer vorsätzlich Leistungen der Arbeitslosenversicherung in Anspruch nimmt oder genießt, ohne dazu berechtigt zu sein, oder zu solchen Missbräuchen anstiftet oder Hilfe leistet.“
  * Art 6 § 71 Abs 3 Satz 1: „Sofern die Tat weder den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, noch nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe von 200 Euro bis zu 2 000 Euro, im Wiederholungsfall von 400 Euro bis zu 4 000 Euro zu bestrafen, wer vorsätzlich unwahre Angaben zur Erreichung eines besonderen Entgeltschutzes nach Teilzeitbeschäftigungen macht.“
  * Art 6 § 71 Abs 3 Satz 2: „Dies gilt jedoch nicht, wenn die unwahren Angaben im Rahmen eines Anspruchsverlustes gemäß § 10 Abs. 2 berücksichtigt wurden.“
* **Art. 6 § 72 AlVG:**
  * Art 6 § 72 Abs 1: „Beziehern von Leistungen der Arbeitslosenversicherung, die eine ihnen nach diesem Bundesgesetz obliegende Anzeige unterlassen oder unwahre Angaben machen, kann die regionale Geschäftsstelle des Arbeitsmarktservice, unbeschadet des § 71, einen pauschalierten Aufwandsersatz bis zu 200 Euro vorschreiben.“
  * Art 6 § 72 Abs 2: „Ein pauschalierter Aufwandsersatz gemäß Abs. 1 kann durch Abzug von einer nach diesem Bundesgesetz zu erbringenden Geldleistung eingebracht werden.“
* **Art. 6 § 73 AlVG:**
  * Art 6 § 73: „Die Eingänge aus den gemäß § 71 verhängten Geldstrafen und den gemäß § 72 vorgeschriebenen pauschalierten Aufwandsersätzen fließen dem Arbeitsmarktservice zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §71“, „AlVG §72“ und „AlVG §73“, jeweils mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: unter
dieser Norm ist im RIS (Justiz) nichts verzeichnet). VwGH, Abfrage „AlVG 1977 §71“ (2 Treffer), „§72“ und „§73“ (je 0 Treffer), beide Treffer gelesen:
* VwGH 95/08/0172 (ECLI:AT:VWGH:1995:1995080172.X03), ebenso 95/08/0284 (ECLI:AT:VWGH:1998:1995080284.X01): § 32a Abs 2 AlVG habe Strafcharakter und sei daher »in zeitlicher Hinsicht nur auf Sachverhalte anzuwenden, die sich nach Inkrafttreten dieser Bestimmungen ereignet haben«; der Rechtssatz nennt § 71 Abs 2 AlVG nur als Gegensatz (»daß es sich nicht um Verwaltungsstrafrecht im formellen Sinne handelt (vgl hingegen § 71 Abs 2 AlVG)«), also als Verwaltungsstrafrecht im formellen Sinn. Das Modell folgt dem für § 71 in der Stichtagsregel (`AustrianLawLean.AlVG.Inkrafttreten79`, § 79 Abs 63 und Abs 78: Anwendung auf Sachverhalte nach dem Stichtag).
Der VfGH wurde nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **„Wiederholungsfall“ (Abs 1 bis 3):** Der Satz sagt nicht, ob eine rechtskräftige frühere Bestrafung vorliegen muss. Das Modell nimmt den Wiederholungsfall als Tatsache der Eingabe (`strafrahmen`).
* **Vorsatz bei Anstiftung und Hilfeleistung (Abs 2):** „Vorsätzlich“ steht beim Inanspruchnehmen; ob es auch für die Anstiftung oder die Hilfe zu „solchen Missbräuchen“ gilt, sagt der Satz nicht. Das Modell verlangt für die Beteiligung ebenfalls den Vorsatz.
* **„Grundlos“ (Abs 1):** Ob die Verweigerung der Bestätigung grundlos ist, ist ein unbestimmter Rechtsbegriff; das Modell führt ihn als Wertung (`uebertretung`).
* **Wer gilt als „Dienstgeber oder dessen Beauftragter“ (Abs 1):** Das Modell nimmt die Rolle als Tatsache der Eingabe.
* **„Unbeschadet des § 71“ (§ 72 Abs 1):** Der Aufwandsersatz hängt von keiner Strafe nach § 71 ab und schließt sie nicht aus; das Modell kennt deshalb keine Eingabe dazu (`aufwandsersatzMoeglich`).
* **Obergrenze beim Abzug (§ 72 Abs 2):** Der Abzug kann nur so weit gehen, wie eine Geldleistung zu erbringen ist; für den Rest sagt § 72 nichts (`abzug`).

## Befunde

* **Übertretung (`uebertretung_beispiele`, `subsidiaer_beispiele`):** Subsidiär gegenüber gerichtlicher Strafbarkeit und strengeren Verwaltungsstrafen; Dienstgeber bei Verweigerung der Bestätigung, bei wissentlich unwahren Angaben und bei Verletzung der Auskunftspflicht; vorsätzliche Inanspruchnahme oder Beteiligung; vorsätzliche unwahre Angaben zum Entgeltschutz, außer bei Berücksichtigung im Anspruchsverlust nach § 10 Abs 2.
* **Strafrahmen (`strafrahmen_grenzen`):** 200 bis 2 000 Euro, bei Wiederholung 400 bis 4 000 Euro, Grenzen beidseitig.
* **Aufwandsersatz (`aufwandsersatz_grenzen`, `abzug_beispiele`):** Bis 200 Euro bei unterlassener Anzeige oder unwahren Angaben eines Beziehers; Abzug nur bis zur Höhe der Geldleistung.
* **Zufluss (`zufluss_beispiele`):** Geldstrafen nach § 71 und Aufwandsersätze nach § 72 fließen dem Arbeitsmarktservice zu; für andere Eingänge sagt § 73 nichts.

**Annahmen:** (1) Beträge in Cent. (2) Vorsatz, Wissentlichkeit, Rolle, Wiederholung, gerichtliche Strafbarkeit und strengere Verwaltungsstrafe sind Tatsachen der Eingabe, „grundlos“ ist eine Wertung ohne Voreinstellung. (3) Die Entscheidung über die Strafhöhe im Rahmen ist nicht Gegenstand (nur die Grenzen). (4) § 72 Abs 1 sagt „kann“ (Ermessen): das Modell prüft nur, ob der Aufwandsersatz zulässig ist, nicht, ob er vorgeschrieben wird.

## Mutationstest

`tools/mutiere.py`, 36 Mutanten, 34 gültig, 33 getötet, 1 überlebt, 2 ungültig. Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer. Der Überlebende ist äquivalent: `uebertretung` (Argumente von `Wertung.und` vertauscht; `Wertung.und` ist kommutativ).

## Nicht modelliert

* Die Zuständigkeit der Bezirksverwaltungsbehörde als Strafbehörde und das Verfahren nach dem VStG; die Bemessung der Strafe innerhalb des Rahmens; die Bestätigung nach § 46 Abs 4 und die Auskunftspflicht nach § 69 Abs 2 im Einzelnen (siehe `AustrianLawLean.AlVG.Sonderregeln67bis70`); der Anspruchsverlust nach § 10 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71 bis 73 AlVG (Verwaltungsübertretungen, Strafrahmen, Aufwandsersatz), VwGH 95/08/0172, 95/08/0284 | `uebertretung_beispiele`, `subsidiaer_beispiele`, `uebertretung_monoton`, `strafrahmen_grenzen`, `aufwandsersatz_grenzen`, `abzug_beispiele`

namespace AustrianLawLean.AlVG.Strafbestimmungen71

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## § 71: Verwaltungsübertretungen -/

/-- Die Tatbilder des § 71. -/
inductive Tat where
  /-- Abs 1: Der Dienstgeber oder sein Beauftragter verweigert die Ausstellung der Bestätigungen nach § 46 Abs 4 grundlos. -/
  | bestaetigungVerweigert
  /-- Abs 1: Der Dienstgeber oder sein Beauftragter macht in diesen Bestätigungen wissentlich unwahre Angaben. -/
  | bestaetigungUnwahr
  /-- Abs 1: Der Dienstgeber oder sein Beauftragter kommt der Auskunftspflicht nach § 69 Abs 2 nicht nach. -/
  | auskunftVerweigert
  /-- Abs 2: Jemand nimmt vorsätzlich Leistungen der Arbeitslosenversicherung in Anspruch, ohne dazu berechtigt zu sein. -/
  | leistungMissbraucht
  /-- Abs 2: Jemand stiftet zu solchen Missbräuchen an oder leistet Hilfe. -/
  | beteiligungMissbrauch
  /-- Abs 3: Jemand macht vorsätzlich unwahre Angaben zur Erreichung eines besonderen Entgeltschutzes nach Teilzeitbeschäftigungen. -/
  | entgeltschutzUnwahr
  deriving DecidableEq, Repr

/-- Der Sachverhalt, soweit § 71 an ihn anknüpft. -/
structure Sachverhalt where
  /-- Das Tatbild. -/
  tat : Tat
  /-- Der Täter ist Dienstgeber oder dessen Beauftragter. -/
  dienstgeberOderBeauftragter : Bool
  /-- Die Tat ist vorsätzlich (bei Abs 1 bestätigung unwahr: wissentlich) begangen. -/
  vorsatz : Bool
  /-- Die Verweigerung der Bestätigung ist grundlos (Wertung, nur bei der Verweigerung von Belang). -/
  grundlos : Wertung
  /-- Die unwahren Angaben wurden im Rahmen eines Anspruchsverlustes nach § 10 Abs 2 berücksichtigt (Abs 3 Satz 2). -/
  anspruchsverlustBeruecksichtigt : Bool
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung. -/
  gerichtlichStrafbar : Bool
  /-- Die Tat ist nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht. -/
  strengereVerwaltungsstrafe : Bool
  deriving Repr

/-- § 71 Abs 1 bis 3 AlVG: Ob eine Verwaltungsübertretung nach § 71 vorliegt. Sie liegt nicht vor, wenn die Tat gerichtlich strafbar oder nach anderen
    Verwaltungsstrafbestimmungen strenger bedroht ist (Subsidiarität, feststehend, auch bei offenen Wertungen). Sonst: Verweigerung der Bestätigung: Dienstgeber
    und grundlos; unwahre Angaben in der Bestätigung: Dienstgeber und wissentlich; Auskunftspflicht: Dienstgeber; Missbrauch und Beteiligung: Vorsatz;
    Entgeltschutz: Vorsatz und nicht im Anspruchsverlust berücksichtigt. `ja`: Übertretung; `nein`: keine; `offen`: von „grundlos“ abhängig.
    @key art6p71/abs1
    @key art6p71/abs2
    @key art6p71/abs3/satz1
    @key art6p71/abs3/satz2 -/
def uebertretung (s : Sachverhalt) : Wertung :=
  if s.gerichtlichStrafbar || s.strengereVerwaltungsstrafe then .nein
  else match s.tat with
    | .bestaetigungVerweigert => Wertung.und (Wertung.ofBool s.dienstgeberOderBeauftragter) s.grundlos
    | .bestaetigungUnwahr => Wertung.ofBool (s.dienstgeberOderBeauftragter && s.vorsatz)
    | .auskunftVerweigert => Wertung.ofBool s.dienstgeberOderBeauftragter
    | .leistungMissbraucht => Wertung.ofBool s.vorsatz
    | .beteiligungMissbrauch => Wertung.ofBool s.vorsatz
    | .entgeltschutzUnwahr => Wertung.ofBool (s.vorsatz && !s.anspruchsverlustBeruecksichtigt)

/-- Ein Beispielsachverhalt für die Sätze: Dienstgeber, vorsätzlich, grundlos, nicht im Anspruchsverlust berücksichtigt, nicht anderweitig strafbar. -/
def beispiel (t : Tat) : Sachverhalt := ⟨t, true, true, .ja, false, false, false⟩

/-- **Satz (Beispiele, alle Tatbilder und Ausgänge):** Jedes Tatbild ist im Beispiel eine Übertretung; fehlt die Rolle des Dienstgebers (Abs 1), der Vorsatz
    (Abs 2, 3) oder ist die Verweigerung nicht grundlos, liegt keine vor; bei offenem „grundlos“ bleibt es offen. -/
theorem uebertretung_beispiele :
    uebertretung (beispiel .bestaetigungVerweigert) = .ja ∧ uebertretung (beispiel .bestaetigungUnwahr) = .ja ∧
    uebertretung (beispiel .auskunftVerweigert) = .ja ∧ uebertretung (beispiel .leistungMissbraucht) = .ja ∧
    uebertretung (beispiel .beteiligungMissbrauch) = .ja ∧ uebertretung (beispiel .entgeltschutzUnwahr) = .ja ∧
    uebertretung { beispiel .bestaetigungVerweigert with dienstgeberOderBeauftragter := false } = .nein ∧
    uebertretung { beispiel .bestaetigungVerweigert with grundlos := .nein } = .nein ∧
    uebertretung { beispiel .bestaetigungVerweigert with grundlos := .offen } = .offen ∧
    uebertretung { beispiel .bestaetigungUnwahr with vorsatz := false } = .nein ∧
    uebertretung { beispiel .bestaetigungUnwahr with dienstgeberOderBeauftragter := false } = .nein ∧
    uebertretung { beispiel .auskunftVerweigert with dienstgeberOderBeauftragter := false } = .nein ∧
    uebertretung { beispiel .leistungMissbraucht with vorsatz := false } = .nein ∧
    uebertretung { beispiel .beteiligungMissbrauch with vorsatz := false } = .nein ∧
    uebertretung { beispiel .entgeltschutzUnwahr with vorsatz := false } = .nein ∧
    uebertretung { beispiel .entgeltschutzUnwahr with anspruchsverlustBeruecksichtigt := true } = .nein := by
  decide

/-- **Satz (Subsidiarität, feststehend schlägt offen):** Ist die Tat gerichtlich strafbar oder strenger bedroht, liegt keine Übertretung nach § 71 vor,
    auch wenn „grundlos“ offen ist. -/
theorem subsidiaer_beispiele :
    uebertretung { beispiel .leistungMissbraucht with gerichtlichStrafbar := true } = .nein ∧
    uebertretung { beispiel .leistungMissbraucht with strengereVerwaltungsstrafe := true } = .nein ∧
    uebertretung { beispiel .bestaetigungVerweigert with grundlos := .offen, gerichtlichStrafbar := true } = .nein ∧
    uebertretung { beispiel .bestaetigungVerweigert with grundlos := .offen, strengereVerwaltungsstrafe := true } = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Wertung „grundlos“, verfeinert sich das Ergebnis. -/
theorem uebertretung_monoton (s : Sachverhalt) : Monoton (fun w : Wertung => uebertretung { s with grundlos := w }) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show uebertretung { s with grundlos := a } = .offen ∨ uebertretung { s with grundlos := a } = uebertretung { s with grundlos := a' }
  rcases h' with rfl | rfl
  · rcases s with ⟨t, d, v, g, b, ge, st⟩
    cases t <;> cases d <;> cases v <;> cases b <;> cases ge <;> cases st <;> cases a' <;> simp [uebertretung, Wertung.und, Wertung.ofBool]
  · exact Or.inr rfl

/-- Der Strafrahmen in Cent (Untergrenze, Obergrenze): 200 bis 2 000 Euro, im Wiederholungsfall 400 bis 4 000 Euro.
    @key art6p71/abs1
    @key art6p71/abs2
    @key art6p71/abs3/satz1 -/
def strafrahmen (wiederholung : Bool) : Nat × Nat :=
  if wiederholung then (40000, 400000) else (20000, 200000)

/-- Eine Geldstrafe liegt im Strafrahmen (beide Grenzen gehören dazu). -/
def imRahmen (wiederholung : Bool) (betrag : Nat) : Bool :=
  decide ((strafrahmen wiederholung).1 ≤ betrag) && decide (betrag ≤ (strafrahmen wiederholung).2)

/-- **Satz (Grenzfälle beidseitig):** 199,99 Euro zu wenig, 200 Euro und 2 000 Euro im Rahmen, 2 000,01 Euro zu viel; bei Wiederholung 399,99 zu wenig, 400 und
    4 000 Euro im Rahmen, 4 000,01 zu viel. -/
theorem strafrahmen_grenzen :
    imRahmen false 19999 = false ∧ imRahmen false 20000 = true ∧ imRahmen false 200000 = true ∧ imRahmen false 200001 = false ∧
    imRahmen true 39999 = false ∧ imRahmen true 40000 = true ∧ imRahmen true 400000 = true ∧ imRahmen true 400001 = false := by
  decide

/-! ## § 72: Pauschalierter Aufwandsersatz -/

/-- § 72 Abs 1 AlVG: Beziehern von Leistungen der Arbeitslosenversicherung, die eine ihnen obliegende Anzeige unterlassen oder unwahre Angaben machen, kann die
    regionale Geschäftsstelle unbeschadet des § 71 einen pauschalierten Aufwandsersatz bis zu 200 Euro vorschreiben. Zulässig, wenn die Person Bezieher ist,
    die Anzeige unterlassen oder unwahre Angaben gemacht hat und der Betrag 200 Euro nicht übersteigt.
    @key art6p72/abs1 -/
def aufwandsersatzMoeglich (bezieher anzeigeUnterlassen unwahreAngaben : Bool) (betrag : Nat) : Bool :=
  bezieher && (anzeigeUnterlassen || unwahreAngaben) && decide (betrag ≤ 20000)

/-- **Satz (Grenzfälle beidseitig):** 200 Euro sind zulässig, 200,01 Euro nicht; ohne Bezug der Leistung oder ohne Anzeigeverstoß und ohne unwahre Angaben nicht;
    schon eines der beiden Merkmale genügt. -/
theorem aufwandsersatz_grenzen :
    aufwandsersatzMoeglich true true false 20000 = true ∧ aufwandsersatzMoeglich true false true 20000 = true ∧
    aufwandsersatzMoeglich true true true 20001 = false ∧ aufwandsersatzMoeglich false true true 5000 = false ∧
    aufwandsersatzMoeglich true false false 5000 = false := by
  decide

/-- § 72 Abs 2 AlVG: Der Aufwandsersatz kann durch Abzug von einer nach diesem Bundesgesetz zu erbringenden Geldleistung eingebracht werden. Der durch Abzug
    einbringbare Betrag: der Aufwandsersatz, höchstens die Geldleistung; den Rest regelt Abs 2 nicht.
    @key art6p72/abs2 -/
def abzug (aufwandsersatz geldleistung : Nat) : Nat := min aufwandsersatz geldleistung

/-- **Satz (Beispiele, beidseitig):** Bei einer Geldleistung über dem Ersatz der ganze Ersatz; bei einer kleineren Geldleistung nur diese. -/
theorem abzug_beispiele :
    abzug 15000 40000 = 15000 ∧ abzug 15000 8000 = 8000 ∧ abzug 15000 15000 = 15000 := by
  decide

/-! ## § 73: Zufluss der Eingänge -/

/-- Eine Einnahme, soweit § 73 sie unterscheidet. -/
inductive Eingang where
  /-- Eine nach § 71 verhängte Geldstrafe. -/
  | geldstrafe71
  /-- Ein nach § 72 vorgeschriebener pauschalierter Aufwandsersatz. -/
  | aufwandsersatz72
  /-- Jede andere Einnahme. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Empfänger der Einnahme. -/
inductive Empfaenger where
  /-- Das Arbeitsmarktservice. -/
  | arbeitsmarktservice
  deriving DecidableEq, Repr

/-- § 73 AlVG: Die Eingänge aus den nach § 71 verhängten Geldstrafen und den nach § 72 vorgeschriebenen pauschalierten Aufwandsersätzen fließen dem
    Arbeitsmarktservice zu; für andere Einnahmen sagt § 73 nichts (`none`).
    @key art6p73/t1 -/
def empfaenger : Eingang → Option Empfaenger
  | .geldstrafe71 => some .arbeitsmarktservice
  | .aufwandsersatz72 => some .arbeitsmarktservice
  | .sonstiger => none

/-- **Satz (Beispiele, beidseitig):** Geldstrafen und Aufwandsersätze fließen dem Arbeitsmarktservice zu; bei anderen Einnahmen ist nichts bestimmt. -/
theorem zufluss_beispiele :
    empfaenger .geldstrafe71 = some .arbeitsmarktservice ∧ empfaenger .aufwandsersatz72 = some .arbeitsmarktservice ∧
    empfaenger .sonstiger = none := by
  decide

end AustrianLawLean.AlVG.Strafbestimmungen71
