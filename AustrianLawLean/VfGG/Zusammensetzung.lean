import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BVG.VfGHOrganisation

/-!
# Zusammensetzung, Besetzung und Ladung des Verfassungsgerichtshofes (§§ 1, 2, 6 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 1 (`NOR40263280`), § 2 (`NOR40270772`), § 6 (`NOR40147799`).

Das Modul erfasst, was an den Organisationsvorschriften des Verfassungsgerichtshofes (VfGH) eine Rechenregel hat: die Zahl der
Stellen (§ 1 Abs 1, dieselbe Zahl wie Art 147 Abs 1 B-VG, `AustrianLawLean.BVG.VfGHOrganisation`; dort stehen auch die
Ernennungswege und die Wohnsitzquote, hier nicht doppelt), die Mitteilung einer frei werdenden Stelle und ihre Ausschreibung binnen
eines Monats (§ 1 Abs 2 bis 4), die Dauer der Amtszeit der ständigen Referenten (§ 2) und die Ladung zur Verhandlung mit dem Eintritt
der Ersatzmitglieder (§ 6). Die Monatsfrist des § 1 Abs 3 ist eine **Frist ohne Verfahrensbezug**: das Modell rechnet sie nach zwei
Lesarten (Ende am Datumstag; Ende nach Art 5 EuFrÜb verschoben) und lässt die Rechtzeitigkeit offen, wo beide auseinandergehen.
Die Hilfe `rechtzeitigNachMonaten` wird von `AustrianLawLean.VfGG.Amtspflichten` mitverwendet.

Zitate:
* **§ 1 VfGG:**
  * § 1 Abs 1: „Der Verfassungsgerichtshof besteht aus einem Präsidenten, einem Vizepräsidenten, zwölf weiteren Mitgliedern und sechs Ersatzmitgliedern.“
  * § 1 Abs 2: „Wird die Stelle eines Mitgliedes oder Ersatzmitgliedes des Verfassungsgerichtshofes voraussichtlich innerhalb der nächsten drei Monate frei oder ist ein solches Amt erledigt, so hat der Präsident dies dem Vorsitzenden jenes Organs mitzuteilen, das gemäß Art. 147 Abs. 2 des Bundes-Verfassungsgesetzes – B-VG, BGBl. Nr. 1/1930, den Ernennungsvorschlag zu erstatten hat.“
  * § 1 Abs 3 Satz 1: „Der Vorsitzende (Abs. 2) hat die Stelle unverzüglich, spätestens jedoch einen Monat nach ihrem Freiwerden zur allgemeinen Bewerbung auszuschreiben.“
  * § 1 Abs 3 Satz 2: „Soweit sie vom selben Vorsitzenden (Abs. 2) auszuschreiben sind, können mehrere Stellen gemeinsam ausgeschrieben werden und kann mit der Ausschreibung einer Stelle die Ausschreibung der durch die Ernennung allenfalls freiwerdenden Stelle verbunden werden.“
  * § 1 Abs 4: „Die Ausschreibung ist auf der elektronischen Verlautbarungs- und Informationsplattform des Bundes und in den für amtliche Kundmachungen bestimmten Landeszeitungen zu veröffentlichen.“
* **§ 2 VfGG:**
  * § 2 Satz 1: „Der Verfassungsgerichtshof wählt aus seiner Mitte auf die Dauer von drei Jahren ständige Referenten.“
  * § 2 Satz 2: „Der Vizepräsident kann auch mit der Funktion eines ständigen Referenten betraut werden.“
  * § 2 Satz 3: „Solange keine Wahl vorgenommen werden kann, bestellt die fehlenden ständigen Referenten der Präsident.“
* **§ 6 VfGG:**
  * § 6 Abs 1: „Zu jeder Verhandlung des Verfassungsgerichtshofes sind der Vizepräsident und sämtliche übrigen Mitglieder einzuladen.“
  * § 6 Abs 2 Satz 1: „Im Fall der Verhinderung eines Mitgliedes ist ein Ersatzmitglied zu laden.“
  * § 6 Abs 2 Satz 2: „Dabei ist tunlichst darauf Rücksicht zu nehmen, ob das verhinderte Mitglied auf Vorschlag der Bundesregierung, auf Vorschlag des Nationalrates oder auf Vorschlag des Bundesrates ernannt worden ist.“
  * § 6 Abs 2 Satz 3: „Das Gleiche gilt, falls die Stelle eines Mitgliedes frei geworden ist, bis zu ihrer Besetzung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 1, 2 und 6 VfGG ohne Treffer.
Das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem
Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des VfGH und des VwGH
wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* Ob die Monatsfrist des § 1 Abs 3 Satz 1 bei einem Fristende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt § 1
  nicht. Art 5 EuFrÜb gilt für Fristen des Verwaltungsrechts, innerhalb derer eine Handlung vorzunehmen ist, und die Ausschreibung ist
  eine solche Handlung; ob die Frist dem Anwendungsbereich des Übereinkommens (Art 1) unterliegt, ist offen (`fristgerecht` rechnet beide Lesarten).
* Ob die dreijährige Amtsdauer der ständigen Referenten (§ 2 Satz 1) am Tag vor oder am Tag des dritten Jahrestages der Wahl endet, sagt
  § 2 nicht; auch der Beginn (Tag der Wahl oder Amtsantritt) steht nicht im Text (`imAmt` lässt den Jahrestag offen).
* Ob eine Ausschreibung außerhalb der Fälle des § 1 Abs 3 Satz 2 gemeinsam erfolgen darf (verschiedene Vorsitzende), sagt der Satz nicht
  („soweit … vom selben Vorsitzenden … auszuschreiben sind“); das Modell sagt `offen` (`gemeinsameAusschreibung`).

## Befunde

* **Die Zahlen des § 1 Abs 1 sind die des Art 147 Abs 1 B-VG (`zahlen_wie_art147`):** ein Präsident, ein Vizepräsident, zwölf weitere Mitglieder,
  sechs Ersatzmitglieder; insgesamt 14 Mitglieder (`zahlen_beispiele`).
* **Die Mitteilung nach § 1 Abs 2 hat zwei Auslöser (`mitteilungspflichtig`):** das erledigte Amt und die Erwartung, dass die Stelle binnen
  der nächsten drei Monate frei wird; der Tag drei Monate nach dem Stichtag zählt noch dazu, der Folgetag nicht (`mitteilung_grenzen`).
  Ist kein Freiwerden absehbar, besteht keine Pflicht aus dieser Bestimmung; das ist kein Ausspruch, dass die Stelle besetzt bleibt.
* **Die Ausschreibung hat zwei Voraussetzungen (`ausschreibungGenuegt`):** „unverzüglich“ (Wertung) und spätestens einen Monat nach dem Freiwerden;
  nach dem Monat steht das Nein fest, auch wenn „unverzüglich“ offen ist (feststehend schlägt offen, `nach_monat_nein`).
* **Die Monatsfrist hat einen Randfall (`lesarten_unterscheiden_sich`):** Wird eine Stelle am 30. November 2026 frei, endet der Monat am
  30. Dezember 2026 (Mittwoch), unverschoben und verschoben gleich; wird sie am 31. Oktober 2026 frei, endet der Monat nach der Klemmregel am
  30. November 2026, einem Montag. Am 5. Dezember 2026 (Samstag) endet ein Monat, der am 5. November begann: dann unterscheiden sich die
  Lesarten (Samstag oder Montag, 7. Dezember).
* **Alle Veröffentlichungswege sind nötig (`veroeffentlicht`):** § 1 Abs 4 verlangt die Verlautbarungsplattform **und** die Landeszeitungen.
* **Die Ladung hat zwei Stufen (`einzuladende`, `ersatzmitgliederZuLaden`):** Einzuladen sind der Vizepräsident und alle übrigen Mitglieder
  (der Präsident führt den Vorsitz, § 3 Abs 1, `AustrianLawLean.VfGG.Leitung`); für jedes verhinderte Mitglied und jede freie Stelle ist ein
  Ersatzmitglied zu laden. Eine Obergrenze (sechs Ersatzmitglieder) nennt § 6 nicht; sie folgt nur aus der Zahl der Stellen.

**Annahmen:**

* Die Amtsdauer der ständigen Referenten beginnt am Tag der Wahl (Annahme; § 2 sagt es nicht).
* Zur Mitteilung nach § 1 Abs 2 sind die Eingaben „voraussichtlich innerhalb der nächsten drei Monate“ ein vom Aufrufer vorausgesagtes Datum
  (`Freiwerden.voraussichtlichAm`); die Prognose selbst prüft das Modell nicht.
* „Innerhalb der nächsten drei Monate“ schließt den Tag ein, der drei Monate nach dem Stichtag liegt (Monatsfrist ohne Verschiebung).

## Mutationstest

`tools/mutiere.py`: 51 Mutanten, 49 gültig, 48 getötet, 1 überlebt, 2 ungültig. Der Überlebende vertauscht die Argumente von `Wertung.und` in `ausschreibungGenuegt` (gleichwertig, siehe Kommutativität). `monatsfrist_klemmregel` hat keinen brechenden Mutanten: Der Satz hält ein Rechenbeispiel der Klemmregel des Datums fest, an dessen Definition die Mutation nicht ansetzt. `imAmt` hat keinen gültigen Mutanten (die Definition ist eine einzelne Vergleichskette ohne mutierbare Teile).

## Nicht modelliert

* @nicht-modelliert p2/t1/satz2: Ermächtigung ohne Voraussetzung („kann auch betraut werden“); die Entschädigung des Vizepräsidenten in dieser Doppelfunktion steht in `AustrianLawLean.VfGG.Geldentschaedigung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 6 VfGG (Zahl der Mitglieder und Ersatzmitglieder, Mitteilung des Freiwerdens, Monatsfristen in zwei Lesarten, Ausschreibung, Amtsdauer, Bestellung, Ladung der Ersatzmitglieder) | `lesarten_unterscheiden_sich`, `amtsdauer_grenzen`, `ladung_beispiele`

namespace AustrianLawLean.VfGG.Zusammensetzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.BVG.VfGHOrganisation (Stellen sollStellen Vorschlagsweg mitgliederzahl)

/-! ## Gemeinsame Hilfen für Fristen und Amtsdauern -/

/-- Eine Handlung am Tag `tag` ist rechtzeitig, wenn eine Monatsfrist von `n` Monaten ab `beginn` noch läuft. Zwei Lesarten: **wörtlich**
(Ende am Tag, der durch seine Zahl dem Beginn entspricht, mit Klemmregel, ohne Verschiebung) und **nach Art 5 EuFrÜb** (Fristende an einem
Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag). Gehen beide auseinander, ist das Ergebnis `offen`.
Ein Fristende nach `Regel.art5` hängt zusätzlich von der Wertung zum Karfreitag im Kalender `k` ab. -/
def rechtzeitigNachMonaten (k : Fristkalender) (beginn : Datum) (n : Nat) (tag : Datum) : Wertung :=
  let woertlich := Wertung.ofBool (Datum.le tag (beginn.plusMonate n))
  let verschoben := (Regel.art5.ende k (Datum.toTag (beginn.plusMonate n))).rechtzeitig (Datum.toTag tag)
  if woertlich = verschoben then woertlich else .offen

/-- Liegt `heute` innerhalb einer Dauer von `jahre` Jahren ab `beginn`? Am Tag des Beginns und danach `ja`; am Jahrestag (Tag, der dem
Beginn nach `jahre` Jahren entspricht) `offen`, weil die Dauer vor oder mit diesem Tag enden kann; danach `nein`; vor dem Beginn `nein`. -/
def innerhalbDauerJahre (beginn heute : Datum) (jahre : Nat) : Wertung :=
  if Datum.lt heute beginn then .nein
  else if Datum.lt heute (beginn.plusJahre jahre) then .ja
  else if heute = beginn.plusJahre jahre then .offen
  else .nein

/-! ## Zahl der Stellen (§ 1 Abs 1) -/

/-- **§ 1 Abs 1:** Der Gerichtshof besteht aus einem Präsidenten, einem Vizepräsidenten, zwölf weiteren Mitgliedern und sechs
Ersatzmitgliedern.
@key p1/abs1 -/
def zahlen : Stellen := ⟨1, 1, 12, 6⟩

/-- Die Zahlen sind die des Art 147 Abs 1 B-VG (`VfGHOrganisation.sollStellen`). -/
theorem zahlen_wie_art147 : zahlen = sollStellen := rfl

/-- Nicht-Leerheit: 14 Mitglieder, davon 12 weitere; sechs Ersatzmitglieder. -/
theorem zahlen_beispiele :
    mitgliederzahl zahlen = 14 ∧ zahlen.weitereMitglieder = 12 ∧ zahlen.ersatzmitglieder = 6 ∧ zahlen.praesident = 1 ∧
    zahlen.vizepraesident = 1 := by decide

/-! ## Mitteilung und Ausschreibung einer Stelle (§ 1 Abs 2 bis 4) -/

/-- Der Zustand einer Stelle eines Mitgliedes oder Ersatzmitgliedes. -/
inductive Freiwerden where
  /-- Das Amt ist erledigt. -/
  | erledigt
  /-- Die Stelle wird voraussichtlich am genannten Tag frei. -/
  | voraussichtlichAm (tag : Datum)
  /-- Ein Freiwerden ist nicht absehbar. -/
  | nichtAbsehbar
  deriving DecidableEq, Repr

/-- **§ 1 Abs 2:** Wird die Stelle voraussichtlich innerhalb der nächsten drei Monate frei oder ist das Amt erledigt, hat der Präsident dies dem
Vorsitzenden jenes Organs mitzuteilen, das nach Art 147 Abs 2 B-VG den Ernennungsvorschlag erstattet (`Vorschlagsweg`). Ist kein Freiwerden
absehbar, entsteht die Pflicht aus dieser Bestimmung nicht.
@key p1/abs2 -/
def mitteilungspflichtig (f : Freiwerden) (heute : Datum) : Bool :=
  match f with
  | .erledigt => true
  | .voraussichtlichAm tag => Datum.le tag (heute.plusMonate 3)
  | .nichtAbsehbar => false

/-- **§ 1 Abs 3 Satz 1:** Die Ausschreibung hat unverzüglich zu erfolgen, spätestens einen Monat nach dem Freiwerden. Der Monat ist nach zwei
Lesarten gerechnet (`rechtzeitigNachMonaten`); `unverzueglich` ist eine Wertung.
@key p1/abs3/satz1 -/
def fristgerecht (k : Fristkalender) (freiwerden ausschreibung : Datum) : Wertung :=
  rechtzeitigNachMonaten k freiwerden 1 ausschreibung

/-- Die Ausschreibung genügt dem Satz 1, wenn sie fristgerecht und unverzüglich ist; steht eine der Voraussetzungen als „nein“ fest, ist
das Ergebnis „nein“ (feststehend schlägt offen).
@key p1/abs3/satz1 -/
def ausschreibungGenuegt (k : Fristkalender) (freiwerden ausschreibung : Datum) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (fristgerecht k freiwerden ausschreibung) unverzueglich

/-- **§ 1 Abs 3 Satz 2:** Mehrere Stellen können gemeinsam ausgeschrieben werden, soweit sie vom selben Vorsitzenden auszuschreiben sind. Für
Stellen verschiedener Vorsitzender sagt der Satz nichts (`offen`, kein Umkehrschluss auf „nein“). Die Verbindung mit der Ausschreibung der
durch die Ernennung allenfalls frei werdenden Stelle ist ebenfalls erlaubt, wenn derselbe Vorsitzende zuständig ist.
@key p1/abs3/satz2 -/
def gemeinsameAusschreibung (selberVorsitzender : Bool) : Wertung :=
  if selberVorsitzender then .ja else .offen

/-- **§ 1 Abs 4:** Die Ausschreibung ist auf der Verlautbarungs- und Informationsplattform des Bundes und in den Landeszeitungen zu
veröffentlichen; beide Wege sind erforderlich.
@key p1/abs4 -/
def veroeffentlicht (plattformDesBundes landeszeitungen : Bool) : Bool := plattformDesBundes && landeszeitungen

/-! ## Ständige Referenten (§ 2) -/

/-- **§ 2 Satz 1:** Die ständigen Referenten werden auf die Dauer von drei Jahren gewählt.
@key p2/t1/satz1 -/
def amtsdauerJahre : Nat := 3

/-- **§ 2 Satz 1 (Zeitlauf):** Ist der Referent am Tag `heute` noch im Amt, wenn er am Tag `gewaehlt` gewählt wurde? Am Jahrestag der Wahl ist es
offen (die Dauer kann am Vortag oder am Jahrestag enden; Annahme zum Beginn siehe Kopf).
@key p2/t1/satz1 -/
def imAmt (gewaehlt heute : Datum) : Wertung := innerhalbDauerJahre gewaehlt heute amtsdauerJahre

/-- Wer die fehlenden ständigen Referenten bestellt. -/
inductive Bestellung where
  /-- Der Verfassungsgerichtshof wählt aus seiner Mitte. -/
  | wahlDurchGerichtshof
  /-- Der Präsident bestellt die fehlenden Referenten. -/
  | bestellungDurchPraesident
  deriving DecidableEq, Repr

/-- **§ 2 Satz 1 und 3:** Der Gerichtshof wählt die ständigen Referenten; solange keine Wahl vorgenommen werden kann, bestellt die fehlenden
der Präsident.
@key p2/t1/satz3 -/
def bestellung (wahlMoeglich : Bool) : Bestellung :=
  if wahlMoeglich then .wahlDurchGerichtshof else .bestellungDurchPraesident

/-! ## Ladung (§ 6) -/

/-- **§ 6 Abs 1:** Zu jeder Verhandlung sind der Vizepräsident und sämtliche übrigen Mitglieder einzuladen: die Mitglieder nach § 1 Abs 1 ohne
den Präsidenten, abzüglich der freien Stellen (für diese tritt § 6 Abs 2 Satz 3 ein).
@key p6/abs1 -/
def einzuladende (freieStellen : Nat) : Nat :=
  zahlen.vizepraesident + zahlen.weitereMitglieder - freieStellen

/-- **§ 6 Abs 2 Satz 1 und 3:** Für jedes verhinderte Mitglied und für jede freie Stelle (bis zu ihrer Besetzung) ist ein Ersatzmitglied zu
laden.
@key p6/abs2/satz1
@key p6/abs2/satz3 -/
def ersatzmitgliederZuLaden (verhinderte freieStellen : Nat) : Nat := verhinderte + freieStellen

/-- **§ 6 Abs 2 Satz 2:** Beim Ersatz ist tunlichst darauf Rücksicht zu nehmen, auf wessen Vorschlag das verhinderte Mitglied ernannt wurde:
Gleicher Vorschlagsweg entspricht der Soll-Vorschrift (`ja`), ein anderer macht das Ergebnis `offen`, weil „tunlichst“ eine Wertung bleibt
(kein Verbot).
@key p6/abs2/satz2 -/
def ersatzPasst (verhindertes ersatz : Vorschlagsweg) : Wertung :=
  if verhindertes = ersatz then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- Mitteilung nach § 1 Abs 2, beidseitig: Stichtag 16. 12. 2026; der 16. 3. 2027 (drei Monate später) zählt noch, der 17. 3. nicht mehr;
ein erledigtes Amt löst immer aus, ein nicht absehbares Freiwerden nie. -/
theorem mitteilung_grenzen :
    mitteilungspflichtig (.voraussichtlichAm ⟨2027, 3, 16⟩) ⟨2026, 12, 16⟩ = true ∧
    mitteilungspflichtig (.voraussichtlichAm ⟨2027, 3, 17⟩) ⟨2026, 12, 16⟩ = false ∧
    mitteilungspflichtig (.voraussichtlichAm ⟨2026, 12, 16⟩) ⟨2026, 12, 16⟩ = true ∧
    mitteilungspflichtig .erledigt ⟨2026, 12, 16⟩ = true ∧ mitteilungspflichtig .nichtAbsehbar ⟨2026, 12, 16⟩ = false ∧
    mitteilungspflichtig (.voraussichtlichAm ⟨2027, 6, 30⟩) ⟨2026, 11, 30⟩ = false := by
  decide

/-- Randfall der Klemmregel: Eine Frist von einem Monat ab 31. 10. 2026 endet am 30. 11. 2026 (der 31. 11. gibt es nicht). -/
theorem monatsfrist_klemmregel : (Datum.mk 2026 10 31).plusMonate 1 = ⟨2026, 11, 30⟩ := by decide

/-- Die Lesarten gehen auseinander, wenn das Ende auf einen Samstag fällt: Beginn 5. 11. 2026, Ende am 5. 12. 2026 (Samstag). Am Samstag selbst
und davor sind beide Lesarten einig (`ja`), am Montag, 7. 12., hält nur die verschobene Lesart die Frist (`offen`), ab Dienstag, 8. 12.
(Feiertag), ist sie in beiden Lesarten abgelaufen (`nein`). -/
theorem lesarten_unterscheiden_sich :
    let k := Fristende.argKalender .offen
    rechtzeitigNachMonaten k ⟨2026, 11, 5⟩ 1 ⟨2026, 12, 5⟩ = .ja ∧
    rechtzeitigNachMonaten k ⟨2026, 11, 5⟩ 1 ⟨2026, 12, 4⟩ = .ja ∧
    rechtzeitigNachMonaten k ⟨2026, 11, 5⟩ 1 ⟨2026, 12, 7⟩ = .offen ∧
    rechtzeitigNachMonaten k ⟨2026, 11, 5⟩ 1 ⟨2026, 12, 8⟩ = .nein ∧
    rechtzeitigNachMonaten k ⟨2026, 11, 5⟩ 1 ⟨2026, 12, 9⟩ = .nein := by
  decide

/-- Ist das Fristende ein Werktag, gibt es keine Lesartenfrage: Beginn 30. 11. 2026, Ende am 30. 12. 2026 (Mittwoch): am Ende `ja`, am Folgetag
`nein`. -/
theorem werktag_ende_eindeutig :
    let k := Fristende.argKalender .offen
    rechtzeitigNachMonaten k ⟨2026, 11, 30⟩ 1 ⟨2026, 12, 30⟩ = .ja ∧
    rechtzeitigNachMonaten k ⟨2026, 11, 30⟩ 1 ⟨2026, 12, 31⟩ = .nein := by
  decide

/-- Nach Ablauf des Monats steht das Nein fest, auch wenn „unverzüglich“ offen ist; innerhalb der Frist entscheidet allein „unverzüglich“. -/
theorem nach_monat_nein :
    let k := Fristende.argKalender .offen
    ausschreibungGenuegt k ⟨2026, 11, 30⟩ ⟨2026, 12, 31⟩ .offen = .nein ∧
    ausschreibungGenuegt k ⟨2026, 11, 30⟩ ⟨2026, 12, 31⟩ .ja = .nein ∧
    ausschreibungGenuegt k ⟨2026, 11, 30⟩ ⟨2026, 12, 30⟩ .ja = .ja ∧
    ausschreibungGenuegt k ⟨2026, 11, 30⟩ ⟨2026, 12, 30⟩ .offen = .offen ∧
    ausschreibungGenuegt k ⟨2026, 11, 30⟩ ⟨2026, 12, 15⟩ .nein = .nein := by
  decide

/-- Gemeinsame Ausschreibung: derselbe Vorsitzende `ja`, sonst `offen` (nie `nein`). -/
theorem gemeinsam_beispiele : gemeinsameAusschreibung true = .ja ∧ gemeinsameAusschreibung false = .offen := by decide

/-- Beide Wege sind nötig: jeder allein genügt nicht. -/
theorem veroeffentlicht_beide :
    veroeffentlicht true true = true ∧ veroeffentlicht true false = false ∧ veroeffentlicht false true = false ∧
    veroeffentlicht false false = false := by decide

/-- Amtsdauer drei Jahre: Wahl am 10. 3. 2025, im Amt am Wahltag und bis zum 9. 3. 2028 (`ja`), am Jahrestag 10. 3. 2028 `offen`,
danach `nein`; vor der Wahl `nein`. Schaltjahr: Wahl am 29. 2. 2024, dritter Jahrestag am 28. 2. 2027 (Klemmregel). -/
theorem amtsdauer_grenzen :
    imAmt ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ = .ja ∧ imAmt ⟨2025, 3, 10⟩ ⟨2028, 3, 9⟩ = .ja ∧ imAmt ⟨2025, 3, 10⟩ ⟨2028, 3, 10⟩ = .offen ∧
    imAmt ⟨2025, 3, 10⟩ ⟨2028, 3, 11⟩ = .nein ∧ imAmt ⟨2025, 3, 10⟩ ⟨2025, 3, 9⟩ = .nein ∧
    imAmt ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩ = .ja ∧ imAmt ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = .offen := by
  decide

/-- Die Dauer bleibt drei Jahre. -/
theorem amtsdauer_drei : amtsdauerJahre = 3 := rfl

/-- Bestellung der fehlenden Referenten: mit Wahl durch den Gerichtshof, ohne Wahl durch den Präsidenten. -/
theorem bestellung_beispiele :
    bestellung true = .wahlDurchGerichtshof ∧ bestellung false = .bestellungDurchPraesident := by decide

/-- Ladung: 13 Einzuladende ohne freie Stelle, 12 mit einer; Ersatzmitglieder für verhinderte und freie Stellen zusammen. -/
theorem ladung_beispiele :
    einzuladende 0 = 13 ∧ einzuladende 1 = 12 ∧ einzuladende 13 = 0 ∧ einzuladende 14 = 0 ∧
    ersatzmitgliederZuLaden 0 0 = 0 ∧ ersatzmitgliederZuLaden 2 1 = 3 ∧ ersatzmitgliederZuLaden 0 1 = 1 ∧
    ersatzmitgliederZuLaden 1 0 = 1 := by decide

/-- Jedes verhinderte Mitglied und jede freie Stelle erhöht die Zahl der zu ladenden Ersatzmitglieder um eins. -/
theorem ersatz_waechst (v f : Nat) : ersatzmitgliederZuLaden (v + 1) f = ersatzmitgliederZuLaden v f + 1 ∧
    ersatzmitgliederZuLaden v (f + 1) = ersatzmitgliederZuLaden v f + 1 := by
  unfold ersatzmitgliederZuLaden; omega

/-- Gleicher Vorschlagsweg `ja`, anderer `offen` (alle Wege). -/
theorem ersatzPasst_beispiele :
    ersatzPasst .nationalrat .nationalrat = .ja ∧ ersatzPasst .bundesrat .bundesrat = .ja ∧
    ersatzPasst .bundesregierung .bundesregierung = .ja ∧ ersatzPasst .nationalrat .bundesrat = .offen ∧
    ersatzPasst .bundesregierung .nationalrat = .offen := by decide

end AustrianLawLean.VfGG.Zusammensetzung
