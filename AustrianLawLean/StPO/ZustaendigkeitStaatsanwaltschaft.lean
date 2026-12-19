import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Rechte

/-!
# Örtliche Zuständigkeit der Staatsanwaltschaft, Zusammenhang, Trennung und Delegierung (§§ 25 bis 28a StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 25 (`NOR40189428`), § 25a (`NOR40189429`), § 26 (`NOR40164009`), § 27 (`NOR40267151`), § 28 (`NOR40267152`), § 28a (`NOR40181020`).

Das Modul rechnet, welche Staatsanwaltschaft für das Ermittlungsverfahren zuständig ist (§ 25), was bei Unzuständigkeit zu tun ist (§ 25a), wer bei
Zusammenhang das Verfahren führt (§ 26), die Trennung (§ 27) sowie die Abnahme, Übertragung und die Entscheidung von Zuständigkeitskonflikten (§§ 28, 28a).

Zitate:
* **§ 25 StPO:**
  * § 25 Abs 1 Satz 1: „Für das Ermittlungsverfahren ist die Staatsanwaltschaft zuständig, in deren Sprengel die Straftat ausgeführt wurde oder ausgeführt werden sollte.“
  * § 25 Abs 1 Satz 2: „Liegt dieser Ort im Ausland oder kann er nicht festgestellt werden, so ist der Ort maßgebend, an dem der Erfolg eingetreten ist oder eintreten hätte sollen.“
  * § 25 Abs 2: „Wenn und solange eine Zuständigkeit nach Abs. 1 nicht festgestellt werden kann, hat die Staatsanwaltschaft das Ermittlungsverfahren zu führen, in deren Sprengel der Beschuldigte seinen Wohnsitz oder Aufenthalt hat oder zuletzt hatte, fehlt es an einem solchen Ort, die Staatsanwaltschaft, in deren Sprengel der Beschuldigte betreten wurde.“
  * § 25 Abs 3: „Die Staatsanwaltschaft, die zuerst von einer Straftat, die der inländischen Gerichtsbarkeit unterliegt, Kenntnis erlangt, hat das Ermittlungsverfahren so lange zu führen, bis die Zuständigkeit einer anderen Staatsanwaltschaft nach Abs. 1 oder 2 festgestellt werden kann.“
  * § 25 Abs 4: „Ergibt sich keine Zuständigkeit nach den Abs. 1 bis 3, so hat die Generalprokuratur zu bestimmen, welche Staatsanwaltschaft das Ermittlungsverfahren zu führen hat.“
  * § 25 Abs 5 Satz 1: „Die Zuständigkeit der Staatsanwaltschaft für das Hauptverfahren richtet sich nach der des Gerichts (§ 36).“
  * § 25 Abs 7 Satz 1: „Liegt der Ort, an dem die Straftat ausgeführt wurde oder ausgeführt werden sollte, in einem anderen Mitgliedstaat der Europäischen Union, so hat die Staatsanwaltschaft unverzüglich bei ihr einlangende Anzeigen eines Opfers mit Wohnsitz im Inland an die zuständige Behörde des anderen Mitgliedstaates weiterzuleiten, es sei denn, dass diese Straftat der inländischen Gerichtsbarkeit unterliegt.“
  * § 25 Abs 7 Satz 2: „Von der Übermittlung kann abgesehen werden, wenn“
  * § 25 Abs 7 Z 1: „die Tat und die für ihre Verfolgung wesentlichen Umstände der zuständigen ausländischen Behörde bekannt sind, oder“
  * § 25 Abs 7 Z 2: „dem Opfer die Anzeige im Ausland möglich gewesen wäre, es sei denn, dass es sich um eine Straftat mit schweren Folgen handelt.“
* **§ 25a StPO:**
  * § 25a Abs 1: „Eine Staatsanwaltschaft, die sich für unzuständig erachtet, hat die keinen Aufschub duldenden Anordnungen zu treffen und sodann das Ermittlungsverfahren der zuständigen Staatsanwaltschaft abzutreten.“
  * § 25a Abs 2: „Eine unzuständige Staatsanwaltschaft hat bei ihr einlangende Anzeigen, Berichte und Rechtshilfeersuchen an die zuständige weiterzuleiten.“
* **§ 26 StPO:**
  * § 26 Abs 1 Satz 1: „Das Ermittlungsverfahren ist von derselben Staatsanwaltschaft gemeinsam zu führen, wenn ein Beschuldigter der Begehung mehrerer strafbarer Handlungen verdächtig ist oder mehrere Personen an derselben strafbaren Handlung beteiligt sind (§ 12 StGB).“
  * § 26 Abs 1 Satz 2: „Gleiches gilt, wenn mehrere Personen der Begehung strafbarer Handlungen verdächtig sind, die sonst in einem engen sachlichen Zusammenhang stehen.“
  * § 26 Abs 2 Satz 1: „Bei der Bestimmung der Zuständigkeit nach Abs. 1 sind besondere Vorschriften anderer Gesetze zu beachten.“
  * § 26 Abs 2 Satz 2: „Des Weiteren zieht die Staatsanwaltschaft, die für das Ermittlungsverfahren wegen einer Straftat zuständig ist, für die im Hauptverfahren ein Gericht höherer Ordnung zuständig wäre (§ 37 Abs. 2), das Verfahren wegen anderer Straftaten an sich; im Übrigen entscheidet die Zuständigkeit für den unmittelbaren Täter, wenn jedoch keiner dieser Fälle vorliegt, das Zuvorkommen.“
  * § 26 Abs 2 Satz 3: „Im Fall eines vorläufigen Rücktritts von der Verfolgung ist Abs. 1 nicht anzuwenden.“
  * § 26 Abs 3: „Im Verhältnis zur WKStA ist ein Zusammenhang nach den vorstehenden Bestimmungen nicht anzunehmen, wenn das Verfahren wegen der Straftaten, die eine Zuständigkeit der WKStA begründen würde, im Hinblick auf die Dauer und den Umfang der Ermittlungen oder das Gewicht der Straftat von untergeordneter Bedeutung ist.“
* **§ 27 StPO:**
  * § 27: „Die Staatsanwaltschaft kann auf Antrag des Beschuldigten oder von Amts wegen anordnen, dass das Ermittlungsverfahren wegen einzelner Straftaten oder gegen einzelne Beschuldigte getrennt zu führen ist, insbesondere um Verzögerungen zu vermeiden, schutzwürdige Geheimhaltungsinteressen (§ 1 Abs. 1 Datenschutzgesetz – DSG, BGBl. I Nr. 165/1999) eines Beschuldigten zu wahren oder die Haft eines Beschuldigten zu verkürzen.“
* **§ 28 StPO:**
  * § 28 Abs 1 Satz 1: „Die Oberstaatsanwaltschaft kann von Amts wegen oder auf Antrag aus Gründen der öffentlichen Sicherheit oder aus anderen wichtigen Gründen ein Verfahren der zuständigen Staatsanwaltschaft abnehmen und innerhalb ihres Sprengels einer anderen Staatsanwaltschaft übertragen.“
  * § 28 Abs 1 Satz 2: „Ein solcher wichtiger Grund kann auch dann vorliegen, wenn das Verfahren erster Instanz gegen ein Organ derselben Staatsanwaltschaft oder gegen einen Richter eines Gerichts, in dessen Sprengel die Staatsanwaltschaft ihren Sitz hat, oder gegen ein Organ der Sicherheitsbehörde oder Sicherheitsdienststelle im örtlichen Zuständigkeitsbereich der Staatsanwaltschaft zu führen ist.“
  * § 28 Abs 1 Satz 3: „Unterstehen die Staatsanwaltschaften verschiedenen Oberstaatsanwaltschaften, so kommt diese Befugnis der Generalprokuratur zu.“
  * § 28 Abs 1 Satz 4: „Gleiches gilt für den Fall eines Zuständigkeitskonflikts.“
  * § 28 Abs 1 Satz 5: „§ 39 Abs. 2 gilt sinngemäß.“
  * § 28 Abs 2: „Nach Abs. 1 ist unter den dort beschriebenen Umständen auch vorzugehen, wenn das Absehen von der Einleitung eines Ermittlungsverfahrens zu prüfen ist (§ 197a).“
* **§ 28a StPO:**
  * § 28a Satz 1: „Die Generalprokuratur hat für den Fall eines Zuständigkeitskonflikts zwischen WKStA und anderen Staatsanwaltschaften gemäß § 28 zu entscheiden, welchen von ihnen die Zuständigkeit zukommt.“
  * § 28a Satz 2: „Gleiches gilt für den Fall, dass der WKStA ein Verfahren aus den in § 28 Abs. 1 oder Abs. 2 genannten Gründen abgenommen werden soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 25: 24 Treffer, 10 gelesen; § 25a: 1; § 26: 9; § 27: 8; § 28: 3; § 28a: 0 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Zu § 28a ist im RIS nichts verzeichnet; das heißt nicht, dass es keine Rechtsprechung gibt.
Gelesen und nicht übernommen, weil sie das Verfahren vor dem Hauptverfahren nicht berühren, zur früheren Fassung ergingen oder keine Rechenregel enthalten: § 25 RS0109116 (gewöhnlicher Aufenthalt nach dem Jugendgerichtsgesetz), RS0046711 (Wohnsitz im Zivilrecht), RS0096338 (verdeckte Fahndung), RS0089787, RS0119618, RS0105613, RS0096289 (Lockspitzel und Tatprovokation), RS0116456 (Verstöße gegen § 25 bewirken kein Verfolgungshindernis) und RS0096341 (kein Nichtigkeitsgrund; beide sagen, dass eine Rechtsfolge fehlt); § 26 RS0096370, RS0118122, RS0096367, RS0111322, RS0110276, RS0096234, RS0096363, RS0053084, RS0096376 (Delegierung und Rechtshilfe nach früherem Recht, Amtshilfe und Kosten); § 27 RS0133815 und RS0131855 (Trennung und Verbindung der Hauptverfahren nach Konnexität gemäß § 37, nicht Teil dieses Pakets), RS0096408, RS0073006, RS0049841, RS0096397, RS0092615, RS0096402 (frühere Fassung oder andere Gegenstände).

* **OGH RS0130107** (`ECLI:AT:OGH0002:2015:RS0130107`): »Erstreckt sich die den gesetzlichen Tatbestand erfüllende Verhaltensweise über mehrere Orte, gibt jener den Ausschlag, an dem die die deliktische Handlung beendende Tätigkeit, also idR die letzte Ausführungshandlung, stattgefunden hat.« (`ausfuehrungsort`). Der Rechtssatz stammt aus Zuständigkeitsentscheidungen nach der Strafprozessordnung und wird hier für den Ausführungsort des § 25 Abs 1 verwendet.
* **OGH RS0123445** (`ECLI:AT:OGH0002:2008:RS0123445`): »Nur wenn beide Verfahren sich entweder im Stadium des Ermittlungs- oder des Hauptverfahrens befinden, kommt eine Abtretung des einen zur Verbindung mit dem anderen in Frage.« Im Ermittlungsverfahren entscheidet bei verschiedenen Oberstaatsanwaltschaften die Generalprokuratur (§ 28), im Hauptverfahren das gemeinsam übergeordnete Gericht (`abtretungZurVerbindung`, `konfliktEntscheider`).
* **OGH RS0132990** (`ECLI:AT:OGH0002:2020:RS0132990`): Die Abtretung an eine andere Staatsanwaltschaft hat keine Auswirkung auf die Zuständigkeit des Gerichts, über im Zeitpunkt der Abtretung offene Anträge, Einsprüche und Beschwerden zu entscheiden (§ 36 Abs 2); das gilt analog bei der Entscheidung eines Zuständigkeitskonflikts, nicht aber bei der Delegierung nach § 28 Satz 1, die auf die gerichtliche Zuständigkeit durchschlägt (`gerichtBleibtFuerOffeneAntraege`).
* **OGH RS0130189** (`ECLI:AT:OGH0002:2015:RS0130189`): Führt die Entscheidung eines Zuständigkeitskonflikts durch eine staatsanwaltschaftliche Behörde zu einem Wechsel der Zuständigkeit, ist § 36 Abs 2 analog anzuwenden; das vorher zuständige Gericht entscheidet offene Anträge (`gerichtBleibtFuerOffeneAntraege`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Wohnsitz oder Aufenthalt‘ im Ausland (§ 25 Abs 2):** Der Text sagt nicht, ob ein Wohnsitz oder Aufenthalt im Ausland ‚ein solcher Ort‘ ist. Das Modell liest ‚fehlt es an einem solchen Ort‘ so, dass nur ein Ort im Sprengel einer Staatsanwaltschaft zählt, und geht bei Wohnsitz im Ausland zum Betretungsort (`ortNachAbs2`).
* **Der Erfolgsort bei nicht feststellbarem Ausführungsort (§ 25 Abs 1 Satz 2):** Der Text nennt den Erfolgsort nur für den Fall, dass der Ausführungsort im Ausland liegt oder nicht festgestellt werden kann; ein im Ausland liegender Erfolgsort begründet keine Zuständigkeit (`ortNachAbs1`).
* **Gemeinsame Führung und Trennung (§§ 26, 27):** Der Text sagt nicht, ob die Anordnung der Trennung die Pflicht zur gemeinsamen Führung beendet. Das Modell lässt die Pflicht des § 26 Abs 1 dann nicht mehr bestehen (`gemeinsamFuehren`).
* **‚kann auch dann vorliegen‘ (§ 28 Abs 1 Satz 2):** Der Text nennt Fallgruppen, in denen ein wichtiger Grund vorliegen kann, aber nicht muss. Das Modell macht aus einem verneinten Grund bei einer solchen Fallgruppe einen offenen (`wichtigerGrund28`).
* **‚kommt diese Befugnis der Generalprokuratur zu‘ (§ 28 Abs 1 Satz 3):** Das Modell liest es so, dass die Oberstaatsanwaltschaft die Befugnis bei verschiedenen Oberstaatsanwaltschaften nicht hat (ausgeschlossen); der Text sagt es nicht ausdrücklich.
* **‚in einem engen sachlichen Zusammenhang‘ und ‚untergeordnete Bedeutung‘ (§ 26 Abs 1 Satz 2, Abs 3):** Wertungen, als Eingabe geführt.

## Befunde

* **Ermittlungszuständigkeit (`ausfuehrungsort_geht_vor`, `erfolgsort_bei_ausland_oder_unbekannt`, `wohnsitz_vor_betretung`, `zuvorkommen_vorlaeufig`, `generalprokuratur_bestimmt`):** Ausführungsort vor Erfolgsort vor Wohnsitz oder Aufenthalt vor Betretungsort vor Zuvorkommen; ergibt sich nichts, bestimmt die Generalprokuratur.
* **Unzuständigkeit (`unzustaendig_reihenfolge`, `weiterleitung_unzustaendig`):** Erst die keinen Aufschub duldenden Anordnungen, dann die Abtretung.
* **Zusammenhang (`zusammenhang_beispiele`, `rangfolge_zustaendigkeit_beispiele`):** Gemeinsame Führung bei mehreren Taten oder Beteiligten oder engem Zusammenhang; für die Zuständigkeit gilt die Rangfolge besondere Vorschrift, höhere Ordnung, unmittelbarer Täter, Zuvorkommen.
* **Delegierung (`abnahme_28_beispiele`, `entscheidende_stelle_beispiele`, `abtretung_zur_verbindung_beispiele`, `gericht_bleibt_beispiele`):** Die Oberstaatsanwaltschaft entscheidet im eigenen Sprengel, die Generalprokuratur bei verschiedenen Oberstaatsanwaltschaften und bei Beteiligung der WKStA.

**Annahmen:** Die Zuständigkeit wird durch die Nummer des Sprengels der Staatsanwaltschaft dargestellt; die Landesgrenzen und Sprengeleinteilung sind nicht modelliert.

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01c/`, nach allen Zusatzsätzen): 97 Mutanten, 85 gültig, 79 getötet, 6 überlebt, 12 ungültig. Alle sechs Überlebenden sind gleichwertig: Operandentausch in der kommutativen `Wertung.oder` und `Wertung.und` (`weiterleitungAnzeigeEu`, zweimal `gemeinsamFuehren`) und Argumenttausch in der symmetrischen `entscheidendeStelle` (`abnahmeUndUebertragung`, `entscheidetKonflikt`, `konfliktEntscheider`); der Satz `entscheidende_stelle_symmetrisch` hält die Symmetrie fest.

Sätze ohne brechenden Mutanten im Werkzeuglauf (4 von 23): `trennung_antrag_und_grund_egal`, `trennung_recht_verweist_auf_27`, `abnahme_anlass_egal`, `gericht_bleibt_beispiele`. Definitionen ohne gültigen Werkzeug-Mutanten: `trennungAnordnen`, `gerichtBleibtFuerOffeneAntraege`. Dafür sieben Handmutanten (`trennungAnordnen` ohne die WKStA, mit allen anderen Stellen und mit wirksamem Antrag oder Grund, beide Zweige von `gerichtBleibtFuerOffeneAntraege`, `abnahmeUndUebertragung` mit wirksamem Anlass), alle gültig und getötet, durch genau diese Sätze.

## Nicht modelliert

* @nicht-modelliert p25/abs5/satz1: Verweis auf die Zuständigkeit des Gerichts nach § 36 (nicht Teil dieses Pakets) ohne eigene Voraussetzung oder Folge.
* @nicht-modelliert p25/abs5/satz2: Der Eintrag besagt nur, dass Abs 6 aufgehoben ist; er enthält keine Norm.
* @nicht-modelliert p28/abs1/satz5: Verweis auf die sinngemäße Geltung des § 39 Abs 2 (nicht Teil dieses Pakets) ohne eigene Voraussetzung oder Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 28a StPO, OGH RS0130107, RS0123445, RS0132990 | `ausfuehrungsort_geht_vor`, `wohnsitz_vor_betretung`, `zuvorkommen_vorlaeufig`, `rangfolge_zustaendigkeit_beispiele`, `abnahme_28_beispiele`

namespace AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen

/-- Ergebnis ‚besteht‘ bei erfüllter Voraussetzung, sonst ‚nicht geregelt‘. -/
def hinreichend (b : Bool) : Ausgang := if b then .besteht else .nichtGeregelt

/-! ## § 25: Örtliche Zuständigkeit im Ermittlungsverfahren -/

/-- Ein Ort für die Zuständigkeit: im Sprengel einer Staatsanwaltschaft (Nummer), im Ausland oder nicht feststellbar. -/
inductive Ort where
  | imSprengel (staatsanwaltschaft : Nat)
  | imAusland
  | nichtFeststellbar
  deriving DecidableEq, Repr

/-- RS0130107: Erstreckt sich die Verhaltensweise über mehrere Orte, gibt der Ort der letzten Ausführungshandlung den Ausschlag. Die Orte stehen in der
    zeitlichen Reihenfolge; ohne Ort ist er nicht feststellbar.
    * Rechtsprechung zu § 25 Abs 1 Satz 1. -/
def ausfuehrungsort (handlungsorte : List Ort) : Ort :=
  handlungsorte.getLast?.getD .nichtFeststellbar

/-- Der letzte Ort entscheidet, gleich wie die früheren liegen; ohne Handlungsort ist er nicht feststellbar. -/
theorem ausfuehrungsort_letzte_handlung :
    ausfuehrungsort [.imSprengel 1, .imSprengel 2] = .imSprengel 2 ∧ ausfuehrungsort [.imSprengel 1, .imAusland] = .imAusland ∧
    ausfuehrungsort [] = .nichtFeststellbar := by
  decide

/-- Die für die Zuständigkeit maßgebenden Anknüpfungsorte. -/
structure Anknuepfung where
  ausfuehrungsort : Ort
  erfolgsort : Ort
  /-- Wohnsitz oder Aufenthalt des Beschuldigten, auch der letzte. -/
  wohnsitzOderAufenthalt : Ort
  betretungsort : Ort
  deriving DecidableEq, Repr

/-- Worauf die Zuständigkeit beruht. -/
inductive Grund where
  | ausfuehrungsort
  | erfolgsort
  | wohnsitzOderAufenthalt
  | betretungsort
  | zuvorkommen
  | generalprokuratur
  deriving DecidableEq, Repr

/-- Die zuständige Staatsanwaltschaft (Nummer des Sprengels; ohne Nummer bestimmt die Generalprokuratur), ihr Grund und ob sie nur vorläufig besteht. -/
structure Zustaendigkeit where
  staatsanwaltschaft : Option Nat
  grund : Grund
  vorlaeufig : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 1: Zuständig ist die Staatsanwaltschaft, in deren Sprengel die Straftat ausgeführt wurde; liegt dieser Ort im Ausland oder ist er nicht feststellbar, der
    Ort des Erfolges. -/
def ortNachAbs1 (a : Anknuepfung) : Option (Nat × Grund) :=
  match a.ausfuehrungsort with
  | .imSprengel s => some (s, .ausfuehrungsort)
  | _ =>
    match a.erfolgsort with
    | .imSprengel s => some (s, .erfolgsort)
    | _ => none

/-- § 25 Abs 2: Wenn und solange eine Zuständigkeit nach Abs 1 nicht festgestellt werden kann: die Staatsanwaltschaft, in deren Sprengel der Beschuldigte Wohnsitz oder
    Aufenthalt hat oder zuletzt hatte; fehlt ein solcher Ort, die des Betretungsortes (Annahme zum Ausland, siehe Spannungen). -/
def ortNachAbs2 (a : Anknuepfung) : Option (Nat × Grund) :=
  match a.wohnsitzOderAufenthalt with
  | .imSprengel s => some (s, .wohnsitzOderAufenthalt)
  | _ =>
    match a.betretungsort with
    | .imSprengel s => some (s, .betretungsort)
    | _ => none

/-- § 25 Abs 1 bis 4: Zuständig ist zuerst die Staatsanwaltschaft nach Abs 1, ist keine feststellbar die nach Abs 2; sonst führt die zuerst von der Straftat
    unterrichtete Staatsanwaltschaft das Verfahren, wenn die Straftat der inländischen Gerichtsbarkeit unterliegt, und zwar vorläufig, bis nach Abs 1 oder 2
    eine andere zuständig ist (Abs 3); ergibt sich keine Zuständigkeit nach Abs 1 bis 3, bestimmt die Generalprokuratur (Abs 4).
    * @key p25/abs1/satz1
    * @key p25/abs1/satz2
    * @key p25/abs2
    * @key p25/abs3
    * @key p25/abs4 -/
def ermittlungszustaendigkeit (a : Anknuepfung) (inlaendischeGerichtsbarkeit : Bool) (zuerstKenntnis : Option Nat) : Zustaendigkeit :=
  match ortNachAbs1 a with
  | some (s, g) => ⟨some s, g, false⟩
  | none =>
    match ortNachAbs2 a with
    | some (s, g) => ⟨some s, g, false⟩
    | none =>
      match zuerstKenntnis with
      | some z => if inlaendischeGerichtsbarkeit then ⟨some z, .zuvorkommen, true⟩ else ⟨none, .generalprokuratur, false⟩
      | none => ⟨none, .generalprokuratur, false⟩

/-- Der Ausführungsort geht dem Erfolgsort vor. -/
theorem ausfuehrungsort_geht_vor :
    ermittlungszustaendigkeit ⟨.imSprengel 1, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true (some 5) = ⟨some 1, .ausfuehrungsort, false⟩ := by
  decide

/-- Liegt der Ausführungsort im Ausland oder ist er nicht feststellbar, entscheidet der Erfolgsort; liegt auch der im Ausland, geht es weiter. -/
theorem erfolgsort_bei_ausland_oder_unbekannt :
    ermittlungszustaendigkeit ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true none = ⟨some 2, .erfolgsort, false⟩ ∧
    ermittlungszustaendigkeit ⟨.nichtFeststellbar, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true none = ⟨some 2, .erfolgsort, false⟩ ∧
    ermittlungszustaendigkeit ⟨.imAusland, .imAusland, .imSprengel 3, .imSprengel 4⟩ true none = ⟨some 3, .wohnsitzOderAufenthalt, false⟩ := by
  decide

/-- Wohnsitz oder Aufenthalt gehen dem Betretungsort vor; fehlt er (auch im Ausland), entscheidet der Betretungsort. -/
theorem wohnsitz_vor_betretung :
    ermittlungszustaendigkeit ⟨.imAusland, .imAusland, .imSprengel 3, .imSprengel 4⟩ true none = ⟨some 3, .wohnsitzOderAufenthalt, false⟩ ∧
    ermittlungszustaendigkeit ⟨.imAusland, .imAusland, .imAusland, .imSprengel 4⟩ true none = ⟨some 4, .betretungsort, false⟩ := by
  decide

/-- Ergibt sich nichts nach Abs 1 und 2, führt die zuerst unterrichtete Staatsanwaltschaft das Verfahren vorläufig, aber nur bei inländischer Gerichtsbarkeit. -/
theorem zuvorkommen_vorlaeufig :
    ermittlungszustaendigkeit ⟨.imAusland, .imAusland, .imAusland, .imAusland⟩ true (some 7) = ⟨some 7, .zuvorkommen, true⟩ ∧
    ermittlungszustaendigkeit ⟨.imAusland, .imAusland, .imAusland, .imAusland⟩ false (some 7) = ⟨none, .generalprokuratur, false⟩ := by
  decide

/-- Ohne Zuständigkeit nach Abs 1 bis 3 bestimmt die Generalprokuratur. -/
theorem generalprokuratur_bestimmt :
    ermittlungszustaendigkeit ⟨.imAusland, .imAusland, .imAusland, .imAusland⟩ true none = ⟨none, .generalprokuratur, false⟩ := by
  decide

/-- Beide Anknüpfungen (Abs 1, Abs 2) stehen vor der vorläufigen Zuständigkeit: Ist einer der beiden Orte im Sprengel, ist das Ergebnis nicht vorläufig. -/
theorem zustaendigkeit_nach_abs1_oder_abs2_endgueltig (a : Anknuepfung) (g : Bool) (z : Option Nat) (s : Nat) (gr : Grund)
    (h : ortNachAbs1 a = some (s, gr) ∨ (ortNachAbs1 a = none ∧ ortNachAbs2 a = some (s, gr))) :
    (ermittlungszustaendigkeit a g z).vorlaeufig = false := by
  rcases h with h | ⟨h1, h2⟩
  · simp [ermittlungszustaendigkeit, h]
  · simp [ermittlungszustaendigkeit, h1, h2]

/-- § 25 Abs 7: Liegt der Tatort in einem anderen Mitgliedstaat der Europäischen Union, hat die Staatsanwaltschaft unverzüglich bei ihr einlangende Anzeigen eines Opfers
    mit Wohnsitz im Inland an die zuständige Behörde des anderen Mitgliedstaates weiterzuleiten, es sei denn, die Straftat unterliegt der inländischen
    Gerichtsbarkeit (Satz 1). Von der Übermittlung kann abgesehen werden, wenn die Tat der ausländischen Behörde bekannt ist oder dem Opfer die Anzeige im Ausland
    möglich gewesen wäre, es sei denn, es handelt sich um eine Straftat mit schweren Folgen (Satz 2, Z 1 und Z 2).
    * @key p25/abs7/satz1
    * @key p25/abs7/satz2
    * @key p25/abs7/z1
    * @key p25/abs7/z2 -/
structure Weiterleitung where
  pflicht : Ausgang
  absehen : Ausgang
  deriving DecidableEq, Repr

/-- Die Pflicht zur Weiterleitung (Satz 1) und die Befugnis abzusehen (Satz 2). -/
def weiterleitungAnzeigeEu (ortInAnderemMitgliedstaat opferWohnsitzInland inlaendischeGerichtsbarkeit : Bool)
    (tatDerAuslandsbehoerdeBekannt anzeigeImAuslandMoeglich : Bool) (schwereFolgen : Wertung) : Weiterleitung :=
  { pflicht := hinreichend (ortInAnderemMitgliedstaat && opferWohnsitzInland && !inlaendischeGerichtsbarkeit)
    absehen :=
      if ortInAnderemMitgliedstaat && opferWohnsitzInland && !inlaendischeGerichtsbarkeit then
        Ausgang.vonWertungHinreichend
          (Wertung.oder (Wertung.ofBool tatDerAuslandsbehoerdeBekannt) (Wertung.und (Wertung.ofBool anzeigeImAuslandMoeglich) (Wertung.nicht schwereFolgen)))
      else .nichtGeregelt }

/-- Beispiele zu Abs 7. -/
theorem weiterleitung_beispiele :
    weiterleitungAnzeigeEu true true false false true .nein = ⟨.besteht, .besteht⟩ ∧
    weiterleitungAnzeigeEu true true false false true .ja = ⟨.besteht, .nichtGeregelt⟩ ∧
    weiterleitungAnzeigeEu true true false true false .ja = ⟨.besteht, .besteht⟩ ∧
    weiterleitungAnzeigeEu true true true false false .nein = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    weiterleitungAnzeigeEu true false false false false .nein = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    weiterleitungAnzeigeEu true true false false true .offen = ⟨.besteht, .offen⟩ := by
  decide

/-- Fehlt eine der drei Voraussetzungen der Pflicht, besteht auch die Befugnis abzusehen nicht, selbst wenn die Tat der ausländischen Behörde bekannt ist. -/
theorem absehen_nur_bei_pflicht :
    weiterleitungAnzeigeEu false true false true true .nein = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    weiterleitungAnzeigeEu true false false true true .nein = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    weiterleitungAnzeigeEu true true true true true .nein = ⟨.nichtGeregelt, .nichtGeregelt⟩ := by
  decide

/-! ## § 25a: Unzuständigkeit -/

/-- § 25a Abs 1: Eine Staatsanwaltschaft, die sich für unzuständig erachtet, hat die keinen Aufschub duldenden Anordnungen zu treffen und sodann das
    Ermittlungsverfahren der zuständigen Staatsanwaltschaft abzutreten. Die Schritte in ihrer Reihenfolge: zuerst die dringenden Anordnungen (soweit nötig), dann die
    Abtretung.
    * @key p25a/abs1 -/
def schritteBeiUnzustaendigkeit (erachtetSichFuerUnzustaendig anordnungenDuldenKeinenAufschub : Bool) : List Verfahrensschritt :=
  if erachtetSichFuerUnzustaendig then
    (if anordnungenDuldenKeinenAufschub then [.dringendeAnordnungenTreffen] else []) ++ [.abtreten]
  else []

/-- Die dringenden Anordnungen kommen vor der Abtretung, nie danach. -/
theorem unzustaendig_reihenfolge :
    schritteBeiUnzustaendigkeit true true = [.dringendeAnordnungenTreffen, .abtreten] ∧
    schritteBeiUnzustaendigkeit true false = [.abtreten] ∧ schritteBeiUnzustaendigkeit false true = [] := by
  decide

/-- § 25a Abs 2: Eine unzuständige Staatsanwaltschaft hat bei ihr einlangende Anzeigen, Berichte und Rechtshilfeersuchen an die zuständige weiterzuleiten. Ist sie
    unzuständig und langt etwas ein, besteht die Pflicht; sonst sagt Abs 2 nichts (nicht geregelt).
    * @key p25a/abs2 -/
def weiterleitungUnzustaendig (unzustaendig einlangend : Bool) : Ausgang := hinreichend (unzustaendig && einlangend)

/-- Beispiele zu Abs 2. -/
theorem weiterleitung_unzustaendig :
    weiterleitungUnzustaendig true true = .besteht ∧ weiterleitungUnzustaendig true false = .nichtGeregelt ∧
    weiterleitungUnzustaendig false true = .nichtGeregelt := by
  decide

/-! ## § 26: Zusammenhang -/

/-- § 26 Abs 1 bis 3, Zusammenhang: Das Ermittlungsverfahren ist von derselben Staatsanwaltschaft gemeinsam zu führen, wenn ein Beschuldigter mehrerer strafbarer
    Handlungen verdächtig ist oder mehrere Personen an derselben strafbaren Handlung beteiligt sind (Satz 1) oder mehrere Personen strafbarer Handlungen verdächtig sind,
    die in einem engen sachlichen Zusammenhang stehen (Satz 2, Wertung). Im Fall eines vorläufigen Rücktritts von der Verfolgung ist Abs 1 nicht anzuwenden (Abs 2
    Satz 3). Im Verhältnis zur WKStA ist ein Zusammenhang nicht anzunehmen, wenn das Verfahren wegen der zuständigkeitsbegründenden Straftaten von untergeordneter
    Bedeutung ist (Abs 3, Wertung). Nach einer Anordnung der Trennung nach § 27 besteht die Pflicht nicht mehr (Annahme, siehe Spannungen).
    * @key p26/abs1/satz1
    * @key p26/abs1/satz2
    * @key p26/abs2/satz3
    * @key p26/abs3 -/
def gemeinsamFuehren (mehrereTaten mehrerePersonenBeteiligt : Bool) (engerSachlicherZusammenhang : Wertung) (vorlaeufigerRuecktritt : Bool)
    (verhaeltnisZurWksta : Bool) (untergeordneteBedeutung : Wertung) (getrenntNachParagraph27 : Bool) : Ausgang :=
  if vorlaeufigerRuecktritt || getrenntNachParagraph27 then .nichtGeregelt
  else
    let zusammenhang := Wertung.oder (Wertung.ofBool mehrereTaten) (Wertung.oder (Wertung.ofBool mehrerePersonenBeteiligt) engerSachlicherZusammenhang)
    Ausgang.vonWertungHinreichend
      (if verhaeltnisZurWksta then Wertung.und zusammenhang (Wertung.nicht untergeordneteBedeutung) else zusammenhang)

/-- Beispiele zu § 26 Abs 1, Abs 2 Satz 3 und Abs 3. -/
theorem zusammenhang_beispiele :
    gemeinsamFuehren true false .nein false false .nein false = .besteht ∧
    gemeinsamFuehren false true .nein false false .nein false = .besteht ∧
    gemeinsamFuehren false false .ja false false .nein false = .besteht ∧
    gemeinsamFuehren false false .nein false false .nein false = .nichtGeregelt ∧
    gemeinsamFuehren true false .nein true false .nein false = .nichtGeregelt ∧
    gemeinsamFuehren true false .nein false true .ja false = .nichtGeregelt ∧
    gemeinsamFuehren true false .nein false true .nein false = .besteht ∧
    gemeinsamFuehren true false .nein false false .ja false = .besteht ∧
    gemeinsamFuehren true false .nein false false .nein true = .nichtGeregelt ∧
    gemeinsamFuehren false false .offen false false .nein false = .offen := by
  decide

/-- Das Kriterium, das bei gemeinsamer Führung die Zuständigkeit bestimmt. -/
inductive Rang where
  | besondereVorschrift
  | hoehereOrdnung
  | unmittelbarerTaeter
  | zuvorkommen
  deriving DecidableEq, Repr

/-- § 26 Abs 2 Satz 1 und 2: Bei der Bestimmung der Zuständigkeit sind besondere Vorschriften anderer Gesetze zu beachten (Satz 1). Des Weiteren zieht die
    Staatsanwaltschaft, die für eine Straftat zuständig ist, für die im Hauptverfahren ein Gericht höherer Ordnung zuständig wäre, das Verfahren wegen anderer
    Straftaten an sich; im Übrigen entscheidet die Zuständigkeit für den unmittelbaren Täter, sonst das Zuvorkommen (Satz 2). Die Reihenfolge ist: besondere Vorschrift,
    höhere Ordnung, unmittelbarer Täter, Zuvorkommen.
    * @key p26/abs2/satz1
    * @key p26/abs2/satz2 -/
def massgeblichesKriterium (besondereVorschriftAnwendbar gerichtHoehererOrdnung unmittelbarerTaeterZustaendig : Bool) : Rang :=
  if besondereVorschriftAnwendbar then .besondereVorschrift
  else if gerichtHoehererOrdnung then .hoehereOrdnung
  else if unmittelbarerTaeterZustaendig then .unmittelbarerTaeter
  else .zuvorkommen

/-- Die Rangfolge der Kriterien. -/
theorem rangfolge_zustaendigkeit_beispiele :
    massgeblichesKriterium true true true = .besondereVorschrift ∧ massgeblichesKriterium false true true = .hoehereOrdnung ∧
    massgeblichesKriterium false false true = .unmittelbarerTaeter ∧ massgeblichesKriterium false false false = .zuvorkommen := by
  decide

/-! ## § 27: Trennung -/

/-- Die Gründe der Trennung, die § 27 nennt (‚insbesondere‘, also nicht abschließend), und sonstige. -/
inductive Trennungsgrund where
  | verzoegerungenVermeiden
  | geheimhaltungsinteresseWahren
  | haftVerkuerzen
  | sonstiger
  deriving DecidableEq, Repr

/-- § 27: Die Staatsanwaltschaft kann auf Antrag des Beschuldigten oder von Amts wegen anordnen, dass das Ermittlungsverfahren wegen einzelner Straftaten oder gegen
    einzelne Beschuldigte getrennt zu führen ist, insbesondere um Verzögerungen zu vermeiden, schutzwürdige Geheimhaltungsinteressen zu wahren oder die Haft zu
    verkürzen. Die Befugnis hat die Staatsanwaltschaft (auch die WKStA); ob ein Antrag vorliegt und welcher Grund besteht, ändert nichts (Antrag oder von Amts wegen;
    ‚insbesondere‘ nicht abschließend). Für andere Stellen sagt § 27 nichts (nicht geregelt).
    * @key p27/t1 -/
def trennungAnordnen (s : Stelle) (_antragDesBeschuldigten : Bool) (_grund : Trennungsgrund) : Ausgang :=
  match s with
  | .staatsanwaltschaft | .wksta => .besteht
  | _ => .nichtGeregelt

/-- Antrag und Grund ändern nichts: Die Befugnis besteht von Amts wegen und gleich aus welchem Grund. -/
theorem trennung_antrag_und_grund_egal (s : Stelle) (g g' : Trennungsgrund) :
    trennungAnordnen s true g = trennungAnordnen s false g' := by
  cases s <;> rfl

/-- Brücke zu den Rechten des Beschuldigten: Das Recht auf Verfahrenstrennung (§ 49 Abs 1 Z 13) verweist auf § 27, und die Staatsanwaltschaft hat die Befugnis. -/
theorem trennung_recht_verweist_auf_27 :
    Rechte.Beschuldigtenrecht.verweis .verfahrenstrennung = [27] ∧ trennungAnordnen .staatsanwaltschaft true .haftVerkuerzen = .besteht ∧
    trennungAnordnen .kriminalpolizei true .sonstiger = .nichtGeregelt ∧
    trennungAnordnen .wksta false .geheimhaltungsinteresseWahren = .besteht ∧ trennungAnordnen .gericht true .sonstiger = .nichtGeregelt := by
  decide

/-! ## §§ 28, 28a: Abnahme, Übertragung und Zuständigkeitskonflikte -/

/-- Anlass der Prüfung: ein Ermittlungsverfahren oder die Prüfung, von der Einleitung abzusehen (§ 197a). -/
inductive Anlass where
  | ermittlungsverfahren
  | absehenVonEinleitung
  deriving DecidableEq, Repr

/-- Die Fälle des § 28 Abs 1 Satz 2, in denen ein wichtiger Grund vorliegen kann. -/
inductive Befangenheitsfall where
  | organDerselbenStaatsanwaltschaft
  | richterImSprengel
  | organDerSicherheitsbehoerde
  deriving DecidableEq, Repr

/-- § 28 Abs 1 Satz 2: Ein wichtiger Grund kann auch vorliegen, wenn das Verfahren gegen ein Organ derselben Staatsanwaltschaft, einen Richter des Gerichts im Sprengel oder ein
    Organ der Sicherheitsbehörde zu führen ist. ‚Kann‘: Bei einer solchen Fallgruppe bleibt ein sonst verneinter Grund offen; ein bejahter bleibt bejaht.
    * @key p28/abs1/satz2 -/
def wichtigerGrund28 (sonstigerGrund : Wertung) (fall : Option Befangenheitsfall) : Wertung :=
  match fall with
  | none => sonstigerGrund
  | some _ => Wertung.oder sonstigerGrund .offen

/-- Die Fallgruppe macht aus ‚nein‘ ein ‚offen‘ und ändert ‚ja‘ nicht. -/
theorem wichtiger_grund_fallgruppe :
    wichtigerGrund28 .nein (some .richterImSprengel) = .offen ∧ wichtigerGrund28 .ja (some .richterImSprengel) = .ja ∧
    wichtigerGrund28 .nein none = .nein ∧ wichtigerGrund28 .offen (some .organDerSicherheitsbehoerde) = .offen := by
  decide

/-- § 28 Abs 1 Satz 3 und 4 und § 28a: Wer entscheidet: die Oberstaatsanwaltschaft; unterstehen die Staatsanwaltschaften verschiedenen Oberstaatsanwaltschaften, die
    Generalprokuratur (Satz 3), gleiches gilt für den Zuständigkeitskonflikt (Satz 4); bei einem Konflikt mit der WKStA oder wenn der WKStA ein Verfahren abgenommen werden soll,
    entscheidet die Generalprokuratur (§ 28a).
    * @key p28/abs1/satz3
    * @key p28/abs1/satz4
    * @key p28a/t1/satz1
    * @key p28a/t1/satz2 -/
def entscheidendeStelle (verschiedeneOberstaatsanwaltschaften wkstaBeteiligt : Bool) : Stelle :=
  if verschiedeneOberstaatsanwaltschaften || wkstaBeteiligt then .generalprokuratur else .oberstaatsanwaltschaft

/-- Die entscheidende Stelle hängt nicht von der Reihenfolge der beiden Angaben ab (Gleichwertigkeit der Mutanten mit vertauschten Argumenten, siehe Mutationstest). -/
theorem entscheidende_stelle_symmetrisch (v w : Bool) : entscheidendeStelle v w = entscheidendeStelle w v := by
  cases v <;> cases w <;> rfl

/-- Beispiele: Oberstaatsanwaltschaft im eigenen Sprengel, Generalprokuratur bei verschiedenen Oberstaatsanwaltschaften und bei Beteiligung der WKStA. -/
theorem entscheidende_stelle_beispiele :
    entscheidendeStelle false false = .oberstaatsanwaltschaft ∧ entscheidendeStelle true false = .generalprokuratur ∧
    entscheidendeStelle false true = .generalprokuratur ∧ entscheidendeStelle true true = .generalprokuratur := by
  decide

/-- § 28 Abs 1 Satz 1 und Abs 2: Die Oberstaatsanwaltschaft kann von Amts wegen oder auf Antrag aus Gründen der öffentlichen Sicherheit oder aus anderen wichtigen Gründen
    ein Verfahren der zuständigen Staatsanwaltschaft abnehmen und innerhalb ihres Sprengels einer anderen Staatsanwaltschaft übertragen; das gilt auch, wenn das Absehen von
    der Einleitung eines Ermittlungsverfahrens zu prüfen ist (Abs 2). Die entscheidende Stelle (siehe `entscheidendeStelle`) hat die Befugnis, wenn ein wichtiger Grund
    vorliegt (ja: besteht, nein: ausgeschlossen); die Oberstaatsanwaltschaft nur, wenn sie innerhalb ihres Sprengels überträgt. Bei verschiedenen Oberstaatsanwaltschaften hat
    die Oberstaatsanwaltschaft die Befugnis nicht (Lesart, siehe Spannungen); die Generalprokuratur ohne einen Fall nach Satz 3, Satz 4 oder § 28a nichts (nicht geregelt).
    * @key p28/abs1/satz1
    * @key p28/abs2 -/
def abnahmeUndUebertragung (s : Stelle) (verschiedeneOberstaatsanwaltschaften wkstaBeteiligt : Bool) (wichtigerGrundWertung : Wertung)
    (_anlass : Anlass) (zielInnerhalbSprengel : Bool) : Ausgang :=
  if s = entscheidendeStelle verschiedeneOberstaatsanwaltschaften wkstaBeteiligt then
    (if s = .oberstaatsanwaltschaft && !zielInnerhalbSprengel then .ausgeschlossen else Ausgang.vonWertungAusloesend wichtigerGrundWertung)
  else if s = .oberstaatsanwaltschaft then .ausgeschlossen
  else .nichtGeregelt

/-- Beispiele zur Abnahme. -/
theorem abnahme_28_beispiele :
    abnahmeUndUebertragung .oberstaatsanwaltschaft false false .ja .ermittlungsverfahren true = .besteht ∧
    abnahmeUndUebertragung .oberstaatsanwaltschaft false false .nein .ermittlungsverfahren true = .ausgeschlossen ∧
    abnahmeUndUebertragung .oberstaatsanwaltschaft false false .ja .ermittlungsverfahren false = .ausgeschlossen ∧
    abnahmeUndUebertragung .oberstaatsanwaltschaft true false .ja .ermittlungsverfahren true = .ausgeschlossen ∧
    abnahmeUndUebertragung .generalprokuratur true false .ja .ermittlungsverfahren false = .besteht ∧
    abnahmeUndUebertragung .generalprokuratur false false .ja .ermittlungsverfahren true = .nichtGeregelt ∧
    abnahmeUndUebertragung .staatsanwaltschaft false false .ja .ermittlungsverfahren true = .nichtGeregelt ∧
    abnahmeUndUebertragung .oberstaatsanwaltschaft false false .offen .ermittlungsverfahren true = .offen := by
  decide

/-- Die Prüfung der Absehung von der Einleitung (§ 197a) gilt gleich wie das Ermittlungsverfahren (Abs 2): Der Anlass ändert nichts. -/
theorem abnahme_anlass_egal (s : Stelle) (v w : Bool) (g : Wertung) (z : Bool) :
    abnahmeUndUebertragung s v w g .ermittlungsverfahren z = abnahmeUndUebertragung s v w g .absehenVonEinleitung z := rfl

/-- § 28 Abs 1 Satz 4 und § 28a: Wer einen Zuständigkeitskonflikt entscheidet: die entscheidende Stelle; für andere Stellen sagt der Text nichts (nicht geregelt). -/
def entscheidetKonflikt (s : Stelle) (verschiedeneOberstaatsanwaltschaften wkstaBeteiligt : Bool) : Ausgang :=
  if s = entscheidendeStelle verschiedeneOberstaatsanwaltschaften wkstaBeteiligt then .besteht else .nichtGeregelt

/-- Beispiele zum Konflikt. -/
theorem konflikt_beispiele :
    entscheidetKonflikt .generalprokuratur true false = .besteht ∧ entscheidetKonflikt .oberstaatsanwaltschaft true false = .nichtGeregelt ∧
    entscheidetKonflikt .generalprokuratur false true = .besteht ∧ entscheidetKonflikt .oberstaatsanwaltschaft false false = .besteht := by
  decide

/-- RS0123445: Eine Abtretung des einen Verfahrens zur Verbindung mit dem anderen kommt nur in Frage, wenn beide Verfahren im selben Stadium des Ermittlungs- oder des
    Hauptverfahrens sind; sind sie es, folgt daraus allein nichts (nicht geregelt).
    * Rechtsprechung zu § 28. -/
def abtretungZurVerbindung (a b : Verfahrensabschnitt) : Ausgang :=
  if a = b && a ≠ .rechtsmittelverfahren then .nichtGeregelt else .ausgeschlossen

/-- Wer den Konflikt im jeweiligen Stadium entscheidet (RS0123445): im Ermittlungsverfahren die entscheidende Stelle des § 28, im Hauptverfahren das gemeinsam
    übergeordnete Gericht, sonst niemand. -/
def konfliktEntscheider (ab : Verfahrensabschnitt) (verschiedeneOberstaatsanwaltschaften wkstaBeteiligt : Bool) : Option Stelle :=
  match ab with
  | .ermittlungsverfahren => some (entscheidendeStelle verschiedeneOberstaatsanwaltschaften wkstaBeteiligt)
  | .hauptverfahren => some .gericht
  | .rechtsmittelverfahren => none

/-- Beispiele zu RS0123445. -/
theorem abtretung_zur_verbindung_beispiele :
    abtretungZurVerbindung .ermittlungsverfahren .ermittlungsverfahren = .nichtGeregelt ∧
    abtretungZurVerbindung .hauptverfahren .hauptverfahren = .nichtGeregelt ∧
    abtretungZurVerbindung .ermittlungsverfahren .hauptverfahren = .ausgeschlossen ∧
    abtretungZurVerbindung .rechtsmittelverfahren .rechtsmittelverfahren = .ausgeschlossen ∧
    konfliktEntscheider .ermittlungsverfahren true false = some .generalprokuratur ∧
    konfliktEntscheider .hauptverfahren true false = some .gericht ∧
    konfliktEntscheider .rechtsmittelverfahren true false = none ∧
    konfliktEntscheider .ermittlungsverfahren false false = some .oberstaatsanwaltschaft ∧
    konfliktEntscheider .ermittlungsverfahren false true = some .generalprokuratur := by
  decide

/-- Wie ein Wechsel der Zuständigkeit zustande kommt. -/
inductive Wechsel where
  /-- Abtretung wegen Unzuständigkeit nach § 25a. -/
  | abtretung25a
  /-- Entscheidung eines Zuständigkeitskonflikts nach § 28 Satz 4. -/
  | konfliktentscheidung28
  /-- Delegierung nach § 28 Satz 1 (Änderung der Zuständigkeit durch Behördenakt). -/
  | delegierung28
  deriving DecidableEq, Repr

/-- RS0132990, RS0130189: Bei der Abtretung nach § 25a entscheidet das bisherige Gericht über die im Zeitpunkt der Abtretung offenen Anträge, Einsprüche und Beschwerden
    (§ 36 Abs 2); bei der Entscheidung eines Zuständigkeitskonflikts gilt das analog. Bei der Delegierung nach § 28 Satz 1 gilt es nicht, die Übertragung schlägt auf die
    gerichtliche Zuständigkeit durch (ausgeschlossen; von unaufschiebbaren Verfahrenshandlungen abgesehen).
    * Rechtsprechung zu §§ 25a und 28. -/
def gerichtBleibtFuerOffeneAntraege (w : Wechsel) : Ausgang :=
  match w with
  | .abtretung25a | .konfliktentscheidung28 => .besteht
  | .delegierung28 => .ausgeschlossen

/-- Die Abtretung und die Konfliktentscheidung lassen das bisherige Gericht zuständig, die Delegierung nicht. -/
theorem gericht_bleibt_beispiele :
    gerichtBleibtFuerOffeneAntraege .abtretung25a = .besteht ∧ gerichtBleibtFuerOffeneAntraege .konfliktentscheidung28 = .besteht ∧
    gerichtBleibtFuerOffeneAntraege .delegierung28 = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
