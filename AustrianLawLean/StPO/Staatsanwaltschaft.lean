import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Staatsanwaltschaften, Oberstaatsanwaltschaft und Generalprokuratur (§§ 19 bis 22, 24 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 19 (`NOR40129914`), § 20 (`NOR40092915`), § 21 (`NOR40050480`), § 22 (`NOR40050481`), § 24 (`NOR40050483`). Die §§ 20a und 20b (WKStA) stehen in `StPO.Wirtschaftsstaatsanwaltschaft`, § 23 in `StPO.Wahrung`.

Das Modul rechnet, welche `Stelle` (`StPO.Verfahrensstellen`) welchen `Verfahrensschritt` vornehmen darf, mit den Ausgängen besteht, ausgeschlossen,
nicht geregelt und offen. Es ist die Zuständigkeitstabelle, an die ein Ablauf-Diagramm der StPO später anknüpfen kann.

Zitate:
* **§ 19 StPO:**
  * § 19 Abs 1 Satz 1: „Als Staatsanwaltschaften sind im Strafverfahren tätig:“
  * § 19 Abs 1 Z 1: „die Staatsanwaltschaften am Sitz der Landesgerichte,“
  * § 19 Abs 1 Z 2: „die Oberstaatsanwaltschaften am Sitz der Oberlandesgerichte“
  * § 19 Abs 1 Z 3: „die Zentrale Staatsanwaltschaft zur Verfolgung von Wirtschaftsstrafsachen und Korruption (Wirtschafts- und Korruptionsstaatsanwaltschaft – WKStA).“
  * § 19 Abs 2: „Die Staatsanwaltschaften üben ihre Tätigkeit als Organe der Rechtspflege durch Staatsanwälte aus.“
  * § 19 Abs 3: „Soweit dieses Gesetz im Einzelnen nichts anderes bestimmt, richten sich Organisation und Aufgaben der Staatsanwaltschaften nach den Vorschriften des Staatsanwaltschaftsgesetzes (StAG), BGBl. Nr. 164/1986.“
* **§ 20 StPO:**
  * § 20 Abs 1 Satz 1: „Die Staatsanwaltschaft leitet das Ermittlungsverfahren; ihr allein steht die Erhebung der öffentlichen Anklage zu.“
  * § 20 Abs 1 Satz 2: „Sie entscheidet, ob gegen eine bestimmte Person Anklage einzubringen, von der Verfolgung zurückzutreten oder das Verfahren einzustellen ist.“
  * § 20 Abs 2: „Ermittlungen, Anordnungen und andere Verfahrenshandlungen im Verfahren wegen Straftaten, für die im Hauptverfahren das Bezirksgericht zuständig wäre, sowie die Vertretung der Anklage vor den Bezirksgerichten können nach Maßgabe des Staatsanwaltschaftsgesetzes Bezirksanwälten übertragen werden, die unter Aufsicht und Leitung von Staatsanwälten stehen.“
  * § 20 Abs 3: „Die Staatsanwaltschaft ist auch für die Erledigung von Rechtshilfeersuchen in- und ausländischer Justizbehörden zuständig, soweit im Einzelnen nichts anderes bestimmt wird.“
* **§ 21 StPO:**
  * § 21 Abs 1: „Die Oberstaatsanwaltschaft wirkt an allen Strafverfahren vor dem Oberlandesgericht mit und beteiligt sich an allen Verhandlungen vor diesem.“
  * § 21 Abs 2 Satz 1: „Die Oberstaatsanwaltschaft führt die Aufsicht über die ihr unterstellten Staatsanwaltschaften und ist berechtigt, sich an jedem Verfahren in ihrem Zuständigkeitsbereich unmittelbar zu beteiligen.“
  * § 21 Abs 2 Satz 2: „Im Einzelfall kann sie die Aufgaben und Befugnisse einer Staatsanwaltschaft übernehmen.“
* **§ 22 StPO:**
  * § 22 Satz 1: „Die Generalprokuratur wirkt an allen Strafverfahren des Obersten Gerichtshofs mit.“
  * § 22 Satz 2: „Dabei schreitet sie nicht als Anklagebehörde ein; sie vertritt die Interessen des Staates in der Rechtspflege.“
* **§ 24 StPO:**
  * § 24 Satz 1: „Nimmt eine Staatsanwaltschaft bei einem Rechtsmittelgericht zu einem Rechtsmittel oder Rechtsbehelf Stellung, so hat das Gericht diese Stellungnahme dem gegnerischen Beteiligten zur Äußerung binnen einer angemessen festzusetzenden Frist zuzustellen.“
  * § 24 Satz 2: „Diese Zustellung kann unterbleiben, wenn die Staatsanwaltschaft lediglich zu Gunsten dieses Beteiligten Stellung nimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 19: 1, § 20: 5, § 21: 2, § 22: 3, § 24: 14 Treffer, davon 10 gelesen). Nicht abgefragt: VwGH und VfGH.
Rechtssätze zur früheren Fassung (vor dem Strafprozessreformgesetz 2008, Gerichtsorganisation, Abstimmung im Senat, Untersuchungsrichter) sind gelesen und nicht übernommen: zu § 19 RS0096215, zu § 20 RS0096669, RS0096670, RS0096671, zu § 21 RS0096191, RS0096194, zu § 22 RS0090789, RS0096191, RS0096197, zu § 24 RS0095298, RS0097055, RS0097061, RS0117254, RS0117255, RS0125102, RS0096250, RS0096225 und RS0096234; § 20 RL0000184 (Verfall, Landesgericht) betrifft § 20 StGB.

* **OGH RS0126851** (`ECLI:AT:OGH0002:2011:RS0126851`): »Die Staatsanwaltschaft leitet das Ermittlungsverfahren und ist demgemäß ab der Berichterstattung der Kriminalpolizei nach § 113 Abs 2 StPO in diesem Abschnitt des Strafprozesses ua für die Verwahrung sichergestellter Gegenstände verantwortlich. Durch die Einbringung der Anklage verliert sie diese verfahrensführende Rolle an das Gericht und wird zur bloßen Beteiligten.« Das Modell übernimmt das als Beschränkung auf das Ermittlungsverfahren (`befugnis20`).
* **OGH RS0130883** (`ECLI:AT:OGH0002:2016:RS0130883`): »Gemäß § 24 StPO steht dem gegnerischen Beteiligten nur eine (einzige) Äußerung zu einer Stellungnahme einer Staatsanwaltschaft bei einem Rechtsmittelgericht zu.« Die Zahl der Äußerungen ist nicht modelliert (siehe „Nicht modelliert“).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Staatsanwaltschaft‘ in § 20 (Oberbegriff in § 19 Abs 1):** § 19 Abs 1 nennt Staatsanwaltschaften, Oberstaatsanwaltschaften und die WKStA zusammen ‚Staatsanwaltschaften‘; § 20 Abs 1 Satz 1 sagt, die Staatsanwaltschaft leite das Ermittlungsverfahren und erhebe ‚allein‘ die Anklage, § 21 Abs 2 Satz 2 lässt die Oberstaatsanwaltschaft im Einzelfall Aufgaben und Befugnisse einer Staatsanwaltschaft übernehmen. Ob die Oberstaatsanwaltschaft die Anklage erheben darf, sagt der Text nicht; das Modell lässt es offen (`befugnis20`, Satz `oberstaatsanwaltschaft_anklage_offen`).
* **Mehr als eine Äußerung (§ 24 Satz 1 und 2):** Der Text nennt nur die Zustellung der Stellungnahme; dass dem gegnerischen Beteiligten nur eine Äußerung zusteht, folgt aus dem Rechtssatz RS0130883, nicht aus dem Wortlaut.

## Befunde

* **Anklage (`anklage_nur_staatsanwaltschaft`, `oberstaatsanwaltschaft_anklage_offen`):** Nur die Staatsanwaltschaft und die WKStA erheben die Anklage; Kriminalpolizei, Gericht und die übrigen Stellen schließt der Text aus („allein“); bei der Oberstaatsanwaltschaft ist es offen.
* **Leitung (`leitung_nur_im_ermittlungsverfahren`):** Die Staatsanwaltschaft leitet das Ermittlungsverfahren, nach der Anklage nicht mehr (RS0126851); für andere Stellen sagt § 20 nichts.
* **Generalprokuratur (`generalprokuratur_keine_anklage`, `mitwirkung_ostA_olg`, `mitwirkung_gp_ogh`):** Sie wirkt an den Strafverfahren des OGH mit und ist keine Anklagebehörde.
* **Rechtshilfe (`rechtshilfe_herkunft_egal`):** Ob das Ersuchen aus dem Inland oder Ausland kommt, ändert die Zuständigkeit nicht.
* **Stellungnahme (`stellungnahme_zustellung_gegner`):** Die Zustellung an den Gegner unterbleibt nicht, wenn sie nicht nur zu seinen Gunsten ausfällt.

**Annahmen:** ‚Stelle‘ ist die Behörde, nicht die einzelne Person (Staatsanwalt, Bezirksanwalt). Die WKStA gilt für § 20 als Staatsanwaltschaft (§ 19 Abs 1 Z 3 nennt sie so, § 20a Abs 1 weist ihr Leitung und Anklage zu). „Maßgabe des Staatsanwaltschaftsgesetzes“ (§ 20 Abs 2) ist eine Eingabe (Wertung); das StAG ist nicht Teil des Modells.

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01/`): 24 Mutanten, 21 gültig, 21 getötet, 0 überlebt, 3 ungültig.

Sätze ohne brechenden Mutanten im Werkzeuglauf (6 von 14): `anklage_nur_staatsanwaltschaft`, `oberstaatsanwaltschaft_anklage_offen`, `entscheidung_staatsanwaltschaft_20`, `rechtshilfe_herkunft_egal`, `mitwirkung_ostA_olg`, `mitwirkung_gp_ogh`. Definition ohne gültigen Werkzeug-Mutanten: `wirktMit`. Dafür neun Handmutanten (Zweige von `befugnis20` auf ‚besteht‘ oder ‚nicht geregelt‘, Ausgänge von `rechtshilfeZustaendig` vertauscht oder von der Herkunft abhängig gemacht, beide Zweige von `wirktMit`), alle gültig und getötet, unter anderem durch `anklage_nur_staatsanwaltschaft`, `entscheidung_staatsanwaltschaft_20`, `rechtshilfe_herkunft_egal`, `mitwirkung_ostA_olg` und `mitwirkung_gp_ogh`. `oberstaatsanwaltschaft_anklage_offen` bleibt ohne brechenden Mutanten (Beispielsatz zum Zweig der Oberstaatsanwaltschaft; der Handmutant ‚besteht‘ statt ‚offen‘ wird von `anklage_nur_staatsanwaltschaft` getötet).

## Nicht modelliert

* @nicht-modelliert p19/abs2: Organisationsnorm ohne Zahl, Frist, Ausnahme oder prüfbare Voraussetzung: Die Staatsanwaltschaften handeln durch Staatsanwälte; das Modell rechnet mit der Behörde (`Stelle`), nicht mit der einzelnen Person.
* @nicht-modelliert p19/abs3: Verweis auf das Staatsanwaltschaftsgesetz ohne eigene Rechtsfolge (Rangfolge: die StPO geht vor); das StAG ist nicht Teil des Modells.
* § 22 Satz 2, zweiter Teil (die Vertretung der Interessen des Staates in der Rechtspflege): Aufgabenbeschreibung der Generalprokuratur ohne Zahl, Frist, Ausnahme oder prüfbare Voraussetzung; der erste Teil (die Generalprokuratur tritt nicht als Anklagebehörde auf, ‚nicht als Anklagebehörde‘) ist als `generalprokuratur_keine_anklage` gerechnet.
* Die Zahl der Äußerungen des Gegners nach § 24 (RS0130883) ist nur als Rechtssatz zitiert; sie braucht einen Verfahrensstand, den dieses Modul nicht führt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20, 21, 22, 24 StPO, OGH RS0126851 | `anklage_nur_staatsanwaltschaft`, `leitung_nur_im_ermittlungsverfahren`, `generalprokuratur_keine_anklage`

namespace AustrianLawLean.StPO.Staatsanwaltschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen

/-! ## § 19: Die Staatsanwaltschaften -/

/-- Ist die Stelle eine Staatsanwaltschaft im Sinn des § 19 Abs 1: die Staatsanwaltschaften am Sitz der Landesgerichte (Z 1), die
    Oberstaatsanwaltschaften am Sitz der Oberlandesgerichte (Z 2) und die WKStA (Z 3)? Generalprokuratur, Kriminalpolizei, Gericht und die übrigen
    Stellen sind es nicht.
    * @key p19/abs1/satz1
    * @key p19/abs1/z1
    * @key p19/abs1/z2
    * @key p19/abs1/z3 -/
def istStaatsanwaltschaft : Stelle → Bool
  | .staatsanwaltschaft => true
  | .oberstaatsanwaltschaft => true
  | .wksta => true
  | _ => false

/-- Das Gericht, an dessen Sitz die Staatsanwaltschaft tätig ist: Landesgericht (Z 1), Oberlandesgericht (Z 2); für die WKStA nennt Z 3 keinen Sitz
    (`none`: nicht angegeben, kein Ersatzwert).
    * @key p19/abs1/z1
    * @key p19/abs1/z2
    * @key p19/abs1/z3 -/
def sitzBeiGerichtsstufe : Stelle → Option Gerichtsstufe
  | .staatsanwaltschaft => some .landesgericht
  | .oberstaatsanwaltschaft => some .oberlandesgericht
  | _ => none

/-- Die drei Staatsanwaltschaften des § 19 Abs 1 sind genau die Stellen mit `istStaatsanwaltschaft`; die WKStA hat keinen Sitz nach Z 3. -/
theorem staatsanwaltschaften_und_sitze :
    istStaatsanwaltschaft .staatsanwaltschaft = true ∧ istStaatsanwaltschaft .oberstaatsanwaltschaft = true ∧
    istStaatsanwaltschaft .wksta = true ∧ istStaatsanwaltschaft .generalprokuratur = false ∧
    sitzBeiGerichtsstufe .staatsanwaltschaft = some .landesgericht ∧ sitzBeiGerichtsstufe .oberstaatsanwaltschaft = some .oberlandesgericht ∧
    sitzBeiGerichtsstufe .wksta = none := by
  decide

/-- Jede Stelle mit einem Sitz nach § 19 Abs 1 Z 1 oder Z 2 ist eine Staatsanwaltschaft. -/
theorem sitz_nur_bei_staatsanwaltschaften (s : Stelle) (g : Gerichtsstufe) (h : sitzBeiGerichtsstufe s = some g) :
    istStaatsanwaltschaft s = true := by
  cases s <;> simp_all [sitzBeiGerichtsstufe, istStaatsanwaltschaft]

/-! ## § 20: Die Staatsanwaltschaft -/

/-- Wer darf den Schritt `a` im Verfahrensabschnitt `ab` vornehmen (§ 20 Abs 1)?
    * Die Staatsanwaltschaft (und für ihre Fälle die WKStA, § 20a) leitet das Ermittlungsverfahren; nach der Anklage nicht mehr (RS0126851:
      sie verliert die verfahrensführende Rolle an das Gericht). Für andere Stellen sagt Satz 1 nichts (nicht geregelt).
    * Die Anklage steht der Staatsanwaltschaft „allein“ zu: andere Stellen sind ausgeschlossen; die Oberstaatsanwaltschaft bleibt offen (siehe
      Spannungen: § 21 Abs 2 Satz 2).
    * Die Staatsanwaltschaft entscheidet, ob Anklage eingebracht, vom Verfolgen zurückgetreten oder das Verfahren eingestellt wird (Satz 2);
      für andere Stellen sagt Satz 2 nichts.
    * Alle anderen Schritte regelt § 20 Abs 1 nicht.
    * @key p20/abs1/satz1
    * @key p20/abs1/satz2 -/
def befugnis20 (s : Stelle) (ab : Verfahrensabschnitt) (a : Verfahrensschritt) : Ausgang :=
  match a with
  | .ermittlungsverfahrenLeiten =>
      match s with
      | .staatsanwaltschaft | .wksta =>
          if ab = .ermittlungsverfahren then .besteht else .ausgeschlossen
      | _ => .nichtGeregelt
  | .anklageErheben =>
      match s with
      | .staatsanwaltschaft | .wksta => .besteht
      | .oberstaatsanwaltschaft => .offen
      | _ => .ausgeschlossen
  | .ruecktrittVonVerfolgung | .einstellen =>
      match s with
      | .staatsanwaltschaft | .wksta => .besteht
      | _ => .nichtGeregelt
  | _ => .nichtGeregelt

/-- Die Anklage erheben nur Staatsanwaltschaft und WKStA; Kriminalpolizei, Gericht, Generalprokuratur und die übrigen Stellen sind ausgeschlossen
    („allein“), in jedem Abschnitt des Verfahrens. -/
theorem anklage_nur_staatsanwaltschaft (s : Stelle) (ab : Verfahrensabschnitt) :
    (befugnis20 s ab .anklageErheben = .besteht ↔ (s = .staatsanwaltschaft ∨ s = .wksta)) ∧
    (befugnis20 .kriminalpolizei ab .anklageErheben = .ausgeschlossen) ∧
    (befugnis20 .gericht ab .anklageErheben = .ausgeschlossen) := by
  refine ⟨?_, rfl, rfl⟩
  cases s <;> simp [befugnis20]

/-- Die Oberstaatsanwaltschaft: ob sie die Anklage erheben darf, ist offen (Wortlautfrage, siehe Spannungen). -/
theorem oberstaatsanwaltschaft_anklage_offen (ab : Verfahrensabschnitt) :
    befugnis20 .oberstaatsanwaltschaft ab .anklageErheben = .offen := rfl

/-- Die Leitung des Ermittlungsverfahrens hat die Staatsanwaltschaft nur im Ermittlungsverfahren; nach der Anklage ist sie ausgeschlossen
    (RS0126851), für andere Stellen ist es nicht geregelt. -/
theorem leitung_nur_im_ermittlungsverfahren :
    befugnis20 .staatsanwaltschaft .ermittlungsverfahren .ermittlungsverfahrenLeiten = .besteht ∧
    befugnis20 .staatsanwaltschaft .hauptverfahren .ermittlungsverfahrenLeiten = .ausgeschlossen ∧
    befugnis20 .wksta .ermittlungsverfahren .ermittlungsverfahrenLeiten = .besteht ∧
    befugnis20 .kriminalpolizei .ermittlungsverfahren .ermittlungsverfahrenLeiten = .nichtGeregelt := by
  decide

/-- Rücktritt von der Verfolgung und Einstellung entscheidet die Staatsanwaltschaft (Satz 2); für das Gericht sagt Satz 2 nichts. -/
theorem entscheidung_staatsanwaltschaft_20 :
    befugnis20 .staatsanwaltschaft .ermittlungsverfahren .einstellen = .besteht ∧
    befugnis20 .staatsanwaltschaft .ermittlungsverfahren .ruecktrittVonVerfolgung = .besteht ∧
    befugnis20 .gericht .ermittlungsverfahren .einstellen = .nichtGeregelt := by
  decide

/-- Woher ein Rechtshilfeersuchen kommt. -/
inductive Herkunft where
  | inland
  | ausland
  deriving DecidableEq, Repr

/-- § 20 Abs 3: Die Staatsanwaltschaft ist auch für die Erledigung von Rechtshilfeersuchen in- und ausländischer Justizbehörden zuständig, soweit im
    Einzelnen nichts anderes bestimmt wird. Die Herkunft des Ersuchens ändert nichts (Satz `rechtshilfe_herkunft_egal`); bestimmt etwas anderes
    eine Sondervorschrift, sagt § 20 Abs 3 nichts mehr (nicht geregelt).
    * @key p20/abs3 -/
def rechtshilfeZustaendig (s : Stelle) (_herkunft : Herkunft) (andersBestimmt : Bool) : Ausgang :=
  match s with
  | .staatsanwaltschaft | .wksta => if andersBestimmt then .nichtGeregelt else .besteht
  | _ => .nichtGeregelt

/-- Das Ersuchen aus dem Inland und das aus dem Ausland werden gleich behandelt. -/
theorem rechtshilfe_herkunft_egal (s : Stelle) (b : Bool) :
    rechtshilfeZustaendig s .inland b = rechtshilfeZustaendig s .ausland b := by
  cases s <;> rfl

/-- Beispiele: ohne Sondervorschrift ist die Staatsanwaltschaft zuständig, mit Sondervorschrift sagt Abs 3 nichts. -/
theorem rechtshilfe_staatsanwaltschaft_beispiele :
    rechtshilfeZustaendig .staatsanwaltschaft .ausland false = .besteht ∧
    rechtshilfeZustaendig .staatsanwaltschaft .ausland true = .nichtGeregelt ∧
    rechtshilfeZustaendig .gericht .inland false = .nichtGeregelt := by
  decide

/-- § 20 Abs 2: Ermittlungen, Anordnungen und andere Verfahrenshandlungen in Verfahren wegen Straftaten, für die im Hauptverfahren das
    Bezirksgericht zuständig wäre, sowie die Vertretung der Anklage vor den Bezirksgerichten können „nach Maßgabe des Staatsanwaltschaftsgesetzes“
    Bezirksanwälten übertragen werden. Ist das Bezirksgericht nicht zuständig, sagt Abs 2 nichts (nicht geregelt); sonst entscheidet die Maßgabe
    des StAG (Wertung, hier nicht Teil des Modells).
    * @key p20/abs2 -/
def bezirksanwaltUebertragbar (hauptverfahrenBeimBezirksgericht : Bool) (massgabeStAG : Wertung) : Ausgang :=
  if hauptverfahrenBeimBezirksgericht then Ausgang.vonWertungAusloesend massgabeStAG else .nichtGeregelt

/-- Die Übertragung auf Bezirksanwälte hängt an beidem: am Bezirksgericht und an der Maßgabe des StAG; fehlt das Bezirksgericht, bleibt die Maßgabe
    ohne Wirkung. -/
theorem bezirksanwalt_beispiele :
    bezirksanwaltUebertragbar true .ja = .besteht ∧ bezirksanwaltUebertragbar true .nein = .ausgeschlossen ∧
    bezirksanwaltUebertragbar true .offen = .offen ∧
    bezirksanwaltUebertragbar false .ja = bezirksanwaltUebertragbar false .nein := by
  decide

/-! ## §§ 21 und 22: Oberstaatsanwaltschaft und Generalprokuratur -/

/-- Wirkt die Stelle am Strafverfahren vor dem Gericht der Stufe `g` mit? Die Oberstaatsanwaltschaft an allen Strafverfahren vor dem
    Oberlandesgericht (§ 21 Abs 1), die Generalprokuratur an allen Strafverfahren des Obersten Gerichtshofs (§ 22 Satz 1); für andere Paare sagt der
    Text nichts.
    * @key p21/abs1
    * @key p22/t1/satz1 -/
def wirktMit (s : Stelle) (g : Gerichtsstufe) : Ausgang :=
  match s, g with
  | .oberstaatsanwaltschaft, .oberlandesgericht => .besteht
  | .generalprokuratur, .oberstergerichtshof => .besteht
  | _, _ => .nichtGeregelt

/-- Mitwirkung der Oberstaatsanwaltschaft am Oberlandesgericht. -/
theorem mitwirkung_ostA_olg :
    wirktMit .oberstaatsanwaltschaft .oberlandesgericht = .besteht ∧ wirktMit .oberstaatsanwaltschaft .landesgericht = .nichtGeregelt := by
  decide

/-- Mitwirkung der Generalprokuratur am Obersten Gerichtshof. -/
theorem mitwirkung_gp_ogh :
    wirktMit .generalprokuratur .oberstergerichtshof = .besteht ∧ wirktMit .generalprokuratur .oberlandesgericht = .nichtGeregelt := by
  decide

/-- Die Generalprokuratur schreitet nicht als Anklagebehörde ein: Die Anklage steht der Staatsanwaltschaft „allein“ zu, die Generalprokuratur ist
    keine der drei Staatsanwaltschaften des § 19 Abs 1.
    * @key p22/t1/satz2 -/
theorem generalprokuratur_keine_anklage (ab : Verfahrensabschnitt) :
    befugnis20 .generalprokuratur ab .anklageErheben = .ausgeschlossen ∧ istStaatsanwaltschaft .generalprokuratur = false := ⟨rfl, rfl⟩

/-- § 21 Abs 2: Die Oberstaatsanwaltschaft führt die Aufsicht über die ihr unterstellten Staatsanwaltschaften und darf sich an jedem Verfahren in ihrem
    Zuständigkeitsbereich unmittelbar beteiligen (Satz 1); im Einzelfall kann sie die Aufgaben und Befugnisse einer Staatsanwaltschaft übernehmen
    (Satz 2). Außerhalb des Zuständigkeitsbereichs, ohne Einzelfall oder für andere Schritte sagt der Text nichts (nicht geregelt).
    * @key p21/abs2/satz1
    * @key p21/abs2/satz2 -/
def befugnis21 (a : Verfahrensschritt) (imZustaendigkeitsbereich imEinzelfall : Bool) : Ausgang :=
  match a with
  | .aufsichtFuehren | .unmittelbarBeteiligen => if imZustaendigkeitsbereich then .besteht else .nichtGeregelt
  | .aufgabenUebernehmen => if imZustaendigkeitsbereich && imEinzelfall then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Aufsicht und unmittelbare Beteiligung im Zuständigkeitsbereich; Übernahme nur im Einzelfall, sonst sagt Satz 2 nichts. -/
theorem befugnis21_beispiele :
    befugnis21 .aufsichtFuehren true false = .besteht ∧ befugnis21 .aufsichtFuehren false false = .nichtGeregelt ∧
    befugnis21 .aufgabenUebernehmen true true = .besteht ∧ befugnis21 .aufgabenUebernehmen true false = .nichtGeregelt ∧
    befugnis21 .anklageErheben true true = .nichtGeregelt := by
  decide

/-! ## § 24: Stellungnahmen von Staatsanwaltschaften -/

/-- Ob das Gericht die Stellungnahme einer Staatsanwaltschaft dem gegnerischen Beteiligten zustellen muss. -/
inductive Zustellung where
  /-- Die Stellungnahme ist dem gegnerischen Beteiligten zur Äußerung binnen einer angemessen festzusetzenden Frist zuzustellen. -/
  | geboten
  /-- Die Zustellung kann unterbleiben (Satz 2); sie bleibt zulässig. -/
  | kannUnterbleiben
  deriving DecidableEq, Repr

/-- § 24: Eine Stellungnahme der Staatsanwaltschaft bei einem Rechtsmittelgericht ist dem gegnerischen Beteiligten zuzustellen (Satz 1); das kann
    unterbleiben, wenn die Staatsanwaltschaft lediglich zu Gunsten dieses Beteiligten Stellung nimmt (Satz 2).
    * @key p24/t1/satz1
    * @key p24/t1/satz2 -/
def stellungnahmeZustellung (nurZuGunstenDesGegners : Bool) : Zustellung :=
  if nurZuGunstenDesGegners then .kannUnterbleiben else .geboten

/-- Nimmt die Staatsanwaltschaft nicht nur zu Gunsten des Gegners Stellung, ist zuzustellen. -/
theorem stellungnahme_zustellung_gegner :
    stellungnahmeZustellung false = .geboten ∧ stellungnahmeZustellung true = .kannUnterbleiben := by
  decide

end AustrianLawLean.StPO.Staatsanwaltschaft
