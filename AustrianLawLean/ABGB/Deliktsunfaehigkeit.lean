import AustrianLawLean.Grundlagen.Wertung

/-!
# Schaden durch Deliktsunfähige: Veranlassung durch den Beschädigten, Haftung der Aufsichtspflichtigen, Billigkeitsersatz (§§ 1308, 1309, 1310 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1308 (`NOR12040746`), § 1309 (`NOR12019051`), § 1310 (`NOR12019052`). Die allgemeine Teilung bei Mitverschulden (§ 1304) steht in `ABGB.Schadenersatz`, die Obsorge in `ABGB.Obsorge`.

Zitate:
* **§ 1308 ABGB:** „Wenn Personen, die den Gebrauch der Vernunft nicht haben, oder Unmündige jemanden beschädigen, der durch irgendein Verschulden hierzu selbst Veranlassung gegeben hat, so kann er keinen Ersatz ansprechen.“
* **§ 1309 ABGB:** „Außer diesem Falle gebührt ihm der Ersatz von denjenigen Personen, denen der Schade wegen Vernachlässigung der ihnen über solche Personen anvertrauten Obsorge beygemessen werden kann.“
* **§ 1310 ABGB:** „Kann der Beschädigte auf solche Art den Ersatz nicht erhalten, so soll der Richter mit Erwägung des Umstandes, ob dem Beschädiger, ungeachtet er gewöhnlich seines Verstandes nicht mächtig ist, in dem bestimmten Falle nicht dennoch ein Verschulden zur Last liege; oder, ob der Beschädigte aus Schonung des Beschädigers die Vertheidigung unterlassen habe; oder endlich, mit Rücksicht auf das Vermögen des Beschädigers und des Beschädigten, auf den ganzen Ersatz, oder doch einen billigen Theil desselben erkennen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1308 (16 Treffer), § 1309 (56 Treffer), § 1310 (121 Treffer): je die ersten zehn gelesen, weitere nicht abgefragt. Nicht abgefragt: VwGH und VfGH.
* **§ 1308, OGH RS0026937** (`ECLI:AT:OGH0002:1938:RS0026937`, 2 Ob 642/38, 2 Ob 558/57 und weitere, zuletzt 9 Ob 49/12i): »Nicht schon bei jedem Mitverschulden des Beschädigten, sondern nur wenn dieser das schädigende Verhalten des Unmündigen geradezu veranlasst hat, ist die Schadensteilung nach § 1304 ABGB ausgeschlossen. Der Schadenersatzanspruch nach § 1310 ABGB ist ein bloß aushilfsweiser; er setzt voraus, dass der Beschädigte nicht nach § 1309 ABGB Ersatz erlangen konnte.« Siehe Spannungen.
* **§ 1308, OGH RS0027351** (`ECLI:AT:OGH0002:1968:RS0027351`): Wer sich an einem Spiel mit Pfeil und Bogen beteiligt, bei dem er verletzt wird, habe »deshalb noch nicht das Verhalten des Beklagten im Sinne des § 1308 ABGB veranlaßt«. **RS0027354** (`ECLI:AT:OGH0002:1972:RS0027354`): Ist einem Unmündigen sein Verhalten nach § 1310 als Verschulden zuzurechnen, sei bei Provokation durch einen anderen Unmündigen nicht § 1308 anzuwenden, »vielmehr der Schaden nach § 1304 ABGB zu teilen«. **RS0027307**: § 1308 sei auch zwischen einem eben deliktsfähig Gewordenen und einem gerade Deliktsunfähigen anzuwenden. **RS0048948**: »Ein mündiger Minderjähriger ist zivilrechtlich voll deliktsfähig.«
* **§ 1309, OGH RS0027339** (`ECLI:AT:OGH0002:1960:RS0027339`, zuletzt 6 Ob 3/26y): »Der Beschädigte muss die Unterlassung der Obsorge, der Aufsichtspflichtige seine Schuldlosigkeit beweisen.« Das Maß der Aufsichtspflicht bestimme sich danach, »was angesichts des Alters, der Eigenschaft und der Entwicklung des Aufsichtsbedürftigen vom Aufsichtsführenden vernünftigerweise verlangt werden kann«. **RS0027400** (`ECLI:AT:OGH0002:1961:RS0027400`): »Der Aufsichtspflichtige haftet nur bei Verschulden. Dem Beschädigten obliegt der Nachweis der Vernachlässigung der Obsorge. Der Aufsichtspflichtige hat seine Schuldlosigkeit zu beweisen (§ 1298 ABGB).«
* **§ 1309, OGH RS0027314** (`ECLI:AT:OGH0002:1971:RS0027314`, zuletzt 1 Ob 110/23t): »Die Bestimmung des § 1309 ABGB ist auf die Haftung des Erziehungsberechtigten für mündige Minderjährige nicht anwendbar.« **RS0134517** (`ECLI:AT:OGH0002:2023:RS0134517`, 1 Ob 110/23t): Eine Haftung einer Betreuungseinrichtung eines Volljährigen gegenüber Dritten komme regelmäßig nicht auf der Grundlage einer Aufsichtspflicht nach § 1309 in Betracht, sondern nur bei Verletzung allgemeiner Verkehrssicherungspflichten. **RS0027656**, **RS0027353**, **RS0027463**, **RS0027323**: Maß der Aufsichtspflicht der Eltern im Einzelfall (strenge Anforderungen, Verbote genügen nicht, höhere Anforderungen bei konkreter Gefahrenlage). **RS0026642**: Wer die Obsorge vernachlässigt habe, hafte dem Schädiger für den Rückersatz allenfalls nach §§ 1301, 1302, nicht aber nach § 1309.
* **§ 1310, OGH RS0027662** (`ECLI:AT:OGH0002:1974:RS0027662`, zuletzt 6 Ob 3/26y): »Die Haftung nach § 1310 ABGB setzt voraus, dass ein voll Handlungsfähiger im gleichen Falle haften würde.« **RS0027573** (`ECLI:AT:OGH0002:1976:RS0027573`): Dem Geschädigten obliege es, die tatsächlichen Voraussetzungen für die ausnahmsweise Heranziehung des unmündigen Schädigers zu behaupten und zu beweisen; dem Schädiger, zu seinen Gunsten sprechende Umstände in Ansehung der Billigkeitserwägungen. **RS0027048** (`ECLI:AT:OGH0002:1971:RS0027048`): »Unmündige, ja unter Umständen selbst Kinder unter sieben Jahren, sind nicht unter allen Umständen deliktsunfähig.« Ihre Verantwortlichkeit sei nach dem bei ihnen zur Zeit des Unfalles vorhandenen Maß an Einsicht zu prüfen. **RS0026996**: »Das Mitverschulden von Kindern ist geringer zu werten als das von Erwachsenen.«

## Spannungen

### Schadensteilung nach § 1304 statt Ausschluss, wenn der Beschädigte den Unmündigen nicht „geradezu veranlasst“ hat
**Art:** Einschränkung

**Wortlaut:** § 1308 „Wenn Personen, die den Gebrauch der Vernunft nicht haben, oder Unmündige jemanden beschädigen, der durch irgendein Verschulden hierzu selbst Veranlassung gegeben hat, so kann er keinen Ersatz ansprechen.“ (`NOR12040746`)

**Rechtsprechung:** OGH RS0026937 (`ECLI:AT:OGH0002:1938:RS0026937`): »Nicht schon bei jedem Mitverschulden des Beschädigten, sondern nur wenn dieser das schädigende Verhalten des Unmündigen geradezu veranlasst hat, ist die Schadensteilung nach § 1304 ABGB ausgeschlossen.«

**Modell:** `LesartVeranlassung` führt beide: Nach dem Wortlaut („irgendein Verschulden“) schließt jedes veranlassende Verschulden den Ersatz aus, nach der Rechtsprechung nur das „geradezu“ veranlassende; sonst bleibt es bei der Teilung nach § 1304. Sie weichen nur ab, wenn ein veranlassendes Verschulden vorliegt, das nicht „geradezu“ veranlasst (`lesarten_veranlassung_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1309 sagt „Außer diesem Falle“; gemeint ist der Fall des § 1308. Das Modell liest es so.
* § 1309 sagt „Vernachlässigung der ihnen über solche Personen anvertrauten Obsorge beygemessen werden kann“; ob das ein Verschulden oder eine Wertung der Zurechnung ist, sagt der Wortlaut nicht. Das Modell führt es als Wertung (`vernachlaessigung`); die Beweislast nach RS0027339 und RS0027400 steht als Tatsache `schuldlosigkeitBewiesen`.
* § 1310 sagt „Kann der Beschädigte auf solche Art den Ersatz nicht erhalten“; RS0026937 nennt den Anspruch aushilfsweise. Das Modell führt das als Nicht-Anspruch nach § 1309 (Kleene-Negation).
* § 1310 nennt Umstände, aber kein Gewicht; der Betrag ist Ermessen (Parameter billigerTeilCent).

## Befunde

* **§ 1308: Der Beschädigte, der durch (nach der Rechtsprechung: geradezu veranlassendes) Verschulden Veranlassung gab, kann von einem Deliktsunfähigen keinen Ersatz ansprechen; sonst gilt für Mitverschulden § 1304 (`ausgeschlossen_gdw`, `lesarten_veranlassung_weichen_nur_ab`).**
* **§ 1309: Der Aufsichtspflichtige haftet nur, wenn dem Beschädigten nicht nach § 1308 der Ersatz fehlt und die Vernachlässigung zugerechnet wird; der Beweis der Schuldlosigkeit schlägt offene Vernachlässigung (`anspruch1309_gdw`, `schuldlosigkeit_schlaegt_offen`).**
* **§ 1310: Der Billigkeitsersatz setzt voraus, dass kein Ausschluss nach § 1308 besteht und der Beschädigte nach § 1309 keinen Ersatz erhält; er ist nie höher als der Schaden (`anspruch1310_gdw`, `ersatz1310_nie_ueber_schaden`).**
* **Reihenfolge: Ein Ausschluss nach § 1308 schließt beide Ansprüche aus; bleibt der Anspruch nach § 1309 offen, bleibt auch der nach § 1310 offen (`ausschluss_schliesst_beide`, `offen_bleibt_offen`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Dass der Schädiger zu den Personen des § 1308 gehört (ohne Gebrauch der Vernunft oder unmündig), ist eine Tatsache als Eingabe; für Unmündige ab 14 gilt § 1308 nicht (RS0048948 für mündige Minderjährige). (3) Ob die Vernachlässigung der Obsorge zugerechnet wird, ist eine Wertung; Veranlassung und „geradezu“ sind Tatsachen als Eingabe. (4) Der billige Teil ist Ermessen des Gerichts.

## Nicht modelliert

* § 1308: die Einsicht des Unmündigen im Einzelfall (RS0027048), die Provokation durch einen anderen Unmündigen (RS0027354 nur als Rechtsprechung genannt), die Anwendung zwischen eben Deliktsfähig Gewordenen (RS0027307).
* § 1309: das Maß der Aufsichtspflicht im Einzelnen (RS0027656, RS0027353, RS0027463, RS0027323), Kindergärtnerinnen (RG0000140), Haftung für mündige Minderjährige und Volljährige (RS0027314, RS0134517), Tierhalter (RS0027342).
* § 1310: die Abwägung der Billigkeit im Einzelnen, die Einsichtsfähigkeit von Kindern im Straßenverkehr (RS0027645, RS0027749, RS0027641), das Mitverschulden von Kindern (RS0026996).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1308–1310 ABGB, OGH RS0026937, RS0027351, RS0027354, RS0027307, RS0048948, RS0027339 | `anspruch1309_gdw`, `schuldlosigkeit_schlaegt_offen`, `anspruch1310_gdw`, `ersatz1310_nie_ueber_schaden`

namespace AustrianLawLean.ABGB.Deliktsunfaehigkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wie „durch irgendein Verschulden hierzu selbst Veranlassung gegeben“ gelesen wird (siehe Spannungen). -/
inductive LesartVeranlassung where
  /-- Wortlaut: jedes veranlassende Verschulden. -/
  | irgendeinVerschulden
  /-- Rechtsprechung (RS0026937): nur wenn der Beschädigte das schädigende Verhalten „geradezu“ veranlasst hat. -/
  | geradezuVeranlasst
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen zu den §§ 1308 bis 1310. -/
structure Lage where
  /-- Der Schädiger hat den Gebrauch der Vernunft nicht oder ist unmündig (Personen des § 1308). -/
  deliktsunfaehig : Bool
  /-- Der Beschädigte hat durch irgendein Verschulden Veranlassung gegeben. -/
  verschuldeteVeranlassung : Bool
  /-- Der Beschädigte hat das schädigende Verhalten „geradezu“ veranlasst (RS0026937). -/
  geradezuVeranlasst : Bool
  /-- Dem Aufsichtspflichtigen ist der Schade wegen Vernachlässigung der Obsorge beizumessen (Wertung, § 1309). -/
  vernachlaessigung : Wertung
  /-- Der Aufsichtspflichtige hat seine Schuldlosigkeit bewiesen (RS0027339, RS0027400). -/
  schuldlosigkeitBewiesen : Bool
  deriving DecidableEq, Repr

/-- Hat der Beschädigte nach der Lesart Veranlassung gegeben? -/
def Lage.veranlasst (l : LesartVeranlassung) (f : Lage) : Bool :=
  f.verschuldeteVeranlassung &&
    match l with
    | .irgendeinVerschulden => true
    | .geradezuVeranlasst => f.geradezuVeranlasst

/-- § 1308: Der Beschädigte, der einem Deliktsunfähigen durch Verschulden Veranlassung gab, kann keinen Ersatz ansprechen. -/
def Lage.ausgeschlossen (l : LesartVeranlassung) (f : Lage) : Bool := f.deliktsunfaehig && f.veranlasst l

/-- **Befund (§ 1308):** Ausgeschlossen ist der Ersatz genau dann, wenn der Schädiger zu den Personen des § 1308 gehört und der Beschädigte durch Verschulden
    (in der zweiten Lesart: „geradezu“) Veranlassung gab. -/
theorem ausgeschlossen_gdw (l : LesartVeranlassung) (f : Lage) :
    f.ausgeschlossen l = true ↔
      f.deliktsunfaehig = true ∧ f.verschuldeteVeranlassung = true ∧ (l = .geradezuVeranlasst → f.geradezuVeranlasst = true) := by
  obtain ⟨a, b, c, d, e⟩ := f
  cases l <;> cases a <;> cases b <;> cases c <;> simp [Lage.ausgeschlossen, Lage.veranlasst]

/-- **Befund (Lesarten zu § 1308):** Die Lesarten weichen nur ab, wenn der Schädiger deliktsunfähig ist, ein veranlassendes Verschulden vorliegt und es nicht
    „geradezu“ veranlasst hat; dann gilt nur nach der Rechtsprechung die Teilung nach § 1304. -/
theorem lesarten_veranlassung_weichen_nur_ab (f : Lage)
    (h : f.ausgeschlossen .irgendeinVerschulden ≠ f.ausgeschlossen .geradezuVeranlasst) :
    f.deliktsunfaehig = true ∧ f.verschuldeteVeranlassung = true ∧ f.geradezuVeranlasst = false := by
  obtain ⟨a, b, c, d, e⟩ := f
  cases a <;> cases b <;> cases c <;> simp_all [Lage.ausgeschlossen, Lage.veranlasst]

/-- § 1309: Außer dem Fall des § 1308 gebührt dem Beschädigten der Ersatz von denen, denen der Schade wegen Vernachlässigung der Obsorge beigemessen werden
    kann. Der Beweis der Schuldlosigkeit schlägt eine offene Vernachlässigung (feststehend schlägt offen). Ergebnis: besteht der Anspruch? -/
def anspruch1309 (l : LesartVeranlassung) (f : Lage) : Wertung :=
  if !f.deliktsunfaehig || f.ausgeschlossen l || f.schuldlosigkeitBewiesen then nein else f.vernachlaessigung

/-- **Befund (§ 1309):** Der Anspruch besteht genau dann, wenn der Schädiger deliktsunfähig ist, kein Ausschluss nach § 1308 besteht, die Schuldlosigkeit nicht bewiesen ist
    und die Vernachlässigung zuzurechnen ist. -/
theorem anspruch1309_gdw (l : LesartVeranlassung) (f : Lage) :
    anspruch1309 l f = ja ↔
      f.deliktsunfaehig = true ∧ f.ausgeschlossen l = false ∧ f.schuldlosigkeitBewiesen = false ∧ f.vernachlaessigung = ja := by
  unfold anspruch1309
  cases h1 : f.deliktsunfaehig <;> cases h2 : f.ausgeschlossen l <;> cases h3 : f.schuldlosigkeitBewiesen <;>
    cases h4 : f.vernachlaessigung <;> simp

/-- **Befund (§ 1309, Beweislast RS0027339, RS0027400):** Beweist der Aufsichtspflichtige seine Schuldlosigkeit, ist der Anspruch verneint, auch wenn die
    Vernachlässigung offen ist. -/
theorem schuldlosigkeit_schlaegt_offen (l : LesartVeranlassung) (f : Lage) (h : f.schuldlosigkeitBewiesen = true) :
    anspruch1309 l { f with vernachlaessigung := offen } = nein := by
  simp [anspruch1309, h]

/-- § 1310: Kann der Beschädigte auf solche Art (nach § 1309) den Ersatz nicht erhalten, erkennt der Richter auf den ganzen Ersatz oder einen billigen Teil;
    voraus setzt es einen Schädiger des § 1308 ohne Ausschluss. Ergebnis (Wertung): besteht der Anspruch auf billigen Ersatz? -/
def anspruch1310 (l : LesartVeranlassung) (f : Lage) : Wertung :=
  und (ofBool (f.deliktsunfaehig && !f.ausgeschlossen l)) (nicht (anspruch1309 l f))

/-- **Befund (§ 1310):** Der Billigkeitsanspruch besteht genau dann, wenn der Schädiger deliktsunfähig ist, kein Ausschluss besteht und der Anspruch nach § 1309 verneint ist. -/
theorem anspruch1310_gdw (l : LesartVeranlassung) (f : Lage) :
    anspruch1310 l f = ja ↔
      f.deliktsunfaehig = true ∧ f.ausgeschlossen l = false ∧ anspruch1309 l f = nein := by
  unfold anspruch1310
  cases h1 : f.deliktsunfaehig <;> cases h2 : f.ausgeschlossen l <;> cases h3 : anspruch1309 l f <;> simp [und, nicht, ofBool]

/-- **Befund (Reihenfolge):** Ein Ausschluss nach § 1308 schließt den Anspruch nach § 1309 und den nach § 1310 aus. -/
theorem ausschluss_schliesst_beide (l : LesartVeranlassung) (f : Lage) (h : f.ausgeschlossen l = true) :
    anspruch1309 l f = nein ∧ anspruch1310 l f = nein := by
  unfold anspruch1310 anspruch1309
  simp [h, und, nicht, ofBool]

/-- **Befund (Reihenfolge):** Ist der Anspruch nach § 1309 offen, so ist der nach § 1310 offen (der Billigkeitsersatz ist aushilfsweise), sofern kein Ausschluss
    besteht und die Schuldlosigkeit nicht bewiesen ist. -/
theorem offen_bleibt_offen (l : LesartVeranlassung) (f : Lage) (h1 : f.deliktsunfaehig = true)
    (h2 : f.ausgeschlossen l = false) (h3 : f.schuldlosigkeitBewiesen = false) (h4 : f.vernachlaessigung = offen) :
    anspruch1309 l f = offen ∧ anspruch1310 l f = offen := by
  unfold anspruch1310 anspruch1309
  simp [h1, h2, h3, h4, und, nicht, ofBool]

/-- Ersatz nach § 1310 in Cent: der billige Teil (Ermessen des Richters, Eingabe), nie höher als der ganze Schaden. -/
def ersatz1310Cent (schadenCent billigerTeilCent : Nat) : Nat := min billigerTeilCent schadenCent

/-- **Befund (§ 1310):** Der Billigkeitsersatz ist nie höher als der Schaden; der Richter kann den ganzen Ersatz zusprechen. -/
theorem ersatz1310_nie_ueber_schaden (s t : Nat) :
    ersatz1310Cent s t ≤ s ∧ ersatz1310Cent s s = s ∧ ersatz1310Cent s (s + 1) = s := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [ersatz1310Cent]
  omega

/-- Beispiele (alle Ausgänge): Veranlassung geradezu: beide Ansprüche verneint; Veranlassung nur nach der Rechtsprechung nicht geradezu: Anspruch nach § 1309 besteht,
    wenn die Vernachlässigung bejaht ist; Aufsichtspflichtiger beweist Schuldlosigkeit: Billigkeitsanspruch; mündiger Schädiger: kein Anspruch. -/
theorem lage_beispiele :
    anspruch1309 .geradezuVeranlasst ⟨true, true, true, ja, false⟩ = nein ∧
    anspruch1310 .geradezuVeranlasst ⟨true, true, true, ja, false⟩ = nein ∧
    anspruch1309 .irgendeinVerschulden ⟨true, true, false, ja, false⟩ = nein ∧
    anspruch1309 .geradezuVeranlasst ⟨true, true, false, ja, false⟩ = ja ∧
    anspruch1310 .geradezuVeranlasst ⟨true, false, false, ja, true⟩ = ja ∧
    anspruch1310 .geradezuVeranlasst ⟨true, false, false, nein, false⟩ = ja ∧
    anspruch1310 .geradezuVeranlasst ⟨true, false, false, offen, false⟩ = offen ∧
    anspruch1309 .geradezuVeranlasst ⟨false, false, false, ja, false⟩ = nein ∧
    anspruch1310 .geradezuVeranlasst ⟨false, false, false, ja, false⟩ = nein := by
  decide

end AustrianLawLean.ABGB.Deliktsunfaehigkeit
