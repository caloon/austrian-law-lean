import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Mehrere letztwillige Verfügungen ohne feststellbare Reihenfolge und unbeachtliche Unabänderlichkeitsklausel (§§ 715, 716 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 715 (`NOR40172942`), § 716 (`NOR40172943`). Das Aufheben und Widerrufen letztwilliger Verfügungen (§§ 713, 714, 717 bis 724) steht in `ABGB.TestamentWiderruf`; die Gemeinschaft des Eigentums, auf die § 715 Satz 2 verweist (Sechzehntes Hauptstück), in `ABGB.Miteigentum` (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 715 ABGB:** „Kann nicht festgestellt werden, welche von mehreren letztwilligen Verfügungen früher oder später errichtet wurde, so gelten alle, soweit sie nebeneinander bestehen können. Die Bestimmungen des Sechzehnten Hauptstücks gelten entsprechend.“
* **§ 716 ABGB** (Überschrift: Unbeachtlichkeit der früher erklärten Unabänderlichkeit): „Die Erklärung in einer letztwilligen Verfügung, wonach jede spätere letztwillige Verfügung überhaupt oder dann unwirksam sein soll, wenn sie nicht in einer besonderen Form errichtet oder besonders gekennzeichnet wird, gilt als nicht beigesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 715 (1 Treffer, gelesen), § 716 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Beide Rechtssätze stammen aus den Jahren 1954 und 1999 und nennen die Fassung vor dem Erbrechts-Änderungsgesetz 2015 nicht ausdrücklich; ob sie unverändert fortgelten, sagen sie nicht. Rechtssätze im Wortlaut:
* **§ 715, OGH RS0113001** (`ECLI:AT:OGH0002:1999:RS0113001`, 10 Ob 66/99z; 16. 11. 1999): »Die Bestimmung des § 715 ABGB gilt für das Zusammentreffen mehrerer Testamente oder von Testamenten mit Kodizillen. Die zeitliche Reihenfolge mehrerer letztwilliger Verfügungen ergibt sich in erster Linie aus der Datierung, kann aber auch aus sonstigen Umständen (zB der Erwähnung bestimmter Ereignisse, der Ausdrucksweise, Handschrift, dem Schreibmaterial) abgeleitet werden. Die Bestimmungen mehrerer letztwilliger Anordnungen, von denen nicht festgestellt werden kann, welche die früheren und welche die späteren sind, gelten nebeneinander, sofern dies nach ihrem Inhalt möglich ist und sie sich noch miteinander harmonisieren lassen. § 715 ABGB kommt nicht nur bei zwei letztwilligen Anordnungen ohne Zeitangabe zur Anwendung. Hier: die Einsetzung der Beklagten zur Universalerbin und die des Klägers zum Universalerben bleiben bestehen, obwohl sie einander widersprechen, und nach den Grundsätzen der Gemeinschaft zu einer ideellen Beteiligung führen.«
* **§ 716, OGH RS0015349** (`ECLI:AT:OGH0002:1954:RS0015349`, 2 Ob 774/53; 24. 3. 1954): »Ein formloser derogatorischer Vorbehalt ist bei einem formgerechten Testament unwirksam.«

## Spannungen

Keine Spannung im Sinn von AGENTS.md (Wortlaut und Rechtsprechung stehen nicht belegt im Widerspruch). **Wortlautfragen ohne eigenen Rechtssatz:**
* § 715 Satz 1 „soweit sie nebeneinander bestehen können“: Der Wortlaut sagt nicht, ob einander widersprechende Erbeinsetzungen nebeneinander bestehen können. RS0113001 lässt in dem entschiedenen Fall zwei einander widersprechende Universalerbeinsetzungen bestehen und führt zu einer ideellen Beteiligung nach den Grundsätzen der Gemeinschaft; der Rechtssatz nennt daneben die Voraussetzung, dass es nach dem Inhalt möglich ist und sich die Anordnungen noch harmonisieren lassen. Das Modell führt „nebeneinander bestehen können“ als Wertung (Eingabe) und enthält die Entscheidung des Rechtssatzes nur als Beispiel (`beispiel_715`), nicht als allgemeine Regel.
* § 715 Satz 1 „Kann nicht festgestellt werden“: Wer die Feststellung trifft und wie sicher sie sein muss, sagt der Wortlaut nicht; RS0113001 nennt die Datierung in erster Linie, sonst sonstige Umstände (Erwähnung von Ereignissen, Ausdrucksweise, Handschrift, Schreibmaterial). Das Modell folgt dem Rechtssatz: sind beide Verfügungen datiert und die Daten verschieden, entscheidet die Datierung; sonst die sonstigen Umstände (Eingabe); sonst ist die Reihenfolge nicht feststellbar.
* § 715 Satz 1 „mehreren letztwilligen Verfügungen“: Der Wortlaut sagt nicht, ob auch gleich datierte Verfügungen gemeint sind; das Modell behandelt gleiche Daten wie fehlende Daten (Reihenfolge aus Datierung nicht feststellbar). Mehr als zwei Verfügungen bildet das Modell nicht ab (paarweise).
* § 715 Satz 2 „gelten entsprechend“: Der Wortlaut nennt weder die Fälle noch die Bestimmungen des Sechzehnten Hauptstücks (Gemeinschaft des Eigentums); das Modell sagt nur, dass sie dort gelten, wo die Verfügungen nach Satz 1 nebeneinander gelten, und nichts über die einzelnen Bestimmungen.
* § 715 sagt nicht, was für den Teil der Verfügungen gilt, der nicht nebeneinander bestehen kann (keine Aussage, none); er gilt weder als aufgehoben noch als bestehend. Welche der §§ 713 und 714 dort anzuwenden ist, regelt § 715 nicht.
* § 716 „überhaupt oder dann unwirksam sein soll, wenn sie nicht in einer besonderen Form errichtet oder besonders gekennzeichnet wird“: Das Modell nennt die drei Fälle des Wortlauts (jede spätere Verfügung; nur ohne besondere Form; nur ohne besondere Kennzeichnung) und lässt andere Klauseln (etwa ein Verbot, nur bestimmte Anordnungen zu ändern) unberührt (keine Aussage, none).
* § 716 „gilt als nicht beigesetzt“: Das Modell liest es wie bei den Bedingungen (§ 697): Die Klausel hindert die spätere Verfügung nicht; ob die spätere Verfügung im Übrigen wirksam ist, sagt § 716 nicht (keine Aussage, none).
* § 716 „in einer letztwilligen Verfügung“: RS0015349 betrifft den formlosen derogatorischen Vorbehalt bei einem formgerechten Testament; der Rechtssatz sagt nur, dass er unwirksam ist, und nennt keine Voraussetzungen. Das Modell führt ihn nur für den genannten Fall (formloser Vorbehalt, formgerechtes Testament) und sagt sonst nichts (none).

## Befunde

* **Reihenfolge und Geltung nebeneinander (`datierung_geht_vor`, `gleiche_daten_nicht_feststellbar`, `ohne_datierung_sonstige_umstaende`, `ohne_alles_nicht_feststellbar`, `nicht_feststellbar_nebeneinander`, `feststellbar_keine_aussage_715`, `nicht_nebeneinander_keine_aussage`, `gemeinschaftsregeln_wie_satz_1`, `beispiel_715`):** Ist die zeitliche Reihenfolge nicht feststellbar, gelten alle Verfügungen, soweit sie nebeneinander bestehen können; die Datierung geht den sonstigen Umständen vor; bei feststellbarer Reihenfolge trifft § 715 keine Aussage.
* **Unabänderlichkeitsklausel (`klausel_gilt_als_nicht_beigesetzt`, `andere_klausel_keine_aussage`, `nicht_beigesetzt_hindert_nicht`, `formloser_vorbehalt_unwirksam`, `sonst_keine_aussage_716`, `beispiel_716`):** Die Erklärung, jede spätere Verfügung oder die ohne besondere Form oder Kennzeichnung sei unwirksam, gilt als nicht beigesetzt.

**Annahmen:** Rechtliche Merkmale (nebeneinander bestehen, Formlosigkeit, Formgerechtheit) sind Wertungen (`Wertung`, mit `offen`) und Eingaben ohne Voreinstellung. Die Datierung ist ein Kalendertag (`Datum`, gültige Daten angenommen); die sonstigen Umstände sind eine Eingabe mit dem Ergebnis der Feststellung. Ergebnisse der Form `Option Wertung` oder `Option Bool` sagen mit `none`, dass die Norm nichts sagt.

## Nicht modelliert

* § 715: die Voraussetzung, dass die Anordnungen sich harmonisieren lassen (RS0113001), das Zusammentreffen von Testamenten mit Kodizillen, die Beteiligung nach den Grundsätzen der Gemeinschaft im Einzelnen (Sechzehntes Hauptstück, siehe `ABGB.Miteigentum`), die Anwendung auf mehr als zwei Verfügungen, die Beweisführung über die Reihenfolge.
* § 716: die Form der besonderen Errichtung oder Kennzeichnung, das Verhältnis zum Widerruf (siehe `ABGB.TestamentWiderruf`), die Frage, welche Folgen sich für den Rest der Verfügung ergeben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.EinschraenkungMehrereVerfuegungen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 715: Mehrere letztwillige Verfügungen ohne feststellbare Reihenfolge -/

/-- Die Feststellung der zeitlichen Reihenfolge zweier Verfügungen A und B. -/
inductive Feststellung where
  /-- A wurde früher errichtet. -/
  | aFrueher
  /-- B wurde früher errichtet. -/
  | bFrueher
  /-- Die Reihenfolge kann nicht festgestellt werden. -/
  | nichtFeststellbar
  deriving DecidableEq, Repr

/-- Nach RS0113001: Welche Verfügung wurde früher errichtet? In erster Linie entscheidet die Datierung (beide datiert und verschieden), sonst die Feststellung aus sonstigen Umständen (Eingabe, falls vorhanden), sonst ist die Reihenfolge nicht feststellbar. -/
def reihenfolge (datierungA datierungB : Option Datum) (sonstigeUmstaende : Option Feststellung) : Feststellung :=
  match datierungA, datierungB with
  | some a, some b =>
    if Datum.lt a b then .aFrueher
    else if Datum.lt b a then .bFrueher
    else sonstigeUmstaende.getD .nichtFeststellbar
  | _, _ => sonstigeUmstaende.getD .nichtFeststellbar

/-- § 715 Satz 1 ABGB: Gelten die Verfügungen nebeneinander? Ist die Reihenfolge nicht feststellbar und können sie nebeneinander bestehen, ja (Kleene-Und, some ja oder some offen); ist die Reihenfolge feststellbar oder können sie nicht nebeneinander bestehen, trifft § 715 keine Aussage (none). -/
def geltenNebeneinander (f : Feststellung) (nebeneinanderBestehenKoennen : Wertung) : Option Wertung :=
  match f with
  | .nichtFeststellbar =>
    (match nebeneinanderBestehenKoennen with
     | .ja => some ja
     | .offen => some offen
     | .nein => none)
  | _ => none

/-- § 715 Satz 2 ABGB: Gelten die Bestimmungen des Sechzehnten Hauptstücks entsprechend? Ja, wo die Verfügungen nach Satz 1 nebeneinander gelten; sonst keine Aussage (none). -/
def gemeinschaftsregeln715 (gelten : Option Wertung) : Option Wertung := gelten

/-- **Befund (RS0113001):** Sind beide Verfügungen datiert und die Daten verschieden, entscheidet die Datierung, wie die sonstigen Umstände auch sind. -/
theorem datierung_geht_vor (a b : Datum) (s : Option Feststellung) (h : Datum.lt a b = true) :
    reihenfolge (some a) (some b) s = .aFrueher := by
  simp [reihenfolge, h]

/-- **Befund (RS0113001):** Sind beide Verfügungen gleich datiert und gibt es keine sonstigen Umstände, ist die Reihenfolge nicht feststellbar. -/
theorem gleiche_daten_nicht_feststellbar (a : Datum) : reihenfolge (some a) (some a) none = .nichtFeststellbar := by
  simp [reihenfolge, Datum.lt]

/-- **Befund (RS0113001):** Fehlt die Datierung, entscheiden die sonstigen Umstände. -/
theorem ohne_datierung_sonstige_umstaende (b : Option Datum) (f : Feststellung) :
    reihenfolge none b (some f) = f ∧ reihenfolge b none (some f) = f := by
  constructor
  · cases b <;> rfl
  · cases b <;> rfl

/-- **Befund (RS0113001):** Ohne Datierung und ohne sonstige Umstände ist die Reihenfolge nicht feststellbar. -/
theorem ohne_alles_nicht_feststellbar : reihenfolge none none none = .nichtFeststellbar := rfl

/-- **Befund (§ 715 Satz 1):** Ist die Reihenfolge nicht feststellbar und können sie nebeneinander bestehen, gelten alle. -/
theorem nicht_feststellbar_nebeneinander : geltenNebeneinander .nichtFeststellbar ja = some ja := rfl

/-- **Befund (§ 715 Satz 1):** Ist die Reihenfolge feststellbar, trifft § 715 keine Aussage (es gelten §§ 713 und 714). -/
theorem feststellbar_keine_aussage_715 (w : Wertung) : geltenNebeneinander .aFrueher w = none ∧ geltenNebeneinander .bFrueher w = none := ⟨rfl, rfl⟩

/-- **Befund (§ 715 Satz 1):** Können die Verfügungen nicht nebeneinander bestehen, trifft § 715 keine Aussage. -/
theorem nicht_nebeneinander_keine_aussage : geltenNebeneinander .nichtFeststellbar nein = none := rfl

/-- **Befund (§ 715 Satz 2):** Die Gemeinschaftsregeln gelten dort, wo die Verfügungen nebeneinander gelten, und sonst nicht (keine Aussage). -/
theorem gemeinschaftsregeln_wie_satz_1 (f : Feststellung) (w : Wertung) :
    gemeinschaftsregeln715 (geltenNebeneinander f w) = geltenNebeneinander f w := rfl

/-- Nicht-Leerheit: Zwei Testamente vom 1. 3. 2020 und vom 1. 3. 2021: die Datierung entscheidet (das frühere ist A); beide ohne Datum und ohne Umstände: nicht feststellbar, sie gelten nebeneinander, soweit sie nebeneinander bestehen können (der Fall des Rechtssatzes: zwei einander widersprechende Universalerbeinsetzungen); gleiche Daten, aber die Handschrift spricht für B als das frühere: B früher. Ist die Reihenfolge feststellbar, keine Aussage. -/
theorem beispiel_715 :
    reihenfolge (some ⟨2020, 3, 1⟩) (some ⟨2021, 3, 1⟩) none = .aFrueher ∧ reihenfolge (some ⟨2021, 3, 1⟩) (some ⟨2020, 3, 1⟩) none = .bFrueher ∧
    reihenfolge none none none = .nichtFeststellbar ∧
    reihenfolge (some ⟨2020, 3, 1⟩) (some ⟨2020, 3, 1⟩) (some .bFrueher) = .bFrueher ∧
    geltenNebeneinander (reihenfolge none none none) ja = some ja ∧
    geltenNebeneinander (reihenfolge (some ⟨2020, 3, 1⟩) (some ⟨2021, 3, 1⟩) none) ja = none ∧
    geltenNebeneinander .nichtFeststellbar offen = some offen := by
  decide

/-! ## § 716: Unbeachtlichkeit der früher erklärten Unabänderlichkeit -/

/-- Die Klausel in einer letztwilligen Verfügung über spätere Verfügungen. -/
inductive Klausel where
  /-- Jede spätere letztwillige Verfügung soll überhaupt unwirksam sein. -/
  | jedeSpaetereUnwirksam
  /-- Eine spätere Verfügung soll unwirksam sein, wenn sie nicht in einer besonderen Form errichtet wird. -/
  | unwirksamOhneBesondereForm
  /-- Eine spätere Verfügung soll unwirksam sein, wenn sie nicht besonders gekennzeichnet wird. -/
  | unwirksamOhneBesondereKennzeichnung
  /-- Jede andere Klausel. -/
  | andere
  deriving DecidableEq, Repr

/-- § 716 ABGB: Gilt die Klausel als nicht beigesetzt? Für die drei im Wortlaut genannten Klauseln ja (some true); für jede andere Klausel trifft § 716 keine Aussage (none). -/
def giltAlsNichtBeigesetzt716 : Klausel → Option Bool
  | .andere => none
  | _ => some true

/-- § 716 ABGB: Hindert die Klausel die spätere Verfügung? Gilt sie als nicht beigesetzt, nein (some false); sonst keine Aussage (none). Ob die spätere Verfügung im Übrigen wirksam ist, sagt § 716 nicht. -/
def klauselHindertSpaetere (k : Klausel) : Option Bool :=
  match giltAlsNichtBeigesetzt716 k with
  | some true => some false
  | _ => none

/-- Nach RS0015349: Ist der Vorbehalt wirksam? Ein formloser derogatorischer Vorbehalt ist bei einem formgerechten Testament unwirksam (some false); sonst keine Aussage (none). -/
def derogatorischerVorbehaltWirksam (formlos formgerechtesTestament : Wertung) : Option Bool :=
  match und formlos formgerechtesTestament with
  | .ja => some false
  | _ => none

/-- **Befund (§ 716):** Die drei im Wortlaut genannten Klauseln gelten als nicht beigesetzt. -/
theorem klausel_gilt_als_nicht_beigesetzt :
    giltAlsNichtBeigesetzt716 .jedeSpaetereUnwirksam = some true ∧ giltAlsNichtBeigesetzt716 .unwirksamOhneBesondereForm = some true ∧
    giltAlsNichtBeigesetzt716 .unwirksamOhneBesondereKennzeichnung = some true := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 716):** Für andere Klauseln trifft § 716 keine Aussage. -/
theorem andere_klausel_keine_aussage : giltAlsNichtBeigesetzt716 .andere = none := rfl

/-- **Befund (§ 716):** Eine als nicht beigesetzt geltende Klausel hindert die spätere Verfügung nicht. -/
theorem nicht_beigesetzt_hindert_nicht (k : Klausel) (h : k ≠ .andere) : klauselHindertSpaetere k = some false := by
  cases k <;> simp_all [klauselHindertSpaetere, giltAlsNichtBeigesetzt716]

/-- **Befund (RS0015349):** Ein formloser derogatorischer Vorbehalt ist bei einem formgerechten Testament unwirksam. -/
theorem formloser_vorbehalt_unwirksam : derogatorischerVorbehaltWirksam ja ja = some false := rfl

/-- **Befund (RS0015349):** Ist der Vorbehalt nicht formlos oder das Testament nicht formgerecht (oder offen), trifft der Rechtssatz keine Aussage. -/
theorem sonst_keine_aussage_716 (w : Wertung) :
    derogatorischerVorbehaltWirksam nein w = none ∧ derogatorischerVorbehaltWirksam w nein = none ∧
    derogatorischerVorbehaltWirksam offen ja = none ∧ derogatorischerVorbehaltWirksam ja offen = none := by
  cases w <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- Nicht-Leerheit: Das Testament sagt, jede spätere Verfügung ohne Notar sei unwirksam: gilt als nicht beigesetzt, hindert nicht. Ein Verbot, nur die Erbeinsetzung zu ändern, ist eine andere Klausel: keine Aussage. Ein formloser Vorbehalt bei formgerechtem Testament: unwirksam. -/
theorem beispiel_716 :
    giltAlsNichtBeigesetzt716 .unwirksamOhneBesondereForm = some true ∧ klauselHindertSpaetere .unwirksamOhneBesondereForm = some false ∧
    giltAlsNichtBeigesetzt716 .andere = none ∧ klauselHindertSpaetere .andere = none ∧
    derogatorischerVorbehaltWirksam ja ja = some false ∧ derogatorischerVorbehaltWirksam ja nein = none := by
  decide

end AustrianLawLean.ABGB.EinschraenkungMehrereVerfuegungen
