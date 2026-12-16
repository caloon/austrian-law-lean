import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.ABGB.BesitzerRechte

/-!
# Haftung mehrerer Erben, Erbschaftsklage und Aneignungsklage (§§ 820, 821, 823, 824 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 820 (`NOR40173030`), § 821 (`NOR40173031`), § 823 (`NOR40173032`), § 824 (`NOR40173033`). Die Erbantrittserklärung und ihre Arten (§§ 799 bis 805) stehen in `ABGB.Erbantritt`, die Rechte und Pflichten des redlichen und des unredlichen Besitzers (§§ 329 bis 338) in `ABGB.BesitzerRechte` (beide per `import`). Die Gemeinschaft mehrerer Erben als Gemeinschaft des Eigentums (§§ 825 ff) steht in `ABGB.Miteigentum` und in den Modulen `GemeinschaftQuellenFortsetzung` und `GemeinschaftVerwalterNutzungen` desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 820 ABGB:** „Mehrere Erben, die eine Erbschaft unbedingt angetreten haben, haften Erbschaftsgläubigern und Vermächtnisnehmern zur ungeteilten Hand. Im Verhältnis zueinander haften sie nach dem Verhältnis ihrer Erbteile.“
* **§ 821 ABGB:** „Wenn ein Inventar errichtet wurde und die Schuld teilbar ist, haftet jeder Miterbe persönlich nur für denjenigen Teil einer Forderung, der seiner Erbquote entspricht. Ist die Schuld unteilbar, so haften die Erben trotz Inventarisierung zur ungeteilten Hand, insgesamt jedoch höchstens bis zum Wert der eingeantworteten Verlassenschaft.“
* **§ 823 Abs 1 ABGB:** „Auch nach Einantwortung kann der Erwerber der Verlassenschaft von jeder Person, die ein besseres oder gleichwertiges Erbrecht behauptet, auf Herausgabe der Erbschaft oder des seiner Berechtigung entsprechenden Teils der Erbschaft belangt werden. Das Eigentum an einzelnen Erbschaftstücken wird aber nicht mit der Erbschafts-, sondern mit der Eigentumsklage geltend gemacht.“
* **§ 823 Abs 2 ABGB:** „Der Bund kann in sinngemäßer Anwendung des Abs. 1 gegen den eingeantworteten Erben das Recht, sich die Verlassenschaft anzueignen, geltend machen.“
* **§ 824 ABGB:** „Wenn der Beklagte ganz oder zum Teil zur Herausgabe der Verlassenschaft verurteilt wird, sind die Ansprüche auf die Zurückstellung der von ihm gezogenen Früchte oder auf die Vergütung der von ihm getätigten Aufwendungen und Kosten nach denjenigen Grundsätzen zu beurteilen, die für den redlichen oder unredlichen Besitzer im Hauptstück vom Besitz festgesetzt sind. Ein dritter redlicher Erwerber ist für die in der Zwischenzeit erworbenen Erbstücke niemandem verantwortlich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 820 (9 Treffer, alle gelesen), § 821 (10 Treffer, alle gelesen), § 823 (82 Treffer, die ersten zehn gelesen, **72 nicht gelesen**), § 824 (21 Treffer, die ersten zehn gelesen, **11 nicht gelesen**). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur Aussagen, die in ihnen stehen):
* **§ 820, OGH RS0012315** (`ECLI:AT:OGH0002:1960:RS0012315`, 5 Ob 331/60 u. a.; zuletzt 2 Ob 84/25d, 3. 6. 2025): »Auch der unbedingt erbserklärte Erbe haftet erst nach der Einantwortung für die Verlassenschaftsschulden ( ausdrückliche Ablehnung von GlU 1863 und Neumann-Lichtblau, EO 3 S 80 ).« **RS0000693** (`ECLI:AT:OGH0002:1974:RS0000693`, 5 Ob 35/74; 17. 4. 1974, zu §§ 820, 821 und 811): »Bis zur Einantwortung haftet für Nachlaßverbindlichkeiten nur der Nachlaß. Auf den Nachlaß kann nur wegen Nachlaßschulden Exekution geführt werden.«
* **§ 821, OGH RS0114543** (`ECLI:AT:OGH0002:2000:RS0114543`, 7 Ob 290/00y; 6. 12. 2000): »Mehrere unterhaltspflichtige Erben haben für den Kindesunterhalt als teilbarer Nachlassverbindlichkeit anteilig bis zur Höhe der jeweiligen Erbquote einzustehen. Eine Solidarhaftung der Erben besteht nicht.« **RS0015489** (`ECLI:AT:OGH0002:1955:RS0015489`, 7 Ob 423/55 u. a.; zuletzt 2 Ob 169/24b, 12. 12. 2024): Der Gläubiger könne bei einer unteilbaren Nachlassverbindlichkeit die Leistung ungeachtet der bedingten Erbserklärung auch von jedem Miterben ungeschmälert verlangen (Wortlaut: »Besteht allerdings die Nachlaßverbindlichkeit in einer unteilbaren Leistung, dann ist zu beachten, daß der Gläubiger der bedingten Erbserklärung ungeachtet die Leistung von einem jeden Verpflichteten und daher auch von jedem Miterben ungeschmälert verlangen kann.«). **RS0013013** (`ECLI:AT:OGH0002:1965:RS0013013`, 8 Ob 137/65 u. a.; 16. 5. 2023): »Der bedingt erbserklärte Erbe muß die Unzulänglichkeit des Nachlasses einwenden.«
* **§ 823, OGH RS0041422** (`ECLI:AT:OGH0002:1995:RS0041422`; zuletzt 2 Ob 93/26d, 15. 9. 2026): »Bei der Erbschaftsklage will der wahre Erbe unter Behauptung eines besseren Rechts vom Scheinerben die gänzliche "Abtretung" der Erbschaft oder des seiner Berechtigung entsprechenden Teils.« **RS0013137** (`ECLI:AT:OGH0002:1971:RS0013137`, 5 Ob 180/71 u. a.; zuletzt 2 Ob 93/26d): »Die Erbschaftsklage ist eine Leistungsklage.« **RS0041426** (`ECLI:AT:OGH0002:1995:RS0041426`): Mit Rechtskraft des Leistungsurteils werde der Erbschaftskläger »insbesondere Eigentümer auch der unbeweglichen Sachen«. **RS0008009** (`ECLI:AT:OGH0002:1970:RS0008009`, 8 Ob 15/70 u. a.; zuletzt 2 Ob 184/25k, 20. 1. 2026): »Durch eine fehlerhafte oder nur auf einen Teil des Nachlasses beschränkte Erbserklärung ist eine spätere Erbschaftsklage des besseren Erben nicht ausgeschlossen.« **RS0013133** (`ECLI:AT:OGH0002:1966:RS0013133`): Der Anspruch des Erbschaftsklägers gehe auch auf »jeden Erwerb der mit Erbschaftsmitteln gemacht wurde« (nicht modelliert).
* **§ 824, OGH RS0017961** (`ECLI:AT:OGH0002:1994:RS0017961`, 1 Ob 506/94 u. a.; zuletzt 5 Ob 242/12t, 24. 1. 2013, zu §§ 330, 331, 823, 824): »Der redliche Erbschaftsbesitzer hat Anspruch auf alle bis zur Klagszustellung abgesonderten Nutzungen. Diese bleiben bei der Berechnung des Ersatzes der von ihm während seiner Besitzdauer auf die Erbschaft aus eigenen Mitteln gemachten Aufwendungen unberücksichtigt.« **RS0017988** (`ECLI:AT:OGH0002:1994:RS0017988`, 1 Ob 506/94; 14. 7. 1994): »Werterhaltende Aufwendungen sind, wenn sie nicht mit Mitteln der Erbschaft gemacht wurden, dem redlichen Erbschaftsbesitzer zu ersetzen.« **RS0074964** (`ECLI:AT:OGH0002:1995:RS0074964`, 2 Ob 552/94; 30. 10. 1995): »Bei einem redlichen Erbschaftsbesitzer besteht für Geld oder sonstige Sachen, die mit den Mitteln der Verlassenschaft erworben wurden, soweit sie noch vorhanden sind, bloß eine schuldrechtliche Herausgabepflicht.«

## Spannungen

### Haftung des unbedingt antretenden Erben für Verlassenschaftsschulden erst ab Einantwortung, obwohl § 820 keinen Zeitpunkt nennt
**Art:** Einschränkung

**Wortlaut:** § 820 ABGB: „Mehrere Erben, die eine Erbschaft unbedingt angetreten haben, haften Erbschaftsgläubigern und Vermächtnisnehmern zur ungeteilten Hand.“ (`NOR40173030`).

**Rechtsprechung:** OGH RS0012315 (zuletzt 2 Ob 84/25d, 3. 6. 2025): »Auch der unbedingt erbserklärte Erbe haftet erst nach der Einantwortung für die Verlassenschaftsschulden«; RS0000693 (5 Ob 35/74): »Bis zur Einantwortung haftet für Nachlaßverbindlichkeiten nur der Nachlaß.«

**Modell:** `haftetAussen` hat zwei Lesarten (`Lesart`): `wortlaut` (die Haftung zur ungeteilten Hand hängt nur vom unbedingten Antritt mehrerer Erben ab) und `rechtsprechung` (vor der Einantwortung steht die persönliche Haftung der Erben nicht fest: `some false`, danach wie im Wortlaut). Die Rechtssätze stammen aus Entscheidungen von 1960 und 1974 und aus späteren Entscheidungen, die sie fortschreiben; ob sie zum Wortlaut des § 820 in der heutigen Fassung unverändert gelten, ist nicht abgefragt. Beispiel: `beispiel_vor_einantwortung`, Unterschied: `lesarten_820_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 820 sagt „Mehrere Erben, die … unbedingt angetreten haben“. Ob ein einzelner unbedingt antretender Erbe neben bedingt antretenden Miterben mit diesen zur ungeteilten Hand haftet, sagt der Wortlaut nicht; das Modell nennt dort keine Aussage (`none`), nicht „nein“. Es zählt als „mehrere“ ab zwei unbedingt antretenden Erben (Auslegung, nicht im Wortlaut).
* § 820 nennt als Gläubiger nur „Erbschaftsgläubiger“ und „Vermächtnisnehmer“. Über andere Berechtigte (zum Beispiel Pflichtteilsberechtigte) sagt der Satz nichts; das Modell nennt dort keine Aussage (`Berechtigter.andere`).
* § 820 Satz 2 „Im Verhältnis zueinander haften sie nach dem Verhältnis ihrer Erbteile“ sagt nichts über Rückgriff oder Rundung; das Modell rechnet den Innenanteil auf ganze Cent ab (Annahme, nicht im Wortlaut; `innenanteil`).
* § 821 knüpft an „ein Inventar errichtet wurde“, nicht an eine bedingte Erbantrittserklärung; § 820 knüpft an die unbedingte. Ob § 821 auch einen unbedingt antretenden Erben schützt, für den ein Inventar errichtet wurde (etwa auf Antrag eines Pflichtteilsberechtigten, § 804), sagt der Wortlaut nicht; das Modell führt beide Sätze unverbunden, ohne das Zusammentreffen zu entscheiden (`beispiel_zusammentreffen_ungeklaert`).
* § 821 „die Schuld teilbar ist“ ist ein Rechtsbegriff; das Modell führt sie als `Wertung` (Parameter teilbar). Rechtsprechung: RS0114543 (Kindesunterhalt als teilbare Nachlassverbindlichkeit), RS0015489 (unteilbare Leistung); die Teilbarkeit im Einzelnen ist nicht modelliert.
* § 821 sagt nicht, was gilt, wenn kein Inventar errichtet wurde; das Modell nennt dort keine Aussage (`none`). Wer „höchstens bis zum Wert“ zu berechnen hat (der „Wert der eingeantworteten Verlassenschaft“), sagt der Satz nicht; das Modell nimmt den Wert als Parameter.
* § 821 „jeder Miterbe persönlich nur für denjenigen Teil einer Forderung, der seiner Erbquote entspricht“: Rundung bei nicht teilbaren Cent sagt der Wortlaut nicht; wie bei § 820 Satz 2 wird abgerundet.
* § 823 Abs 1 „Erwerber der Verlassenschaft“ und „besseres oder gleichwertiges Erbrecht behauptet“: Der Satz knüpft an die Behauptung an. Das Modell prüft nur, ob die Klage nach dem Wortlaut erhoben werden kann, nicht, ob sie begründet ist; für ein schlechteres Erbrecht und für ein fehlendes Erbrecht sagt der Satz nichts (`none`, kein Umkehrschluss „nicht klagbar“).
* § 823 Abs 1 „auf Herausgabe der Erbschaft oder des seiner Berechtigung entsprechenden Teils“: Das Modell ordnet die ganze Erbschaft dem zu, der die ganze Erbschaft beansprucht, den Teil dem, der einen Bruchteil beansprucht (`umfang`). Der Wortlaut sagt das nicht ausdrücklich; RS0041422 beschreibt die gänzliche Abtretung der Erbschaft oder des der Berechtigung entsprechenden Teils.
* § 823 Abs 1 Satz 1 „Auch nach Einantwortung“: Der Satz macht die Einantwortung nicht zur Voraussetzung, das Modell hat daher keinen Parameter dafür.
* § 823 Abs 1 Satz 2 sagt nur, womit das Eigentum an einzelnen Erbschaftstücken geltend gemacht wird; was mit der Erbschaft als Ganzer ist, sagt der Satz nicht, das Modell ordnet sie der Erbschaftsklage zu (Satz 1).
* § 823 Abs 2 „in sinngemäßer Anwendung des Abs. 1“: Welche Teile des Abs 1 sinngemäß gelten (zum Beispiel für den Umfang), sagt der Wortlaut nicht; das Modell führt nur, dass der Bund die Klage gegen den eingeantworteten Erben erheben kann.
* § 824 Satz 1 verweist auf „denjenigen Grundsätzen …, die für den redlichen oder unredlichen Besitzer im Hauptstück vom Besitz festgesetzt sind“. Welcher Grundsatz für den Beklagten gilt, hängt von seiner Redlichkeit ab (`ABGB.BesitzRedlichkeit`); das Modell nimmt sie als Eingabe (`redlich`, eine `Wertung`) und bildet sie auf `Behandlung` ab. Der Zeitpunkt, ab dem ein redlicher Besitzer wie ein unredlicher zu behandeln ist (§ 338), steht in `ABGB.BesitzerRechte`; RS0017961 nennt für den redlichen Erbschaftsbesitzer die Klagszustellung (nur zitiert).
* § 824 Satz 2 „in der Zwischenzeit“ ist nicht definiert; das Modell nimmt als Tatsache, ob der Erwerb in der Zwischenzeit lag. Der Satz sagt nichts über einen unredlichen dritten Erwerber (kein Umkehrschluss: Verantwortung); das Modell nennt dort keine Aussage.

## Befunde

* **Ungeteilte Hand (`unbedingte_mehrere_ungeteilte_hand`, `einzelner_unbedingter_keine_aussage`, `andere_berechtigte_keine_aussage`):** Mehrere unbedingt antretende Erben haften Erbschaftsgläubigern und Vermächtnisnehmern zur ungeteilten Hand; für andere Konstellationen sagt § 820 nichts.
* **Innenanteil (`innenanteil_nie_mehr_als_schuld`, `innenanteil_monoton`, `beispiel_innenanteil_rundung`):** Im Innenverhältnis trifft jeden höchstens die ganze Schuld, und ein größerer Erbteil trägt nie weniger; die Rundung auf Cent ist eine Annahme.
* **Inventar (`ohne_inventar_keine_aussage`, `teilbar_anteilig`, `unteilbar_ungeteilte_hand`, `teilbarkeit_offen_bleibt_offen`):** Mit Inventar haftet jeder Miterbe bei teilbarer Schuld nur anteilig, bei unteilbarer zur ungeteilten Hand; ohne Inventar sagt § 821 nichts.
* **Obergrenze (`gesamthaftung_hoechstens_wert`, `gesamthaftung_hoechstens_forderung`):** Bei unteilbarer Schuld haften die Erben insgesamt höchstens bis zum Wert der eingeantworteten Verlassenschaft.
* **Erbschaftsklage (`besseres_oder_gleiches_recht_klagbar`, `schlechteres_recht_keine_aussage`, `einzelstueck_eigentumsklage`, `erbschaft_erbschaftsklage`, `volle_berechtigung_ganze_erbschaft`):** Wer ein besseres oder gleichwertiges Erbrecht behauptet, kann den Erwerber der Verlassenschaft belangen; das Eigentum an einem einzelnen Erbschaftstück geht nur mit der Eigentumsklage.
* **Aneignungsklage (`bund_gegen_eingeantworteten_erben`, `bund_gegen_anderen_keine_aussage`):** Der Bund kann gegen den eingeantworteten Erben das Aneignungsrecht geltend machen.
* **Besitzerregeln (`verurteilung_noetig_fuer_besitzerregeln`, `besitzerregeln_je_redlichkeit`, `redlichkeit_offen_keine_aussage`) und dritter Erwerber (`dritter_redlicher_erwerber_niemandem`, `unredlicher_dritter_keine_aussage`):** Nur bei Verurteilung zur Herausgabe gelten die Besitzerregeln, je nach Redlichkeit; ein redlicher dritter Erwerber ist für in der Zwischenzeit erworbene Erbstücke niemandem verantwortlich.

**Weitere Annahme zu Grenzfällen:** Bei einer Division durch 0 (Erbteilsnenner 0) ist der Innenanteil 0; `umfang` verlangt nicht, dass der Zähler den Nenner nicht übersteigt.

**Annahmen:** (1) Erbteile sind ganze Zähler über einem gemeinsamen Nenner. (2) Geldbeträge in Cent; die Verteilung rundet ab. (3) Tatsachen (Art der Erbantrittserklärung, Inventar, Einantwortung, Verurteilung, Erwerb in der Zwischenzeit) sind Pflichtfelder ohne Voreinstellung. (4) Die Redlichkeit des dritten Erwerbers und des Beklagten nach § 824 Satz 1 ist eine `Wertung`, ebenso die Teilbarkeit der Schuld.

## Nicht modelliert

Die Erbteilung (RS0012311, RS0012312: Erbteilungsübereinkommen, Erbteilungsklage), die Einrede der Unzulänglichkeit des Nachlasses (RS0013013), die Haftung vor der Einantwortung im Einzelnen (nur als Lesart), der Rückgriff unter den Erben und der Erbteil selbst (§§ 531 ff), der Wert der Verlassenschaft und die Bewertung des Nachlasses (Parameter), die Teilbarkeit von Schulden (Wertung), die Wirkungen des Urteils der Erbschaftsklage (RS0013137: Willenserklärung, RS0041426: Eigentumserwerb, Streitanmerkung RS0013135), der Umfang des Herausgabeanspruchs über die ursprünglich erlangten Sachen hinaus (RS0013133), die Sachen, an denen der Scheinerbe auf Grund eines Erbteilungsübereinkommens Alleineigentum erworben hat (RS0153222), die Vorschriften des Außerstreitverfahrens über das Erbrecht (RS0123303), die Einzelheiten der Früchte, des Aufwands und der Kosten im Hauptstück vom Besitz (§§ 329 bis 338, `ABGB.BesitzerRechte`), der Zeitpunkt der „Zwischenzeit“ in § 824 Satz 2 und der Gutglaubensschutz im Übrigen (§ 367, `ABGB.Eigentum`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 820, 821, 823, 824 ABGB, OGH RS0012315, RS0000693 | `unbedingte_mehrere_ungeteilte_hand`, `lesarten_820_weichen_ab_gdw`, `innenanteil_nie_mehr_als_schuld`, `teilbar_anteilig`, `gesamthaftung_hoechstens_wert`, `besseres_oder_gleiches_recht_klagbar`, `volle_berechtigung_ganze_erbschaft`, `dritter_redlicher_erwerber_niemandem`

namespace AustrianLawLean.ABGB.ErbenHaftungErbschaftsklage

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 820: Haftung mehrerer Erben -/

/-- Ein Erbe: sein Erbteil (Zähler über dem gemeinsamen Nenner `nenner` der Erbquoten) und die Art seiner Erbantrittserklärung (§ 800, siehe `ABGB.Erbantritt`). -/
structure Erbe where
  /-- Zähler des Erbteils. -/
  zaehler : Nat
  /-- Unbedingt oder bedingt angetreten. -/
  art : ABGB.Erbantritt.Art
  deriving DecidableEq, Repr

/-- Anzahl der Erben, die ihre Erbschaft unbedingt angetreten haben (§ 820 Satz 1: „die eine Erbschaft unbedingt angetreten haben“). -/
def anzahlUnbedingt : List Erbe → Nat
  | [] => 0
  | e :: r => (if e.art = .unbedingt then 1 else 0) + anzahlUnbedingt r

/-- Wem gegenüber gehaftet wird (§ 820 Satz 1 nennt „Erbschaftsgläubiger“ und „Vermächtnisnehmer“). -/
inductive Berechtigter where
  /-- Erbschaftsgläubiger. -/
  | erbschaftsglaeubiger
  /-- Vermächtnisnehmer. -/
  | vermaechtnisnehmer
  /-- Eine andere Person (zum Beispiel ein Pflichtteilsberechtigter): § 820 sagt dazu nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Lesarten zur Haftung der Erben (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Die Haftung zur ungeteilten Hand hängt nur vom unbedingten Antritt mehrerer Erben ab. -/
  | wortlaut
  /-- RS0012315 und RS0000693: Vor der Einantwortung haftet nur der Nachlass, nicht der Erbe persönlich. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 820 Satz 1 (Außenverhältnis): Haftet der Erbe `e` unter den Erben `alle` dem `b` zur ungeteilten Hand? `some true`: ja, nach Satz 1, nämlich wenn er selbst unbedingt angetreten hat und mindestens ein weiterer Erbe ebenfalls („Mehrere Erben, die … unbedingt angetreten haben“) und der Berechtigte ein Erbschaftsgläubiger oder Vermächtnisnehmer ist. `none`: keine Aussage des Satzes (zum Beispiel ein einzelner unbedingt antretender Erbe neben bedingt antretenden, oder ein anderer Berechtigter). In der Lesart `rechtsprechung` ist die persönliche Haftung vor der Einantwortung nicht gegeben (`some false`, RS0000693: nur der Nachlass haftet), danach wie im Wortlaut. -/
def haftetAussen (l : Lesart) (alle : List Erbe) (e : Erbe) (b : Berechtigter) (eingeantwortet : Bool) : Option Bool :=
  if e.art = .unbedingt && 2 ≤ anzahlUnbedingt alle && b != .andere then
    (match l with
     | .wortlaut => some true
     | .rechtsprechung => some eingeantwortet)
  else none

/-- **Befund (§ 820 Satz 1):** Haben mindestens zwei Erben unbedingt angetreten, haftet jeder von ihnen Erbschaftsgläubigern und Vermächtnisnehmern zur ungeteilten Hand (Wortlaut). -/
theorem unbedingte_mehrere_ungeteilte_hand (alle : List Erbe) (e : Erbe) (b : Berechtigter) (ein : Bool)
    (he : e.art = .unbedingt) (h2 : 2 ≤ anzahlUnbedingt alle) (hb : b ≠ .andere) :
    haftetAussen .wortlaut alle e b ein = some true := by
  cases b <;> simp_all [haftetAussen]

/-- **Befund (§ 820 Satz 1, Annahme):** Ein einzelner unbedingt antretender Erbe unter lauter bedingt antretenden Miterben fällt nicht unter Satz 1; der Wortlaut nennt dazu keine Aussage. -/
theorem einzelner_unbedingter_keine_aussage (l : Lesart) (alle : List Erbe) (e : Erbe) (b : Berechtigter) (ein : Bool)
    (h1 : anzahlUnbedingt alle < 2) : haftetAussen l alle e b ein = none := by
  have : ¬ 2 ≤ anzahlUnbedingt alle := by omega
  simp [haftetAussen, this]

/-- **Befund (§ 820 Satz 1, Annahme):** Gegenüber anderen Berechtigten als Erbschaftsgläubigern und Vermächtnisnehmern trifft Satz 1 keine Aussage. -/
theorem andere_berechtigte_keine_aussage (l : Lesart) (alle : List Erbe) (e : Erbe) (ein : Bool) :
    haftetAussen l alle e .andere ein = none := by
  simp [haftetAussen]

/-- **Befund (Spannung zu § 820, RS0012315, RS0000693):** Die Lesarten gehen genau dann auseinander, wenn die Haftung nach Satz 1 vorliegt und die Einantwortung noch fehlt. -/
theorem lesarten_820_weichen_ab_gdw (alle : List Erbe) (e : Erbe) (b : Berechtigter) (ein : Bool) :
    haftetAussen .wortlaut alle e b ein ≠ haftetAussen .rechtsprechung alle e b ein ↔
      (e.art = .unbedingt ∧ 2 ≤ anzahlUnbedingt alle ∧ b ≠ .andere ∧ ein = false) := by
  cases ein <;> cases b <;> cases h : e.art <;> by_cases h2 : 2 ≤ anzahlUnbedingt alle <;> simp [haftetAussen, h, h2]

/-- Der Anteil einer Erbquote (`zaehler` von `nenner`) an einem Betrag in Cent, abgerundet. § 820 Satz 2 („nach dem Verhältnis ihrer Erbteile“) und § 821 Satz 1 („Teil einer Forderung, der seiner Erbquote entspricht“); die Rundung ist eine Modellannahme. -/
def innenanteil (betrag zaehler nenner : Nat) : Nat := betrag * zaehler / nenner

/-- **Befund (§ 820 Satz 2):** Der Innenanteil eines Erben, dessen Erbteil höchstens das Ganze ist, übersteigt die Schuld nie. -/
theorem innenanteil_nie_mehr_als_schuld (betrag z n : Nat) (h : z ≤ n) : innenanteil betrag z n ≤ betrag := by
  unfold innenanteil
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm n betrag]
  exact Nat.mul_le_mul_left betrag h

/-- **Befund (§ 820 Satz 2):** Ein größerer Erbteil trägt im Innenverhältnis nie weniger. -/
theorem innenanteil_monoton (betrag z1 z2 n : Nat) (h : z1 ≤ z2) : innenanteil betrag z1 n ≤ innenanteil betrag z2 n := by
  unfold innenanteil
  exact Nat.div_le_div_right (Nat.mul_le_mul_left betrag h)

/-- Nicht-Leerheit: Drei gleiche Drittel einer Schuld von 100 Cent: Jeder trägt 33 Cent, zusammen 99 (Rundung, Annahme im Dateikopf); bei 90 Cent ohne Rest. -/
theorem beispiel_innenanteil_rundung :
    innenanteil 100 1 3 = 33 ∧ innenanteil 90 1 3 = 30 ∧ innenanteil 100 3 3 = 100 ∧ innenanteil 100 0 3 = 0 := by
  decide

/-- Nicht-Leerheit für § 820 Satz 1: Zwei unbedingt antretende Erben haften zur ungeteilten Hand, ein bedingt antretender Erbe nicht; die rechtsprechungsnahe Lesart verneint die persönliche Haftung vor der Einantwortung. -/
theorem beispiel_vor_einantwortung :
    let a : Erbe := { zaehler := 1, art := .unbedingt }
    let b : Erbe := { zaehler := 1, art := .unbedingt }
    let c : Erbe := { zaehler := 1, art := .bedingt }
    haftetAussen .wortlaut [a, b] a .erbschaftsglaeubiger false = some true ∧
    haftetAussen .wortlaut [a, b] a .vermaechtnisnehmer true = some true ∧
    haftetAussen .rechtsprechung [a, b] a .erbschaftsglaeubiger false = some false ∧
    haftetAussen .rechtsprechung [a, b] a .erbschaftsglaeubiger true = some true ∧
    haftetAussen .wortlaut [a, c] a .erbschaftsglaeubiger true = none ∧
    haftetAussen .wortlaut [a, b] c .erbschaftsglaeubiger true = none ∧
    haftetAussen .wortlaut [a, b] a .andere true = none := by
  decide

/-! ## § 821: Haftung bei errichtetem Inventar -/

/-- § 821: Wie haften die Miterben? -/
inductive Miterbenhaftung where
  /-- Jeder Miterbe persönlich nur für den Teil der Forderung, der seiner Erbquote entspricht (teilbare Schuld). -/
  | anteilig
  /-- Die Erben zur ungeteilten Hand, insgesamt höchstens bis zum Wert der eingeantworteten Verlassenschaft (unteilbare Schuld). -/
  | ungeteilteHandBisWert
  deriving DecidableEq, Repr

/-- § 821: Wie haften die Miterben? `inventarErrichtet`: ein Inventar wurde errichtet; `teilbar`: die Schuld ist teilbar (Wertung). Das äußere `none` heißt, dass § 821 keine Aussage trifft (kein Inventar), das innere `none` „die Teilbarkeit ist offen“. Mit Inventar: teilbar (`ja`) ergibt die anteilige Haftung, unteilbar (`nein`) die ungeteilte Hand bis zum Wert. -/
def miterbenhaftung (inventarErrichtet : Bool) (teilbar : Wertung) : Option (Option Miterbenhaftung) :=
  if inventarErrichtet then
    (match teilbar with
     | .ja => some (some .anteilig)
     | .nein => some (some .ungeteilteHandBisWert)
     | .offen => some none)
  else none

/-- **Befund (§ 821):** Ohne errichtetes Inventar trifft § 821 keine Aussage. -/
theorem ohne_inventar_keine_aussage (t : Wertung) : miterbenhaftung false t = none := by
  simp [miterbenhaftung]

/-- **Befund (§ 821 Satz 1):** Mit Inventar und teilbarer Schuld haftet jeder Miterbe nur anteilig. -/
theorem teilbar_anteilig : miterbenhaftung true .ja = some (some .anteilig) := rfl

/-- **Befund (§ 821 Satz 2):** Mit Inventar und unteilbarer Schuld haften die Erben zur ungeteilten Hand, höchstens bis zum Wert der eingeantworteten Verlassenschaft. -/
theorem unteilbar_ungeteilte_hand : miterbenhaftung true .nein = some (some .ungeteilteHandBisWert) := rfl

/-- **Befund (Wertungsregel):** Ist die Teilbarkeit offen, bleibt die Haftungsart offen. -/
theorem teilbarkeit_offen_bleibt_offen : miterbenhaftung true .offen = some none := rfl

/-- § 821 Satz 2: Die Haftung der Erben insgesamt für eine unteilbare Schuld beträgt höchstens `wert` (Wert der eingeantworteten Verlassenschaft); die Forderung selbst wird nicht überschritten. -/
def gesamthaftung (forderung wert : Nat) : Nat := min forderung wert

/-- **Befund (§ 821 Satz 2):** Die Gesamthaftung übersteigt den Wert der eingeantworteten Verlassenschaft nie. -/
theorem gesamthaftung_hoechstens_wert (f w : Nat) : gesamthaftung f w ≤ w := Nat.min_le_right f w

/-- **Befund (§ 821 Satz 2):** Die Gesamthaftung übersteigt die Forderung nie. -/
theorem gesamthaftung_hoechstens_forderung (f w : Nat) : gesamthaftung f w ≤ f := Nat.min_le_left f w

/-- Nicht-Leerheit: Bei 1000 Cent Forderung und einem Wert von 400 Cent haften die Erben insgesamt mit 400, bei einem Wert von 2000 Cent mit 1000; Haftung nach Erbquote 1/4: 250. -/
theorem beispiel_gesamthaftung : gesamthaftung 1000 400 = 400 ∧ gesamthaftung 1000 2000 = 1000 ∧ innenanteil 1000 1 4 = 250 := by
  decide

/-- Nicht-Leerheit (kein Entscheiden des Zusammentreffens): Ein unbedingt antretender Erbe, für dessen Verlassenschaft ein Inventar errichtet wurde, fällt in den Wortlaut beider Sätze (§ 820: ungeteilte Hand; § 821: anteilig bei teilbarer Schuld); das Modell führt beide Sätze nebeneinander und entscheidet nicht (siehe Wortlautfragen im Dateikopf). -/
theorem beispiel_zusammentreffen_ungeklaert :
    let a : Erbe := { zaehler := 1, art := .unbedingt }
    let b : Erbe := { zaehler := 1, art := .unbedingt }
    haftetAussen .wortlaut [a, b] a .erbschaftsglaeubiger true = some true ∧
    miterbenhaftung true .ja = some (some .anteilig) := by
  decide

/-! ## § 823: Erbschaftsklage und Aneignungsklage -/

/-- Welches Erbrecht der Kläger gegenüber dem Erwerber der Verlassenschaft behauptet (§ 823 Abs 1 Satz 1). -/
inductive BehauptetesErbrecht where
  /-- Ein besseres Erbrecht. -/
  | besser
  /-- Ein gleichwertiges Erbrecht. -/
  | gleichwertig
  /-- Ein schlechteres Erbrecht. -/
  | schlechter
  /-- Gar kein Erbrecht. -/
  | keines
  deriving DecidableEq, Repr

/-- § 823 Abs 1 Satz 1: Kann der Erwerber der Verlassenschaft (`beklagterIstErwerber`) von der Person, die das `recht` behauptet, auf Herausgabe belangt werden? `some true`: ja, nach dem Wortlaut (besseres oder gleichwertiges Erbrecht behauptet). `none`: der Satz sagt nichts (schlechteres Erbrecht, kein Erbrecht, Beklagter nicht Erwerber der Verlassenschaft). -/
def kannBelangtWerden (beklagterIstErwerber : Bool) (recht : BehauptetesErbrecht) : Option Bool :=
  if beklagterIstErwerber then
    (match recht with
     | .besser => some true
     | .gleichwertig => some true
     | .schlechter => none
     | .keines => none)
  else none

/-- **Befund (§ 823 Abs 1 Satz 1):** Wer ein besseres oder ein gleichwertiges Erbrecht behauptet, kann den Erwerber der Verlassenschaft belangen. -/
theorem besseres_oder_gleiches_recht_klagbar :
    kannBelangtWerden true .besser = some true ∧ kannBelangtWerden true .gleichwertig = some true := ⟨rfl, rfl⟩

/-- **Befund (§ 823 Abs 1 Satz 1, Annahme):** Für ein schlechteres oder fehlendes Erbrecht und für einen Beklagten, der nicht Erwerber der Verlassenschaft ist, sagt der Satz nichts. -/
theorem schlechteres_recht_keine_aussage :
    kannBelangtWerden true .schlechter = none ∧ kannBelangtWerden true .keines = none ∧
    kannBelangtWerden false .besser = none ∧ kannBelangtWerden false .gleichwertig = none := ⟨rfl, rfl, rfl, rfl⟩

/-- Was der Kläger herausverlangt (§ 823 Abs 1). -/
inductive Gegenstand where
  /-- Die Erbschaft oder ein ihrer Berechtigung entsprechender Teil der Erbschaft (Satz 1). -/
  | erbschaftOderTeil
  /-- Das Eigentum an einzelnen Erbschaftstücken (Satz 2). -/
  | einzelnesErbschaftsstueck
  deriving DecidableEq, Repr

/-- Die Klageart. -/
inductive Klageart where
  /-- Die Erbschaftsklage. -/
  | erbschaftsklage
  /-- Die Eigentumsklage. -/
  | eigentumsklage
  deriving DecidableEq, Repr

/-- § 823 Abs 1: Mit welcher Klage wird der Gegenstand geltend gemacht? Die Erbschaft oder ihr Teil mit der Erbschaftsklage (Satz 1), das Eigentum an einzelnen Erbschaftstücken „nicht mit der Erbschafts-, sondern mit der Eigentumsklage“ (Satz 2). -/
def klageart : Gegenstand → Klageart
  | .erbschaftOderTeil => .erbschaftsklage
  | .einzelnesErbschaftsstueck => .eigentumsklage

/-- **Befund (§ 823 Abs 1 Satz 2):** Das Eigentum an einem einzelnen Erbschaftstück wird nie mit der Erbschaftsklage geltend gemacht. -/
theorem einzelstueck_eigentumsklage : klageart .einzelnesErbschaftsstueck = .eigentumsklage := rfl

/-- **Befund (§ 823 Abs 1 Satz 1):** Die Erbschaft oder ihr Teil wird mit der Erbschaftsklage geltend gemacht. -/
theorem erbschaft_erbschaftsklage : klageart .erbschaftOderTeil = .erbschaftsklage := rfl

/-- Wie viel von der Erbschaft herausverlangt wird (§ 823 Abs 1 Satz 1: „der Erbschaft oder des seiner Berechtigung entsprechenden Teils“). -/
inductive Umfang where
  /-- Die ganze Erbschaft. -/
  | ganz
  /-- Ein Teil: `zaehler` von `nenner`. -/
  | teil (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- § 823 Abs 1 Satz 1: Der Umfang entspricht der Berechtigung des Klägers: Wer die ganze Erbschaft beansprucht (`zaehler = nenner`), verlangt die Erbschaft, wer einen Bruchteil beansprucht, den entsprechenden Teil (Auslegung, siehe Wortlautfragen im Dateikopf). -/
def umfang (zaehler nenner : Nat) : Umfang :=
  if zaehler = nenner then .ganz else .teil zaehler nenner

/-- **Befund (§ 823 Abs 1 Satz 1):** Die volle Berechtigung ergibt die ganze Erbschaft, jede kleinere einen Teil mit demselben Bruch. -/
theorem volle_berechtigung_ganze_erbschaft (z n : Nat) : umfang z n = .ganz ↔ z = n := by
  unfold umfang
  split <;> simp_all

/-- **Befund (§ 823 Abs 1 Satz 1):** Der Teil trägt den Bruch der Berechtigung des Klägers. -/
theorem teil_traegt_den_bruch (z n z' n' : Nat) (h : umfang z n = .teil z' n') : z' = z ∧ n' = n := by
  unfold umfang at h
  split at h <;> simp_all

/-- Nicht-Leerheit: Alleinerbe (3 von 3) ergibt die ganze Erbschaft, Miterbe zu einem Viertel einen Teil. -/
theorem beispiel_umfang : umfang 3 3 = .ganz ∧ umfang 1 4 = .teil 1 4 := by
  decide

/-- § 823 Abs 2: Kann der Bund das Recht, sich die Verlassenschaft anzueignen, in sinngemäßer Anwendung des Abs 1 geltend machen? `beklagterIstEingeantworteterErbe`: Die Klage richtet sich gegen den eingeantworteten Erben. `some true`: ja; `none`: sonst keine Aussage des Absatzes. -/
def bundKannAneignungGeltendMachen (beklagterIstEingeantworteterErbe : Bool) : Option Bool :=
  if beklagterIstEingeantworteterErbe then some true else none

/-- **Befund (§ 823 Abs 2):** Gegen den eingeantworteten Erben kann der Bund das Aneignungsrecht geltend machen. -/
theorem bund_gegen_eingeantworteten_erben : bundKannAneignungGeltendMachen true = some true := rfl

/-- **Befund (§ 823 Abs 2, Annahme):** Gegen jemand anderen als den eingeantworteten Erben trifft der Absatz keine Aussage. -/
theorem bund_gegen_anderen_keine_aussage : bundKannAneignungGeltendMachen false = none := rfl

/-! ## § 824: Wirkung der Erbschafts- und Aneignungsklage -/

/-- § 824 Satz 1: Nach welchen Grundsätzen sind Früchte, Aufwendungen und Kosten zu beurteilen? Wenn der Beklagte ganz oder zum Teil zur Herausgabe der Verlassenschaft verurteilt wird (`verurteilt`), nach den Grundsätzen für den redlichen Besitzer, wenn der Beklagte redlich ist (`redlich`, Wertung), sonst für den unredlichen (siehe `ABGB.BesitzerRechte.Behandlung`); `none`: ohne Verurteilung und bei offener Redlichkeit trifft Satz 1 keine Aussage. -/
def massgeblicheGrundsaetze (verurteilt : Bool) (redlich : Wertung) : Option ABGB.BesitzerRechte.Behandlung :=
  if verurteilt then
    (match redlich with
     | .ja => some .redlich
     | .nein => some .unredlich
     | .offen => none)
  else none

/-- **Befund (§ 824 Satz 1):** Ohne Verurteilung zur Herausgabe sagt Satz 1 nichts. -/
theorem verurteilung_noetig_fuer_besitzerregeln (r : Wertung) : massgeblicheGrundsaetze false r = none := rfl

/-- **Befund (§ 824 Satz 1):** Nach Verurteilung gelten die Grundsätze des redlichen Besitzers für den redlichen, die des unredlichen für den unredlichen Beklagten. -/
theorem besitzerregeln_je_redlichkeit :
    massgeblicheGrundsaetze true .ja = some .redlich ∧ massgeblicheGrundsaetze true .nein = some .unredlich := ⟨rfl, rfl⟩

/-- **Befund (§ 824 Satz 1, Wertungsregel):** Ist die Redlichkeit offen, sagt der Satz nichts. -/
theorem redlichkeit_offen_keine_aussage : massgeblicheGrundsaetze true .offen = none := rfl

/-- § 824 Satz 2: Ist der dritte Erwerber (`dritter`) redlich (`redlich`, Wertung nach `ABGB.BesitzRedlichkeit`) und liegt der Erwerb der Erbstücke in der Zwischenzeit (`inDerZwischenzeit`), ist er niemandem verantwortlich (`some false`: nicht verantwortlich). `none`: sonst keine Aussage des Satzes (unredlicher oder nicht feststehend redlicher Erwerber, kein dritter Erwerber, Erwerb nicht in der Zwischenzeit). -/
def verantwortlich (dritter inDerZwischenzeit : Bool) (redlich : Wertung) : Option Bool :=
  match redlich with
  | .ja => if dritter && inDerZwischenzeit then some false else none
  | _ => none

/-- **Befund (§ 824 Satz 2):** Ein dritter redlicher Erwerber ist für in der Zwischenzeit erworbene Erbstücke niemandem verantwortlich. -/
theorem dritter_redlicher_erwerber_niemandem : verantwortlich true true .ja = some false := rfl

/-- **Befund (§ 824 Satz 2, Annahme):** Für einen unredlichen oder nicht feststehend redlichen dritten Erwerber sagt der Satz nichts (kein Umkehrschluss: verantwortlich). -/
theorem unredlicher_dritter_keine_aussage (d z : Bool) : verantwortlich d z .nein = none ∧ verantwortlich d z .offen = none := by
  simp [verantwortlich]

/-- Nicht-Leerheit: Alle Ausgänge von § 824 Satz 2: redlicher Dritter in der Zwischenzeit, unredlicher Dritter, offene Redlichkeit, kein Dritter, Erwerb nicht in der Zwischenzeit. -/
theorem beispiel_dritter_erwerber :
    verantwortlich true true .ja = some false ∧ verantwortlich true true .nein = none ∧ verantwortlich true true .offen = none ∧
    verantwortlich false true .ja = none ∧ verantwortlich true false .ja = none := by
  decide

end AustrianLawLean.ABGB.ErbenHaftungErbschaftsklage
