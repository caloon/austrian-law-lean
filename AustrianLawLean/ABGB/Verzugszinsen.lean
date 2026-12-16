import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.KSchG.Ruecktrittsfolgen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verzugszinsen: gesetzliche Zinsen und weitere Schäden, Verzugsbeginn, Zinsenstopp (§§ 1333, 1334, 1335 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1333 (`NOR40070130`, Überschrift „Besonders durch die Verzögerung der Zahlung. Gesetzliche Zinsen und weitere Schäden“), § 1334 (`NOR40034177`), § 1335 (`NOR40070131`). Der Zinssatz von vier vom Hundert (§ 1000 Abs 1) und die Rechnung in Cent stehen in `KSchG.Ruecktrittsfolgen` (`gesetzlicheZinsenCent`); die Verschuldensgrade in `ABGB.Schadenersatz`.

Zitate:
* **§ 1333 Abs 1 ABGB:** „Der Schaden, den der Schuldner seinem Gläubiger durch die Verzögerung der Zahlung einer Geldforderung zugefügt hat, wird durch die gesetzlichen Zinsen (§ 1000 Abs. 1) vergütet.“
* **§ 1333 Abs 2 ABGB:** „Der Gläubiger kann außer den gesetzlichen Zinsen auch den Ersatz anderer, vom Schuldner verschuldeter und ihm erwachsener Schäden geltend machen, insbesondere die notwendigen Kosten zweckentsprechender außergerichtlicher Betreibungs- oder Einbringungsmaßnahmen, soweit diese in einem angemessenen Verhältnis zur betriebenen Forderung stehen.“
* **§ 1334 ABGB:** „Eine Verzögerung fällt einem Schuldner zur Last, wenn er den durch Gesetz oder Vertrag bestimmten Zahlungstag nicht einhält. Sofern die Parteien nicht anderes vereinbart haben, hat der Schuldner seine Leistung bei vertragsgemäßer Erbringung der Gegenleistung ohne unnötigen Aufschub nach der Erfüllung durch den Gläubiger oder, wenn die Parteien ein solches Verfahren vereinbart haben, nach der Abnahme oder Überprüfung der Leistung des Gläubigers oder, wenn die Forderung der Höhe nach noch nicht feststeht, nach dem Eingang der Rechnung oder einer gleichwertigen Zahlungsaufforderung zu erbringen. Ist die Zahlungszeit sonst nicht bestimmt, so trägt der Schuldner die Folgen der Zahlungsverzögerung, wenn er sich nach dem Tag der gerichtlichen oder außergerichtlichen Einmahnung nicht mit dem Gläubiger abgefunden hat.“
* **§ 1335 ABGB:** „Hat der Gläubiger die Zinsen ohne gerichtliche Einmahnung bis auf den Betrag der Hauptschuld steigen lassen, so erlischt das Recht, vom Kapital weitere Zinsen zu fordern. Vom Tag der Streitanhängigkeit an können jedoch neuerdings Zinsen verlangt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1333 (164 Treffer) und § 1334 (46 Treffer): je die ersten zehn gelesen, weitere nicht abgefragt; § 1335 (8 Treffer): alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 1333 Abs 1 und § 1334, OGH RS0043297** (`ECLI:AT:OGH0002:1952:RS0043297`, 4 Ob 60/52, 1 Ob 103/53 und weitere, zuletzt 9 Ob 11/18k): »Für den Anspruch auf Verzögerungszinsen ist nur der objektive Verzug maßgebend; ob die Zahlung schuldhaft verzögert wurde, ist ohne Bedeutung«. Ebenso **RS0031994** (`ECLI:AT:OGH0002:1992:RS0031994`, zuletzt 7 Ob 111/25m): Gesetzliche Zinsen gebührten dem Gläubiger vor allem dann, wenn der Schuldner mit seiner Zahlung in Verzug ist, »wobei es belanglos ist, ob der Verzug verschuldet ist«. **RS0019303** (`ECLI:AT:OGH0002:1979:RS0019303`, zuletzt 5 Ob 14/15t): Die gesetzlichen Verzugszinsen gebührten ab Eintritt des objektiven Verzuges, »ohne dass er einen Schaden nachzuweisen hätte«, auch bei Forderungen in ausländischer Währung.
* **§ 1333 Abs 1, OGH RS0109502** (`ECLI:AT:OGH0002:1998:RS0109502`, 1 Ob 315/97y, 6 Ob 167/98x und weitere, zuletzt 5 Ob 20/26s), erster Satz: Der Verzugsschaden nach § 1333 sei schadenersatzrechtlich als Mindestpauschale zu qualifizieren, »dessen Leistung der Geschädigte - unabhängig vom Nachweis eines konkreten Schadens in dieser Höhe - jedenfalls verlangen kann«. Die weiteren Sätze (Verzugsschaden als Folge des Primärschadens, entgangener Geldanlagegewinn) wurden gelesen und sind nicht modelliert.
* **§ 1333 Abs 2, OGH RS0032929** (`ECLI:AT:OGH0002:1923:RS0032929`, Prä 830/22 und viele weitere, zuletzt 5 Ob 20/26s; mit dem Zusatz „Zum AHGB“): Nach bürgerlichem Recht habe der Gläubiger den Anspruch auf den die Zinsen übersteigenden Schaden »nur im Falle der von ihm zu beweisenden bösen Absicht oder auffallenden Sorglosigkeit des Schuldners«. Siehe Spannungen.
* **§ 1333 Abs 2, OGH RS0129621** (`ECLI:AT:OGH0002:2014:RS0129621`, 1 Ob 105/14v, 9 Ob 31/15x und weitere, zuletzt 4 Ob 170/25s): Eine Klausel widerspreche § 1333 Abs 2, »wenn pauschal ein Betrag von immerhin mindestens 20 EUR bis zu 60 EUR in Rechnung gestellt werden soll, ohne dass auf ein angemessenes Verhältnis zur betriebenen Forderung Bedacht genommen wird«. **RS0121945** (`ECLI:AT:OGH0002:2007:RS0121945`, zuletzt 4 Ob 170/25s): Eine Pflicht zum Ersatz von Betreibungskosten, die dem Gläubiger »notwendig und zweckdienlich erscheinen«, gehe anders als § 1333 Abs 2 nicht von objektiver Zweckmäßigkeit aus. **RS0135511** (`ECLI:AT:OGH0002:2025:RS0135511`, 2 Ob 104/25w, 2 Ob 9/26a): Notwendige und zweckentsprechende Kosten eines außerprozessual eingeschalteten Versicherungsberaters seien nach dem § 1333 Abs 2 zugrunde liegenden materiell-rechtlichen Ansatz Schadenersatzansprüche.
* **§ 1334, OGH RS0017614** (`ECLI:AT:OGH0002:1975:RS0017614`, 4 Ob 536/75, 7 Ob 696/76 und weitere, zuletzt 1 Ob 116/23z): »Ist die Zahlungsfrist oder der Zahlungstag nicht bestimmt, tritt der Verzug des Schuldners erst ein, wenn der Gläubiger gemahnt hat«; »Die Mahnung ist an keine Form gebunden«; ob die Übersendung einer Rechnung bereits eine Mahnung darstellt, sei nach den Umständen des Falles zu beurteilen. **RS0023392** (`ECLI:AT:OGH0002:1968:RS0023392`, zuletzt 6 Ob 233/24v): »Die Fälligkeit einer Schadenersatzforderung tritt erst ein, wenn der Schaden feststellbar und zumindest vom Beschädigten zahlenmäßig bestimmt worden ist.«
* **§ 1334, OGH RS0115734** (`ECLI:AT:OGH0002:2001:RS0115734`, zuletzt 1 Ob 46/26k): Zur Ausgleichszahlung nach § 94 Abs 2 EheG: »Ab Fälligkeit stehen Verzögerungszinsen schon aufgrund des Gesetzes zu.« **RS0032015** (zuletzt 3 Ob 82/25t): Rückständiger Geldunterhalt unterliege wie jede sonstige Geldforderung der Verzugszinsenregelung.
* **§ 1335, OGH RS0119802** (`ECLI:AT:OGH0002:2005:RS0119802`, 3 Ob 221/04b, 7 Ob 78/06f und weitere, zuletzt 3 Ob 143/18b): Die Bestimmung enthalte durch das Verbot des „ultra alterum tantum“ eine Art „Wuchergrenze“, »weil rückständige Zinsen das uneingeklagte Kapital nicht übersteigen dürfen«. **RS0031973** (`ECLI:AT:OGH0002:1982:RS0031973`, 4 Ob 522/82, 1 Ob 72/17w): Vermindere sich durch Rückzahlung die Kapitalschuld, so dass der Zinsenrückstand nunmehr den Rest der Hauptschuld übersteigt, »so kommt § 1335 ABGB nicht zur Anwendung«. **RS0031987** (`ECLI:AT:OGH0002:1928:RS0031987`): § 1335 sei von Amts wegen zu berücksichtigen. **RS0131215** (`ECLI:AT:OGH0002:2016:RS0131215`, 1 Ob 142/16p): Selbst wenn § 1335 auf Zinsen aus einem mit Urteil zugesprochenen Kapital anwendbar wäre, käme die Begrenzung nicht in Betracht, falls der Gläubiger, bevor die Zinsen die Höhe des Kapitalbetrags erreicht haben, zielführende Exekutionsschritte setzt. **RS0113097** (`ECLI:AT:OGH0002:2000:RS0113097`), **RS0113100**, **RS0113101** (6 Ob 326/99f): § 1335 stehe einer Kapitalisierungsabrede nicht entgegen. **RS0032418** (`ECLI:AT:OGH0002:1982:RS0032418`, 4 Ob 522/82): Kommt dem Hauptschuldner, weil er Kaufmann ist, die Schutzbestimmung des § 1335 nicht zugute, könne sich auch der Bürge und Zahler nicht darauf berufen.

## Spannungen

### § 1333 Abs 2: „verschuldet“ im Wortlaut, nur böse Absicht oder auffallende Sorglosigkeit in einem Rechtssatz
**Art:** Einschränkung

**Wortlaut:** § 1333 Abs 2 „auch den Ersatz anderer, vom Schuldner verschuldeter und ihm erwachsener Schäden“ (`NOR40070130`): Der Wortlaut verlangt Verschulden, ohne einen Grad zu nennen.

**Rechtsprechung:** OGH RS0032929 (`ECLI:AT:OGH0002:1923:RS0032929`): Nach bürgerlichem Recht habe der Gläubiger den Anspruch auf den die Zinsen übersteigenden Schaden »nur im Falle der von ihm zu beweisenden bösen Absicht oder auffallenden Sorglosigkeit des Schuldners«. Dagegen RS0109502 (`ECLI:AT:OGH0002:1998:RS0109502`): Der Verzugsschaden als Folgewirkung des Primärschadens könne schon geltend gemacht werden, »wenn der Ersatzpflichtige infolge leichter Fahrlässigkeit des Schädigers für den positiven Schaden einzustehen hat«.

**Modell:** `LesartVerschulden` führt beide: Nach dem Wortlaut genügt jedes Verschulden (leichte Fahrlässigkeit, grobe Fahrlässigkeit, Vorsatz), nach RS0032929 nur Vorsatz oder grobe Fahrlässigkeit. Sie weichen nur bei leichter Fahrlässigkeit ab (`lesarten_verschulden_weichen_nur_bei_leicht_ab`). Offen bleibt, wie weit RS0032929 für den geltenden Abs 2 noch trägt: Der Rechtssatz trägt den Zusatz „Zum AHGB“ und stammt aus Entscheidungen seit 1923; die Entscheidungen selbst wurden nicht gelesen.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1333 Abs 1 nennt kein Verschulden, Abs 2 nennt es ausdrücklich; die Rechtsprechung (RS0043297, RS0031994) liest Abs 1 ebenso als verschuldensunabhängig. Das Modell folgt dem (Wortlaut und Rechtsprechung stimmen überein).
* § 1334 Abs 1 Satz 1 sagt „fällt einem Schuldner zur Last“; die Rechtsprechung nimmt darin den objektiven Verzug (RS0043297), das Modell auch.
* § 1334 Satz 1 sagt „nicht einhält“: Das Modell liest, dass die Zahlung am Zahlungstag selbst rechtzeitig ist und der Verzug am Tag danach beginnt (Annahme, nicht durch Rechtsprechung belegt, die gelesenen Rechtssätze sagen dazu nichts).
* § 1334 Satz 2 knüpft die Pflicht an „bei vertragsgemäßer Erbringung der Gegenleistung“; für die Zeit danach sagt der Gesetzestext nichts. Das Modell gibt dann `offen` zurück.
* § 1334 Satz 3 sagt „nach dem Tag der gerichtlichen oder außergerichtlichen Einmahnung“; die Rechtsprechung verlangt nur eine formlose Mahnung (RS0017614). Das Modell liest den Verzug als beginnend am Tag nach der Einmahnung.
* § 1335 sagt „bis auf den Betrag der Hauptschuld steigen lassen“, RS0119802 (in einem Fall zur Sittenwidrigkeit) sagt „nicht übersteigen dürfen“. Beides unterscheidet sich nur, wenn die Zinsen genau die Hauptschuld erreichen. Das Modell führt beide Lesarten (`LesartZinsgrenze`, `lesarten_zinsgrenze_weichen_nur_bei_gleichheit_ab`) und entscheidet nicht; RS0119802 ist keine Entscheidung zu dieser Frage.

## Befunde

* **§ 1333 Abs 1: Gesetzliche Zinsen gebühren ab dem Verzug ohne Schadensnachweis und ohne Verschulden; der Betrag ist vier vom Hundert auf ein Jahr (`zinsen_gdw`, `zinsen_beispiel`).**
* **§ 1333 Abs 2: Andere Schäden, auch Betreibungskosten, gebühren nur bei Verschulden; Betreibungskosten zusätzlich nur, soweit notwendig, zweckentsprechend und im angemessenen Verhältnis; der Ersatz übersteigt nie die Kosten (`anderer_schaden_gdw`, `betreibungskosten_gdw`, `betreibungskosten_ersatz_nie_ueber_kosten`).**
* **§ 1334: Bei bestimmtem Zahlungstag beginnt der Verzug am Tag nach dem Zahlungstag; ohne bestimmten Zahlungstag nach vertragsgemäßer Gegenleistung, wenn der Aufschub nach dem Anlass unnötig ist; sonst am Tag nach der Einmahnung, wenn sich der Schuldner nicht abgefunden hat (`verzug_bestimmter_tag_gdw`, `verzug_am_zahlungstag_kein_verzug`, `verzug_anlass_gdw`, `verzug_unbestimmt_gdw`, `verzug_ohne_mahnung_nein`).**
* **§ 1335: Hat der Gläubiger die Zinsen ohne gerichtliche Einmahnung bis auf die Hauptschuld steigen lassen, erlischt das Zinsrecht; ab Streitanhängigkeit gibt es wieder Zinsen (`erloschen_gdw`, `gerichtliche_einmahnung_verhindert_erloeschen`, `ab_streitanhaengigkeit_wieder_zinsen`, `erloschen_ohne_streitanhaengigkeit_keine_zinsen`).**

**Annahmen:** (1) Beträge in ganzen Cent, Zeit in Tagen ab einem beliebigen Nullpunkt; Zinsen nach `gesetzlicheZinsenCent` (365 Tage, abgerundet). (2) Alle unbestimmten Begriffe (unnötiger Aufschub, notwendig und zweckentsprechend, angemessenes Verhältnis) sind Wertungen als Eingabe. (3) Der Verschuldensgrad ist Eingabe. (4) Der maßgebliche Anlass nach § 1334 Satz 2 (Erfüllung, Abnahme, Rechnung) wird vom Aufrufer genannt; das Modell prüft nur, ob sein Voraussetzung (vereinbartes Verfahren, noch nicht feststehende Höhe) erfüllt ist. (5) Der Verzug wird für einen Stichtag geprüft, an dem die Zahlung noch aussteht.

## Nicht modelliert

* § 1333: andere Zinssätze (§ 456 UGB und andere Sondervorschriften; RS0120608 spricht vom Verhältnis zu UGB §§ 352, 456, stammt aber aus der Zeit vor der Neufassung der Absätze), der Verzugsschaden als Folge des Primärschadens (RS0109502 Satz 2 bis 4), Zinsen bei Vergütungsansprüchen (RS0032078), die Höhe der Betreibungskosten im Einzelnen (RS0129621: die Pauschale von 20 bis 60 EUR ist nur als Beispiel einer Klausel gelesen), das Verhältnis zu den Anwaltskosten (RS0120431 spricht von einem „Abs 3“; der geltende Text hat nur zwei Absätze).
* § 1334: Zeitpunkt der Fälligkeit bei Schadenersatz im Einzelnen (RS0023392), Fremdwährung (RS0017555), Aufwendung eigenen Kapitals zur Schadensbehebung (RS0030571, RS0031088, RS0030070), Zinsen bei Unterhalt (RS0032015), Ausgleichszahlung nach EheG (RS0115734).
* § 1335: der Rest der Hauptschuld nach Teilzahlung (RS0031973), Exekutionsschritte vor dem Erreichen der Hauptschuld (RS0131215), Kapitalisierungsabreden (RS0113097, RS0113100, RS0113101), Kaufleute und Bürgen (RS0032418), die Wirkung von Amts wegen (RS0031987).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1333–1335 ABGB, OGH RS0043297, RS0031994, RS0019303, RS0109502, RS0032929, RS0129621 | `zinsen_gdw`, `betreibungskosten_gdw`, `verzug_bestimmter_tag_gdw`, `verzug_unbestimmt_gdw`, `lesarten_zinsgrenze_weichen_nur_bei_gleichheit_ab`

namespace AustrianLawLean.ABGB.Verzugszinsen

open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KSchG.Ruecktrittsfolgen (gesetzlicheZinsenCent)

/-! ## Gesetzliche Zinsen (§ 1333 Abs 1 ABGB) -/

/-- § 1333 Abs 1: Bei Verzug gebühren die gesetzlichen Zinsen (§ 1000 Abs 1: vier vom Hundert auf ein Jahr), ohne Verschulden und ohne Schadensnachweis (RS0043297, RS0019303).
    `some z`: der Betrag steht fest; `none`: Ob Verzug vorliegt, ist offen. -/
def zinsenCent (verzug : Wertung) (kapitalCent tage : Nat) : Option Nat :=
  match verzug with
  | ja => some (gesetzlicheZinsenCent kapitalCent tage)
  | nein => some 0
  | offen => none

/-- **Befund (§ 1333 Abs 1):** Bei Verzug gebühren die gesetzlichen Zinsen, ohne Verzug nichts, bei offenem Verzug steht der Betrag nicht fest. -/
theorem zinsen_gdw (v : Wertung) (k t : Nat) :
    (zinsenCent v k t = some (gesetzlicheZinsenCent k t) ↔ v = ja ∨ (v = nein ∧ gesetzlicheZinsenCent k t = 0)) ∧
    (zinsenCent v k t = none ↔ v = offen) := by
  cases v <;> simp [zinsenCent, eq_comm]

/-- **Befund (§ 1333 Abs 1):** 100,00 EUR über 365 Tage ergeben 4,00 EUR; über 182 Tage 1,99 EUR (abgerundet); ohne Verzug 0; bei offenem Verzug keine Aussage. -/
theorem zinsen_beispiel :
    zinsenCent ja 10000 365 = some 400 ∧ zinsenCent ja 10000 182 = some 199 ∧ zinsenCent nein 10000 365 = some 0 ∧
    zinsenCent offen 10000 365 = none := by
  decide

/-! ## Andere Schäden und Betreibungskosten (§ 1333 Abs 2 ABGB) -/

/-- Zwei Lesarten des Verschuldens in Abs 2: Nach dem Wortlaut jedes Verschulden, nach RS0032929 nur böse Absicht oder auffallende Sorglosigkeit. -/
inductive LesartVerschulden where
  | wortlaut
  | rechtssatz
  deriving DecidableEq, Repr

/-- Genügt der Verschuldensgrad für den Ersatz anderer Schäden nach Abs 2? -/
def verschuldenGenuegt (l : LesartVerschulden) (g : Verschuldensgrad) : Bool :=
  match l with
  | .wortlaut => g.istVerschulden
  | .rechtssatz => g.mindestensGrob

/-- **Befund (§ 1333 Abs 2):** Die Lesarten weichen nur bei leichter Fahrlässigkeit ab. -/
theorem lesarten_verschulden_weichen_nur_bei_leicht_ab (g : Verschuldensgrad) :
    verschuldenGenuegt .wortlaut g ≠ verschuldenGenuegt .rechtssatz g ↔ g = .leicht := by
  cases g <;> simp [verschuldenGenuegt, Verschuldensgrad.istVerschulden, Verschuldensgrad.mindestensGrob, Verschuldensgrad.rang]

/-- § 1333 Abs 2: Anderer Schaden ersatzfähig, wenn er vom Schuldner verschuldet und dem Gläubiger erwachsen ist. -/
def andererSchaden (l : LesartVerschulden) (g : Verschuldensgrad) (erwachsen : Bool) : Bool :=
  verschuldenGenuegt l g && erwachsen

/-- **Befund (§ 1333 Abs 2):** Ohne Verschulden oder ohne erwachsenen Schaden gebührt nichts; sonst genau, wenn der Grad nach der Lesart genügt. -/
theorem anderer_schaden_gdw (l : LesartVerschulden) (g : Verschuldensgrad) (e : Bool) :
    andererSchaden l g e = true ↔ verschuldenGenuegt l g = true ∧ e = true := by
  simp [andererSchaden]

/-- § 1333 Abs 2: Betreibungs- oder Einbringungskosten gebühren, wenn sie ein anderer Schaden sind, notwendig und zweckentsprechend sind und in angemessenem Verhältnis zur betriebenen Forderung stehen. -/
def betreibungskosten (l : LesartVerschulden) (g : Verschuldensgrad) (erwachsen : Bool)
    (notwendigZweckentsprechend angemessen : Wertung) : Wertung :=
  und (ofBool (andererSchaden l g erwachsen)) (und notwendigZweckentsprechend angemessen)

/-- **Befund (§ 1333 Abs 2):** Betreibungskosten gebühren genau, wenn der andere Schaden vorliegt und beide Wertungen bejaht sind; fehlt eine Voraussetzung sicher, gebühren sie nicht, auch wenn die andere Wertung offen ist. -/
theorem betreibungskosten_gdw (l : LesartVerschulden) (g : Verschuldensgrad) (e : Bool) (nz a : Wertung) :
    (betreibungskosten l g e nz a = ja ↔ andererSchaden l g e = true ∧ nz = ja ∧ a = ja) ∧
    (andererSchaden l g e = false → betreibungskosten l g e nz a = nein) ∧
    (nz = nein → betreibungskosten l g e nz a = nein) ∧ (a = nein → betreibungskosten l g e nz a = nein) := by
  cases h : andererSchaden l g e <;> cases nz <;> cases a <;> simp [betreibungskosten, h, ofBool, und]

/-- § 1333 Abs 2 „soweit“: Der ersatzfähige Betrag der Betreibungskosten ist höchstens der Teil, der im angemessenen Verhältnis zur Forderung steht (Eingabe), und nie mehr als die Kosten. -/
def betreibungskostenErsatzCent (kostenCent angemessenerTeilCent : Nat) : Nat := min kostenCent angemessenerTeilCent

/-- **Befund (§ 1333 Abs 2):** Der Ersatz der Betreibungskosten übersteigt weder die Kosten noch den angemessenen Teil. -/
theorem betreibungskosten_ersatz_nie_ueber_kosten (k a : Nat) :
    betreibungskostenErsatzCent k a ≤ k ∧ betreibungskostenErsatzCent k a ≤ a :=
  ⟨Nat.min_le_left k a, Nat.min_le_right k a⟩

/-- Beispiele: leichte Fahrlässigkeit genügt nach dem Wortlaut, nicht nach dem Rechtssatz; grobe Fahrlässigkeit nach beiden; ohne Verschulden nie. -/
theorem betreibungskosten_beispiele :
    betreibungskosten .wortlaut .leicht true ja ja = ja ∧ betreibungskosten .rechtssatz .leicht true ja ja = nein ∧
    betreibungskosten .rechtssatz .grob true ja ja = ja ∧ betreibungskosten .wortlaut .keines true ja ja = nein ∧
    betreibungskosten .wortlaut .vorsatz true ja offen = offen ∧ betreibungskosten .wortlaut .vorsatz false ja ja = nein := by
  decide

/-! ## Verzugsbeginn (§ 1334 ABGB) -/

/-- Anlass, ab dem nach § 1334 Satz 2 ohne unnötigen Aufschub zu zahlen ist. -/
inductive Anlass where
  /-- „der Erfüllung durch den Gläubiger“. -/
  | erfuellung
  /-- „der Abnahme oder Überprüfung der Leistung“, nur wenn die Parteien ein solches Verfahren vereinbart haben. -/
  | abnahme
  /-- „dem Eingang der Rechnung oder einer gleichwertigen Zahlungsaufforderung“, nur wenn die Forderung der Höhe nach noch nicht feststeht. -/
  | rechnung
  deriving DecidableEq, Repr

/-- Ist der Anlass nach dem Wortlaut maßgeblich? Die Erfüllung immer, die Abnahme bei vereinbartem Verfahren, die Rechnung bei noch nicht feststehender Höhe. -/
def Anlass.massgeblich (a : Anlass) (verfahrenVereinbart hoeheOffen : Bool) : Bool :=
  match a with
  | .erfuellung => true
  | .abnahme => verfahrenVereinbart
  | .rechnung => hoeheOffen

/-- **Befund (§ 1334 Satz 2):** Die Erfüllung ist immer maßgeblich, die Abnahme nur bei vereinbartem Verfahren, die Rechnung nur bei noch nicht feststehender Höhe. -/
theorem anlass_massgeblich_gdw (v h : Bool) :
    Anlass.erfuellung.massgeblich v h = true ∧ (Anlass.abnahme.massgeblich v h = true ↔ v = true) ∧
    (Anlass.rechnung.massgeblich v h = true ↔ h = true) := by
  simp [Anlass.massgeblich]

/-- Grundlage der Zahlungszeit. -/
inductive Zahlungszeit where
  /-- Ein durch Gesetz oder Vertrag bestimmter Zahlungstag. -/
  | bestimmterTag (tag : Nat)
  /-- Kein Zahlungstag, aber Zahlung nach einem Anlass bei vertragsgemäßer Gegenleistung (`gegenleistungVertragsgemaess`). -/
  | nachAnlass (anlass : Anlass) (anlassTag : Nat) (verfahrenVereinbart hoeheOffen gegenleistungVertragsgemaess : Bool)
  /-- Zahlungszeit sonst nicht bestimmt: gegebenenfalls Einmahnung an einem Tag. -/
  | unbestimmt (einmahnungTag : Option Nat)
  deriving DecidableEq, Repr

/-- § 1334: Liegt am Stichtag `heute` (die Zahlung steht noch aus) ein Verzug vor?
    * Bestimmter Zahlungstag: Verzug, wenn der Tag verstrichen ist (die Zahlung am Zahlungstag selbst ist rechtzeitig).
    * Nach einem Anlass: Verzug, wenn der Anlass vorliegt und der Aufschub seither unnötig ist (Wertung); gilt der Anlass nach dem Wortlaut nicht oder ist die Gegenleistung nicht
      vertragsgemäß, trifft Satz 2 keine Aussage (`offen`).
    * Sonst: Verzug ab dem Tag nach der Einmahnung, wenn sich der Schuldner nicht abgefunden hat. -/
def verzug (z : Zahlungszeit) (heute : Nat) (unnoetigerAufschub : Wertung) (abgefunden : Bool) : Wertung :=
  match z with
  | .bestimmterTag t => ofBool (decide (t < heute))
  | .nachAnlass a tag v h g =>
      if a.massgeblich v h && g then (if tag < heute then unnoetigerAufschub else nein) else offen
  | .unbestimmt none => nein
  | .unbestimmt (some m) => ofBool (decide (m < heute) && !abgefunden)

/-- **Befund (§ 1334 Satz 1):** Bei bestimmtem Zahlungstag liegt Verzug genau dann vor, wenn der Zahlungstag verstrichen ist. -/
theorem verzug_bestimmter_tag_gdw (t heute : Nat) (u : Wertung) (ab : Bool) :
    verzug (.bestimmterTag t) heute u ab = ja ↔ t < heute := by
  simp [verzug, ofBool]
  split <;> simp_all

/-- **Befund (§ 1334 Satz 1):** Am Zahlungstag selbst und davor liegt kein Verzug vor. -/
theorem verzug_am_zahlungstag_kein_verzug (t heute : Nat) (u : Wertung) (ab : Bool) (h : heute ≤ t) :
    verzug (.bestimmterTag t) heute u ab = nein := by
  have : ¬ t < heute := by omega
  simp [verzug, ofBool, this]

/-- **Befund (§ 1334 Satz 2):** Nach einem Anlass liegt Verzug genau vor, wenn der Anlass maßgeblich ist, die Gegenleistung vertragsgemäß war, der Anlass verstrichen ist und der Aufschub unnötig ist. -/
theorem verzug_anlass_gdw (a : Anlass) (tag heute : Nat) (v h g : Bool) (u : Wertung) (ab : Bool) :
    verzug (.nachAnlass a tag v h g) heute u ab = ja ↔
      (a.massgeblich v h = true ∧ g = true ∧ tag < heute ∧ u = ja) := by
  cases a <;> cases v <;> cases h <;> cases g <;> by_cases hh : tag < heute <;> simp [verzug, Anlass.massgeblich, hh] <;> cases u <;> simp

/-- **Befund (§ 1334 Satz 2):** Ist der Anlass nicht maßgeblich oder die Gegenleistung nicht vertragsgemäß, trifft das Gesetz keine Aussage. -/
theorem verzug_anlass_unmassgeblich_offen (a : Anlass) (tag heute : Nat) (v h g : Bool) (u : Wertung) (ab : Bool)
    (hm : (a.massgeblich v h && g) = false) : verzug (.nachAnlass a tag v h g) heute u ab = offen := by
  simp [verzug, hm]

/-- **Befund (§ 1334 Satz 3):** Ohne bestimmte Zahlungszeit liegt Verzug genau vor, wenn eingemahnt wurde, der Tag der Einmahnung verstrichen ist und sich der Schuldner nicht abgefunden hat. -/
theorem verzug_unbestimmt_gdw (m heute : Nat) (u : Wertung) (ab : Bool) :
    verzug (.unbestimmt (some m)) heute u ab = ja ↔ m < heute ∧ ab = false := by
  by_cases hh : m < heute <;> cases ab <;> simp [verzug, ofBool, hh]

/-- **Befund (§ 1334 Satz 3):** Ohne Einmahnung kein Verzug. -/
theorem verzug_ohne_mahnung_nein (heute : Nat) (u : Wertung) (ab : Bool) : verzug (.unbestimmt none) heute u ab = nein := by
  simp [verzug]

/-- Beispiele: Zahlungstag 10; am Tag 10 kein Verzug, am Tag 11 Verzug; Einmahnung am Tag 5: am Tag 5 kein Verzug, am Tag 6 Verzug, abgefunden kein Verzug; Rechnung (Höhe nicht
    feststehend) am Tag 3: Wertung zählt erst am Tag 4; Abnahme ohne vereinbartes Verfahren: offen. -/
theorem verzug_beispiele :
    verzug (.bestimmterTag 10) 10 ja false = nein ∧ verzug (.bestimmterTag 10) 11 ja false = ja ∧
    verzug (.unbestimmt (some 5)) 5 ja false = nein ∧ verzug (.unbestimmt (some 5)) 6 ja false = ja ∧
    verzug (.unbestimmt (some 5)) 6 ja true = nein ∧
    verzug (.nachAnlass .rechnung 3 false true true) 3 ja false = nein ∧ verzug (.nachAnlass .rechnung 3 false true true) 4 ja false = ja ∧
    verzug (.nachAnlass .rechnung 3 false true true) 4 nein false = nein ∧ verzug (.nachAnlass .rechnung 3 false true true) 4 offen false = offen ∧
    verzug (.nachAnlass .abnahme 3 false true true) 4 ja false = offen ∧
    verzug (.nachAnlass .erfuellung 3 false false true) 4 ja false = ja ∧ verzug (.nachAnlass .erfuellung 3 false false false) 4 ja false = offen ∧
    verzug (.nachAnlass .abnahme 3 true false true) 4 ja false = ja := by
  decide

/-! ## Zinsenstopp (§ 1335 ABGB) -/

/-- Zwei Lesarten der Grenze: Nach dem Wortlaut („bis auf den Betrag der Hauptschuld“) genügt es, dass die Zinsen die Hauptschuld erreichen, nach RS0119802 („nicht übersteigen dürfen“)
    müssen sie sie übersteigen. -/
inductive LesartZinsgrenze where
  | wortlaut
  | rechtssatz
  deriving DecidableEq, Repr

/-- Sind die rückständigen Zinsen bis auf die Hauptschuld gestiegen? -/
def grenzeErreicht (l : LesartZinsgrenze) (rueckstandCent hauptschuldCent : Nat) : Bool :=
  match l with
  | .wortlaut => decide (hauptschuldCent ≤ rueckstandCent)
  | .rechtssatz => decide (hauptschuldCent < rueckstandCent)

/-- **Befund (§ 1335):** Die Lesarten weichen nur ab, wenn die Zinsen genau die Hauptschuld erreichen. -/
theorem lesarten_zinsgrenze_weichen_nur_bei_gleichheit_ab (r h : Nat) :
    grenzeErreicht .wortlaut r h ≠ grenzeErreicht .rechtssatz r h ↔ r = h := by
  simp [grenzeErreicht]
  omega

/-- § 1335 Satz 1: Das Recht, vom Kapital weitere Zinsen zu fordern, erlischt, wenn die Zinsen ohne gerichtliche Einmahnung bis auf die Hauptschuld steigen gelassen wurden. -/
def zinsrechtErloschen (l : LesartZinsgrenze) (rueckstandCent hauptschuldCent : Nat) (gerichtlichEingemahnt : Bool) : Bool :=
  grenzeErreicht l rueckstandCent hauptschuldCent && !gerichtlichEingemahnt

/-- § 1335 Satz 2: Weitere Zinsen vom Kapital können verlangt werden, wenn das Recht nicht erloschen ist oder Streitanhängigkeit besteht. -/
def weitereZinsenVerlangbar (erloschen streitanhaengig : Bool) : Bool := !erloschen || streitanhaengig

/-- **Befund (§ 1335 Satz 1):** Das Zinsrecht erlischt genau, wenn die Grenze erreicht ist und keine gerichtliche Einmahnung erfolgte. -/
theorem erloschen_gdw (l : LesartZinsgrenze) (r h : Nat) (e : Bool) :
    zinsrechtErloschen l r h e = true ↔ grenzeErreicht l r h = true ∧ e = false := by
  simp [zinsrechtErloschen]

/-- **Befund (§ 1335 Satz 1):** Nach gerichtlicher Einmahnung erlischt das Zinsrecht nie. -/
theorem gerichtliche_einmahnung_verhindert_erloeschen (l : LesartZinsgrenze) (r h : Nat) :
    zinsrechtErloschen l r h true = false := by
  simp [zinsrechtErloschen]

/-- **Befund (§ 1335 Satz 2):** Ab Streitanhängigkeit können neuerdings Zinsen verlangt werden, auch wenn das Recht erloschen war. -/
theorem ab_streitanhaengigkeit_wieder_zinsen (erloschen : Bool) : weitereZinsenVerlangbar erloschen true = true := by
  simp [weitereZinsenVerlangbar]

/-- **Befund (§ 1335):** Ist das Recht erloschen und keine Streitanhängigkeit gegeben, können keine weiteren Zinsen verlangt werden; ist es nicht erloschen, ohne Streitanhängigkeit schon. -/
theorem erloschen_ohne_streitanhaengigkeit_keine_zinsen :
    weitereZinsenVerlangbar true false = false ∧ weitereZinsenVerlangbar false false = true := by
  decide

/-- Beispiele (Grenze): Hauptschuld 1000 Cent: bei Rückstand 999 noch nicht erloschen; bei 1000 nach dem Wortlaut erloschen, nach dem Rechtssatz nicht; bei 1001 nach beiden; mit gerichtlicher Einmahnung nie. -/
theorem erloschen_beispiele :
    zinsrechtErloschen .wortlaut 999 1000 false = false ∧ zinsrechtErloschen .wortlaut 1000 1000 false = true ∧
    zinsrechtErloschen .rechtssatz 1000 1000 false = false ∧ zinsrechtErloschen .rechtssatz 1001 1000 false = true ∧
    zinsrechtErloschen .wortlaut 5000 1000 true = false := by
  decide

end AustrianLawLean.ABGB.Verzugszinsen
