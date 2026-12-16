import AustrianLawLean.Grundlagen.Wertung

/-!
# Verkürzung über die Hälfte (§§ 934, 935 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 934 (`NOR12018660`, Überschrift „Schadloshaltung wegen Verkürzung über die Hälfte“), § 935 (`NOR12018661`). Zum Wucher und zur Sittenwidrigkeit siehe `ABGB.Willenserklaerung` und die Verweise dort; zur gemischten Schenkung siehe `ABGB.Entgelt`.

Zitate:
* **§ 934 ABGB:** „Hat bey zweyseitig verbindlichen Geschäften ein Theil nicht einmahl die Hälfte dessen, was er dem andern gegeben hat, von diesem an dem gemeinen Werthe erhalten, so räumt das Gesetz dem verletzten Theile das Recht ein, die Aufhebung, und die Herstellung in den vorigen Stand zu fordern. Dem andern Theile steht aber bevor, das Geschäft dadurch aufrecht zu erhalten, daß er den Abgang bis zum gemeinen Werthe zu ersetzen bereit ist. Das Mißverhältniß des Werthes wird nach dem Zeitpuncte des geschlossenen Geschäftes bestimmt.“
* **§ 935 ABGB:** „Die Anwendung des § 934 kann vertraglich nicht ausgeschlossen werden; er ist jedoch dann nicht anzuwenden, wenn jemand erklärt hat, die Sache aus besonderer Vorliebe um einen außerordentlichen Werth zu übernehmen; wenn er, obgleich ihm der wahre Werth bekannt war, sich dennoch zu dem unverhältnißmäßigen Werthe verstanden hat; ferner, wenn aus dem Verhältnisse der Personen zu vermuthen ist, daß sie einen, aus einem entgeldlichen und unentgeldlichen vermischten, Vertrag schließen wollten; wenn sich der eigentliche Werth nicht mehr erheben läßt; endlich, wenn die Sache von dem Gerichte versteigert worden ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §934"` (97 Treffer, die ersten zehn mit Text gelesen), `"ABGB §935"` (22 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 934, OGH RS0018773** (`ECLI:AT:OGH0002:1969:RS0018773`, 6 Entscheidungen, zuletzt 2023): »Unter zweiseitig verbindlichen Geschäften sind die entgeltlichen Geschäfte zu verstehen. Vorverträge sind als Hilfsgeschäfte wie das Hauptgeschäft zu behandeln.« Das Modell führt die Zweiseitigkeit als Wertung (`zweiseitig`).
* **§ 934, OGH RS0018871** (`ECLI:AT:OGH0002:1983:RS0018871`, 23 Entscheidungen, zuletzt 2023): »Gemäß § 934 ABGB wird das Missverhältnis des Wertes nach dem Zeitpunkt des geschlossenen Geschäftes bestimmt. Der Wert der gekauften Sache ist daher abgestellt auf diesen Zeitpunkt festzustellen.« Das Modell rechnet nur mit den Werten bei Abschluss (`spaetere_werte_gleichgueltig`).
* **§ 934, OGH RS0113651** (`ECLI:AT:OGH0002:2000:RS0113651`, 18 Entscheidungen, zuletzt 2025): Der gemeine Wert lasse sich nach § 305 mit dem ordentlichen Preis gleichsetzen, in erster Linie dem Marktpreis; wenn sich kein wahrer Markt gebildet hat oder dieser im Verdacht ungerechter Preisbildung steht, sei auf den Ertrags- oder Gestehungskostenwert abzustellen. **RS0010074** (`ECLI:AT:OGH0002:1983:RS0010074`, 9 Entscheidungen, zuletzt 2023): Der maßgebliche gemeine Wert sei der gemeine Preis des § 305, darunter der Austauschwert (Ankaufs- oder Verkaufswert), der Ertragswert oder der Kostenwert. **RS0018877** (`ECLI:AT:OGH0002:1955:RS0018877`, 8 Entscheidungen, zuletzt 2023): Unter gemeinem Wert sei der Marktwert, der Verkaufspreis zu verstehen. Die Werte sind Eingaben (ganze Cent); wie sie ermittelt werden, ist nicht modelliert.
* **§ 934, OGH RS0024085** (`ECLI:AT:OGH0002:1938:RS0024085`, 6 Entscheidungen, zuletzt 2026): Der Aufhebungsanspruch nach § 934 könne auch geltend gemacht werden, wenn die gekaufte Sache infolge eines Mangels, der einen Gewährleistungsanspruch begründen könnte, weniger als die Hälfte des Kaufpreises wert ist. **RS0016482** (`ECLI:AT:OGH0002:1953:RS0016482`, 30 Entscheidungen, zuletzt 2025): Wirtschaftliche Gleichwertigkeit der Leistungen sei bei einem zweiseitigen Vertrag keine Voraussetzung seiner Gültigkeit, außer es liege ein Ausbeutungstatbestand vor. **RS0016520** (`ECLI:AT:OGH0002:1977:RS0016520`, 5 Entscheidungen, zuletzt 2026): Die bloße Behauptung, das Entgelt sei überhöht, genüge weder für eine Anfechtung wegen Wuchers noch wegen Verletzung über die Hälfte. Nicht modelliert (Beweis und Abgrenzung).
* **§ 934, OGH RS0117623** (`ECLI:AT:OGH0002:2003:RS0117623`, 3 Entscheidungen, zuletzt 2026): Ein Begehren auf Aufhebung des Vertrags verwandle sich mit der Konkurseröffnung in einen Geldanspruch. Nicht modelliert (Insolvenz). **RS0016362** (siehe `ABGB.RuecktrittVereitelung`): Rückabwicklung Zug um Zug; das Modell führt die Herstellung in den vorigen Stand nicht weiter.
* **§ 935, OGH RS0087574** (`ECLI:AT:OGH0002:1995:RS0087574`, 6 Entscheidungen, zuletzt 2020): Laesio enormis sei nur dann ausgeschlossen, wenn der Verkürzte Kenntnis vom wahren Wert hat; die bloße Erklärung, den wahren Wert zu kennen, reiche nicht aus; dafür, dass dem Verkürzten der wahre Wert bekannt war, sei der andere Teil beweispflichtig. Im Modell ist die Kenntnis eine Wertung (`wertBekannt`); die Erklärung allein stellt sie nicht fest (Annahme 3). **RS0115446** (`ECLI:AT:OGH0002:2001:RS0115446`, 1 Entscheidung, 2001): Hat sich der Verkürzte bewusst auf ein Verlustgeschäft eingelassen, sei er doch nicht von der Anfechtung ausgeschlossen, wenn sich nachträglich eine noch größere Abweichung vom wahren Wert herausstellt, die zur Hälftewertüberschreitung führt. Nicht modelliert.
* **§ 935, OGH RS0122377** (`ECLI:AT:OGH0002:2007:RS0122377`, 2 Entscheidungen, zuletzt 2012): Der Anfechtungsausschluss des § 935 letzter Fall (wenn die Sache vom Gericht versteigert worden ist) betreffe nur die gerichtliche Zwangsversteigerung, nicht freiwillige Feilbietungen. Siehe Spannungen.
* **§ 935, OGH RS0122375** (`ECLI:AT:OGH0002:2007:RS0122375`, 1 Entscheidung, 2007): Ein bei einer Auktion auf einer Internetplattform zustande gekommener Kaufvertrag sei kein Glücksvertrag und daher nach § 934 anfechtbar. **RS0019098** (`ECLI:AT:OGH0002:1972:RS0019098`, 2 Entscheidungen, zuletzt 2019): schlüssige Erklärung des Käufers, die Sache aus besonderer Vorliebe um einen außerordentlichen Preis zu übernehmen (Briefmarkensammlung); das Modell führt die Erklärung als Wertung (`vorliebeErklaert`). **RS0018770** (`ECLI:AT:OGH0002:1976:RS0018770`, 3 Entscheidungen, zuletzt 2019): Verletzung über die Hälfte könne auch bei einem Gesellschaftsvertrag eingewendet werden, sofern er nicht Elemente eines Glücksvertrages enthält; war sich der Verkürzte des Verhältnisses bewusst, gelte der dritte Fall des § 935. **RS0010087, RS0019139, RS0019113, RS0104323** (je gelesen): Bewertung von Handelsunternehmen, gemischte Schenkung (Form), Pflichtteilsergänzung. Nicht modelliert.

## Spannungen

### § 935: gerichtliche Versteigerung
**Art:** Einschränkung

**Wortlaut:** § 935 „endlich, wenn die Sache von dem Gerichte versteigert worden ist.“ (`NOR12018661`)

**Rechtsprechung:** OGH RS0122377: Der Anfechtungsausschluss des § 935 letzter Fall betreffe nur die gerichtliche Zwangsversteigerung, nicht hingegen freiwillige Feilbietungen. (Die im Rechtssatz zitierten Anführungszeichen sind hier weggelassen.)

**Modell:** Der Wortlaut sagt „versteigert“ durch das Gericht, ohne Zwang oder Freiwilligkeit zu unterscheiden. Beide Lesarten sind als `LesartVersteigerung` geführt; sie weichen nur ab, wenn die gerichtliche Versteigerung nicht ausgeschlossen ist und nicht feststeht, dass es eine Zwangsversteigerung war (`lesarten_versteigerung_weichen_nur_ab`, `versteigerung_beispiele`).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 934 sagt „nicht einmahl die Hälfte“. Das Modell liest: weniger als die Hälfte; genau die Hälfte reicht nicht für die Verkürzung (`verkuerzt_gdw`, `genau_haelfte_nicht_verkuerzt`). Die gelesenen Rechtssätze nennen keine Zahlen.
* § 934 „den Abgang bis zum gemeinen Werthe zu ersetzen“: Das Modell nimmt als Abgang den Unterschied zwischen dem gemeinen Wert dessen, was der Verkürzte gegeben hat, und dem, was er erhalten hat (`abgang`, `ersatz_gleicht_aus`).
* § 935 „wenn er, obgleich ihm der wahre Werth bekannt war“: Die Zuordnung der Kenntnis zum Verkürzten steht im Satz nicht ausdrücklich; RS0087574 nennt den Verkürzten. Das Modell folgt dem Rechtssatz (Annahme 3).

## Befunde

* **§ 934: Hat bei einem zweiseitig verbindlichen Geschäft ein Teil weniger als die Hälfte dessen erhalten, was er gegeben hat (gemeiner Wert), kann er die Aufhebung fordern; der andere Teil kann das Geschäft aufrecht erhalten, indem er den Abgang bis zum gemeinen Wert ersetzt (`verkuerzt_gdw`, `genau_haelfte_nicht_verkuerzt`, `aufhebung_bei_verkuerzung`, `ersatz_haelt_aufrecht`, `ersatz_gleicht_aus`, `ohne_zweiseitig_nicht_erfasst`); maßgeblich sind die Werte bei Abschluss (`spaetere_werte_gleichgueltig`).**
* **§ 935: Der Ausschluss der Anwendung des § 934 durch Vertrag ist wirkungslos (`vertraglicher_ausschluss_wirkungslos`); § 934 ist nicht anzuwenden bei erklärter Vorliebe, bekanntem wahren Wert, vermutetem gemischtem Vertrag, nicht mehr erhebbarem Wert oder gerichtlicher Versteigerung (`jede_ausnahme_schliesst_aus`, `ausnahme_schlaegt_offen`, `lesarten_versteigerung_weichen_nur_ab`, `versteigerung_beispiele`).**

**Annahmen:** (1) Die Werte bei Abschluss (gemeiner Wert dessen, was der Verkürzte gegeben, und dessen, was er erhalten hat) sind Eingaben in ganzen Cent; spätere Werte sind für die Prüfung gleichgültig (RS0018871). (2) Ob das Geschäft zweiseitig verbindlich (entgeltlich) ist, ob die Vorliebe erklärt wurde, ob der wahre Wert bekannt war, ob ein vermischter Vertrag zu vermuten ist, ob sich der Wert nicht mehr erheben lässt, ob die Sache gerichtlich versteigert und ob es eine Zwangsversteigerung war, sind Wertungen (`ja`, `nein`, `offen`). (3) Die Kenntnis des wahren Werts ist die des Verkürzten und steht nicht schon mit der bloßen Erklärung fest (RS0087574). (4) Ob der andere Teil den Abgang zu ersetzen bereit ist, ist eine Eingabe. (5) `nichtErfasst` heißt nur: § 934 trifft keine Aussage.

## Nicht modelliert

* § 934: Die Bestimmung des gemeinen Wertes (RS0113651, RS0010074, RS0018877), Gewährleistung und Aufhebung (RS0024085), die Behauptungslast (RS0016520), Gleichwertigkeit und Ausbeutung (RS0016482), Konkurs (RS0117623), die Herstellung in den vorigen Stand im Einzelnen, Vorverträge.
* § 935: Die Beweislast für die Kenntnis (RS0087574), die nachträglich größere Abweichung (RS0115446), Glücksverträge und Internetauktionen (RS0122375), Gesellschaftsverträge (RS0018770), der vermischte Vertrag im Einzelnen (RS0019139, RS0019113).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 934, 935 ABGB, OGH RS0018871, RS0018773, RS0122377 | `verkuerzt_gdw`, `ersatz_haelt_aufrecht`, `jede_ausnahme_schliesst_aus`, `lesarten_versteigerung_weichen_nur_ab`

namespace AustrianLawLean.ABGB.VerkuerzungUeberHaelfte

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verkürzung (§ 934) -/

/-- Die gemeinen Werte bei Abschluss, in Cent. -/
structure Werte where
  /-- Gemeiner Wert dessen, was der Verkürzte gegeben hat. -/
  gegeben : Nat
  /-- Gemeiner Wert dessen, was er erhalten hat. -/
  erhalten : Nat
  deriving DecidableEq, Repr

/-- Hat der Verkürzte nicht einmal die Hälfte des Gegebenen erhalten? -/
def verkuerzt (w : Werte) : Bool := 2 * w.erhalten < w.gegeben

/-- Der Abgang bis zum gemeinen Wert: Unterschied zwischen dem Gegebenen und dem Erhaltenen. -/
def abgang (w : Werte) : Nat := w.gegeben - w.erhalten

/-- Lesart zu § 935 letzter Fall: Wortlaut oder mit RS0122377 (nur Zwangsversteigerung). -/
inductive LesartVersteigerung where
  | wortlaut
  | nurZwangsversteigerung
  deriving DecidableEq, Repr

/-- Die Ausschlussgründe des § 935. -/
structure Ausschluesse where
  /-- Es wurde erklärt, die Sache aus besonderer Vorliebe um einen außerordentlichen Wert zu übernehmen. -/
  vorliebeErklaert : Wertung
  /-- Der wahre Wert war dem Verkürzten bekannt, er hat sich dennoch zum unverhältnismäßigen Wert verstanden. -/
  wertBekannt : Wertung
  /-- Aus dem Verhältnis der Personen ist ein vermischter (entgeltlicher und unentgeltlicher) Vertrag zu vermuten. -/
  gemischterVertrag : Wertung
  /-- Der eigentliche Wert lässt sich nicht mehr erheben. -/
  wertNichtErhebbar : Wertung
  /-- Die Sache ist vom Gericht versteigert worden. -/
  gerichtlichVersteigert : Wertung
  /-- Es war eine Zwangsversteigerung. -/
  zwangsversteigerung : Wertung
  deriving DecidableEq, Repr

/-- Greift einer der Ausschlussgründe? -/
def ausschluss935 (l : LesartVersteigerung) (a : Ausschluesse) : Wertung :=
  let versteigert := match l with
    | .wortlaut => a.gerichtlichVersteigert
    | .nurZwangsversteigerung => a.gerichtlichVersteigert.und a.zwangsversteigerung
  a.vorliebeErklaert.oder (a.wertBekannt.oder (a.gemischterVertrag.oder (a.wertNichtErhebbar.oder versteigert)))

/-- Ergebnis zu §§ 934, 935. -/
inductive Ergebnis where
  /-- Der Verkürzte kann die Aufhebung und die Herstellung in den vorigen Stand fordern; der Abgang in Cent. -/
  | aufhebungFordern (abgangCent : Nat)
  /-- Das Geschäft bleibt aufrecht, weil der andere Teil den Abgang (in Cent) zu ersetzen bereit ist. -/
  | aufrechtDurchErsatz (abgangCent : Nat)
  /-- § 934 ist nach § 935 nicht anzuwenden. -/
  | ausgeschlossen
  /-- § 934 trifft keine Aussage (nicht zweiseitig oder nicht verkürzt). -/
  | nichtErfasst
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 934, 935: Bei einem zweiseitig verbindlichen Geschäft (`zweiseitig`) mit Verkürzung über die Hälfte nach den Werten bei Abschluss (`abschluss`) kann der Verkürzte die Aufhebung fordern; der andere Teil kann das Geschäft durch Ersatz des Abgangs aufrecht erhalten (`ersatzBereit`). Spätere Werte (`_spaeter`) sind gleichgültig. Ein Vertrag, der die Anwendung ausschließt (`_vertraglichAusgeschlossen`), ist wirkungslos. Ausnahmen: § 935. -/
def ergebnis934 (l : LesartVersteigerung) (zweiseitig : Wertung) (abschluss _spaeter : Werte) (a : Ausschluesse)
    (ersatzBereit _vertraglichAusgeschlossen : Bool) : Ergebnis :=
  let grund := zweiseitig.und (Wertung.ofBool (verkuerzt abschluss))
  match grund with
  | .nein => .nichtErfasst
  | _ =>
    match ausschluss935 l a with
    | .ja => .ausgeschlossen
    | .offen => .offen
    | .nein =>
      match grund with
      | .ja => if ersatzBereit then .aufrechtDurchErsatz (abgang abschluss) else .aufhebungFordern (abgang abschluss)
      | _ => .offen

/-- Keine Ausschlussgründe. -/
def keineAusschluesse : Ausschluesse := ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩

/-- **Befund (§ 934):** Der Verkürzte hat genau dann nicht einmal die Hälfte erhalten, wenn das Doppelte des Erhaltenen unter dem Gegebenen liegt. -/
theorem verkuerzt_gdw (g e : Nat) : verkuerzt ⟨g, e⟩ = true ↔ 2 * e < g := by
  simp [verkuerzt]

/-- **Befund (§ 934, Grenze):** Genau die Hälfte ist noch nicht „nicht einmahl die Hälfte“ (Wortlautfrage): 100 gegeben, 50 erhalten: nicht verkürzt; 49 erhalten: verkürzt; ungerade: 101 gegeben, 50 erhalten: verkürzt, 51 erhalten: nicht. -/
theorem genau_haelfte_nicht_verkuerzt :
    verkuerzt ⟨100, 50⟩ = false ∧ verkuerzt ⟨100, 49⟩ = true ∧ verkuerzt ⟨101, 50⟩ = true ∧ verkuerzt ⟨101, 51⟩ = false := by
  decide

/-- **Befund (§ 934 Satz 1):** Bei einem zweiseitig verbindlichen Geschäft mit Verkürzung und ohne Ausschluss kann der Verkürzte die Aufhebung fordern. -/
theorem aufhebung_bei_verkuerzung (l : LesartVersteigerung) (w s : Werte) (hv : verkuerzt w = true) (b : Bool) :
    ergebnis934 l .ja w s keineAusschluesse false b = .aufhebungFordern (abgang w) := by
  cases l <;> simp [ergebnis934, hv, ausschluss935, keineAusschluesse, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Befund (§ 934 Satz 2):** Ist der andere Teil zum Ersatz des Abgangs bereit, bleibt das Geschäft aufrecht. -/
theorem ersatz_haelt_aufrecht (l : LesartVersteigerung) (w s : Werte) (hv : verkuerzt w = true) (b : Bool) :
    ergebnis934 l .ja w s keineAusschluesse true b = .aufrechtDurchErsatz (abgang w) := by
  cases l <;> simp [ergebnis934, hv, ausschluss935, keineAusschluesse, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Befund (§ 934 Satz 2):** Der Ersatz des Abgangs stellt den Verkürzten auf den gemeinen Wert dessen, was er gegeben hat. -/
theorem ersatz_gleicht_aus (w : Werte) (h : w.erhalten ≤ w.gegeben) : w.erhalten + abgang w = w.gegeben := by
  simp only [abgang]
  omega

/-- **Befund (§ 934 Satz 3):** Nur die Werte bei Abschluss zählen; spätere Werte ändern das Ergebnis nicht. -/
theorem spaetere_werte_gleichgueltig (l : LesartVersteigerung) (z : Wertung) (w s s' : Werte) (a : Ausschluesse) (e b : Bool) :
    ergebnis934 l z w s a e b = ergebnis934 l z w s' a e b := by
  rfl

/-- **Befund (§ 934):** Ist das Geschäft nicht zweiseitig verbindlich oder nicht verkürzt, trifft § 934 keine Aussage. -/
theorem ohne_zweiseitig_nicht_erfasst (l : LesartVersteigerung) (w s : Werte) (a : Ausschluesse) (e b : Bool) :
    ergebnis934 l .nein w s a e b = .nichtErfasst := by
  simp [ergebnis934, Wertung.und]

/-- **Befund (§ 935 Satz 1):** Ein vertraglicher Ausschluss der Anwendung ist wirkungslos. -/
theorem vertraglicher_ausschluss_wirkungslos (l : LesartVersteigerung) (z : Wertung) (w s : Werte) (a : Ausschluesse) (e : Bool) :
    ergebnis934 l z w s a e true = ergebnis934 l z w s a e false := by
  rfl

/-- **Befund (§ 935):** Jeder der fünf Ausschlussgründe schließt § 934 aus (bei Verkürzung und zweiseitigem Geschäft). -/
theorem jede_ausnahme_schliesst_aus (w s : Werte) (hv : verkuerzt w = true) (e b : Bool) :
    ergebnis934 .wortlaut .ja w s { keineAusschluesse with vorliebeErklaert := .ja } e b = .ausgeschlossen ∧
    ergebnis934 .wortlaut .ja w s { keineAusschluesse with wertBekannt := .ja } e b = .ausgeschlossen ∧
    ergebnis934 .wortlaut .ja w s { keineAusschluesse with gemischterVertrag := .ja } e b = .ausgeschlossen ∧
    ergebnis934 .wortlaut .ja w s { keineAusschluesse with wertNichtErhebbar := .ja } e b = .ausgeschlossen ∧
    ergebnis934 .wortlaut .ja w s { keineAusschluesse with gerichtlichVersteigert := .ja } e b = .ausgeschlossen := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [ergebnis934, hv, ausschluss935, keineAusschluesse, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Befund (§ 935):** Ein feststehender Ausschlussgrund schlägt eine offene Wertung: Ist zweiseitig oder die Verkürzung offen, ist es trotzdem ausgeschlossen. -/
theorem ausnahme_schlaegt_offen (w s : Werte) (e b : Bool) :
    ergebnis934 .wortlaut .offen w s { keineAusschluesse with vorliebeErklaert := .ja } e b = .ausgeschlossen ∨ verkuerzt w = false := by
  by_cases hv : verkuerzt w = true
  · left
    simp [ergebnis934, hv, ausschluss935, Wertung.und, Wertung.oder, Wertung.ofBool]
  · right
    simpa using hv

/-- **Befund (Lesarten zu § 935 letzter Fall):** Die Lesarten weichen nur ab, wenn die gerichtliche Versteigerung nicht ausgeschlossen ist und nicht feststeht, dass es eine Zwangsversteigerung war. -/
theorem lesarten_versteigerung_weichen_nur_ab (a : Ausschluesse)
    (h : ausschluss935 .wortlaut a ≠ ausschluss935 .nurZwangsversteigerung a) :
    a.gerichtlichVersteigert ≠ .nein ∧ a.zwangsversteigerung ≠ .ja := by
  obtain ⟨a1, a2, a3, a4, a5, a6⟩ := a
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> simp_all [ausschluss935, Wertung.oder, Wertung.und]

/-- Beispiele (Spannung zu RS0122377): Gerichtlich versteigert, keine Zwangsversteigerung (freiwillige Feilbietung): nach dem Wortlaut ausgeschlossen, mit der Rechtsprechung nicht; Zwangsversteigerung: in beiden Lesarten ausgeschlossen. -/
theorem versteigerung_beispiele :
    ausschluss935 .wortlaut { keineAusschluesse with gerichtlichVersteigert := .ja } = .ja ∧
    ausschluss935 .nurZwangsversteigerung { keineAusschluesse with gerichtlichVersteigert := .ja } = .nein ∧
    ausschluss935 .nurZwangsversteigerung { keineAusschluesse with gerichtlichVersteigert := .ja, zwangsversteigerung := .ja } = .ja := by
  decide

/-- **Befund (§§ 934, 935):** Ist die Zweiseitigkeit oder ein Ausschlussgrund nicht festgestellt, ist auch das Ergebnis offen (kein Ausschlussgrund steht fest). -/
theorem offene_wertungen_offen (w s : Werte) (hv : verkuerzt w = true) (e b : Bool) :
    ergebnis934 .wortlaut .offen w s keineAusschluesse e b = .offen ∧
    ergebnis934 .wortlaut .ja w s { keineAusschluesse with wertBekannt := .offen } e b = .offen := by
  constructor <;> simp [ergebnis934, hv, ausschluss935, keineAusschluesse, Wertung.und, Wertung.oder, Wertung.ofBool]

end AustrianLawLean.ABGB.VerkuerzungUeberHaelfte
