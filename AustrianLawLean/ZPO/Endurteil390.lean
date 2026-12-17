import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Endurteil (§ 390 ZPO)

Das Modul erfasst das Endurteil: die Pflicht, bei Entscheidungsreife nach durchgeführter Verhandlung und stattgefundener Beweisaufnahme durch Urteil zu entscheiden (Abs 1), und dasselbe für den einen reifen von mehreren zu gleichzeitiger Verhandlung verbundenen Prozessen (Abs 2). Dazu kommen die Rechtssätze des Obersten Gerichtshofs, die bestimmen, was ein Urteil im Sinn der Vorschrift ist (maßgebende Form, Nichturteil, erkennendes Gericht, Rechtsgestaltung). Wo der Text einen unbestimmten Begriff nennt („zur Endentscheidung reif“), ist er eine Wertung der Eingabe.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 390 (`NOR12020526`).

Zitate:
* **§ 390 ZPO:**
  * § 390 Abs 1: „Wenn der Rechtsstreit nach den Ergebnissen der durchgeführten Verhandlung und der stattgefundenen Beweisaufnahme zur Endentscheidung reif ist, hat das Gericht diese Entscheidung durch Urtheil zu fällen (Endurtheil).“
  * § 390 Abs 2: „Dasselbe gilt, wenn von mehreren zum Zwecke gleichzeitiger Verhandlung verbundenen Processen nur einer zur Endentscheidung reif ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 390 (12 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 390, OGH **RS0040727** (`ECLI:AT:OGH0002:1958:RS0040727`, 1Ob263/58; 5Ob140/73; 7Ob255/75 (7Ob256/75); 2Ob518/77; 1Ob716/81; 6Ob590/83; 1Ob504/90; 1Ob711/89; 6Ob111/19w; 8Ob56/19x; 7Ob13/21v; 1Ob63/23f; 3Ob67/23h; 2Ob31/24h; 7Ob132/24y; 2Ob11/26w; 10ObS12/26a; 8Ob45/26i; 9Ob44/26z; 10ObS89/26z; 2026-10-19): »Für die Beurteilung, ob ein Urteil oder ein Beschluss vorliegt, ist nicht die tatsächlich gewählte, sondern die vom Gesetz vorgesehene Form der Entscheidung maßgebend. Hat also das Erstgericht das Klagebegehren auf Feststellung der außerehelichen Vaterschaft mit Urteil deshalb abgewiesen, weil bereits die Vaterschaft eines anderen Mannes rechtskräftig festgestellt wurde, demnach rechtskräftig entschiedene Streitsache vorliegt, und hat das Berufungsgericht das Ersturteil mit Urteil aus demselben Grunde bestätigt, so liegen in Wirklichkeit zwei übereinstimmende Beschlüsse vor, sodass ein Revisionsrekurs gemäß § 528 ZPO unzulässig ist.« Einordnung: Für die Beurteilung, ob ein Urteil oder ein Beschluss vorliegt, ist nicht die tatsächlich gewählte, sondern die vom Gesetz vorgesehene Form der Entscheidung maßgebend; modelliert in `massgebendeForm` (Satz `gewaehlte_form_unerheblich`).
* § 390, OGH **RS0040740** (`ECLI:AT:OGH0002:1974:RS0040740`, 5Ob268/74; 4Ob350/74 (4Ob351/74); 6Ob220/74; 6Ob34/75; 3Ob113/75; 7Ob36/75; 2Ob306/74; 4Ob323/75; 4Ob365/74 (4Ob366/74); 10ObS233/98g; 8ObS185/02t; 6Ob80/06t; 8Ob99/16s; 4Ob76/20k; 2020-07-02): »Es liegt ein Nichturteil vor, wenn ein Urteil von einer Person gefällt wurde, die nicht zum Richter oder vom Gesetz zur Ausübung des Richteramtes bestellt wurde. Dies ist auch dann der Fall, wenn bei Senatsgerichtsbarkeit auch nur ein nicht zum Richteramt bestelltes Mitglied an der von diesem Senat gefällten Entscheidung mitgewirkt hat, weil hier der Senat als Ganzes Repräsentant des Staates und damit Träger der Gerichtsbarkeit ist (vgl Fasching III, 563; IV 115; Petschek ZBl 1933,16 f, Sperl, Lehrbuch 702; Wolff, Grundriß des österreichischen Zivilprozeßrechtes 2.Auflage, 261; RZ 1973,217) (Hier Teilnahme eines nicht zum fachmännischen Laienrichter bestellten Kommerzialrates).« Einordnung: Es liegt ein Nichturteil vor, wenn ein Urteil von einer Person gefällt wurde, die nicht zum Richter oder vom Gesetz zur Ausübung des Richteramtes bestellt wurde, auch wenn nur ein Mitglied des Senats nicht bestellt war; modelliert in `nichturteilWegenBesetzung`.
* § 390, OGH **RS0037234** (`ECLI:AT:OGH0002:1981:RS0037234`, 6Ob787/81 (6Ob788/81); 2Ob69/03s; 8Ob89/16w; 2017-02-22): »Liegen verbundene Rechtssachen vor und bestätigt das Rechtsmittelgericht das erstgerichtliche Urteil in einem Verfahren, liegt nunmehr ein diese Rechtssache betreffendes Endurteil im Sinne des § 390 Abs 2 ZPO vor. Dadurch ist, obwohl das Berufungsgericht keinen ausdrücklichen Beschluß auf Aufhebung der Verbindung gemäß § 192 Abs 1 Satz 1 ZPO gefaßt hat, die Verbindung getrennt worden.« Einordnung: Bestätigt das Rechtsmittelgericht in verbundenen Rechtssachen das erstgerichtliche Urteil in einem Verfahren, liegt ein Endurteil im Sinn des Abs 2 vor und die Verbindung ist getrennt, auch ohne ausdrücklichen Beschluss nach § 192 Abs 1 Satz 1; modelliert in `verbindungDurchEndurteilGetrennt`.
* § 390, OGH **RS0062098** (`ECLI:AT:OGH0002:1995:RS0062098`, 4Ob546/95; 1995-07-11): »Wird über eine Forderung entschieden, die nicht mehr besteht, dann ist das Urteil weder nichtig noch ein Nichturteil.« Einordnung: Wird über eine Forderung entschieden, die nicht mehr besteht, ist das Urteil weder nichtig noch ein Nichturteil; modelliert in `urteilUeberErloschenenAnspruchNichturteil`.
* § 390, OGH **RS0013496** (`ECLI:AT:OGH0002:1993:RS0013496`, 3Ob203/93; 1993-12-15): »Rechtsmittel sind nur gegen gerichtliche Entscheidungen, nicht aber gegen bloße Mitteilungen und ähnliches zulässig. Gerichtliche Entscheidungen sind Willenserklärungen des Gerichtes, mit denen es eine Rechtsfolge anordnet oder ausspricht. Ein solcher Fall liegt vor, wenn das Gericht festlegt, daß die betreibende Partei an ihr Anbot gebunden ist und daß bei Vorliegen bestimmter Voraussetzungen der gepfändete Geschäftsanteil nach den Bestimmungen der Exekutionsordnung ohne Rücksicht auf die Zustimmung der Gesellschaft verkauft werden wird.« Einordnung: Rechtsmittel sind nur gegen gerichtliche Entscheidungen zulässig, nicht gegen bloße Mitteilungen; Entscheidungen sind Willenserklärungen des Gerichts, mit denen es eine Rechtsfolge anordnet oder ausspricht; modelliert in `rechtsmittelNurGegenEntscheidung`.
* § 390, OGH **RS0040733** (`ECLI:AT:OGH0002:1984:RS0040733`, 2Ob63/83; 9ObA32/89; 8Ob1655/92; 1992-10-22): »Unter erkennendem Gericht ist jenes zu verstehen, welches durch seinen ausgeübten Entscheidungswillen das Urteil gefällt hat. Maßgebend für die Beurteilung seiner vorschriftsmäßigen Besetzung ist somit der Zeitpunkt der Urteilsfällung.« Einordnung: Erkennendes Gericht ist jenes, das durch seinen ausgeübten Entscheidungswillen das Urteil gefällt hat; für die vorschriftsmäßige Besetzung maßgebend ist der Zeitpunkt der Urteilsfällung; modelliert in `besetzungMassgeblicherZeitpunkt`.
* § 390, OGH **RS0040745** (`ECLI:AT:OGH0002:1976:RS0040745`, 7Ob565/76; 1976-04-08): »Rechtsgestaltende Entscheidungen ändern unmittelbar mit Eintritt ihrer Rechtskraft die Rechtslage.« Einordnung: Rechtsgestaltende Entscheidungen ändern unmittelbar mit Eintritt ihrer Rechtskraft die Rechtslage; modelliert in `rechtslageGeaendertMitRechtskraft`.

Gelesen und als nicht einschlägig gestrichen (Rechtssätze ohne Bezug auf das Endurteil des § 390 (Rechtsmittelverfahren mit Entscheidungen RS0037300, Wirkungen ausländischer Entscheidungen RS0062102, Anspruchskonkurrenz und Wahl des einfacheren Wegs RS0013939)): RS0037300, RS0062102, RS0013939.

## Spannungen

Eine belegte Spannung zwischen Wortlaut und Rechtsprechung gibt es in diesem Abschnitt nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Entscheidungsreife (§ 390 Abs 1):** ‚zur Endentscheidung reif‘ ist eine Wertung der Eingabe; der Text nennt keinen Maßstab (`endurteilZuFaellen`).
* **Mehrere reife Prozesse (§ 390 Abs 2):** Der Text regelt den Fall, dass nur einer der verbundenen Prozesse reif ist; für mehrere reife Prozesse sagt er nichts, das Modell regelt es nicht (`endurteilBeiVerbindung`).
* **„Dasselbe gilt“ (§ 390 Abs 2):** Der Text verweist auf die Pflicht des Abs 1; das Modell überträgt sie auf den reifen Prozess (Ausgang wie in Abs 1).

## Befunde

Das Modul `Endurteil390` bildet § 390 in 9 Definitionen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Endurteil (`endurteil_390_beispiele`):** Die Pflicht des Abs 1, die Übertragung auf den einen reifen Prozess in Abs 2 und die Trennung der Verbindung durch die Bestätigung in einem Verfahren.
* **Form und Nichturteil (`form_390_beispiele`, `gewaehlte_form_unerheblich`, `nichturteil_390_beispiele`):** Die vom Gesetz vorgesehene Form ist maßgebend, nicht die gewählte; Mängel der Besetzung machen das Urteil zum Nichturteil, die Besetzung beurteilt sich nach dem Zeitpunkt der Urteilsfällung.
* **Wirkung (`wirkung_390_beispiele`):** Rechtsmittel nur gegen Entscheidungen; rechtsgestaltende Entscheidungen ändern mit Rechtskraft die Rechtslage.

**Annahmen:**

* Kodierung wie in `Sachverstaendige351`: Pflicht erfüllt = `besteht`, verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* Die Entscheidungsreife nach § 390 Abs 1 und Abs 2 ist eine Wertung der Eingabe (`Wertung`).
* ‚Dasselbe gilt‘ in Abs 2 überträgt die Pflicht des Abs 1 auf den einen reifen Prozess.

## Nicht modelliert

Nicht abgebildet sind der Revisionsrekurs gegen zwei übereinstimmende Beschlüsse nach § 528, den OGH RS0040727 an die maßgebende Form knüpft (Rechtsmittelrecht, eigenes Modul), die Wirkungen ausländischer Entscheidungen (OGH RS0062102) und die Wahl zwischen mehreren Wegen bei Anspruchskonkurrenz (OGH RS0013939).

## Mutationstest

Prüfung mit `tools/mutiere.py` (17. Dezember 2026, `-j 2`): 16 Mutanten, 16 gültig, 16 getötet, 0 überlebt, 0 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (2 von 5):** `form_390_beispiele`, `gewaehlte_form_unerheblich`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (3):** `endurteilZuFaellen`, `massgebendeForm`, `besetzungMassgeblicherZeitpunkt`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen und Bool-Literale tauschen; `befugnis`, `nurWenn` und `Ausgang.ausWertung` gegeneinander tauschen): 3 gebildet, 2 gültig, 2 getötet, 0 überlebt; Definitionen ohne Literal und ohne Tausch (Delegation, Gleichsetzung) durch den gezielten Mutanten unten.
* **Überlebende:** keine.
* **Gezielte Handmutanten (je einer, alle getötet):**
  * `endurteilZuFaellen`: `Ausgang.ausWertung zurEndentscheidungReif` → `.besteht` bricht `endurteil_390_beispiele`.
  * `massgebendeForm`: `vorgesehen` → `_gewaehlt` bricht `form_390_beispiele`, `gewaehlte_form_unerheblich`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 390 ZPO, OGH RS0040727, RS0040740, RS0037234, RS0013496, RS0040733, RS0040745 | `endurteil_390_beispiele`, `form_390_beispiele`, `nichturteil_390_beispiele`, `wirkung_390_beispiele`

namespace AustrianLawLean.ZPO.Endurteil390

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Endurteil (§ 390) -/

/-- Hat das Gericht durch Urteil (Endurteil) zu entscheiden? Pflicht (`besteht`), wenn der Rechtsstreit nach den Ergebnissen der durchgeführten Verhandlung und der stattgefundenen Beweisaufnahme zur Endentscheidung reif ist (Wertung): `ja` besteht, `nein` nichtGeregelt (die Vorschrift regelt dann nichts), `offen` offen.
    * @key p390/abs1 -/
def endurteilZuFaellen (zurEndentscheidungReif : Wertung) : Ausgang :=
  Ausgang.ausWertung zurEndentscheidungReif

/-- Hat das Gericht für einen von mehreren zum Zwecke gleichzeitiger Verhandlung verbundenen Prozessen durch Endurteil zu entscheiden? Pflicht (`besteht`), wenn nur dieser eine zur Endentscheidung reif ist (Wertung); sind die Prozesse nicht verbunden, regelt Abs 2 nichts (`nichtGeregelt`): `ja` besteht, `nein` nichtGeregelt, `offen` offen.
    * @key p390/abs2 -/
def endurteilBeiVerbindung (verbunden : Bool) (nurEinerReif : Wertung) : Ausgang :=
  if verbunden then Ausgang.ausWertung nurEinerReif else .nichtGeregelt

/-- Ist die Verbindung getrennt und ein Endurteil im Sinn des Abs 2 ergangen? Ja (`besteht`; OGH RS0037234), wenn das Rechtsmittelgericht in verbundenen Rechtssachen das erstgerichtliche Urteil in einem Verfahren bestätigt, auch ohne ausdrücklichen Beschluss auf Aufhebung der Verbindung; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 390 Abs 2. -/
def verbindungDurchEndurteilGetrennt (verbunden bestaetigtInEinemVerfahren : Bool) : Ausgang :=
  if verbunden && bestaetigtInEinemVerfahren then .besteht else .nichtGeregelt

/-! ## Form und Nichturteil -/

/-- Die Form einer gerichtlichen Entscheidung. -/
inductive Entscheidungsform where
  /-- Ein Urteil. -/
  | urteil
  /-- Ein Beschluss. -/
  | beschluss
  deriving DecidableEq, Repr

/-- Welche Form hat die Entscheidung? Die vom Gesetz vorgesehene, nicht die tatsächlich gewählte (OGH RS0040727); ein Urteil, das nach dem Gesetz ein Beschluss sein müsste, ist ein Beschluss.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 390. -/
def massgebendeForm (_gewaehlt vorgesehen : Entscheidungsform) : Entscheidungsform :=
  vorgesehen

/-- Liegt ein Nichturteil vor? Ja (`besteht`; OGH RS0040740), wenn ein Mitglied, auch nur eines, an der Entscheidung mitgewirkt hat, das nicht zum Richter oder vom Gesetz zur Ausübung des Richteramtes bestellt war; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 390. -/
def nichturteilWegenBesetzung (mitwirkungEinesNichtBestellten : Bool) : Ausgang :=
  if mitwirkungEinesNichtBestellten then .besteht else .nichtGeregelt

/-- Ist ein Urteil über eine Forderung, die nicht mehr besteht, ein Nichturteil? Nein (`ausgeschlossen`; OGH RS0062098: weder nichtig noch Nichturteil), wenn die Forderung nicht mehr besteht; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 390. -/
def urteilUeberErloschenenAnspruchNichturteil (forderungBesteht : Bool) : Ausgang :=
  if forderungBesteht then .nichtGeregelt else .ausgeschlossen

/-- Der Zeitpunkt, nach dem sich die vorschriftsmäßige Besetzung des erkennenden Gerichts beurteilt. -/
inductive Zeitpunkt390 where
  /-- Die Urteilsfällung (der ausgeübte Entscheidungswille). -/
  | urteilsfaellung
  /-- Ein früherer Zeitpunkt, etwa die Verhandlung. -/
  | frueher
  deriving DecidableEq, Repr

/-- Ist der Zeitpunkt für die vorschriftsmäßige Besetzung des erkennenden Gerichts maßgebend? Ja (`besteht`; OGH RS0040733) für die Urteilsfällung, nein (`ausgeschlossen`) für einen früheren Zeitpunkt.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 390. -/
def besetzungMassgeblicherZeitpunkt (z : Zeitpunkt390) : Ausgang :=
  match z with
  | .urteilsfaellung => .besteht
  | .frueher => .ausgeschlossen

/-! ## Wirkung -/

/-- Ist gegen die Maßnahme ein Rechtsmittel zulässig? Nein (`ausgeschlossen`; OGH RS0013496), wenn sie nur eine Mitteilung und keine Willenserklärung des Gerichts mit Rechtsfolge (Entscheidung) ist; ist sie eine Entscheidung, regelt der Rechtssatz nichts weiter (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 390. -/
def rechtsmittelNurGegenEntscheidung (willenserklaerungMitRechtsfolge : Bool) : Ausgang :=
  if willenserklaerungMitRechtsfolge then .nichtGeregelt else .ausgeschlossen

/-- Ändert die Entscheidung mit Eintritt der Rechtskraft unmittelbar die Rechtslage? Ja (`besteht`; OGH RS0040745), wenn sie rechtsgestaltend und rechtskräftig ist; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 390. -/
def rechtslageGeaendertMitRechtskraft (rechtsgestaltend rechtskraeftig : Bool) : Ausgang :=
  if rechtsgestaltend && rechtskraeftig then .besteht else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- § 390 Abs 1 und 2: Pflicht zum Endurteil, bei Verbindung und nach Bestätigung. -/
theorem endurteil_390_beispiele :
    endurteilZuFaellen .ja = .besteht ∧
    endurteilZuFaellen .nein = .nichtGeregelt ∧
    endurteilZuFaellen .offen = .offen ∧
    endurteilBeiVerbindung true .ja = .besteht ∧
    endurteilBeiVerbindung true .nein = .nichtGeregelt ∧
    endurteilBeiVerbindung true .offen = .offen ∧
    endurteilBeiVerbindung false .ja = .nichtGeregelt ∧
    verbindungDurchEndurteilGetrennt true true = .besteht ∧
    verbindungDurchEndurteilGetrennt true false = .nichtGeregelt ∧
    verbindungDurchEndurteilGetrennt false true = .nichtGeregelt := by decide

/-- Maßgebende Form: Die vom Gesetz vorgesehene Form entscheidet, auch wenn ein Urteil statt eines Beschlusses oder umgekehrt gewählt wurde. -/
theorem form_390_beispiele :
    massgebendeForm .urteil .beschluss = .beschluss ∧
    massgebendeForm .beschluss .urteil = .urteil ∧
    massgebendeForm .urteil .urteil = .urteil ∧
    massgebendeForm .beschluss .beschluss = .beschluss := by decide

/-- **Satz:** Die tatsächlich gewählte Form ist für die Beurteilung der Form unerheblich (OGH RS0040727). -/
theorem gewaehlte_form_unerheblich (g1 g2 v : Entscheidungsform) :
    massgebendeForm g1 v = massgebendeForm g2 v := rfl

/-- Nichturteil und erkennendes Gericht. -/
theorem nichturteil_390_beispiele :
    nichturteilWegenBesetzung true = .besteht ∧
    nichturteilWegenBesetzung false = .nichtGeregelt ∧
    urteilUeberErloschenenAnspruchNichturteil true = .nichtGeregelt ∧
    urteilUeberErloschenenAnspruchNichturteil false = .ausgeschlossen ∧
    besetzungMassgeblicherZeitpunkt .urteilsfaellung = .besteht ∧
    besetzungMassgeblicherZeitpunkt .frueher = .ausgeschlossen := by decide

/-- Rechtsmittel und Rechtsgestaltung. -/
theorem wirkung_390_beispiele :
    rechtsmittelNurGegenEntscheidung true = .nichtGeregelt ∧
    rechtsmittelNurGegenEntscheidung false = .ausgeschlossen ∧
    rechtslageGeaendertMitRechtskraft true true = .besteht ∧
    rechtslageGeaendertMitRechtskraft true false = .nichtGeregelt ∧
    rechtslageGeaendertMitRechtskraft false true = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Endurteil390
