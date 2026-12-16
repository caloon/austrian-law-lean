import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Umfang des Ersatzes: Genugtuung oder Schadloshaltung, entgangener Gewinn, gemeiner Wert, Tierheilkosten (§§ 1324, 1331, 1332, 1332a ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1324 (`NOR12019068`), § 1331 (`NOR12019075`, Überschrift „4) an dem Vermögen“), § 1332 (`NOR12019076`), § 1332a (`NOR12019077`). Verschuldensgrade und Körperverletzung stehen in `ABGB.Schadenersatz`; § 1323 (Naturalersatz) und § 1325 sind dort nur als Verweis genannt.

Zitate:
* **§ 1324 ABGB:** „In dem Falle eines aus böser Absicht oder aus einer auffallenden Sorglosigkeit verursachten Schadens ist der Beschädigte volle Genugthung (Anm.: richtig: Genugthuung) ; in den übrigen Fällen aber nur die eigentliche Schadloshaltung zu fordern berechtiget. Hiernach ist in den Fällen, wo im Gesetze der allgemeine Ausdruck: Ersatz, vorkommt, zu beurtheilen, welche Art des Ersatzes zu leisten sey.“
* **§ 1331 ABGB:** „Wird jemand an seinem Vermögen vorsätzlich oder durch auffallende Sorglosigkeit eines Anderen beschädiget; so ist er auch den entgangenen Gewinn, und, wen der Schade vermittelst einer durch ein Strafgesetz verbothenen Handlung oder aus Muthwillen und Schadenfreude verursachet worden ist, den Werth der besonderen Vorliebe zu fordern berechtiget.“
* **§ 1332 ABGB:** „Der Schade, welcher aus einem minderen Grade des Versehens oder der Nachlässigkeit verursachet worden ist, wird nach dem gemeinen Werthe, den die Sache zur Zeit der Beschädigung hatte, ersetzet.“
* **§ 1332a ABGB:** „Wird ein Tier verletzt, so gebühren die tatsächlich aufgewendeten Kosten der Heilung oder der versuchten Heilung auch dann, wenn sie den Wert des Tieres übersteigen, soweit auch ein verständiger Tierhalter in der Lage des Geschädigten diese Kosten aufgewendet hätte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1324 (97 Treffer), § 1331 (54 Treffer), § 1332 (44 Treffer): je die ersten zehn gelesen, weitere nicht abgefragt; § 1332a (4 Treffer): alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 1324, OGH RS0030644** (`ECLI:AT:OGH0002:1973:RS0030644`, 4 Ob 17/73, 1 Ob 74/73 und weitere, zuletzt 7 Ob 54/26f): »Grobe Fahrlässigkeit ist anzunehmen, wenn eine außergewöhnliche und auffallende Vernachlässigung einer Sorgfaltspflicht (Pflicht zur Unfallverhütung) vorliegt und der Eintritt des Schadens als wahrscheinlich und nicht bloß als möglich voraussehbar ist«. **RS0030272** (`ECLI:AT:OGH0002:1971:RS0030272`): »Grobe Fahrlässigkeit erfordert, dass ein objektiv besonders schwerer Sorgfaltsverstoß bei Würdigung aller Umstände des konkreten Falles auch subjektiv schwerstens vorzuwerfen ist.« **RS0030510** (`ECLI:AT:OGH0002:1966:RS0030510`): »Grobe Fahrlässigkeit nach ASVG ist der auffallenden Sorglosigkeit nach bürgerlichem Recht gleichzusetzen.«
* **§ 1324, OGH RS0028020** (`ECLI:AT:OGH0002:1970:RS0028020`): »Ein höherer Grad des Verschuldens, also auch grobe Fahrlässigkeit, wird nicht vermutet. Während Vorsatz vom Geschädigten immer zu beweisen ist, gilt dies nicht für grobe Fahrlässigkeit.« **RS0030372**: Mehrere für sich nicht grob fahrlässige Fehlhandlungen könnten in ihrer Gesamtheit grobe Fahrlässigkeit begründen. **RS0022442** (`ECLI:AT:OGH0002:1975:RS0022442`): Bei der Bemessung des Ersatzanspruchs für immateriellen Schaden mit Genugtuungsfunktion bildeten Dauer und Intensität des erlittenen Ungemachs einen bestimmenden Faktor.
* **§ 1331, OGH RS0111898** (`ECLI:AT:OGH0002:1999:RS0111898`, 2 Ob 96/97z, 10 Ob 103/07f und weitere, zuletzt 7 Ob 15/26w): »Im Begriff "volle Genugtuung" ist der entgangene Gewinn enthalten.« Der entgangene Gewinn unterscheide sich vom auch bei leichter Fahrlässigkeit zu ersetzenden positiven Schaden dadurch, dass es sich um bloße Gewinnaussichten handle, deren Realisierung zwar nach dem gewöhnlichen Lauf der Dinge zu erwarten sei, die aber nicht mit an Sicherheit grenzender Wahrscheinlichkeit eintrete.
* **§ 1331, OGH RS0030487** (`ECLI:AT:OGH0002:1959:RS0030487`, 2 Ob 49/59, 2 Ob 233/62 und weitere, zuletzt 1 Ob 77/23i): »Eine strafgerichtliche Verurteilung nach § 431 StG verpflichtet an sich noch nicht zum Ersatz des Wertes der besonderen Vorliebe.« Derselbe Rechtssatz: Der Naturalersatz durch Reparatur müsse nicht schon deshalb untunlich sein, weil die Reparaturkosten höher liegen als der gemeine Wert (§ 1323, nicht modelliert). **RS0016754**: Bloße Vermögensinteressen würden auch geschützt, wenn ihre Beeinträchtigung durch deliktisches sittenwidriges Verhalten herbeigeführt wurde.
* **§ 1331, OGH RS0125779** (`ECLI:AT:OGH0002:2010:RS0125779`): »Als „frustrierte Aufwendungen“ werden im Allgemeinen Aufwendungen bezeichnet, die durch das Schadensereignis zwar nicht selbst verursacht wurden, durch dieses aber nutzlos geworden sind.« **RS0022533**: Ein Ersatz frustrierter Aufwendungen könnte nur gefordert werden, wenn der Gebrauchsgegenstand selbst beschädigt wurde.
* **§ 1332, OGH RS0113651** (`ECLI:AT:OGH0002:2000:RS0113651`, zuletzt 8 Ob 31/25d): Der gemeine Wert lasse sich mit dem ordentlichen Preis gleichsetzen, »in erster Linie der Marktpreis, also Austauschwert einer Sache«. **RS0118782** (`ECLI:AT:OGH0002:2004:RS0118782`): »Gemäß § 1332 ABGB ist nicht etwa der Wert eines neuen Ersatzgegenstands, sondern bloß der gemeine Wert der zerstörten (beziehungsweise verloren gegangenen) Sache vom Schädiger zu ersetzen.« **RS0022715** (`ECLI:AT:OGH0002:1971:RS0022715`): »Maßgebend für die Höhe des Schadens ist grundsätzlich der Zeitpunkt der Beschädigung.«
* **§ 1332, OGH RS0022844** (`ECLI:AT:OGH0002:1982:RS0022844`): Der Zuspruch fiktiver Reparaturkosten in voller Höhe verbiete sich, wenn die Reparaturkosten höher sind als die objektive Wertminderung. **RS0030246**: Bei einer nur für den individuellen Gebrauch geeigneten Sache fehle ein Verkehrswert; der gemeine Wert bestimme sich dann grundsätzlich nach den Herstellungskosten. Nicht modelliert.
* **§ 1332a, OGH RS0110775** (`ECLI:AT:OGH0002:1998:RS0110775`, 1 Ob 160/98f, 8 Ob 93/01m, zuletzt 6 Ob 66/22g): Auch nach der Neuregelung seien »die sachenrechtlichen und nicht die personenrechtlichen Vorschriften auf Tiere anzuwenden«; »Lediglich für die Kosten der Heilung des verletzten Tiers gilt die Sonderbestimmung des § 1332a ABGB.« **RS0110774**: Kosten, die daraus entstehen, dass der Halter ein ohne Aussicht auf Heilung verletztes Tier am Leben lässt (Einstellkosten), seien keine tatsächlich aufgewendeten Kosten einer Heilung nach § 1332a. **RS0110776**: Naturalrestitution bedeute bei einem Tier die Veranlassung der erforderlichen Maßnahmen zur erfolgreichen oder versuchten Heilung.

## Spannungen

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1324 sagt „aus böser Absicht oder aus einer auffallenden Sorglosigkeit“; das Modell liest das als Vorsatz oder grobe Fahrlässigkeit (`Verschuldensgrad` aus `ABGB.Schadenersatz`) und stützt das auf RS0030644 (Umschreibung der groben Fahrlässigkeit) und RS0030510 (Gleichsetzung für das ASVG). Dass der Gesetzeswortlaut „auffallende Sorglosigkeit“ und nicht „grobe Fahrlässigkeit“ lautet, ist eine Gleichsetzung durch die Rechtsprechung, nicht des Gesetzes.
* § 1331 steht grammatisch so, dass „vorsätzlich oder durch auffallende Sorglosigkeit“ Voraussetzung für beides ist: für den entgangenen Gewinn und, darüber hinaus, für den Wert der besonderen Vorliebe („und, wen der Schade … verursachet worden ist“). Das Modell liest die zweite Voraussetzung (Strafgesetz oder Mutwille und Schadenfreude) als zusätzliche Bedingung; eine Rechtsprechung dazu wurde nicht gelesen (RS0030487 sagt nur, eine strafgerichtliche Verurteilung begründe an sich noch nicht den Ersatz).
* § 1331 sagt „durch ein Strafgesetz verbothenen Handlung“; ob jede strafbare Handlung genügt, sagt der Wortlaut nicht. Das Modell nimmt die Tatsache `strafgesetzwidrig` als Eingabe.
* § 1332 sagt „aus einem minderen Grade des Versehens oder der Nachlässigkeit“; gemeint sind die Grade unter § 1324, also leichte Fahrlässigkeit (Modell: `Verschuldensgrad.leicht`).
* § 1332a sagt „soweit auch ein verständiger Tierhalter … aufgewendet hätte“; das Modell führt die Beurteilung als Wertung.

## Befunde

* **§ 1324: Bei Vorsatz oder grober Fahrlässigkeit gebührt volle Genugtuung, bei leichter Fahrlässigkeit nur die eigentliche Schadloshaltung, ohne Verschulden keine von beiden (`art_gdw`, `art_monoton`).**
* **§§ 1331, 1332: Bei leichter Fahrlässigkeit gebührt nur der gemeine Wert zur Zeit der Beschädigung, ohne entgangenen Gewinn und ohne Vorliebswert (`leicht_nur_gemeiner_wert`); bei Vorsatz oder grober Fahrlässigkeit kommt der entgangene Gewinn hinzu, der Wert der besonderen Vorliebe nur bei Strafgesetzwidrigkeit oder Mutwille (`qualifiziert_gewinn_gebuehrt`, `vorliebe_nur_bei_grund`); der Ersatz wächst nie, wenn ein Zuschlag wegfällt (`ersatz_monoton_in_zuschlaegen`).**
* **§ 1332a: Tierheilkosten über dem Wert des Tieres sind nur ersatzfähig, soweit ein verständiger Tierhalter sie aufgewendet hätte (`ueber_wert_gdw`); bis zum Wert trifft § 1332a keine Sonderaussage (`bis_wert_keine_sonderaussage`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Der Verschuldensgrad im Einzelfall ist unbestimmt und Eingabe (Schadenersatz.Verschuldensgrad). (3) Positiver Schaden bei qualifiziertem Verschulden, entgangener Gewinn, Wert der besonderen Vorliebe und gemeiner Wert sind Eingaben des Aufrufers; das Modell rechnet nur, welche Posten zu ersetzen sind. (4) Ob ein verständiger Tierhalter die Kosten aufgewendet hätte, ist eine Wertung.

## Nicht modelliert

* § 1324: die Abgrenzung der Verschuldensgrade im Einzelfall (RS0030331, RS0026555, RS0031083, RS0030372), Genugtuungsfunktion bei immateriellem Schaden (RS0022442), die Anwendung auf andere Gesetze mit dem Wort „Ersatz“ (Satz 2 nur als Verweis).
* § 1331: Abgrenzung von entgangenem Gewinn und positivem Schaden (RS0111898), frustrierte Aufwendungen (RS0125779, RS0022533), Haftung für reine Vermögensschäden (RS0016754, RS0111982), der objektiv-abstrakte Schaden als Minimum (RS0030075), entgangener Gewinn bei Vertragsverletzung nach UN-Kaufrecht (RS0104929).
* § 1332: Bestimmung des gemeinen Wertes im Einzelnen (RS0113651, RS0030246), fiktive Reparaturkosten (RS0022844), Naturalersatz über dem gemeinen Wert (RS0030487), Verdienstentgang des Unternehmens bei geleasten Sachen (RS0133454), Leasingraten (RS0135375), Verbesserung durch Reparatur (RS0010494).
* § 1332a: der Wert des Tieres im Einzelnen, Einstellkosten (RS0110774), Naturalrestitution beim Tier (RS0110776), die Beurteilung im Einzelfall (RKR0000202, nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1324, 1331, 1332, 1332a ABGB, OGH RS0030644, RS0030272, RS0030510, RS0028020, RS0030372, RS0022442 | `art_gdw`, `art_monoton`, `leicht_nur_gemeiner_wert`, `vorliebe_nur_bei_grund`, `ueber_wert_gdw`

namespace AustrianLawLean.ABGB.ErsatzUmfang

open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Genugtuung und Schadloshaltung (§ 1324 ABGB) -/

/-- Art des Ersatzes nach § 1324. -/
inductive Ersatzart where
  /-- „volle Genugthung“ (Genugtuung): bei böser Absicht oder auffallender Sorglosigkeit. -/
  | volleGenugtuung
  /-- „die eigentliche Schadloshaltung“: in den übrigen Fällen. -/
  | schadloshaltung
  deriving DecidableEq, Repr

/-- § 1324: Bei Schaden aus böser Absicht oder auffallender Sorglosigkeit (Vorsatz, grobe Fahrlässigkeit) volle Genugtuung, in den übrigen Fällen nur die eigentliche
    Schadloshaltung. Ohne Verschulden trifft § 1324 keine Aussage (`none`). -/
def art1324 (g : Verschuldensgrad) : Option Ersatzart :=
  match g with
  | .keines => none
  | .leicht => some .schadloshaltung
  | .grob | .vorsatz => some .volleGenugtuung

/-- **Befund (§ 1324):** Volle Genugtuung gebührt genau bei Vorsatz oder grober Fahrlässigkeit, Schadloshaltung genau bei leichter Fahrlässigkeit. -/
theorem art_gdw (g : Verschuldensgrad) :
    (art1324 g = some .volleGenugtuung ↔ g = .grob ∨ g = .vorsatz) ∧ (art1324 g = some .schadloshaltung ↔ g = .leicht) := by
  cases g <;> simp [art1324]

/-- **Befund (§ 1324):** Je höher der Verschuldensgrad, desto weiter der Ersatz: Wer bei einem Grad volle Genugtuung schuldet, schuldet sie auch bei jedem höheren. -/
theorem art_monoton (g h : Verschuldensgrad) (hg : art1324 g = some .volleGenugtuung)
    (hle : g.rang ≤ h.rang) : art1324 h = some .volleGenugtuung := by
  cases g <;> cases h <;> simp_all [art1324, Verschuldensgrad.rang]

/-! ## Ersatz am Vermögen: entgangener Gewinn, Vorliebswert, gemeiner Wert (§§ 1331, 1332 ABGB) -/

/-- Tatsachen und Beträge zur Vermögensbeschädigung. Alle Beträge in Cent. -/
structure Vermoegensschaden where
  /-- Verschuldensgrad des Beschädigers. -/
  grad : Verschuldensgrad
  /-- Der Schade wurde durch eine durch ein Strafgesetz verbotene Handlung verursacht (§ 1331). -/
  strafgesetzwidrig : Bool
  /-- Der Schade wurde aus Mutwillen und Schadenfreude verursacht (§ 1331). -/
  mutwillig : Bool
  /-- Gemeiner Wert der Sache zur Zeit der Beschädigung (§ 1332). -/
  gemeinerWertCent : Nat
  /-- Positiver Schaden bei qualifiziertem Verschulden (kann über den gemeinen Wert hinausgehen, wenn „volle Genugtuung“ geschuldet wird). -/
  positiverSchadenCent : Nat
  /-- Entgangener Gewinn (§ 1293). -/
  entgangenerGewinnCent : Nat
  /-- Wert der besonderen Vorliebe. -/
  vorliebeCent : Nat
  deriving DecidableEq, Repr

/-- Liegt „vorsätzlich oder durch auffallende Sorglosigkeit“ vor? -/
def Vermoegensschaden.qualifiziert (v : Vermoegensschaden) : Bool := v.grad.mindestensGrob

/-- Gebührt der Wert der besonderen Vorliebe? Bei qualifiziertem Verschulden und Strafgesetzwidrigkeit oder Mutwille (§ 1331). -/
def Vermoegensschaden.vorliebeGebuehrt (v : Vermoegensschaden) : Bool := v.qualifiziert && (v.strafgesetzwidrig || v.mutwillig)

/-- Ersatz in Cent nach §§ 1331, 1332: Bei leichter Fahrlässigkeit der gemeine Wert zur Zeit der Beschädigung; bei Vorsatz oder auffallender Sorglosigkeit der positive Schaden
    samt entgangenem Gewinn und, bei Strafgesetzwidrigkeit oder Mutwille, dem Wert der besonderen Vorliebe; ohne Verschulden nichts. -/
def Vermoegensschaden.ersatzCent (v : Vermoegensschaden) : Nat :=
  match v.grad with
  | .keines => 0
  | .leicht => v.gemeinerWertCent
  | .grob | .vorsatz => v.positiverSchadenCent + v.entgangenerGewinnCent + (if v.vorliebeGebuehrt then v.vorliebeCent else 0)

/-- **Befund (§ 1332):** Bei leichter Fahrlässigkeit gebührt nur der gemeine Wert, gleich wie hoch entgangener Gewinn oder Vorliebswert sind. -/
theorem leicht_nur_gemeiner_wert (v : Vermoegensschaden) (h : v.grad = .leicht) :
    v.ersatzCent = v.gemeinerWertCent := by
  simp [Vermoegensschaden.ersatzCent, h]

/-- **Befund (§ 1331):** Bei Vorsatz oder grober Fahrlässigkeit gebührt der entgangene Gewinn zusätzlich zum positiven Schaden. -/
theorem qualifiziert_gewinn_gebuehrt (v : Vermoegensschaden) (h : v.qualifiziert = true) :
    v.ersatzCent = v.positiverSchadenCent + v.entgangenerGewinnCent + (if v.vorliebeGebuehrt then v.vorliebeCent else 0) := by
  obtain ⟨g, a, b, c, d, e, f⟩ := v
  cases g <;> simp_all [Vermoegensschaden.qualifiziert, Verschuldensgrad.mindestensGrob, Verschuldensgrad.rang, Vermoegensschaden.ersatzCent]

/-- **Befund (§ 1331):** Der Wert der besonderen Vorliebe gebührt genau bei qualifiziertem Verschulden und Strafgesetzwidrigkeit oder Mutwille. -/
theorem vorliebe_nur_bei_grund (v : Vermoegensschaden) :
    v.vorliebeGebuehrt = true ↔ v.qualifiziert = true ∧ (v.strafgesetzwidrig = true ∨ v.mutwillig = true) := by
  simp [Vermoegensschaden.vorliebeGebuehrt]

/-- **Befund (§ 1331):** Fällt bei qualifiziertem Verschulden der Vorliebswert weg, wird der Ersatz nicht größer; mehr Zuschläge, mehr Ersatz. -/
theorem ersatz_monoton_in_zuschlaegen (v : Vermoegensschaden) (h : v.qualifiziert = true) :
    ({ v with strafgesetzwidrig := false, mutwillig := false } : Vermoegensschaden).ersatzCent ≤ v.ersatzCent := by
  obtain ⟨g, a, b, c, d, e, f⟩ := v
  cases g <;> simp_all [Vermoegensschaden.qualifiziert, Verschuldensgrad.mindestensGrob, Verschuldensgrad.rang,
    Vermoegensschaden.ersatzCent, Vermoegensschaden.vorliebeGebuehrt]
  all_goals (cases a <;> cases b <;> simp)

/-- Beispiele (alle Ausgänge): leichtes Versehen mit Gewinn und Vorliebswert: nur gemeiner Wert; grobe Fahrlässigkeit ohne Strafgesetzwidrigkeit und Mutwille: Schaden und
    Gewinn; Vorsatz mit Strafgesetzwidrigkeit: auch Vorliebswert; ohne Verschulden nichts. -/
theorem vermoegen_beispiele :
    (Vermoegensschaden.mk .leicht true true 1000 5000 300 200).ersatzCent = 1000 ∧
    (Vermoegensschaden.mk .grob false false 1000 5000 300 200).ersatzCent = 5300 ∧
    (Vermoegensschaden.mk .vorsatz true false 1000 5000 300 200).ersatzCent = 5500 ∧
    (Vermoegensschaden.mk .grob false true 1000 5000 300 200).ersatzCent = 5500 ∧
    (Vermoegensschaden.mk .keines true true 1000 5000 300 200).ersatzCent = 0 := by
  decide

/-! ## Heilkosten bei Tieren (§ 1332a ABGB) -/

/-- § 1332a: Die tatsächlich aufgewendeten Heilkosten gebühren auch dann, wenn sie den Wert des Tieres übersteigen, soweit auch ein verständiger Tierhalter in der Lage des
    Geschädigten sie aufgewendet hätte. Ergebnis für den Teil über dem Wert (Wertung); `none`: Die Kosten übersteigen den Wert nicht, § 1332a trifft keine Sonderaussage. -/
def ueberWertErsatz (aufgewendetCent wertCent : Nat) (verstaendigerTierhalter : Wertung) : Option Wertung :=
  if aufgewendetCent ≤ wertCent then none else some verstaendigerTierhalter

/-- **Befund (§ 1332a):** Die Kosten über dem Wert sind genau dann ersatzfähig, wenn sie den Wert übersteigen und ein verständiger Tierhalter sie aufgewendet hätte. -/
theorem ueber_wert_gdw (a w : Nat) (v : Wertung) :
    ueberWertErsatz a w v = some ja ↔ w < a ∧ v = ja := by
  unfold ueberWertErsatz
  by_cases h : a ≤ w
  · simp [h]; omega
  · have : w < a := by omega
    simp [h, this]

/-- **Befund (§ 1332a):** Bis zum Wert des Tieres trifft § 1332a keine Sonderaussage (die allgemeinen Regeln gelten, RS0110775). -/
theorem bis_wert_keine_sonderaussage (a w : Nat) (v : Wertung) (h : a ≤ w) : ueberWertErsatz a w v = none := by
  simp [ueberWertErsatz, h]

/-- Beispiele (Grenzen): Kosten genau gleich dem Wert: keine Sonderaussage; ein Cent darüber: Wertung; verneint/offen bleibt es. -/
theorem tierheilung_beispiele :
    ueberWertErsatz 950 950 ja = none ∧ ueberWertErsatz 951 950 ja = some ja ∧ ueberWertErsatz 951 950 nein = some nein ∧
    ueberWertErsatz 951 950 offen = some offen := by
  decide

end AustrianLawLean.ABGB.ErsatzUmfang
