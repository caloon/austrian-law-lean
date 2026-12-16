import AustrianLawLean.Grundlagen.Wertung

/-!
# Gesamtschuld und Gesamtforderung: Haftung für das Ganze, Erfüllung, Nachsicht und Rückgriff (§§ 891, 892, 893, 894, 895, 896 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 891 (`NOR12018615`), § 892 (`NOR12018616`), § 893 (`NOR12018617`), § 894 (`NOR12018618`), § 895 (`NOR12018619`), § 896 (`NOR12018620`). Die gemeinschaftliche Verbindlichkeit bei teilbarer und unteilbarer Sache (§§ 888 bis 890) steht in `Teilschuld`.

Zitate:
* **§ 891 ABGB:** „Versprechen mehrere Personen ein und dasselbe Ganze zur ungetheilten Hand dergestalt, daß sich Einer für Alle, und Alle für Einen ausdrücklich verbinden; so haftet jede einzelne Person für das Ganze. Es hängt dann von dem Gläubiger ab, ob er von allen, oder von einigen Mitschuldnern das Ganze, oder nach von ihm gewählten Antheilen; oder ob er es von einem Einzigen fordern wolle. Selbst nach erhobener Klage bleibt ihm, wenn er von derselben absteht, diese Wahl vorbehalten; und, wenn er von einem oder dem andern Mitschuldner nur zum Theile befriediget wird; so kann er das Rückständige von den übrigen fordern.“
* **§ 892 ABGB:** „Hat hingegen Einer mehrern Personen eben dasselbe Ganze zugesagt, und sind diese ausdrücklich berechtiget worden, es zur ungetheilten Hand fordern zu können; so muß der Schuldner das Ganze demjenigen dieser Gläubiger entrichten, der ihn zuerst darum angeht.“
* **§ 893 ABGB:** „Sobald ein Mitschuldner dem Gläubiger das Ganze entrichtet hat, darf dieser von den übrigen Mitschuldnern nichts mehr fordern; und sobald ein Mitgläubiger von dem Schuldner ganz befriediget worden ist, haben die übrigen Mitgläubiger keinen Anspruch mehr.“
* **§ 894 ABGB:** „Ein Mitschuldner kann dadurch, daß er mit dem Gläubiger lästigere Bedingungen eingeht, den übrigen keinen Nachtheil zuziehen, und die Nachsicht oder Befreyung, welche ein Mitschuldner für seine Person erhält, kommt den übrigen nicht zu Statten.“
* **§ 895 ABGB:** „Wie weit aus mehrern Mitgläubigern, welchen eben dasselbe Ganze zur ungetheilten Hand zugesagt worden ist, derjenige, welcher die ganze Forderung für sich erhalten hat, den übrigen Gläubigern hafte, muß aus den besondern, zwischen den Mitgläubigern bestehenden, rechtlichen Verhältnissen bestimmet werden. Besteht kein solches Verhältniß; so ist einer dem andern keine Rechenschaft schuldig.“
* **§ 896 ABGB:** „Ein Mitschuldner zur ungetheilten Hand, welcher die ganze Schuld aus dem Seinigen abgetragen hat, ist berechtiget, auch ohne geschehene Rechtsabtretung, von den übrigen den Ersatz, und zwar, wenn kein anderes besonderes Verhältniß unter ihnen besteht, zu gleichen Theilen zu fordern. War einer aus ihnen unfähig, sich zu verpflichten, oder ist er unvermögend, seiner Verpflichtung Genüge zu leisten; so muß ein solcher ausfallender Antheil ebenfalls von allen Mitverpflichteten übernommen werden. Die erhaltene Befreyung eines Mitverpflichteten kann den übrigen bey der Forderung des Ersatzes nicht nachtheilig seyn. (§. 894).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §891"` (83 Treffer), `"ABGB §892"` (16 Treffer), `"ABGB §893"` (17 Treffer), `"ABGB §894"` (25 Treffer), `"ABGB §895"` (3 Treffer, alle gelesen), `"ABGB §896"` (163 Treffer); bei allen außer § 895 die ersten zehn mit Text gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§§ 891, 892, OGH RS0017334** (`ECLI:AT:OGH0002:1982:RS0017334`, 2 Entscheidungen, zuletzt 2014): »Das Wort "ausdrücklich" bedeutet "deutlich erkennbar" und schließt in diesem Sinne auch bloß schlüssige Erklärungen ein.« **RS0017337** (`ECLI:AT:OGH0002:1982:RS0017337`, 2 Entscheidungen, zuletzt 2002): Im erklärten Vertragszweck, dass Ehegatten als Käufer gemeinsames Wohnungseigentum begründen werden, liege die »"ausdrückliche" Erklärung«, die Käuferrechte sollten ihnen zur ungeteilten Hand zustehen. Siehe Spannungen.
* **§ 891, OGH RS0017435** (`ECLI:AT:OGH0002:1980:RS0017435`, 15 Entscheidungen, zuletzt 2026): »Haften dem Gläubiger mehrere Schuldner solidarisch (als Gesamtschuldner) für dieselbe Forderung, so steht es im Belieben des Gläubigers, in welcher Reihenfolge und in welchem Verhältnis er die einzelnen Mitschuldner in Anspruch nimmt. Allerdings kann der Gläubiger die Schuld nur einmal tatsächlich erhalten.« Das Modell rechnet die Restforderung (`restforderungCent`).
* **§ 891, OGH RS0017315** (`ECLI:AT:OGH0002:1980:RS0017315`, 18 Entscheidungen, zuletzt 2023): Die Gesamtschuld setze »nur eine gemeinschaftliche Schuld, aber nicht deren Entstehung aus demselben Rechtsgrund« voraus. **RS0107710** (`ECLI:AT:OGH0002:1996:RS0107710`, 6 Entscheidungen, zuletzt 2025): »Das Allgemeine bürgerliche Gesetzbuch unterscheidet nicht zwischen echter und unechter Solidarität.« **RS0118661** siehe `Teilschuld`. **RS0017328** (`ECLI:AT:OGH0002:1957:RS0017328`, 7 Entscheidungen, zuletzt 2025): Nach der Verkehrssitte seien Bestandnehmer, denen der Gebrauch der ganzen Sache zusteht, zur Zahlung des Zinses solidarisch verpflichtet. Die Entstehungsgründe der Gesamtschuld sind nicht modelliert.
* **§ 891, OGH RS0017421, RS0017118, RS0013931, RS0016343, RS0030848** (je gelesen): Urteil gegen einen Gesamtschuldner (RS0017421), Teilbarkeit des Schadenersatzes (RS0017118), mehrgliedriges Schuldverhältnis (RS0013931), Bereicherungsrecht (RS0016343), Lohnsteuer (RS0030848). Nicht modelliert.
* **§ 892, OGH RS0013874** (`ECLI:AT:OGH0002:1976:RS0013874`, 20 Entscheidungen, zuletzt 2021): »Eine Gesamtforderung iS § 892 ABGB ist nur bei ausdrücklicher Vereinbarung anzunehmen.« **RS0024215** (`ECLI:AT:OGH0002:1959:RS0024215`, 2 Entscheidungen, zuletzt 1998): „Angehen“ heiße jede Mahnung, gerichtlich oder außergerichtlich; hat der Gläubiger den Schuldner angegangen, seien die Ansprüche der übrigen suspendiert. Im Modell zählt jede Anforderung mit ihrem Zeitpunkt (`Anforderung`).
* **§ 892, OGH RS0017339, RS0127003, RS0117549, RS0109868, RS0017336, RS0029355** (je gelesen): Gemeinschaftskonto (RS0017339), Gesamtgläubigerschaft und anteilige Forderung (RS0127003), Käuferrechte der Ehegatten (RS0117549), Pfändung (RS0109868), Sachmängel (RS0017336), Leistungen an alle Mitgläubiger (RS0029355). Nicht modelliert.
* **§ 893, OGH RS0017310** (`ECLI:AT:OGH0002:1980:RS0017310`, 16 Entscheidungen, zuletzt 2026): »Die gänzliche oder teilweise Erfüllung befreit alle Mitschuldner objektiv von ihrer Schuldverbindlichkeit im Umfange der Erfüllung.« Das ist `nachErfuellung`. **RS0017340** (`ECLI:AT:OGH0002:1992:RS0017340`, 2 Entscheidungen, zuletzt 2016): »Auch Erfüllungsersatz befreit den Mitschuldner.« **RS0017343**: Die Aufrechnung wirke objektiv und befreie alle Mitschuldner.
* **§ 893, OGH RS0017345** (`ECLI:AT:OGH0002:1986:RS0017345`, 5 Entscheidungen, zuletzt 2026): Einem solidarisch mithaftenden Hauptschuldner komme »nur eine bereits voll wirksame« Schuldtilgung durch andere Mitschuldner zustatten. **RS0017341, RS0017344, RS0107089, RS0119989** (je gelesen): Aufrechnung bei aktiver Korrealität (RS0017341), Vergleich (RS0017344), Drittschadensliquidation (RS0107089), Lektorin (RS0119989). Nicht modelliert.
* **§ 894, OGH RS0017310** (siehe oben): Der einem Mitschuldner gewährte Schulderlass wirke im Hinblick auf § 894 »in der Regel nur (subjektiv) diesem gegenüber«. **RS0017361** (`ECLI:AT:OGH0002:1978:RS0017361`, 6 Entscheidungen, zuletzt 2018): »Nach § 894 ABGB wirkt die Hemmung der Verjährung nur subjektiv, das heißt für den einzelnen Gesamtschuldner, nicht aber für die übrigen.« **RS0017363**: Das ausdrücklich erklärte Anerkenntnis eines Mitschuldners unterbreche die Verjährung nur ihm gegenüber. Verjährung ist nicht modelliert.
* **§ 894, OGH RS0017350** (`ECLI:AT:OGH0002:1936:RS0017350`, 8 Entscheidungen, zuletzt 2019): »Der einem Solidarschuldner erklärte Verzicht auf die ganze Forderung wirkt auch zugunsten der Mitverpflichteten.« Siehe Spannungen. **RS0131078** (`ECLI:AT:OGH0002:2016:RS0131078`, 1 Entscheidung, 2016): »Die vom Gläubiger (nur) einem von mehreren Solidarschuldnern gewährte Befreiung berührt nicht den Regressanspruch eines zahlenden Mitschuldners.« Das stützt § 896 Satz 3; das Modell führt Satz 3 nicht eigens.
* **§ 894, OGH RS0087235, RS0025098** (je gelesen): Eingriff in die Rückgriffshaftung durch Verzicht auf eine dingliche Haftung (RS0087235), Zustellung der Auflösungserklärung an alle Schuldner (RS0025098). Nicht modelliert.
* **§ 895, OGH RS0017977** (`ECLI:AT:OGH0002:1994:RS0017977`, 1 Entscheidung, 1994): »Besteht kein besonderes Verhältnis zwischen den Gesamtgläubigern, dann entfällt - anders als bei Zahlung durch einen Gesamtschuldner (§ 896 ABGB) - die Ausgleichspflicht jenes Mitgläubigers, der die Zahlung erhalten hat.« Das ist `rechenschaftspflichtig`. **RS0038305, RS0038268** (je gelesen): Rechtsweg bei internem Ausgleich, Anspruch nach dem WHG. Nicht modelliert.
* **§ 896, OGH RS0017522** (`ECLI:AT:OGH0002:1975:RS0017522`, 24 Entscheidungen, zuletzt 2024): »Für den Ausgleichsanspruch zwischen mehreren Haftpflichtigen gemäß § 896 ABGB ist das zwischen ihnen bestehende "besondere Verhältnis" entscheidend.« Das ist die Ausnahme in `regressJeUebrigerCent`.
* **§ 896, OGH RS0017359** (`ECLI:AT:OGH0002:1977:RS0017359`, 4 Entscheidungen, zuletzt 2026): »Der Rückgriffsanspruch des regreßnehmenden Gesamtschuldners gegen seine Mitschuldner ist durch die tatsächliche Leistung aufschiebend bedingt.« **RS0017514** (`ECLI:AT:OGH0002:1953:RS0017514`, 42 Entscheidungen, zuletzt 2024): Beim Rückgriff eines nach § 1302 solidarisch verurteilten Beschädigers gelange § 896 zur Anwendung. **RS0127151**: § 152 LFG und § 11 EKHG seien lex specialis gegenüber § 896.
* **§ 896, OGH RS0108671, RS0084550, RS0117330, RS0017545, RS0017470, RS0017539** (je gelesen): Aufwand und § 1042 (RS0108671), Pfändung (RS0084550), Nebenintervention (RS0117330), § 333 ASVG (RS0017545), Schadensverteilung (RS0017470), Verjährung (RS0017539). Nicht modelliert.

## Spannungen

* § 896 Satz 2 sagt, der „ausfallende Antheil“ müsse „von allen Mitverpflichteten übernommen werden“. Ob damit auch der zahlende Mitschuldner gemeint ist, sagt der Wortlaut nicht; beide Lesarten sind als `LesartAusfall` geführt (`lesarten_ausfall_weichen_nur_bei_ausfall`, `lesarten_ausfall_beispiel`). Rechtsprechung dazu wurde unter den gelesenen Rechtssätzen nicht gefunden.
* § 896 Satz 3 sagt, die Befreiung eines Mitverpflichteten könne den übrigen bei der Forderung des Ersatzes nicht nachteilig sein; das Modell führt Satz 3 nicht. Die Rechtsprechung bestätigt ihn (RS0131078).
* § 893 Satz 1 spricht vom „Ganzen“; die Rechtsprechung lässt auch die teilweise Erfüllung im Umfang der Erfüllung wirken (RS0017310). Das Modell rechnet deshalb Teilzahlungen (`restforderungCent`, `nachErfuellung`).
* **§§ 891, 892: „ausdrücklich“.** Wortlaut: § 891 Satz 1 „… dergestalt, daß sich Einer für Alle, und Alle für Einen ausdrücklich verbinden …“; § 892 „… und sind diese ausdrücklich berechtiget worden, es zur ungetheilten Hand fordern zu können …“ (`NOR12018615`, `NOR12018616`) Rechtsprechung: OGH RS0017334: »Das Wort "ausdrücklich" bedeutet "deutlich erkennbar" und schließt in diesem Sinne auch bloß schlüssige Erklärungen ein.« Ebenso OGH RS0017337 zum erklärten Vertragszweck; daneben RS0013874: »Eine Gesamtforderung iS § 892 ABGB ist nur bei ausdrücklicher Vereinbarung anzunehmen.« Modell: Beide Lesarten sind als `LesartAusdruecklich` geführt (`lesarten_ausdruecklich_weichen_nur_bei_schluessig`, `lesarten_ausdruecklich_beispiel`); ob RS0013874 mit RS0017334 vereinbar ist, wurde nicht untersucht.
* **§ 894: Verzicht auf die ganze Forderung.** Wortlaut: § 894 „… und die Nachsicht oder Befreyung, welche ein Mitschuldner für seine Person erhält, kommt den übrigen nicht zu Statten.“ (`NOR12018618`) Rechtsprechung: OGH RS0017350: »Der einem Solidarschuldner erklärte Verzicht auf die ganze Forderung wirkt auch zugunsten der Mitverpflichteten.« RS0017310: Der einem Mitschuldner gewährte Schulderlass wirke »in der Regel nur (subjektiv) diesem gegenüber«. Modell: Der Wortlaut lässt die Nachsicht nur für die Person wirken, die Rechtsprechung nimmt den Verzicht auf die ganze Forderung aus. Beide Lesarten sind als `LesartNachsicht` geführt (`lesarten_nachsicht_weichen_nur_bei_verzicht`, `lesarten_nachsicht_beispiel`).

## Befunde

* **§§ 891, 892: Ist die Verbindung in Worten erklärt, besteht die Gesamthaftung nach beiden Lesarten (`in_worten_beide`); die Lesarten weichen nur ab, wenn sie nur schlüssig erkennbar ist (`lesarten_ausdruecklich_weichen_nur_bei_schluessig`, `lesarten_ausdruecklich_beispiel`).**
* **§ 891 Satz 3, § 893 Satz 1: Die Restforderung ist null genau dann, wenn das Ganze entrichtet ist (`rest_null_gdw`); sie ist nie größer als das Ganze (`rest_hoechstens_gesamt`); Grenzfälle beidseitig (`rest_grenze`).**
* **§ 892: Wer zuerst angeht, bekommt das Ganze (`erster_bekommt`); bei gleichzeitiger Anforderung oder keiner bestimmt § 892 keinen Gläubiger (`gleichzeitig_keine_aussage`); ein einziger Anforderer ist immer der erste (`einziger_ist_erster`).**
* **§ 893 Satz 1: Wird das Ganze entrichtet, haftet danach keiner der Mitschuldner mehr (`ganzes_entrichtet_keiner_haftet`).**
* **§ 894: Die Nachsicht für einen Mitschuldner lässt die Haftung aller anderen unberührt (`nachsicht_hilft_anderen_nicht`); der Befreite selbst haftet nicht mehr (`nachsicht_befreit_den_befreiten`); Erfüllung wirkt für alle, Nachsicht nur für den Befreiten (`erfuellung_gegen_nachsicht`); Lesarten (`lesarten_nachsicht_weichen_nur_bei_verzicht`, `lesarten_nachsicht_beispiel`).**
* **§ 895: Ohne besonderes Verhältnis keine Rechenschaft; mit besonderem Verhältnis entscheidet dieses, nicht § 895 (`rechenschaft_nach_verhaeltnis`).**
* **§ 896: Ohne Ausfall trägt der Zahlende seinen Teil nach beiden Lesarten (`ohne_ausfall_gleich`); die Lesarten weichen nur bei Ausfall ab (`lesarten_ausfall_weichen_nur_bei_ausfall`, `lesarten_ausfall_beispiel`); Ersatz je übrigem Mitschuldner ohne Ausfall (`regress_ohne_ausfall`), mit Ausfall (`regress_mit_ausfall`); bei anderem besonderen Verhältnis keine Aussage (`besonderes_verhaeltnis_keine_aussage`); ohne leistungsfähigen übrigen Mitschuldner kein Ersatz (`regress_grenze`).**

**Annahmen:** (1) Wie die Verbindung erklärt wurde, wer wann angeht, wie viel gezahlt wurde und wer ausfällt, sind Tatsachen und Eingaben. (2) Beträge sind ganze Cent, abgerundet; § 896 sagt nicht, wer einen Rest trägt. (3) Zeitpunkte sind Zahlen auf einer frei gewählten Zeitachse. (4) Gleiche Teile nach § 896 Satz 1 gelten, „wenn kein anderes besonderes Verhältniß unter ihnen besteht“; besteht eines, sagt das Modell nichts (`none`). (5) Die Einreden bei „Angehen“ (RS0024215), die Verjährung und die Entstehungsgründe der Gesamtschuld sind nicht modelliert.

## Nicht modelliert

* § 891: Entstehung der Gesamtschuld (RS0017315, RS0107710, RS0017328), Urteilswirkung (RS0017421), Wahlrecht des Gläubigers im Einzelnen, Klageabstandnahme (Satz 3 zweiter Halbsatz).
* § 892: Einreden bei Angehen (RS0024215), Gemeinschaftskonto (RS0017339), Gestaltungsrechte (RS0017336), Pfändung (RS0109868).
* §§ 893, 894: Verjährung und Anerkenntnis (RS0017361, RS0017363), Aufrechnung (RS0017343, RS0017341), Vergleich (RS0017344), Eingriff in Rückgriffshaftung (RS0087235).
* §§ 895, 896: besondere Verhältnisse (RS0017522, RS0017977), Rückgriff bei Schadenersatz (RS0017514), lex specialis (RS0127151), aufschiebende Bedingung des Rückgriffs (RS0017359), § 896 Satz 3 (RS0131078).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 891, 892, 893, 894, 895, 896 ABGB, OGH RS0017334, RS0017310, RS0017350, RS0017522 | `lesarten_ausdruecklich_weichen_nur_bei_schluessig`, `rest_null_gdw`, `erfuellung_gegen_nachsicht`, `lesarten_nachsicht_weichen_nur_bei_verzicht`, `lesarten_ausfall_weichen_nur_bei_ausfall`

namespace AustrianLawLean.ABGB.Solidarschuld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Haftung für das Ganze (§§ 891, 892 ABGB) -/

/-- Wie „ausdrücklich“ in den §§ 891 und 892 gelesen wird. Der Wortlaut verlangt, dass sich die Personen „ausdrücklich“ verbinden
    beziehungsweise „ausdrücklich berechtiget“ worden sind. -/
inductive LesartAusdruecklich where
  /-- Nur eine Erklärung in Worten genügt. -/
  | nurAusdruecklicheErklaerung
  /-- „deutlich erkennbar“: auch eine schlüssige Erklärung genügt. -/
  | deutlichErkennbar
  deriving DecidableEq, Repr

/-- Wie die Verbindung zur ungeteilten Hand erklärt wurde. Keine Voreinstellungen. -/
structure Verbindung where
  /-- „Einer für Alle, und Alle für Einen“ wurde ausdrücklich (in Worten) erklärt. -/
  ausdruecklichErklaert : Bool
  /-- Die Verbindung ergibt sich deutlich erkennbar aus einer schlüssigen Erklärung (etwa dem erklärten Vertragszweck). -/
  schluessigErkennbar : Bool
  deriving DecidableEq, Repr

/-- § 891 und § 892: Besteht die Haftung für das Ganze (Gesamtschuld, Gesamtforderung) nach der Lesart? -/
def Verbindung.gesamthaftung (l : LesartAusdruecklich) (v : Verbindung) : Bool :=
  v.ausdruecklichErklaert || (l == .deutlichErkennbar && v.schluessigErkennbar)

/-- **Befund (§§ 891, 892):** Ist die Verbindung in Worten erklärt, besteht die Gesamthaftung nach beiden Lesarten. -/
theorem in_worten_beide (l : LesartAusdruecklich) (s : Bool) : (Verbindung.mk true s).gesamthaftung l = true := by
  simp [Verbindung.gesamthaftung]

/-- **Befund (Lesarten zu „ausdrücklich“):** Die Lesarten weichen nur ab, wenn die Verbindung nur schlüssig erkennbar ist. -/
theorem lesarten_ausdruecklich_weichen_nur_bei_schluessig (v : Verbindung)
    (h : v.gesamthaftung .nurAusdruecklicheErklaerung ≠ v.gesamthaftung .deutlichErkennbar) :
    v.ausdruecklichErklaert = false ∧ v.schluessigErkennbar = true := by
  obtain ⟨a, b⟩ := v
  cases a <;> cases b <;> simp_all [Verbindung.gesamthaftung]

/-- **Befund (Lesarten zu „ausdrücklich“), Nicht-Leerheit:** Nur schlüssig erkennbar: Gesamthaftung nach der zweiten, nicht nach der ersten Lesart. -/
theorem lesarten_ausdruecklich_beispiel :
    (Verbindung.mk false true).gesamthaftung .nurAusdruecklicheErklaerung = false ∧
    (Verbindung.mk false true).gesamthaftung .deutlichErkennbar = true ∧
    (Verbindung.mk false false).gesamthaftung .deutlichErkennbar = false := by
  decide

/-- § 891 Satz 2 und 3 mit § 893 Satz 1: Was der Gläubiger bei einer Gesamtschuld noch von den übrigen fordern kann, nachdem ein oder
    mehrere Mitschuldner zusammen `gezahltCent` geleistet haben. Der Gläubiger kann die Wahl behalten, ‚das Rückständige von den übrigen
    [zu] fordern‘. -/
def restforderungCent (gesamtCent gezahltCent : Nat) : Nat := gesamtCent - gezahltCent

/-- **Befund (§ 891 Satz 3, § 893 Satz 1):** Der Rest ist null genau dann, wenn das Ganze entrichtet ist; vorher bleibt ein Rest. -/
theorem rest_null_gdw (g z : Nat) : restforderungCent g z = 0 ↔ g ≤ z := by
  simp [restforderungCent]; omega

/-- **Befund (§ 891 Satz 3):** Nach einer Teilzahlung bleibt die Restforderung; mehr als das Ganze kann der Gläubiger nie fordern. -/
theorem rest_hoechstens_gesamt (g z : Nat) : restforderungCent g z ≤ g := by
  simp [restforderungCent]

/-- **Befund (§ 891, Grenze beidseitig):** 100 geschuldet, 99 gezahlt: Rest 1; 100 gezahlt: Rest 0; 101 gezahlt: Rest 0 (keine negative Forderung). -/
theorem rest_grenze : restforderungCent 100 99 = 1 ∧ restforderungCent 100 100 = 0 ∧ restforderungCent 100 101 = 0 := by decide

/-- Eine Anforderung eines Mitgläubigers: Person und Zeitpunkt, zu dem er den Schuldner angeht. -/
structure Anforderung where
  /-- Kennung des Mitgläubigers. -/
  person : Nat
  /-- Zeitpunkt der Anforderung. -/
  zeit : Nat
  deriving DecidableEq, Repr

/-- § 892: Der Schuldner muss das Ganze demjenigen Gläubiger entrichten, der ihn zuerst darum angeht. Gibt es genau einen frühesten
    Anforderer, ist er es; bei gleichzeitiger Anforderung (oder keiner) sagt § 892 nichts (`none`). -/
def ersterAnfordernder (anfs : List Anforderung) : Option Nat :=
  match (anfs.map (·.zeit)).min? with
  | none => none
  | some m =>
    match anfs.filter (·.zeit == m) with
    | [a] => some a.person
    | _ => none

/-- **Befund (§ 892):** Wer zuerst angeht, bekommt das Ganze; der später Angehende nicht. -/
theorem erster_bekommt : ersterAnfordernder [⟨1, 5⟩, ⟨2, 7⟩] = some 1 ∧ ersterAnfordernder [⟨1, 7⟩, ⟨2, 5⟩] = some 2 := by decide

/-- **Befund (§ 892, Grenze):** Gleichzeitige Anforderung oder keine: § 892 bestimmt keinen Gläubiger (nicht: einer wird gewählt). -/
theorem gleichzeitig_keine_aussage : ersterAnfordernder [⟨1, 5⟩, ⟨2, 5⟩] = none ∧ ersterAnfordernder [] = none := by decide

/-- **Befund (§ 892):** Ein einziger Anforderer ist immer der erste. -/
theorem einziger_ist_erster (p t : Nat) : ersterAnfordernder [⟨p, t⟩] = some p := by
  simp [ersterAnfordernder]

/-! ## Wirkung der Erfüllung und der Nachsicht (§§ 893, 894 ABGB) -/

/-- Ein Mitschuldner mit seiner offenen Haftung gegenüber dem Gläubiger in Cent. -/
structure Mitschuldner where
  /-- Kennung. -/
  person : Nat
  /-- Offene Haftung gegenüber dem Gläubiger. -/
  haftetCent : Nat
  deriving DecidableEq, Repr

/-- § 893 Satz 1: Hat ein Mitschuldner das Ganze entrichtet, darf der Gläubiger von den übrigen nichts mehr fordern: Die Haftung aller sinkt
    um den entrichteten Betrag (Erfüllung wirkt für alle; RS0017310). -/
def nachErfuellung (betragCent : Nat) (ms : List Mitschuldner) : List Mitschuldner :=
  ms.map fun m => { m with haftetCent := m.haftetCent - betragCent }

/-- § 894: „die Nachsicht oder Befreyung, welche ein Mitschuldner für seine Person erhält, kommt den übrigen nicht zu Statten“: Nur seine
    Haftung entfällt, die der übrigen bleibt. -/
def nachNachsicht (befreiter : Nat) (ms : List Mitschuldner) : List Mitschuldner :=
  ms.map fun m => if m.person = befreiter then { m with haftetCent := 0 } else m

/-- **Befund (§ 893 Satz 1):** Wird das Ganze entrichtet, haftet danach keiner der Mitschuldner mehr (bei Haftung jeweils höchstens dem Ganzen). -/
theorem ganzes_entrichtet_keiner_haftet (g : Nat) (ms : List Mitschuldner) (h : ∀ m ∈ ms, m.haftetCent ≤ g) :
    ∀ m ∈ nachErfuellung g ms, m.haftetCent = 0 := by
  intro m hm
  simp only [nachErfuellung, List.mem_map] at hm
  obtain ⟨x, hx, rfl⟩ := hm
  have := h x hx
  simp only
  omega

/-- **Befund (§ 894):** Die Nachsicht für einen Mitschuldner lässt die Haftung aller anderen unberührt. -/
theorem nachsicht_hilft_anderen_nicht (b : Nat) (ms : List Mitschuldner) :
    ∀ m ∈ ms, m.person ≠ b → m ∈ nachNachsicht b ms := by
  intro m hm hne
  simp only [nachNachsicht, List.mem_map]
  exact ⟨m, hm, by simp [hne]⟩

/-- **Befund (§ 894):** Der Befreite selbst haftet nach der Nachsicht nicht mehr. -/
theorem nachsicht_befreit_den_befreiten (b : Nat) (ms : List Mitschuldner) :
    ∀ m ∈ nachNachsicht b ms, m.person = b → m.haftetCent = 0 := by
  intro m hm hp
  simp only [nachNachsicht, List.mem_map] at hm
  obtain ⟨x, _, rfl⟩ := hm
  by_cases h : x.person = b <;> simp_all

/-- Wie weit § 894 reicht. Der Wortlaut sagt: Die Nachsicht oder Befreiung, die ein Mitschuldner „für seine Person“ erhält, kommt den übrigen
    nicht zustatten. Die Rechtsprechung nimmt den Verzicht auf die ganze Forderung aus (RS0017350). -/
inductive LesartNachsicht where
  /-- Jede Nachsicht an einen Mitschuldner wirkt nur für ihn. -/
  | nurFuerPerson
  /-- Der einem Solidarschuldner erklärte Verzicht auf die ganze Forderung wirkt auch zugunsten der Mitverpflichteten. -/
  | verzichtAufGanzeWirktFuerAlle
  deriving DecidableEq, Repr

/-- § 894 mit der Lesart: `verzichtAufGanze` heißt, der Gläubiger hat auf die ganze Forderung verzichtet (nicht nur dem einen Mitschuldner
    für seine Person Nachsicht gewährt). -/
def nachNachsichtL (l : LesartNachsicht) (verzichtAufGanze : Bool) (befreiter : Nat) (ms : List Mitschuldner) : List Mitschuldner :=
  if l == .verzichtAufGanzeWirktFuerAlle && verzichtAufGanze then ms.map fun m => { m with haftetCent := 0 }
  else nachNachsicht befreiter ms

/-- **Befund (Lesarten zu § 894):** Die Lesarten weichen nur ab, wenn auf die ganze Forderung verzichtet wurde. -/
theorem lesarten_nachsicht_weichen_nur_bei_verzicht (v : Bool) (b : Nat) (ms : List Mitschuldner)
    (h : nachNachsichtL .nurFuerPerson v b ms ≠ nachNachsichtL .verzichtAufGanzeWirktFuerAlle v b ms) : v = true := by
  cases v <;> simp_all [nachNachsichtL]

/-- **Befund (Lesarten zu § 894), Nicht-Leerheit:** Verzicht auf die ganze Forderung gegenüber Mitschuldner 1: Nach der ersten Lesart haftet Mitschuldner 2
    weiter, nach der zweiten nicht. Bloße Nachsicht für die Person wirkt in beiden Lesarten nur für ihn. -/
theorem lesarten_nachsicht_beispiel :
    nachNachsichtL .nurFuerPerson true 1 [⟨1, 100⟩, ⟨2, 100⟩] = [⟨1, 0⟩, ⟨2, 100⟩] ∧
    nachNachsichtL .verzichtAufGanzeWirktFuerAlle true 1 [⟨1, 100⟩, ⟨2, 100⟩] = [⟨1, 0⟩, ⟨2, 0⟩] ∧
    nachNachsichtL .verzichtAufGanzeWirktFuerAlle false 1 [⟨1, 100⟩, ⟨2, 100⟩] = [⟨1, 0⟩, ⟨2, 100⟩] := by
  decide

/-- **Befund (Gegenüberstellung, §§ 893 und 894):** Dieselben 100 Cent wirken verschieden: Erfüllung senkt die Haftung aller, Nachsicht nur die des
    Befreiten. -/
theorem erfuellung_gegen_nachsicht :
    nachErfuellung 100 [⟨1, 100⟩, ⟨2, 100⟩] = [⟨1, 0⟩, ⟨2, 0⟩] ∧ nachNachsicht 1 [⟨1, 100⟩, ⟨2, 100⟩] = [⟨1, 0⟩, ⟨2, 100⟩] := by decide

/-- § 895: Muss ein Mitgläubiger, der die ganze Forderung erhalten hat, den übrigen etwas ausgleichen? Ausschlaggebend ist das besondere
    Verhältnis zwischen den Mitgläubigern; besteht keines, ist keiner dem anderen Rechenschaft schuldig. `none`: bestimmt sich nach dem
    besonderen Verhältnis (hier nicht modelliert). -/
def rechenschaftspflichtig (besonderesVerhaeltnis : Bool) : Option Bool :=
  if besonderesVerhaeltnis then none else some false

/-- **Befund (§ 895):** Ohne besonderes Verhältnis keine Rechenschaft; mit besonderem Verhältnis entscheidet dieses, nicht § 895. -/
theorem rechenschaft_nach_verhaeltnis : rechenschaftspflichtig false = some false ∧ rechenschaftspflichtig true = none := by decide

/-! ## Rückgriff unter Mitschuldnern (§ 896 ABGB) -/

/-- Wie der „ausfallende Antheil“ eines Unfähigen oder Unvermögenden verteilt wird (§ 896 Satz 2): „von allen Mitverpflichteten übernommen“. -/
inductive LesartAusfall where
  /-- Alle Mitverpflichteten, die erfüllen können, tragen den Ausfall mit, auch der zahlende Mitschuldner. -/
  | allenLeistungsfaehigen
  /-- Nur die übrigen Mitverpflichteten (ohne den Zahlenden) übernehmen den Ausfall. -/
  | nurUebrige
  deriving DecidableEq, Repr

/-- § 896: Was der zahlende Mitschuldner am Ende selbst trägt (Cent), wenn `n` Mitschuldner zu gleichen Teilen verpflichtet sind (kein anderes
    besonderes Verhältnis) und `ausfaelle` von ihnen unfähig oder unvermögend sind. Ganzzahlig abgerundet. -/
def zahlerTraegt (l : LesartAusfall) (gezahltCent n ausfaelle : Nat) : Nat :=
  match l with
  | .allenLeistungsfaehigen => gezahltCent / (n - ausfaelle)
  | .nurUebrige => gezahltCent / n

/-- **Befund (§ 896 Satz 1):** Ohne Ausfall trägt der Zahlende bei gleichen Teilen seinen Teil `gezahlt / n`, nach beiden Lesarten. -/
theorem ohne_ausfall_gleich (l : LesartAusfall) (g n : Nat) : zahlerTraegt l g n 0 = g / n := by
  cases l <;> simp [zahlerTraegt]

/-- **Befund (Lesarten zu § 896 Satz 2):** Die Lesarten weichen nur ab, wenn jemand ausfällt. -/
theorem lesarten_ausfall_weichen_nur_bei_ausfall (g n k : Nat)
    (h : zahlerTraegt .allenLeistungsfaehigen g n k ≠ zahlerTraegt .nurUebrige g n k) : k ≠ 0 := by
  intro hk
  subst hk
  simp [zahlerTraegt] at h

/-- **Befund (Lesarten zu § 896 Satz 2), Nicht-Leerheit:** Drei Mitschuldner, einer fällt aus, 300 gezahlt: Der Zahlende trägt nach der ersten Lesart 150,
    nach der zweiten 100. -/
theorem lesarten_ausfall_beispiel :
    zahlerTraegt .allenLeistungsfaehigen 300 3 1 = 150 ∧ zahlerTraegt .nurUebrige 300 3 1 = 100 ∧
    zahlerTraegt .allenLeistungsfaehigen 300 3 0 = 100 := by decide

/-- § 896 Satz 1: Was ein leistungsfähiger übriger Mitschuldner dem Zahlenden ersetzen muss: der Rest der Zahlung, geteilt durch die Zahl der
    leistungsfähigen übrigen. `none`, wenn ein anderes besonderes Verhältnis besteht (dann gilt dieses) oder keine übrigen leistungsfähigen
    Mitschuldner da sind. -/
def regressJeUebrigerCent (l : LesartAusfall) (besonderesVerhaeltnis : Bool) (gezahltCent n ausfaelle : Nat) : Option Nat :=
  if besonderesVerhaeltnis || n ≤ ausfaelle + 1 then none
  else some ((gezahltCent - zahlerTraegt l gezahltCent n ausfaelle) / (n - ausfaelle - 1))

/-- **Befund (§ 896 Satz 1):** Bei drei gleich verpflichteten Mitschuldnern ohne Ausfall schuldet jeder der beiden übrigen dem Zahlenden ein Drittel. -/
theorem regress_ohne_ausfall (l : LesartAusfall) :
    regressJeUebrigerCent l false 300 3 0 = some 100 := by
  cases l <;> decide

/-- **Befund (§ 896 Satz 1):** Besteht ein anderes besonderes Verhältnis, bestimmt dieses den Ersatz, nicht § 896: keine Aussage. -/
theorem besonderes_verhaeltnis_keine_aussage (l : LesartAusfall) (g n k : Nat) : regressJeUebrigerCent l true g n k = none := by
  simp [regressJeUebrigerCent]

/-- **Befund (§ 896 Satz 2, Lesarten):** Fällt einer von drei aus, schuldet der verbleibende übrige Mitschuldner nach der ersten Lesart 150, nach der
    zweiten 200. -/
theorem regress_mit_ausfall :
    regressJeUebrigerCent .allenLeistungsfaehigen false 300 3 1 = some 150 ∧ regressJeUebrigerCent .nurUebrige false 300 3 1 = some 200 := by
  decide

/-- **Befund (§ 896 Satz 1, Grenze beidseitig):** Gibt es keinen leistungsfähigen übrigen Mitschuldner mehr (drei Mitschuldner, zwei fallen aus), gibt
    es keinen Ersatz je übrigem; mit einem übrigen (drei Mitschuldner, einer fällt aus) gibt es ihn. -/
theorem regress_grenze (l : LesartAusfall) :
    regressJeUebrigerCent l false 300 3 2 = none ∧ (regressJeUebrigerCent l false 300 3 1).isSome = true := by
  cases l <;> decide

end AustrianLawLean.ABGB.Solidarschuld
