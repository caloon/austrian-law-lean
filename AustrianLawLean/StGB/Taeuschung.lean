import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Täuschung (§ 108 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 108 (`NOR40173631`).

§ 108 schützt vor listigen Schädigungen, die kein Betrug sind: Der Täter fügt einem anderen **absichtlich** einen Schaden in dessen Rechten zu, indem er ihn oder einen Dritten durch Täuschung über Tatsachen zu einer Handlung,
Duldung oder Unterlassung verleitet. Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen) und von der **Verfolgbarkeit**
(Ermächtigungsdelikt, Abs 3). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden.

Zitate:
* **§ 108 Abs 1 StGB:** „Wer einem anderen in seinen Rechten dadurch absichtlich einen Schaden zufügt, daß er ihn oder einen Dritten durch Täuschung über Tatsachen zu einer Handlung, Duldung oder Unterlassung verleitet, die den Schaden herbeiführt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 108 Abs 2 StGB:** „Hoheitsrechte gelten nicht als Rechte im Sinn des Abs. 1.“
* **§ 108 Abs 3 StGB:** „Der Täter ist nur mit Ermächtigung des in seinen Rechten Verletzten zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 108 (76 Treffer, 10 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 108, OGH RS0093030** (`ECLI:AT:OGH0002:1975:RS0093030`, 12Os96/75; 10Os35/87 (10Os36/87); 13Os137/87; …; 2014-04-03): »§ 108 StGB umfaßt auch ein nicht mit Bereicherungsvorsatz im Sinne des § 146 StGB auf eine Vermögensschädigung gerichtetes listiges Verhalten.« Das trägt, dass das Modell keinen Bereicherungsvorsatz verlangt: Das Feld `bereicherungsvorsatz` ist wirkungslos (`bereicherung_unerheblich`).
* **§ 108, OGH RS0093208** (`ECLI:AT:OGH0002:1980:RS0093208`, 11Os116/80; 11Os95/85; 13Os61/11m; 2011-07-14): »Eine Täuschung (im Sinne des § 146 StGB) als Einwirkung auf das Vorstellungsbild eines anderen kann nur gegenüber physischen Personen stattfinden.« Der Rechtssatz betrifft den Betrug (§ 146); die Übertragung auf § 108 ist Analogie. Das Modell führt die Täuschung als Wertung `taeuschung`; ob der Adressat eine physische Person ist, entscheidet der Aufrufer.
* **§ 108, OGH RS0093165** (`ECLI:AT:OGH0002:1986:RS0093165`, 12Os136/85; 11Os68/11a; 2011-08-25): »mangels Schädigung anderer konkreter Rechte - Täuschung zu verantworten« Das trägt das Feld `schadenInRechten`: Ohne Schädigung in konkreten Rechten fehlt der Tatbestand (hier: eines Sozialversicherungsträgers). Im entschiedenen Fall ging es um den Vermögensschaden.
* **§ 108, OGH RS0093218** (`ECLI:AT:OGH0002:1975:RS0093218`, 9Os71/75; 9Os6/78; 12Os10/80; …; 2012-08-09): »es wird jedoch dadurch vorgetäuscht, befugterweise ein Ersatzkennzeichen im Sinne des § 51 Abs 3 KFG angebracht zu haben, weshalb Täuschung gemäß § 108 StGB vorliegt« Anwendungsfall (Vortäuschen einer Befugnis); nicht modelliert.
* **§ 108, OGH RS0093293** (`ECLI:AT:OGH0002:1980:RS0093293`, 9Os162/79 (9Os163/79); 11Os29/83; 15Os145/07y (15Os146/07w; …; 2023-08-29): »Es besteht daher nur Haftung wegen § 108 StGB (gegebenenfalls auch nach § 223 Abs 2 StGB).« Konkurrenz mit Urkundendelikten, nicht modelliert.
* **§ 108, OGH RS0090540** (`ECLI:AT:OGH0002:1984:RS0090540`, 10Os182/84; 13Os192/84; 11Os36/05m; 2005-07-26): »Versuchte Täuschung, wenn sich das Opfer zur Gestattung eines Geschlechtsverkehrs nicht - wie vom Täter angenommen - auf Grund der vorgetäuschten Zusage einer Gegenleistung, sondern aus Angst bereitfand« Versuch (§ 15), nicht modelliert; der Rechtssatz zeigt, dass die Ursächlichkeit der Täuschung für die Handlung zum Tatbestand gehört (Feld `verleitet`).

* **§ 108, OGH RS0093326** (`ECLI:AT:OGH0002:1978:RS0093326`, 13Os165/77; 13Os66/78 (13Os67/78); 13Os49/78; …; 2012-10-02): »Konkretes (durch § 302 StGB geschütztes) Recht des Staates auf Ahndung strafbarer Rechtsbrüche.« Die vier Rechtssätze RS0093326, RS0093035, RS0093070 und RS0093047 sind im RIS zugleich § 108 und § 302 zugeordnet und handeln vom konkreten Recht des Staates (Strafverfolgung, Strafvollzug). Sie sagen nicht, ob ein solches Recht ein Hoheitsrecht im Sinn des Abs 2 ist; das Modell leitet daraus nichts ab (siehe Spannungen).
* **§ 108, OGH RS0093035** (`ECLI:AT:OGH0002:1980:RS0093035`, 9Os183/79; 12Os79/82; 13Os112/87; …; 2021-06-29): »Korrekter Strafvollzug als konkretes staatliches Recht (hier: Vereitelung wesentlicher Strafzwecke und des Rechts auf Aufrechterhaltung der Sicherheit und Ordnung in einem Gefangenenhaus durch Beförderung unzensurierter Briefe und Geldsendungen).« Strafvollzug als konkretes staatliches Recht; wie RS0093326, ohne Aussage zu Abs 2. RS0093070 (Strafverfolgung) und RS0093047 (Strafvollzugszwecke) sind gelesen und gleichen sich; sie werden hier nicht im Wortlaut wiederholt.

## Spannungen

* **Hoheitsrechte (Abs 2) und staatliche Rechte:** Abs 2 nimmt Hoheitsrechte aus dem Begriff „Rechte“ aus. Welche staatlichen Rechte darunter fallen, sagt der Wortlaut nicht. Die gelesenen Rechtssätze RS0093326 und RS0093035 sprechen von konkreten Rechten des Staates (Ahndung strafbarer Rechtsbrüche, Strafvollzug), ohne den Begriff des Hoheitsrechts zu verwenden; ob solche Rechte „Rechte“ im Sinn des Abs 1 oder Hoheitsrechte im Sinn des Abs 2 sind, ist nicht belegt. Das Modell trägt die Frage als Wertung `hoheitsrecht` und lässt sie offen.

## Befunde

* **Absicht, nicht bloß Vorsatz (`ohne_absicht_kein_tatbestand`):** § 108 verlangt Absicht zur Schadenszufügung („absichtlich“); bedingter Vorsatz genügt nicht. Fehlt die Absicht (`nein`), ist der Tatbestand nicht erfüllt, was die übrigen Wertungen auch sind.
* **Kein Bereicherungsvorsatz (`bereicherung_unerheblich`):** Ob der Täter sich bereichern wollte, ändert nichts (RS0093030); das unterscheidet § 108 vom Betrug.
* **Hoheitsrechte (`hoheitsrecht_kein_tatbestand`):** Ist das verletzte Recht ein Hoheitsrecht, ist § 108 nicht erfüllt (Abs 2); das sagt nichts über andere Delikte.
* **Verfolgbarkeit (`verfolgbarkeit_ausgaenge`):** Ohne Ermächtigung des Verletzten ist die Tat nicht zu verfolgen (Abs 3); das ist ein Prozesshindernis und ändert den Tatbestand nicht. Es bleibt bei „offen“, wenn die Ermächtigung offen ist.
* **Vergehen (`rahmen_vergehen`):** Bis zu einem Jahr oder bis zu 720 Tagessätze, also ein Vergehen (§ 17 Abs 2).
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Täuschung über Tatsachen, Verleiten, Schaden, Rechte, Hoheitsrecht, Absicht, Ermächtigung), sind Wertungen des Aufrufers. Die Absicht (Abs 1) ist eine Wertung `absicht` über den Schaden; sie ist von dem Vorsatz hinsichtlich der übrigen Merkmale getrennt, der nach § 7 Abs 1 verlangt wird (Wertung `vorsatz`).

## Nicht modelliert

* Konkurrenz mit Betrug und Urkundendelikten (RS0093293), Versuch (RS0090540), Rechtswidrigkeit und Schuld, Strafzumessung, Verjährung.
* Die einzelnen Formen der Täuschung, der Schadensbegriff und die Rechtsprechung zu § 108, soweit sie nicht in den zehn gelesenen Rechtssätzen steht (66 weitere Treffer, nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Taeuschung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer oder niedrigerer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- § 108 Abs 1: bis zu einem Jahr oder bis zu 720 Tagessätzen.
    @key p108/abs1 -/
def rahmen108 : Strafrahmen := ⟨0, 12, some 720⟩

/-- **Satz (Grenzen beidseitig):** Der Rahmen lässt 12 Monate und 720 Tagessätze zu, 13 Monate und 721 Tagessätze nicht. -/
theorem rahmen_grenzen :
    rahmen108.zulaessig 12 = true ∧ rahmen108.zulaessig 13 = false ∧
    rahmen108.geldstrafeZulaessig 720 = true ∧ rahmen108.geldstrafeZulaessig 721 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen108.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17 Abs 2):** § 108 ist auch bei Vorsatz ein Vergehen (nicht mehr als drei Jahre). -/
theorem rahmen_vergehen : AllgemeinerTeil.deliktsart true (alsDrohung rahmen108) = .vergehen := by
  decide

/-- Der Sachverhalt für § 108. Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Täuschung über Tatsachen (Wertung). -/
  taeuschung : Wertung := .offen
  /-- Der Getäuschte oder ein Dritter wird dadurch zu einer Handlung, Duldung oder Unterlassung verleitet (Wertung; Ursächlichkeit der Täuschung). -/
  verleitet : Wertung := .offen
  /-- Die Handlung, Duldung oder Unterlassung führt einen Schaden herbei, und zwar einem anderen in seinen Rechten (Wertung). -/
  schadenInRechten : Wertung := .offen
  /-- Das verletzte Recht ist ein Hoheitsrecht (Abs 2; Wertung; `ja` schließt den Tatbestand aus). -/
  hoheitsrecht : Wertung := .offen
  /-- Der Täter handelt absichtlich in Bezug auf den Schaden (Wertung; „absichtlich“ in Abs 1). -/
  absicht : Wertung := .offen
  /-- Vorsatz hinsichtlich der übrigen Merkmale (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Der Täter wollte sich oder einen Dritten bereichern (Wertung). Ohne Einfluss auf das Ergebnis (RS0093030, `bereicherung_unerheblich`). -/
  bereicherungsvorsatz : Wertung := .offen
  deriving Repr

/-- § 108 Abs 1 und 2: Täuschung, Verleiten, Schaden in Rechten, die keine Hoheitsrechte sind, Absicht und Vorsatz (Kleene-„und“).
    @key p108/abs1 @key p108/abs2 -/
def tatbestand (s : Sachverhalt) : Wertung :=
  und (und (und s.taeuschung s.verleitet) (und s.schadenInRechten (nicht s.hoheitsrecht))) (und s.absicht s.vorsatz)

/-- § 108: Kein Tatbestand bei feststehendem Mangel, offen bei offener Wertung, sonst bis zu einem Jahr oder 720 Tagessätze.
    @key p108/abs1 -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  match tatbestand s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen108

/-- Die Verfolgbarkeit nach Abs 3: Die Tat ist nur mit Ermächtigung des in seinen Rechten Verletzten zu verfolgen. -/
inductive Verfolgbarkeit where
  /-- Die Ermächtigung liegt vor (feststehend): Die Tat ist zu verfolgen. -/
  | verfolgbar
  /-- Die Ermächtigung fehlt (feststehend): Die Tat ist nicht zu verfolgen. Das sagt nichts über den Tatbestand. -/
  | nichtVerfolgbarOhneErmaechtigung
  /-- Nicht entschieden, ob die Ermächtigung vorliegt. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 3: Verfolgbarkeit je nach Ermächtigung des Verletzten (Wertung des Aufrufers).
    @key p108/abs3 -/
def verfolgbarkeit (ermaechtigung : Wertung) : Verfolgbarkeit :=
  match ermaechtigung with
  | .ja => .verfolgbar
  | .nein => .nichtVerfolgbarOhneErmaechtigung
  | .offen => .offen

/-- Ein Sachverhalt, in dem § 108 voll erfüllt ist (Beispiel). -/
def voll : Sachverhalt :=
  { taeuschung := .ja, verleitet := .ja, schadenInRechten := .ja, hoheitsrecht := .nein, absicht := .ja, vorsatz := .ja, bereicherungsvorsatz := .nein }

/-- Das Beispiel `voll` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll_entschieden :
    voll.taeuschung ≠ .offen ∧ voll.verleitet ≠ .offen ∧ voll.schadenInRechten ≠ .offen ∧ voll.hoheitsrecht ≠ .offen ∧ voll.absicht ≠ .offen ∧ voll.vorsatz ≠ .offen ∧ voll.bereicherungsvorsatz ≠ .offen := by
  decide

/-- Befund (§ 108, alle Ausgänge): Voller Sachverhalt: Rahmen; jedes verneinte Merkmal: kein Tatbestand; Hoheitsrecht: kein Tatbestand; offene Wertung: `offen`; ein verneintes Merkmal schlägt ein offenes. -/
theorem beurteile_ausgaenge :
    beurteile voll = .strafbar rahmen108 ∧
    beurteile { voll with taeuschung := .nein } = .keinTatbestand ∧
    beurteile { voll with verleitet := .nein } = .keinTatbestand ∧
    beurteile { voll with schadenInRechten := .nein } = .keinTatbestand ∧
    beurteile { voll with hoheitsrecht := .ja } = .keinTatbestand ∧
    beurteile { voll with absicht := .nein } = .keinTatbestand ∧
    beurteile { voll with vorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with taeuschung := .offen } = .offen ∧
    beurteile { voll with verleitet := .offen } = .offen ∧
    beurteile { voll with schadenInRechten := .offen } = .offen ∧
    beurteile { voll with hoheitsrecht := .offen } = .offen ∧
    beurteile { voll with absicht := .offen } = .offen ∧
    beurteile { voll with vorsatz := .offen } = .offen ∧
    beurteile { voll with taeuschung := .offen, absicht := .nein } = .keinTatbestand := by
  decide

/-- **Satz (Absicht nötig):** Ohne Absicht ist § 108 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_absicht_kein_tatbestand (s : Sachverhalt) (h : s.absicht = .nein) : beurteile s = .keinTatbestand := by
  unfold beurteile tatbestand
  cases s.taeuschung <;> cases s.verleitet <;> cases s.schadenInRechten <;> cases s.hoheitsrecht <;> cases s.vorsatz <;> simp [h, und, nicht]

/-- **Satz (Abs 2):** Ist das verletzte Recht ein Hoheitsrecht, ist § 108 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem hoheitsrecht_kein_tatbestand (s : Sachverhalt) (h : s.hoheitsrecht = .ja) : beurteile s = .keinTatbestand := by
  unfold beurteile tatbestand
  cases s.taeuschung <;> cases s.verleitet <;> cases s.schadenInRechten <;> cases s.absicht <;> cases s.vorsatz <;> simp [h, und, nicht]

/-- **Satz (RS0093030):** Ob der Täter bereichern wollte, ändert nichts am Ergebnis. -/
theorem bereicherung_unerheblich (s : Sachverhalt) (w : Wertung) :
    beurteile { s with bereicherungsvorsatz := w } = beurteile s := by
  rfl

/-- Befund (Abs 3, Verfolgbarkeit): Ermächtigung ja, nein, offen. -/
theorem verfolgbarkeit_ausgaenge :
    verfolgbarkeit .ja = .verfolgbar ∧ verfolgbarkeit .nein = .nichtVerfolgbarOhneErmaechtigung ∧ verfolgbarkeit .offen = .offen := by
  decide

/-- **Satz (offen bleibt offen):** Ist der Tatbestand offen, ist das Ergebnis `offen`, nie ein Rahmen und nie `keinTatbestand`. -/
theorem offen_bleibt_offen (s : Sachverhalt) (h : tatbestand s = .offen) : beurteile s = .offen := by
  unfold beurteile
  rw [h]

end AustrianLawLean.StGB.Taeuschung
