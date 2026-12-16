import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Auszahlung der Leistungen und besondere Umstände (§§ 33, 34 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, KBGG (Gesetzesnummer `20001474`): § 33 (`NOR40247576`), § 34 (`NOR40021485`).

Zitate:
* **§ 33 KBGG:**
  * § 33 Abs 1: „Die Auszahlung der Leistungen nach diesem Bundesgesetz erfolgt jeweils monatlich im Nachhinein auf ein Konto bei einem Zahlungsdienstleister, für das Art. 9 der Verordnung (EU) Nr. 260/2012 zur Festlegung der technischen Vorschriften und der Geschäftsanforderungen für Überweisungen und Lastschriften in Euro, ABl. Nr. L 94 vom 30.03.2012 S. 22 gilt, oder per Post an eine inländische Adresse bis zum Zehnten des Folgemonats.“
  * § 33 Abs 2 Satz 1: „In besonders berücksichtigungswürdigen Fällen, wie zB im Falle einer besonderen finanziellen Notlage oder einer Rückbuchung, kann eine vorzeitige Auszahlung im Höchstausmaß von einem Monatsbetrag unter Bedachtnahme auf die vorliegenden Anspruchstage erfolgen.“
  * § 33 Abs 2 Satz 2: „Diese kann auch vor der Zuerkennung des Anspruches erfolgen, sofern mit der Zuerkennung gerechnet werden kann.“
  * § 33 Abs 2 Satz 3: „Eine wiederholte Vorauszahlung ist jedoch nicht vorzunehmen, wenn sie in der Absicht begehrt wird, die im Abs. 1 festgelegte monatliche Auszahlung zu umgehen.“
  * § 33 Abs 3: „Soweit die nach diesem Bundesgesetz gebührenden Beträge Bruchteile eines Cents ergeben, sind diese kaufmännisch auf einen Cent zu runden.“
  * § 33 Abs 4: „Das von den Leistungsbeziehern zu entrichtende Service-Entgelt für die e-card (§ 31c Abs. 2 und 3 ASVG) ist mit den Leistungen nach diesem Bundesgesetz aufzurechnen.“
  * § 33 Abs 5: „Kann die Höhe des Kinderbetreuungsgeldes nach § 24a Abs. 1 nicht binnen angemessener Frist ermittelt werden, so wird bis zu deren Feststellung ein vorläufiges Kinderbetreuungsgeld in der nach § 24a Abs. 1 Z 1 bis 4 berechneten Höhe, mindestens jedoch in Höhe von 33 € täglich ausgezahlt.“
  * § 33 Abs 6: „Die Bundesministerin für Frauen, Familie, Integration und Medien hat jedes Jahr für das folgende Kalenderjahr die vervielfachten Beträge (§ 3 Abs. 1a, § 24a Abs. 2a und § 24d Abs. 1 letzter Satz) bis spätestens 15. November eines jeden Jahres zu ermitteln und per Verordnung kundzumachen.“
* **§ 34 KBGG:**
  * § 34 Abs 1: „Ist der Bezugsberechtigte handlungsunfähig, so ist die Leistung dessen gesetzlichem Vertreter oder dessen Bevollmächtigtem zur Verwendung für das Kind, für welches Kinderbetreuungsgeld bezogen wird, auszuzahlen.“
  * § 34 Abs 2: „Ist der Bezugsberechtigte trunk-, spiel- oder rauschgiftsüchtig, so kann die Leistung verlässlichen Familienangehörigen oder der Aufenthaltsgemeinde zur Verwendung für das Kind, für das Kinderbetreuungsgeld bezogen wird, ausgezahlt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text: § 33 (0 Treffer), § 34 (0 Treffer); 0 Treffer heißt nur, dass unter der Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Das Modell stützt sich auf den Wortlaut.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 33 Abs 1 sagt „auf ein Konto … oder per Post an eine inländische Adresse bis zum Zehnten des Folgemonats“. Ob die Frist „bis zum Zehnten des Folgemonats“ für beide Wege gilt oder nur für die Post, sagt der Text nicht; das Modell führt beide Lesarten (Lesart), sie weichen genau beim Konto ab (lesarten_weichen_beim_konto_ab) und werden nicht entschieden. Ebenso offen: ob ein Fristende an einem Wochenende verschoben wird (Parameter).
* § 33 Abs 5 nennt als Untergrenze der vorläufigen Zahlung 33 Euro täglich, während der Mindestbetrag des Kinderbetreuungsgeldes als Ersatz des Erwerbseinkommens nach § 24d Abs 1 41,14 Euro beträgt (§ 24d und § 24a im Modul zum Konto und zur Einkommensabhängigkeit, nur im Text genannt). Der Text sagt nicht, warum die vorläufige Zahlung niedriger sein darf; das Modell folgt dem Wortlaut und rechnet 33 Euro.
* § 33 Abs 5 lässt offen, ob die Höchstgrenze nach § 24a Abs 2 auf die „in der nach § 24a Abs. 1 Z 1 bis 4 berechneten Höhe“ anwendbar ist. Das Modell nimmt die berechnete Höhe als Eingabe.
* § 33 Abs 6 verlangt die Kundmachung für das folgende Kalenderjahr „bis spätestens 15. November eines jeden Jahres“; ob die Pflicht in den Jahren entfällt, in denen die Anpassung nach § 51 nicht anzuwenden ist, hängt davon ab, was „für die Kalenderjahre“ meint (siehe Modul zu den Übergangsbestimmungen, Spannungen).
* § 34 Abs 2 sagt „verlässlichen Familienangehörigen oder der Aufenthaltsgemeinde“ und nennt keine Rangfolge; das Modell lässt sie offen.

## Befunde

* **Auszahlung (§ 33 Abs 1; zehnter_grenzen, auszahlung_grenzen, lesarten_weichen_beim_konto_ab):** monatlich im Nachhinein, spätestens am Zehnten des Folgemonats (Lesart offen für das Konto).
* **Vorauszahlung (§ 33 Abs 2; vorauszahlung_beispiele):** höchstens ein Monatsbetrag, in besonderen Fällen, auch vor Zuerkennung, nicht bei Umgehungsabsicht.
* **Rundung (§ 33 Abs 3; runde_grenzen, runde_nahe):** ab einem halben Cent auf, darunter ab; ein halber Cent ist der größtmögliche Abstand.
* **Aufrechnung und vorläufige Leistung (§ 33 Abs 4, 5; service_entgelt_beispiele, vorlaeufig_grenzen):** das e-card-Entgelt wird aufgerechnet; die vorläufige Leistung ist mindestens 33 Euro täglich.
* **Verordnung (§ 33 Abs 6; kundmachung_grenzen):** bis 15. November des Vorjahres, mit Verschiebung eines Fristendes auf einen Sonntag.
* **Besondere Umstände (§ 34; auszahlung_an_beispiele):** Handlungsunfähige: nur über den Vertreter; Süchtige: nach Ermessen auch an Angehörige oder die Gemeinde.

**Annahmen:** (1) Beträge in Cent; der Bruchteil eines Cents wird als Bruch aus Zähler und Nenner übergeben. (2) Die Tage sind Tagesnummern (Datum.toTag); die Fristregel (`Regel`) ist ein Parameter, in den Beispielen Art 5 EuFrÜb. (3) Handlungsunfähigkeit ist eine Tatsache (Eingabe), Sucht, „besonders berücksichtigungswürdig“ und „Zuerkennung erwartbar“ sind Wertungen. (4) Die Höhe des Monatsbetrags ist Eingabe.

## Mutationstest

`python3 tools/mutiere.py` (51 Mutanten, 46 übersetzbar, 45 getötet, 1 überlebt, 5 nicht übersetzbar). Überlebender: `vorauszahlung`, Vertauschen der beiden Argumente von `Wertung.und`. Gleichwertig, weil `und` kommutativ ist. Satz ohne brechenden Mutanten: `lesarten_weichen_beim_konto_ab` (Aussage über alle Eingaben). Definitionen ohne Killer: keine.

## Nicht modelliert


* Die Berechnung der Höhe des Kinderbetreuungsgeldes nach § 24a, die Verordnung selbst und die Anpassungsfaktoren nach § 108f ASVG (siehe Modul zu den Übergangsbestimmungen), die Kontoführung und die Auszahlung per Post im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34 KBGG | `zehnter_grenzen`, `auszahlung_grenzen`, `lesarten_weichen_beim_konto_ab`

namespace AustrianLawLean.KBGG.AuszahlungLeistungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender argKalender)

/-! ## Art der Auszahlung (§ 33) -/

/-- Der Weg der Auszahlung nach § 33 Abs 1: Konto bei einem Zahlungsdienstleister (SEPA, Art 9 der Verordnung (EU) Nr. 260/2012) oder
    Post an eine inländische Adresse. -/
inductive Auszahlungsweg where
  | konto
  | post
  deriving DecidableEq, Repr

/-- Zwei Lesarten des Satzes in § 33 Abs 1: „…auf ein Konto … oder per Post an eine inländische Adresse bis zum Zehnten des Folgemonats“. -/
inductive Lesart where
  /-- Die Frist „bis zum Zehnten des Folgemonats“ gilt für beide Wege. -/
  | fristFuerBeideWege
  /-- Die Frist gilt nur für die Zahlung per Post; für das Konto nennt der Text keine Frist. -/
  | fristNurFuerPost
  deriving DecidableEq, Repr

/-- Der Zehnte des Folgemonats zum Bezugsmonat (`jahr`, `monat` von 1 bis 12) nach § 33 Abs 1, als Datum. -/
def zehnterDesFolgemonats (jahr monat : Nat) : Datum :=
  if monat = 12 then ⟨jahr + 1, 1, 10⟩ else ⟨jahr, monat + 1, 10⟩

/-- § 33 Abs 1 KBGG: Die Auszahlung erfolgt monatlich im Nachhinein auf ein Konto oder per Post bis zum Zehnten des Folgemonats.
    `some true`: rechtzeitig; `some false`: verspätet; `none`: Der Text nennt für diesen Weg in dieser Lesart keine Frist. Das Fristende
    nach `regel` im Kalender `kal` (die Leistungspflicht des Trägers ist keine Handlung einer Partei; ob Art 5 EuFrÜb oder § 33 Abs 2
    AVG hier anzuwenden sind, sagt der Text nicht; Parameter).
    @key p33/abs1 -/
def auszahlungRechtzeitig (l : Lesart) (weg : Auszahlungsweg) (regel : Regel) (kal : Fristkalender) (jahr monat zahlTag : Nat) : Option Wertung :=
  match l, weg with
  | .fristNurFuerPost, .konto => none
  | _, _ => some ((regel.ende kal (Datum.toTag (zehnterDesFolgemonats jahr monat))).rechtzeitig zahlTag)

/-- Befund: Der Zehnte des Folgemonats, auch im Dezember; in der engeren Lesart hat das Konto keine Frist. -/
theorem zehnter_grenzen :
    zehnterDesFolgemonats 2027 3 = ⟨2027, 4, 10⟩ ∧ zehnterDesFolgemonats 2027 12 = ⟨2028, 1, 10⟩ := by decide

/-- Befund: Für Bezugsmonat Oktober 2027 ist der Zehnte des Folgemonats Mittwoch, 10. November 2027: Zahlung am 10. rechtzeitig, am
    11. nicht; ohne Frist beim Konto in der Lesart „nur Post“, mit Frist beim Konto in der Lesart „beide Wege“. -/
theorem auszahlung_grenzen :
    auszahlungRechtzeitig .fristFuerBeideWege .post .art5 (argKalender .nein) 2027 10 (Datum.toTag ⟨2027, 11, 10⟩) = some .ja ∧
    auszahlungRechtzeitig .fristFuerBeideWege .post .art5 (argKalender .nein) 2027 10 (Datum.toTag ⟨2027, 11, 11⟩) = some .nein ∧
    auszahlungRechtzeitig .fristFuerBeideWege .konto .art5 (argKalender .nein) 2027 10 (Datum.toTag ⟨2027, 11, 11⟩) = some .nein ∧
    auszahlungRechtzeitig .fristNurFuerPost .konto .art5 (argKalender .nein) 2027 10 (Datum.toTag ⟨2027, 11, 11⟩) = none ∧
    auszahlungRechtzeitig .fristNurFuerPost .post .art5 (argKalender .nein) 2027 10 (Datum.toTag ⟨2027, 11, 11⟩) = some .nein := by
  decide +kernel

/-- Befund: Die beiden Lesarten weichen genau beim Konto ab. -/
theorem lesarten_weichen_beim_konto_ab (regel : Regel) (kal : Fristkalender) (j m t : Nat) :
    auszahlungRechtzeitig .fristFuerBeideWege .post regel kal j m t = auszahlungRechtzeitig .fristNurFuerPost .post regel kal j m t ∧
    auszahlungRechtzeitig .fristNurFuerPost .konto regel kal j m t = none ∧
    auszahlungRechtzeitig .fristFuerBeideWege .konto regel kal j m t ≠ none := by
  simp [auszahlungRechtzeitig]

/-- Ergebnis zur vorzeitigen Auszahlung nach § 33 Abs 2. -/
inductive Vorauszahlung where
  /-- Eine vorzeitige Auszahlung bis zur Höhe eines Monatsbetrags (in Cent) ist möglich. -/
  | moeglichBis (cent : Nat)
  /-- Nach dem Text nicht möglich. -/
  | nichtMoeglich
  /-- Es hängt von offenen Wertungen ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 33 Abs 2 KBGG: In besonders berücksichtigungswürdigen Fällen (Wertung) kann eine vorzeitige Auszahlung im Höchstausmaß eines
    Monatsbetrags erfolgen (Satz 1); auch vor der Zuerkennung, sofern mit ihr gerechnet werden kann (Wertung; Satz 2); eine wiederholte
    Vorauszahlung erfolgt nicht, wenn sie in der Absicht begehrt wird, die monatliche Auszahlung zu umgehen (Satz 3). Der Wortlaut sagt
    zum Höchstausmaß, es sei unter Bedachtnahme auf die vorliegenden Anspruchstage zu bemessen; `monatsbetragCent` ist deshalb der
    anteilige Monatsbetrag nach den vorliegenden Anspruchstagen und kommt als Eingabe von außen (die Berechnung ist nicht modelliert).
    @key p33/abs2/satz1
    @key p33/abs2/satz2
    @key p33/abs2/satz3 -/
def vorauszahlung (monatsbetragCent : Nat) (besondersBeruecksichtigungswuerdig : Wertung) (zuerkannt : Bool)
    (zuerkennungErwartbar : Wertung) (wiederholt umgehungsabsicht : Bool) : Vorauszahlung :=
  if wiederholt && umgehungsabsicht then .nichtMoeglich
  else
    match Wertung.und besondersBeruecksichtigungswuerdig (if zuerkannt then .ja else zuerkennungErwartbar) with
    | .ja => .moeglichBis monatsbetragCent
    | .nein => .nichtMoeglich
    | .offen => .offen

/-- Befund: Alle Ausgänge; die Umgehungsabsicht bei wiederholter Vorauszahlung schlägt ein offenes Merkmal; ohne Zuerkennung zählt die
    Erwartbarkeit; die erste Vorauszahlung mit Umgehungsabsicht ist von Satz 3 nicht erfasst. -/
theorem vorauszahlung_beispiele :
    vorauszahlung 50000 .ja true .offen false false = .moeglichBis 50000 ∧
    vorauszahlung 50000 .ja false .ja false false = .moeglichBis 50000 ∧
    vorauszahlung 50000 .ja false .nein false false = .nichtMoeglich ∧
    vorauszahlung 50000 .nein true .ja false false = .nichtMoeglich ∧
    vorauszahlung 50000 .offen true .ja false false = .offen ∧
    vorauszahlung 50000 .offen true .ja true true = .nichtMoeglich ∧
    vorauszahlung 50000 .ja true .ja true false = .moeglichBis 50000 ∧
    vorauszahlung 50000 .ja true .ja false true = .moeglichBis 50000 := by decide

/-- § 33 Abs 3 KBGG: Bruchteile eines Cents sind kaufmännisch auf einen Cent zu runden: ab einem halben Cent auf, darunter ab. Der
    Betrag ist `zaehler / nenner` Cent (`nenner` größer als null).
    @key p33/abs3 -/
def rundeKaufmaennisch (zaehler nenner : Nat) : Nat := (2 * zaehler + nenner) / (2 * nenner)

/-- Befund: Beidseitiger Grenzfall: 0,49 Cent ab, 0,5 Cent auf, 1,5 Cent auf 2, 1,49 Cent auf 1. -/
theorem runde_grenzen :
    rundeKaufmaennisch 49 100 = 0 ∧ rundeKaufmaennisch 50 100 = 1 ∧ rundeKaufmaennisch 149 100 = 1 ∧ rundeKaufmaennisch 150 100 = 2 ∧
    rundeKaufmaennisch 7 1 = 7 := by decide

/-- Befund: Die gerundete Zahl liegt höchstens einen halben Cent vom genauen Wert; genauer: `2 · nenner · r ≤ 2 · zaehler + nenner`
    und `2 · zaehler + nenner < 2 · nenner · (r + 1)`. -/
theorem runde_nahe (z n : Nat) (hn : 0 < n) :
    2 * n * rundeKaufmaennisch z n ≤ 2 * z + n ∧ 2 * z + n < 2 * n * (rundeKaufmaennisch z n + 1) := by
  unfold rundeKaufmaennisch
  have h1 := Nat.div_add_mod (2 * z + n) (2 * n)
  have h2 := Nat.mod_lt (2 * z + n) (show 0 < 2 * n by omega)
  generalize (2 * z + n) / (2 * n) = r at h1 ⊢
  generalize (2 * z + n) % (2 * n) = m at h1 h2 ⊢
  simp only [Nat.mul_assoc, Nat.mul_add, Nat.mul_one] at h1 ⊢
  omega

/-- § 33 Abs 4 KBGG: Das Service-Entgelt für die e-card ist mit den Leistungen aufzurechnen. Das Ergebnis ist der ausgezahlte Betrag und
    das, was vom Entgelt noch offen bleibt (beide in Cent). Annahme, nicht im Text: Mehr als die Leistung wird nicht aufgerechnet, und
    der Rest bleibt offen; was mit ihm geschieht, sagt der Text nicht.
    @key p33/abs4 -/
def aufrechnungServiceEntgelt (leistungCent entgeltCent : Nat) : Nat × Nat := (leistungCent - entgeltCent, entgeltCent - leistungCent)

/-- Befund: Die Aufrechnung geht auf; ist das Entgelt höher als die Leistung, bleibt der Rest offen. -/
theorem service_entgelt_beispiele :
    aufrechnungServiceEntgelt 10000 1200 = (8800, 0) ∧ aufrechnungServiceEntgelt 1000 1200 = (0, 200) ∧
    aufrechnungServiceEntgelt 1200 1200 = (0, 0) := by decide

/-- § 33 Abs 5 KBGG: Kann die Höhe des Kinderbetreuungsgeldes nach § 24a Abs 1 nicht binnen angemessener Frist ermittelt werden, wird
    bis zur Feststellung ein vorläufiges Kinderbetreuungsgeld in der nach § 24a Abs 1 Z 1 bis 4 berechneten Höhe, mindestens jedoch in
    Höhe von 33 Euro täglich, ausgezahlt. `berechnetCent` ist die nach Z 1 bis 4 berechnete Höhe (Cent; Eingabe, einschließlich einer
    Höchstgrenze, falls sie anzuwenden ist). Ob die Frist „angemessen“ ist, ist eine Wertung der Aufrufer.
    @key p33/abs5 -/
def vorlaeufigesKinderbetreuungsgeldCent (berechnetCent : Nat) : Nat := max 3300 berechnetCent

/-- Befund: Der Mindestbetrag von 33 Euro gilt bis zur Berechnung von 33 Euro; darüber die berechnete Höhe; beidseitiger Grenzfall. -/
theorem vorlaeufig_grenzen :
    vorlaeufigesKinderbetreuungsgeldCent 0 = 3300 ∧ vorlaeufigesKinderbetreuungsgeldCent 3299 = 3300 ∧
    vorlaeufigesKinderbetreuungsgeldCent 3300 = 3300 ∧ vorlaeufigesKinderbetreuungsgeldCent 3301 = 3301 := by decide

/-- § 33 Abs 6 KBGG: Die zuständige Bundesministerin hat jedes Jahr für das folgende Kalenderjahr die vervielfachten Beträge bis
    spätestens 15. November zu ermitteln und per Verordnung kundzumachen. Rechtzeitig ist die Kundmachung bis zum 15. November des
    Jahres `jahr` (Fristende nach `regel`); ob die Pflicht in einem Jahr besteht, hängt von § 51 ab (Modul zur Inkraft- und
    Übergangsbestimmung).
    @key p33/abs6 -/
def kundmachungRechtzeitig (regel : Regel) (kal : Fristkalender) (jahr kundmachungTag : Nat) : Wertung :=
  (regel.ende kal (Datum.toTag ⟨jahr, 11, 15⟩)).rechtzeitig kundmachungTag

/-- Befund: Der 15. November 2026 ist ein Sonntag; nach Art 5 EuFrÜb reicht die Kundmachung am Montag, 16. November 2026, nicht aber am
    17. November (ohne Verschiebung wäre der 16. schon zu spät); der 15. November 2027 ist ein Montag. -/
theorem kundmachung_grenzen :
    kundmachungRechtzeitig .art5 (argKalender .nein) 2026 (Datum.toTag ⟨2026, 11, 16⟩) = .ja ∧
    kundmachungRechtzeitig .art5 (argKalender .nein) 2026 (Datum.toTag ⟨2026, 11, 17⟩) = .nein ∧
    kundmachungRechtzeitig .art5 (argKalender .nein) 2027 (Datum.toTag ⟨2027, 11, 15⟩) = .ja ∧
    kundmachungRechtzeitig .art5 (argKalender .nein) 2027 (Datum.toTag ⟨2027, 11, 16⟩) = .nein := by
  decide +kernel

/-! ## Besondere Umstände (§ 34) -/

/-- Wem die Leistung ausgezahlt wird. -/
inductive Auszahlung where
  /-- An den Bezugsberechtigten selbst. -/
  | bezugsberechtigter
  /-- An den gesetzlichen Vertreter oder den Bevollmächtigten, zur Verwendung für das Kind (Abs 1 ist zwingend). -/
  | vertreterOderBevollmaechtigter
  /-- An den Bezugsberechtigten oder, nach Ermessen, an verlässliche Familienangehörige oder die Aufenthaltsgemeinde, zur Verwendung
      für das Kind (Abs 2: „kann“). -/
  | bezugsberechtigterOderAngehoerigeOderGemeinde
  /-- Es hängt von der offenen Wertung zur Sucht ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 34 Abs 1 und 2 KBGG: Ist der Bezugsberechtigte handlungsunfähig, ist die Leistung seinem gesetzlichen Vertreter oder Bevollmächtigten
    zur Verwendung für das Kind auszuzahlen (Abs 1). Ist er trunk-, spiel- oder rauschgiftsüchtig (Wertung), kann sie verlässlichen
    Familienangehörigen oder der Aufenthaltsgemeinde zur Verwendung für das Kind ausgezahlt werden (Abs 2). Die zwingende Regel des
    Abs 1 geht vor.
    @key p34/abs1
    @key p34/abs2 -/
def auszahlungAn (handlungsunfaehig : Bool) (sucht : Wertung) : Auszahlung :=
  if handlungsunfaehig then .vertreterOderBevollmaechtigter
  else
    match sucht with
    | .ja => .bezugsberechtigterOderAngehoerigeOderGemeinde
    | .nein => .bezugsberechtigter
    | .offen => .offen

/-- Befund: Alle Ausgänge; die Handlungsunfähigkeit schlägt die offene Sucht. -/
theorem auszahlung_an_beispiele :
    auszahlungAn true .offen = .vertreterOderBevollmaechtigter ∧ auszahlungAn true .nein = .vertreterOderBevollmaechtigter ∧
    auszahlungAn false .ja = .bezugsberechtigterOderAngehoerigeOderGemeinde ∧ auszahlungAn false .nein = .bezugsberechtigter ∧
    auszahlungAn false .offen = .offen := by decide

/-- Befund: Fällt der 15. November auf einen Werktag (2028: Mittwoch), gilt dieser Tag als letzter, der Folgetag ist zu spät. -/
theorem kundmachung_werktag :
    kundmachungRechtzeitig .art5 (argKalender .nein) 2028 (Datum.toTag ⟨2028, 11, 15⟩) = .ja ∧
    kundmachungRechtzeitig .art5 (argKalender .nein) 2028 (Datum.toTag ⟨2028, 11, 16⟩) = .nein := by
  decide +kernel

end AustrianLawLean.KBGG.AuszahlungLeistungen
