import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.UGB.JahresabschlussGliederung

/-!
# Inhalt des Konzernabschlusses, Stichtag, Vollkonsolidierung und Kapitalkonsolidierung (§§ 250 bis 254 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 250 (`NOR40167683`), § 251 (`NOR40275567`), § 252 (`NOR40167685`), § 253 (`NOR40181526`), § 254 (`NOR40181527`).

Zitate:
* **§ 250 UGB:**
  * § 250 Abs 1 Satz 1: „Der Konzernabschluss besteht aus der Konzernbilanz, der Konzern-Gewinn- und Verlustrechnung, dem Konzernanhang, der Konzernkapitalflussrechnung und einer Darstellung der Komponenten des Eigenkapitals und ihrer Entwicklung.“
  * § 250 Abs 1 Satz 2: „Er kann um die Segmentberichterstattung erweitert werden.“
  * § 250 Abs 2 Satz 1: „Der Konzernabschluß hat den Grundsätzen ordnungsmäßiger Buchführung zu entsprechen.“
  * § 250 Abs 2 Satz 2: „Er ist klar und übersichtlich aufzustellen.“
  * § 250 Abs 2 Satz 3: „Er hat ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Konzerns zu vermitteln.“
  * § 250 Abs 2 Satz 4: „Wenn dies aus besonderen Umständen nicht gelingt, sind im Konzernanhang die erforderlichen zusätzlichen Angaben zu machen.“
  * § 250 Abs 3 Satz 1: „Im Konzernabschluß ist die Vermögens-, Finanz- und Ertragslage der einbezogenen Unternehmen so darzustellen, als ob diese Unternehmen insgesamt ein einziges Unternehmen wären.“
  * § 250 Abs 3 Satz 2: „Die auf den vorhergehenden Konzernabschluß angewandten Zusammenfassungs(Konsolidierungs)methoden sind beizubehalten.“
  * § 250 Abs 3 Satz 3: „Ein Abweichen von diesem Grundsatz ist nur bei Vorliegen besonderer Umstände und unter Beachtung der in Abs. 2 dritter Satz umschriebenen Zielsetzung zulässig; im Konzernanhang ist die Abweichung anzugeben, zu begründen und ihr Einfluss auf die Vermögens-, Finanz- und Ertragslage des Konzerns darzulegen.“
* **§ 251 UGB:**
  * § 251 Abs 1: „Auf den Konzernabschluß sind, soweit seine Eigenart keine Abweichung bedingt oder in den folgenden Vorschriften nichts anderes bestimmt ist, § 193 Abs. 3 und 4 zweiter Halbsatz, §§ 194 bis 211, §§ 223 bis 227, § 229 Abs. 1 bis 3, §§ 231 bis 234 und §§ 237 bis 241 über den Jahresabschluß und die für die Rechtsform und den Geschäftszweig der in den Konzernabschluß einbezogenen Unternehmen mit dem Sitz im Geltungsbereich dieses Gesetzes geltenden Vorschriften entsprechend anzuwenden.“
  * § 251 Abs 2: „In der Gliederung der Konzernbilanz dürfen die Vorräte in einem Posten zusammengefasst werden, wenn die Aufgliederung nicht wesentlich ist.“
  * § 251 Abs 3: „Der Konzernanhang und der Anhang des Jahresabschlusses des Mutterunternehmens dürfen zusammengefaßt werden.“
* **§ 252 UGB:**
  * § 252 Abs 1: „Der Konzernabschluß ist auf den Stichtag des Jahresabschlusses des Mutterunternehmens oder auf den hievon abweichenden Stichtag der Jahresabschlüsse der bedeutendsten oder der Mehrzahl der in den Konzernabschluß einbezogenen Unternehmen aufzustellen; die Abweichung vom Abschlußstichtag des Mutterunternehmens ist im Konzernanhang anzugeben und zu begründen.“
  * § 252 Abs 2 Satz 1: „Die Jahresabschlüsse der in den Konzernabschluß einbezogenen Unternehmen sollen auf den Stichtag des Konzernabschlusses aufgestellt werden.“
  * § 252 Abs 2 Satz 2: „Liegt der Abschlußstichtag eines Unternehmens um mehr als drei Monate vor oder nach dem Stichtag des Konzernabschlusses, so ist dieses Unternehmen auf Grund eines auf den Stichtag und den Zeitraum des Konzernabschlusses aufgestellten Zwischenabschlusses in den Konzernabschluß einzubeziehen.“
  * § 252 Abs 3: „Wird bei abweichenden Abschlußstichtagen ein Unternehmen nicht auf der Grundlage eines auf den Stichtag und den Zeitraum des Konzernabschlusses aufgestellten Zwischenabschlusses einbezogen, so sind Vorgänge von besonderer Bedeutung für die Vermögens-, Finanz- und Ertragslage eines in den Konzernabschluß einbezogenen Unternehmens, die zwischen dem Abschlußstichtag dieses Unternehmens und dem Abschlußstichtag des Konzernabschlusses eingetreten sind, in der Konzernbilanz und der Konzern-Gewinn- und Verlustrechnung zu berücksichtigen oder im Konzernanhang anzugeben.“
* **§ 253 UGB:**
  * § 253 Abs 1 Satz 1: „In dem Konzernabschluß ist der Jahresabschluß des Mutterunternehmens mit den Jahresabschlüssen der Tochterunternehmen zusammenzufassen.“
  * § 253 Abs 1 Satz 2: „An die Stelle der dem Mutterunternehmen gehörenden Anteile an den einbezogenen Tochterunternehmen treten die Vermögensgegenstände, Rückstellungen, Verbindlichkeiten und Rechnungsabgrenzungsposten der Tochterunternehmen, soweit sie nach dem Recht des Mutterunternehmens bilanzierbar sind und die Eigenart des Konzernabschlusses keine Abweichungen bedingt oder in den folgenden Vorschriften nichts anderes bestimmt ist.“
  * § 253 Abs 2 Satz 1: „Die Vermögensgegenstände, aktiven latenten Steuern, Rückstellungen, Verbindlichkeiten und Rechnungsabgrenzungsposten sowie die Erträge und Aufwendungen der in den Konzernabschluß einbezogenen Unternehmen sind unabhängig von ihrer Berücksichtigung in den Jahresabschlüssen dieser Unternehmen vollständig aufzunehmen, soweit nach dem Recht des Mutterunternehmens nicht ein Bilanzierungsverbot oder ein Bilanzierungswahlrecht besteht.“
  * § 253 Abs 2 Satz 2: „Nach dem Recht des Mutterunternehmens zulässige Bilanzierungswahlrechte dürfen im Konzernabschluß unabhängig von ihrer Ausübung in den Jahresabschlüssen der in den Konzernabschluß einbezogenen Unternehmen ausgeübt werden.“
* **§ 254 UGB:**
  * § 254 Abs 1 Satz 1: „Der Wertansatz der dem Mutterunternehmen gehörenden Anteile an einem in den Konzernabschluss einbezogenen Tochterunternehmen wird mit dem auf diese Anteile entfallenden Betrag des Eigenkapitals des Tochterunternehmens verrechnet.“
  * § 254 Abs 1 Satz 2: „Das Eigenkapital ist mit dem Betrag anzusetzen, der dem beizulegenden Zeitwert der in den Konzernabschluss aufzunehmenden Vermögensgegenstände, Rückstellungen, Verbindlichkeiten und Rechnungsabgrenzungsposten zu dem für die Verrechnung gemäß Abs. 2 gewählten Zeitpunkt entspricht.“
  * § 254 Abs 1 Satz 3: „Das anteilige Eigenkapital darf nicht mit einem Betrag angesetzt werden, der die Anschaffungskosten des Mutterunternehmens für die Anteile an dem einbezogenen Tochterunternehmen überschreitet.“
  * § 254 Abs 1 Satz 4: „Wenn die Anschaffungskosten den Buchwert des anteiligen Eigenkapitals unterschreiten, so ist der Buchwert anzusetzen.“
  * § 254 Abs 2 Satz 1: „Die Verrechnung gemäß Abs. 1 wird auf der Grundlage der Wertansätze zum Zeitpunkt des Erwerbs der Anteile oder der erstmaligen Einbeziehung des Tochterunternehmens in den Konzernabschluß oder, beim Erwerb der Anteile zu verschiedenen Zeitpunkten, zu dem Zeitpunkt, zu dem das Unternehmen Tochterunternehmen geworden ist, durchgeführt.“
  * § 254 Abs 2 Satz 2: „Der gewählte Zeitpunkt ist im Konzernanhang anzugeben.“
  * § 254 Abs 3 Satz 1: „Ein bei der Verrechnung entstehender Unterschiedsbetrag ist in der Konzernbilanz, wenn er auf der Aktivseite entsteht, als Geschäfts(Firmen)wert und, wenn er auf der Passivseite entsteht, als Unterschiedsbetrag aus der Zusammenfassung von Eigenkapital und Beteiligungen (Kapitalkonsolidierung) auszuweisen.“
  * § 254 Abs 3 Satz 2: „Dieser Posten und wesentliche Änderungen gegenüber dem Vorjahr sind im Anhang zu erläutern.“
  * § 254 Abs 3 Satz 3: „Werden Unterschiedsbeträge der Aktivseite mit solchen der Passivseite verrechnet, so sind die verrechneten Beträge im Anhang anzugeben.“
  * § 254 Abs 4: „Anteile an dem Mutterunternehmen, die diesem oder einem in den Konzernabschluß einbezogenen Tochterunternehmen gehören, sind in der Konzernbilanz als eigene Anteile zu behandeln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 250 bis 254 (je 0 Treffer; 0 Treffer heißt nur, dass unter „UGB §…“ nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine: Es gibt keine Rechtsprechung zu diesen Paragraphen.

## Befunde

* **Verweisung des § 251 Abs 1 als Zahlenmenge (`verwiesen`):** Die verwiesenen Vorschriften sind § 193 Abs 3 und 4 zweiter Halbsatz, §§ 194 bis 211, §§ 223 bis 227, § 229 Abs 1 bis 3, §§ 231 bis 234 und §§ 237 bis 241. Das Modell unterscheidet beim § 193 nur die Absätze 3 und 4 (nicht den zweiten Halbsatz). § 235 und § 236 sind nicht verwiesen; die Ausschüttungssperre des § 235 gilt daher nicht für den Konzernabschluss (Aussage nur über die Verweisung, nicht über andere Rechtsgrundlagen).
* **Das anzusetzende Eigenkapital (§ 254 Abs 1, `anzusetzendesEigenkapital`):** Satz 2 verlangt den beizulegenden Zeitwert, Satz 3 begrenzt ihn durch die Anschaffungskosten der Anteile, Satz 4 setzt den Buchwert an, wenn die Anschaffungskosten den Buchwert unterschreiten. Das Modell liest Satz 4 als Vorrang vor Satz 2 und 3: Liegen die Anschaffungskosten unter dem Buchwert, gilt der Buchwert; sonst der Zeitwert, höchstens die Anschaffungskosten. Liegt der Zeitwert unter dem Buchwert und sind die Anschaffungskosten nicht niedriger, bleibt es beim Zeitwert (Satz 2); Satz 4 sagt dazu nichts. Eine zweite Lesart versteht Satz 4 nur als Anhebung der Obergrenze des Satzes 3 auf den Buchwert (`anzusetzendesEigenkapitalLesart2`): Dann bleibt der Zeitwert auch dann maßgeblich, wenn er unter dem Buchwert liegt. Der Wortlaut „so ist der Buchwert anzusetzen“ spricht für die erste, die Stellung nach der Obergrenze für die zweite Lesart; beide unterscheiden sich nur bei Anschaffungskosten und Zeitwert unter dem Buchwert (`konzern_eigenkapital_lesarten`). Eine Fundstelle (Rechtsprechung, Literatur) für eine der Lesarten habe ich nicht geprüft.
* **Stichtag und Zwischenabschluss (§ 252 Abs 2 Satz 2):** „um mehr als drei Monate vor oder nach dem Stichtag“ rechnet das Modell nach dem Stichtag vorwärts (`Datum.plusMonate`) und vor dem Stichtag mit der Rückrechnung aus `RechnungslegungFristen` (`fruehesterTag`, zwei Lesarten); dazwischen ist das Ergebnis `Regelungslage.offen`. Dass das Rückblickfenster als zurückberechnete Frist mit möglichem vorangehendem Werktag gilt, ist eine Annahme (Analogie zu den Erklärungsfristen; siehe `Grundlagen.Fristende`, Annahme 10, und die Annahmen in `RechnungslegungFristen`).
* **Pflicht und Befugnis als `Regelungslage`:** Wo die Voraussetzung fehlt, sagt die Stelle nichts (`Regelungslage.nichtGeregelt`); nur wo der Text ausdrücklich ausnimmt (§ 251 Abs 1, Eigenart des Konzernabschlusses), steht `Regelungslage.ausgeschlossen`.

**Annahmen:** Beträge in Cent. „Eigenart des Konzernabschlusses“, „wesentlich“, „klar und übersichtlich“, „möglichst getreues Bild“, „besondere Umstände“ und „besondere Bedeutung“ sind Wertungen des Aufrufers. Die Stichtage sind `Datum`.

## Nicht modelliert

* Die Einzelheiten der Zusammenfassung der Jahresabschlüsse (Zwischenergebnisse, Schuldenkonsolidierung): nicht Teil dieser Paragraphen.
* § 251 Abs 1: „die für die Rechtsform und den Geschäftszweig der in den Konzernabschluß einbezogenen Unternehmen mit dem Sitz im Geltungsbereich dieses Gesetzes geltenden Vorschriften“ sind entsprechend anzuwenden, und zwar nur, wenn „in den folgenden Vorschriften nichts anderes bestimmt ist“: Welche Vorschriften das im Einzelfall sind, hängt von Rechtsform und Geschäftszweig ab und liegt außerhalb dieser Paragraphen; die Vorrangklausel gegenüber §§ 252 bis 254 ordnet der Aufrufer zu. `entsprechendAnzuwenden` bildet nur die ausdrücklich genannten Paragraphen ab.
* Der Inhalt der Angaben im Konzernanhang (Begründung, Erläuterung, Darlegung des Einflusses): Das Modell sagt nur, ob und wann sie zu machen sind.

@nicht-modelliert 10001702/p251/abs3: Der Konzernanhang und der Anhang des Jahresabschlusses des Mutterunternehmens dürfen zusammengefasst werden: bedingungslose Befugnis, es gibt keinen Tatbestand zu prüfen.
@nicht-modelliert 10001702/p253/abs2/satz3: Anmerkung zur Aufhebung des Abs. 3 durch BGBl. I Nr. 22/2015: kein geltender Rechtstext, nur ein Vermerk.

## Mutationstest

Überlebende Mutanten, die nur die Argumente von `Wertung.und` vertauschen oder bei einer assoziativen Verknüpfung umstellen (`anforderungenErfuellt`, `einheitlicheDarstellung`), sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ und assoziativ. Die Überlebenden in `pflichtbestandteile` tötet jetzt `konzern_inhalt_bestandteile_ohne_doppelte`, die in `verwiesen` (Grenze 223) und `anzusetzendesEigenkapital` (Vergleich) `konzern_inhalt_grenzen`. `konzern_im_einzelabschluss_unerheblich` ist ein Dokumentationssatz für wirkungslose Parameter (§ 253 Abs 2) und `konzern_inhalt_monoton` eine Aussage für alle Eingaben: beide brechen keinen Mutanten.

Für Definitionen ohne gültigen Werkzeugmutanten wurde je ein Mutant von Hand gebildet und geprüft, dass ein Satz bricht: `zusatzangaben` und `postenErlaeutern` und `vorraeteZusammenfassen` (Wertung verneint beziehungsweise nicht verneint), `abweichenZulaessig` (ohne `nurWenn`), `stichtagVorgabeErfuellt` (ohne den dritten Stichtag), `aufStichtagAufgestellt` (immer `true`), `aufnahmePflicht` (Gebot nicht geregelt), `zeitpunktAnzugeben` (nicht geregelt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 250 bis 254 UGB (Inhalt des Konzernabschlusses, Stichtag, Vollkonsolidierung, Kapitalkonsolidierung) | `konzern_inhalt_bestandteile`, `konzern_inhalt_verweis`, `konzern_inhalt_stichtag`, `konzern_inhalt_vollkonsolidierung`, `konzern_inhalt_kapitalkonsolidierung`, `konzern_eigenkapital_exakt`, `konzern_eigenkapital_lesarten`, `konzern_eigenkapital_lesart2`


namespace AustrianLawLean.UGB.KonzernabschlussInhalt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage wennDann nurWenn)
open AustrianLawLean.UGB.RechnungslegungFristen (fruehesterTag nichtFrueherAls)

/-! ## § 250: Inhalt -/

/-- Die Bestandteile des Konzernabschlusses. -/
inductive Bestandteil where
  | konzernbilanz
  | konzernGuV
  | konzernanhang
  | kapitalflussrechnung
  | eigenkapitalentwicklung
  /-- Satz 2: kann hinzukommen. -/
  | segmentberichterstattung
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1: Der Konzernabschluss besteht aus der Konzernbilanz, der Konzern-Gewinn- und Verlustrechnung, dem Konzernanhang, der Konzernkapitalflussrechnung und einer Darstellung der Komponenten des Eigenkapitals und ihrer Entwicklung.
    @key 10001702/p250/abs1/satz1 -/
def pflichtbestandteile : List Bestandteil := [.konzernbilanz, .konzernGuV, .konzernanhang, .kapitalflussrechnung, .eigenkapitalentwicklung]

/-- Abs 1 Satz 2: Er kann um die Segmentberichterstattung erweitert werden: Die Segmentberichterstattung kommt zu den Pflichtbestandteilen hinzu, wenn sie gewählt wird.
    @key 10001702/p250/abs1/satz2 -/
def bestandteile (mitSegment : Bool) : List Bestandteil := pflichtbestandteile ++ (if mitSegment then [.segmentberichterstattung] else [])

/-- Abs 2 Satz 1 bis 3: Der Konzernabschluss hat den Grundsätzen ordnungsmäßiger Buchführung zu entsprechen, klar und übersichtlich zu sein und ein möglichst getreues Bild zu vermitteln: Wertungen des Aufrufers, alle drei müssen erfüllt sein.
    @key 10001702/p250/abs2/satz1, 10001702/p250/abs2/satz2, 10001702/p250/abs2/satz3 -/
def anforderungenErfuellt (grundsaetze klarUebersichtlich getreuesBild : Wertung) : Wertung := Wertung.und grundsaetze (Wertung.und klarUebersichtlich getreuesBild)

/-- Abs 2 Satz 4: Gelingt das möglichst getreue Bild aus besonderen Umständen nicht, sind im Konzernanhang die erforderlichen zusätzlichen Angaben zu machen.
    @key 10001702/p250/abs2/satz4 -/
def zusatzangaben (bildGelingt : Wertung) : Regelungslage := AustrianLawLean.UGB.JahresabschlussGliederung.zusatzangabenErforderlich bildGelingt

/-- Abs 3 Satz 1 und 2: Die Vermögens-, Finanz- und Ertragslage ist so darzustellen, als ob die einbezogenen Unternehmen ein einziges Unternehmen wären (Einheitstheorie); die Konsolidierungsmethoden des vorhergehenden Konzernabschlusses sind beizubehalten. Das Beibehalten ist eine Wertung des Aufrufers.
    @key 10001702/p250/abs3/satz1, 10001702/p250/abs3/satz2 -/
def einheitlicheDarstellung (einUnternehmenDargestellt methodenBeibehalten : Wertung) : Wertung := Wertung.und einUnternehmenDargestellt methodenBeibehalten

/-- Abs 3 Satz 3: Ein Abweichen vom Grundsatz der Beibehaltung ist nur bei besonderen Umständen zulässig: Fehlen sie, ist es unzulässig (`nein`); liegen sie vor, folgt aus dem Satz allein nichts (`offen`), weil die Zielsetzung des Abs 2 dritter Satz beachtet werden muss.
    @key 10001702/p250/abs3/satz3 -/
def abweichenZulaessig (besondereUmstaende : Wertung) : Wertung := nurWenn besondereUmstaende

/-- Abs 3 Satz 3: Bei einer Abweichung sind im Konzernanhang die Abweichung anzugeben, zu begründen und ihr Einfluss darzulegen.
    @key 10001702/p250/abs3/satz3 -/
inductive Abweichungsangabe where
  | angeben
  | begruenden
  | einflussDarlegen
  deriving DecidableEq, Repr

/-- Abs 3 Satz 3: Die Angaben bei einer Abweichung; ohne Abweichung sagt der Satz nichts. -/
def abweichungsangaben (abgewichen : Bool) : List Abweichungsangabe := if abgewichen then [.angeben, .begruenden, .einflussDarlegen] else []

/-! ## § 251: Anzuwendende Vorschriften -/

/-- Abs 1: Die Vorschriften über den Jahresabschluss, die auf den Konzernabschluss entsprechend anzuwenden sind: § 193 Abs 3 und 4 zweiter Halbsatz, §§ 194 bis 211, §§ 223 bis 227, § 229 Abs 1 bis 3, §§ 231 bis 234 und §§ 237 bis 241. Für `§ 193` stehen die Absätze 3 und 4 (der zweite Halbsatz des Abs 4 ist nicht gesondert geführt).
    @key 10001702/p251/abs1 -/
def verwiesen (paragraph absatz : Nat) : Bool :=
  (paragraph = 193 && (absatz = 3 || absatz = 4)) || (194 ≤ paragraph && paragraph ≤ 211) || (223 ≤ paragraph && paragraph ≤ 227) ||
    (paragraph = 229 && 1 ≤ absatz && absatz ≤ 3) || (231 ≤ paragraph && paragraph ≤ 234) || (237 ≤ paragraph && paragraph ≤ 241)

/-- Abs 1: Die Vorschrift ist entsprechend anzuwenden, wenn sie zu den verwiesenen gehört und die Eigenart des Konzernabschlusses keine Abweichung bedingt; bedingt sie eine, ist die Anwendung ausgeschlossen. Für nicht verwiesene Vorschriften sagt die Stelle nichts. Nicht abgebildet sind die Rechtsform- und Geschäftszweigvorschriften der einbezogenen Unternehmen und der Vorbehalt „in den folgenden Vorschriften nichts anderes bestimmt ist“ (siehe Kopf, Nicht modelliert).
    @key 10001702/p251/abs1 -/
def entsprechendAnzuwenden (paragraph absatz : Nat) (eigenartBedingtAbweichung : Wertung) : Regelungslage :=
  if verwiesen paragraph absatz then (if eigenartBedingtAbweichung = .ja then .ausgeschlossen else wennDann (Wertung.nicht eigenartBedingtAbweichung)) else .nichtGeregelt

/-- Abs 2: In der Gliederung der Konzernbilanz dürfen die Vorräte in einem Posten zusammengefasst werden, wenn die Aufgliederung nicht wesentlich ist (Befugnis).
    @key 10001702/p251/abs2 -/
def vorraeteZusammenfassen (aufgliederungWesentlich : Wertung) : Regelungslage := wennDann (Wertung.nicht aufgliederungWesentlich)

/-! ## § 252: Stichtag -/

/-- Abs 1: Der Konzernabschluss ist auf den Stichtag des Jahresabschlusses des Mutterunternehmens oder auf den davon abweichenden Stichtag der Jahresabschlüsse der bedeutendsten oder der Mehrzahl der einbezogenen Unternehmen aufzustellen: Die Vorgabe ist erfüllt, wenn der Stichtag einer dieser drei ist.
    @key 10001702/p252/abs1 -/
def stichtagVorgabeErfuellt (konzernstichtag mutter bedeutendste mehrzahl : Datum) : Bool :=
  decide (konzernstichtag = mutter ∨ konzernstichtag = bedeutendste ∨ konzernstichtag = mehrzahl)

/-- Abs 1 zweiter Teil: Die Abweichung vom Abschlussstichtag des Mutterunternehmens ist im Konzernanhang anzugeben und zu begründen.
    @key 10001702/p252/abs1 -/
def abweichungAnzugeben (konzernstichtag mutter : Datum) : Regelungslage := if konzernstichtag = mutter then .nichtGeregelt else .besteht

/-- Abs 2 Satz 1: Die Jahresabschlüsse der einbezogenen Unternehmen sollen auf den Stichtag des Konzernabschlusses aufgestellt werden (Sollvorschrift; Wertung des Aufrufers).
    @key 10001702/p252/abs2/satz1 -/
def aufStichtagAufgestellt (abschlussstichtag konzernstichtag : Datum) : Bool := decide (abschlussstichtag = konzernstichtag)

/-- Abs 2 Satz 2: Liegt der Abschlussstichtag eines Unternehmens um mehr als drei Monate vor oder nach dem Stichtag des Konzernabschlusses, ist es aufgrund eines Zwischenabschlusses einzubeziehen. Nach dem Stichtag: mehr als drei Monate später (Fristrechnung `Datum.plusMonate`); davor: die Rückrechnung der Fristrechnung
    (`RechnungslegungFristen.fruehesterTag`, zwei Lesarten): `ja` heißt höchstens drei Monate vor, `nein` mehr, dazwischen `offen`. Innerhalb der drei Monate sagt der Satz nichts (`nichtGeregelt`).
    @key 10001702/p252/abs2/satz2 -/
def zwischenabschlussErforderlich (abschlussstichtag konzernstichtag : Datum) : Regelungslage :=
  if Datum.lt (Datum.plusMonate konzernstichtag 3) abschlussstichtag then .besteht
  else match nichtFrueherAls (fruehesterTag konzernstichtag 3) abschlussstichtag with
    | .ja => .nichtGeregelt
    | .nein => .besteht
    | .offen => .offen

/-- Abs 3: Wird bei abweichenden Stichtagen ein Unternehmen nicht aufgrund eines Zwischenabschlusses einbezogen, sind Vorgänge von besonderer Bedeutung zu berücksichtigen oder im Konzernanhang anzugeben.
    @key 10001702/p252/abs3 -/
def vorgaengeBeruecksichtigen (ohneZwischenabschluss : Bool) (besondereBedeutung : Wertung) : Regelungslage :=
  if ohneZwischenabschluss then wennDann besondereBedeutung else .nichtGeregelt

/-! ## § 253: Vollständigkeitsgebot -/

/-- Abs 1 Satz 1 und 2: Der Jahresabschluss des Mutterunternehmens wird mit den Jahresabschlüssen der Tochterunternehmen zusammengefasst: An die Stelle der Anteile treten die Vermögensgegenstände der Tochterunternehmen. Die Konzernaktiva in Cent: Aktiva des Mutterunternehmens, vermindert um den Wertansatz der Anteile, zuzüglich der Aktiva der Tochterunternehmen.
    @key 10001702/p253/abs1/satz1, 10001702/p253/abs1/satz2 -/
def konzernaktiva (aktivaMutter wertansatzAnteile : Int) (aktivaToechter : List Int) : Int := aktivaMutter - wertansatzAnteile + aktivaToechter.foldl (· + ·) 0

/-- Die Bilanzierung nach dem Recht des Mutterunternehmens. -/
inductive Bilanzierung where
  | gebot
  | verbot
  | wahlrecht
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1: Vermögensgegenstände, Rückstellungen, Verbindlichkeiten, Erträge und Aufwendungen sind unabhängig von ihrer Berücksichtigung im Jahresabschluss des Tochterunternehmens vollständig aufzunehmen, soweit nach dem Recht des Mutterunternehmens nicht ein Bilanzierungsverbot oder ein Bilanzierungswahlrecht besteht:
    Besteht ein Gebot, ist aufzunehmen; bei Verbot oder Wahlrecht regelt der Satz nichts. Die Berücksichtigung im Jahresabschluss des Tochterunternehmens ändert nichts (`konzern_im_einzelabschluss_unerheblich`).
    @key 10001702/p253/abs2/satz1 -/
def aufnahmePflicht (b : Bilanzierung) (_imJahresabschlussBeruecksichtigt : Bool) : Regelungslage :=
  match b with
  | .gebot => .besteht
  | _ => .nichtGeregelt

/-- Abs 2 Satz 2: Nach dem Recht des Mutterunternehmens zulässige Bilanzierungswahlrechte dürfen im Konzernabschluss unabhängig von ihrer Ausübung in den Jahresabschlüssen der Tochterunternehmen ausgeübt werden.
    @key 10001702/p253/abs2/satz2 -/
def wahlrechtAusuebbar (b : Bilanzierung) (_imJahresabschlussAusgeuebt : Bool) : Regelungslage := if b = .wahlrecht then .besteht else .nichtGeregelt

/-! ## § 254: Kapitalkonsolidierung -/

/-- Abs 1 Satz 2 bis 4: Der Betrag des Eigenkapitals des Tochterunternehmens, der mit dem Wertansatz der Anteile verrechnet wird (in Cent): der beizulegende Zeitwert, jedoch höchstens die Anschaffungskosten der Anteile (Satz 3); unterschreiten die Anschaffungskosten den Buchwert des anteiligen Eigenkapitals, ist der Buchwert anzusetzen (Satz 4).
    @key 10001702/p254/abs1/satz2, 10001702/p254/abs1/satz3, 10001702/p254/abs1/satz4 -/
def anzusetzendesEigenkapital (zeitwert anschaffungskosten buchwert : Nat) : Nat := if anschaffungskosten < buchwert then buchwert else min zeitwert anschaffungskosten

/-- Abs 1 Satz 2 bis 4, zweite Lesart: Satz 4 hebt nur die Obergrenze des Satzes 3 auf den Buchwert an („so ist der Buchwert anzusetzen“ als Obergrenze); der Zeitwert bleibt maßgeblich, auch wenn er unter dem Buchwert liegt.
    Beide Lesarten unterscheiden sich nur, wenn Anschaffungskosten und Zeitwert unter dem Buchwert liegen (`konzern_eigenkapital_lesarten`).
    @key 10001702/p254/abs1/satz2, 10001702/p254/abs1/satz3, 10001702/p254/abs1/satz4 -/
def anzusetzendesEigenkapitalLesart2 (zeitwert anschaffungskosten buchwert : Nat) : Nat := min zeitwert (max anschaffungskosten buchwert)

/-- Abs 1 Satz 1 und Abs 3 Satz 1: Der Unterschiedsbetrag aus der Verrechnung: Wertansatz der Anteile minus anzusetzendes Eigenkapital; ein positiver Betrag steht auf der Aktivseite (Geschäftswert), ein negativer auf der Passivseite (Unterschiedsbetrag aus der Kapitalkonsolidierung).
    @key 10001702/p254/abs1/satz1, 10001702/p254/abs3/satz1 -/
def unterschiedsbetrag (wertansatzAnteile : Nat) (eigenkapital : Nat) : Int := (wertansatzAnteile : Int) - eigenkapital

/-- Der Posten, in dem der Unterschiedsbetrag auszuweisen ist. -/
inductive Unterschiedsposten where
  | geschaeftswert
  | passiverUnterschiedsbetrag
  | keiner
  deriving DecidableEq, Repr

/-- Abs 3 Satz 1: Entsteht der Unterschiedsbetrag auf der Aktivseite, ist er als Geschäfts(Firmen)wert auszuweisen; entsteht er auf der Passivseite, als Unterschiedsbetrag aus der Zusammenfassung von Eigenkapital und Beteiligungen.
    @key 10001702/p254/abs3/satz1 -/
def posten (unterschied : Int) : Unterschiedsposten :=
  if 0 < unterschied then .geschaeftswert else if unterschied < 0 then .passiverUnterschiedsbetrag else .keiner

/-- Abs 3 Satz 3: Werden Unterschiedsbeträge der Aktivseite mit solchen der Passivseite verrechnet, ist der verrechnete Betrag im Anhang anzugeben: der kleinere der beiden.
    @key 10001702/p254/abs3/satz3 -/
def verrechneterBetrag (aktiv passiv : Nat) : Nat := min aktiv passiv

/-- Abs 3 Satz 2: Dieser Posten und wesentliche Änderungen gegenüber dem Vorjahr sind im Anhang zu erläutern.
    @key 10001702/p254/abs3/satz2 -/
def postenErlaeutern (wesentlicheAenderung : Wertung) : Regelungslage := wennDann wesentlicheAenderung

/-- Der Zeitpunkt der Verrechnung nach Abs 2. -/
inductive Zeitpunkt where
  | erwerb
  | ersteinbeziehung
  | tochterGeworden
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1: Die Verrechnung wird auf der Grundlage der Wertansätze zum Zeitpunkt des Erwerbs der Anteile oder der erstmaligen Einbeziehung oder, beim Erwerb zu verschiedenen Zeitpunkten, zu dem Zeitpunkt, zu dem das Unternehmen Tochterunternehmen geworden ist, durchgeführt.
    @key 10001702/p254/abs2/satz1 -/
def zeitpunktZulaessig (stufenweiserErwerb : Bool) (z : Zeitpunkt) : Bool :=
  if stufenweiserErwerb then decide (z = .tochterGeworden) else decide (z = .erwerb ∨ z = .ersteinbeziehung)

/-- Abs 2 Satz 2: Der gewählte Zeitpunkt ist im Konzernanhang anzugeben.
    @key 10001702/p254/abs2/satz2 -/
def zeitpunktAnzugeben : Regelungslage := .besteht

/-- Abs 4: Anteile an dem Mutterunternehmen, die diesem oder einem einbezogenen Tochterunternehmen gehören, sind in der Konzernbilanz als eigene Anteile zu behandeln.
    @key 10001702/p254/abs4 -/
def alsEigeneAnteile (gehoertMutterOderEinbezogenemTochterunternehmen : Bool) : Regelungslage := if gehoertMutterOderEinbezogenemTochterunternehmen then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- § 250 Abs 1: Fünf Pflichtbestandteile; die Segmentberichterstattung kommt hinzu, wenn gewählt, ändert aber nichts an den Pflichtbestandteilen. -/
theorem konzern_inhalt_bestandteile :
    pflichtbestandteile.length = 5 ∧ bestandteile false = pflichtbestandteile ∧ bestandteile true = pflichtbestandteile ++ [.segmentberichterstattung] ∧
    (bestandteile true).length = 6 ∧ .segmentberichterstattung ∉ pflichtbestandteile := by decide

/-- § 250 Abs 2 und 3: Wertungen, Zusatzangaben, Abweichung. -/
theorem konzern_inhalt_darstellung :
    anforderungenErfuellt .ja .ja .ja = .ja ∧ anforderungenErfuellt .ja .nein .ja = .nein ∧ anforderungenErfuellt .ja .offen .ja = .offen ∧
    zusatzangaben .nein = .besteht ∧ zusatzangaben .ja = .nichtGeregelt ∧ zusatzangaben .offen = .offen ∧
    einheitlicheDarstellung .ja .ja = .ja ∧ einheitlicheDarstellung .ja .nein = .nein ∧
    abweichenZulaessig .nein = .nein ∧ abweichenZulaessig .ja = .offen ∧ abweichenZulaessig .offen = .offen ∧
    abweichungsangaben true = [.angeben, .begruenden, .einflussDarlegen] ∧ abweichungsangaben false = [] := by decide

/-- § 251 Abs 1: Die verwiesenen Vorschriften beidseitig an den Rändern: § 193 nur Abs 3 und 4, § 194 bis 211, 223 bis 227, § 229 nur Abs 1 bis 3, 231 bis 234 und 237 bis 241; nicht dabei: § 212, § 228, § 230, § 235, § 236 und § 242 (und § 229 Abs 4). -/
theorem konzern_inhalt_verweis :
    verwiesen 193 3 = true ∧ verwiesen 193 4 = true ∧ verwiesen 193 2 = false ∧ verwiesen 193 5 = false ∧ verwiesen 194 1 = true ∧ verwiesen 211 1 = true ∧ verwiesen 212 1 = false ∧
    verwiesen 223 1 = true ∧ verwiesen 227 1 = true ∧ verwiesen 228 1 = false ∧ verwiesen 229 1 = true ∧ verwiesen 229 3 = true ∧ verwiesen 229 4 = false ∧ verwiesen 229 0 = false ∧
    verwiesen 230 1 = false ∧ verwiesen 231 1 = true ∧ verwiesen 234 1 = true ∧ verwiesen 235 1 = false ∧ verwiesen 236 1 = false ∧ verwiesen 237 1 = true ∧ verwiesen 241 1 = true ∧
    verwiesen 242 1 = false ∧ verwiesen 192 1 = false ∧
    entsprechendAnzuwenden 224 1 .nein = .besteht ∧ entsprechendAnzuwenden 224 1 .ja = .ausgeschlossen ∧ entsprechendAnzuwenden 224 1 .offen = .offen ∧
    entsprechendAnzuwenden 235 1 .nein = .nichtGeregelt ∧
    vorraeteZusammenfassen .nein = .besteht ∧ vorraeteZusammenfassen .ja = .nichtGeregelt ∧ vorraeteZusammenfassen .offen = .offen := by decide

/-- § 252 Abs 1 und 2: Stichtag: Mutter oder bedeutendste oder Mehrzahl; Zwischenabschluss bei mehr als drei Monaten nach dem Stichtag (31. 3. 2027 ist es nicht, der 1. 4. 2027 schon). Der Stichtag des Konzerns 31. 12. 2026; Rückrechnung: Unternehmen mit Stichtag 30. 9. 2026 (genau drei Monate davor) und 29. 9. 2026 (mehr als drei Monate davor). -/
theorem konzern_inhalt_stichtag :
    stichtagVorgabeErfuellt ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 6, 30⟩ ⟨2026, 3, 31⟩ = true ∧ stichtagVorgabeErfuellt ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ ⟨2026, 6, 30⟩ ⟨2026, 3, 31⟩ = true ∧
    stichtagVorgabeErfuellt ⟨2026, 3, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 6, 30⟩ ⟨2026, 3, 31⟩ = true ∧ stichtagVorgabeErfuellt ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ ⟨2026, 6, 30⟩ ⟨2026, 3, 31⟩ = false ∧
    abweichungAnzugeben ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .besteht ∧ abweichungAnzugeben ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .nichtGeregelt ∧
    aufStichtagAufgestellt ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = true ∧ aufStichtagAufgestellt ⟨2026, 11, 30⟩ ⟨2026, 12, 31⟩ = false ∧
    zwischenabschlussErforderlich ⟨2027, 3, 31⟩ ⟨2026, 12, 31⟩ = .nichtGeregelt ∧ zwischenabschlussErforderlich ⟨2027, 4, 1⟩ ⟨2026, 12, 31⟩ = .besteht ∧
    zwischenabschlussErforderlich ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .nichtGeregelt ∧ zwischenabschlussErforderlich ⟨2026, 10, 31⟩ ⟨2026, 12, 31⟩ = .nichtGeregelt ∧
    zwischenabschlussErforderlich ⟨2026, 9, 29⟩ ⟨2026, 12, 31⟩ = .besteht ∧
    vorgaengeBeruecksichtigen true .ja = .besteht ∧ vorgaengeBeruecksichtigen true .nein = .nichtGeregelt ∧ vorgaengeBeruecksichtigen false .ja = .nichtGeregelt ∧
    vorgaengeBeruecksichtigen true .offen = .offen := by decide +kernel

/-- § 253: Konzernaktiva; Aufnahme nach dem Recht des Mutterunternehmens; das Wahlrecht unabhängig vom Einzelabschluss. -/
theorem konzern_inhalt_vollkonsolidierung :
    konzernaktiva 1000 300 [200, 150] = 1050 ∧ konzernaktiva 1000 300 [] = 700 ∧ konzernaktiva 0 0 [] = 0 ∧
    aufnahmePflicht .gebot false = .besteht ∧ aufnahmePflicht .verbot false = .nichtGeregelt ∧ aufnahmePflicht .wahlrecht true = .nichtGeregelt ∧
    wahlrechtAusuebbar .wahlrecht false = .besteht ∧ wahlrechtAusuebbar .wahlrecht true = .besteht ∧ wahlrechtAusuebbar .verbot true = .nichtGeregelt ∧
    wahlrechtAusuebbar .gebot true = .nichtGeregelt := by decide

/-- § 253 Abs 2: Ob das Tochterunternehmen im eigenen Jahresabschluss bilanziert hat, ändert die Aufnahme und das Wahlrecht nicht. -/
theorem konzern_im_einzelabschluss_unerheblich (b : Bilanzierung) (x y : Bool) :
    aufnahmePflicht b x = aufnahmePflicht b y ∧ wahlrechtAusuebbar b x = wahlrechtAusuebbar b y := ⟨rfl, rfl⟩

/-- § 254 Abs 1: Das anzusetzende Eigenkapital beidseitig: Zeitwert 120, Anschaffungskosten 100, Buchwert 80: Zeitwert höher als Anschaffungskosten, also 100; Zeitwert 90: 90; Anschaffungskosten 70 unter Buchwert 80: Buchwert 80; Zeitwert unter Buchwert bei Anschaffungskosten 100: Zeitwert 70; gleich dem Buchwert 80. -/
theorem konzern_inhalt_kapitalkonsolidierung :
    anzusetzendesEigenkapital 120 100 80 = 100 ∧ anzusetzendesEigenkapital 90 100 80 = 90 ∧ anzusetzendesEigenkapital 120 70 80 = 80 ∧ anzusetzendesEigenkapital 70 100 80 = 70 ∧
    anzusetzendesEigenkapital 90 80 80 = 80 ∧ anzusetzendesEigenkapital 0 0 0 = 0 ∧
    unterschiedsbetrag 100 90 = 10 ∧ unterschiedsbetrag 80 100 = -20 ∧ unterschiedsbetrag 100 100 = 0 ∧
    posten 10 = .geschaeftswert ∧ posten (-20) = .passiverUnterschiedsbetrag ∧ posten 0 = .keiner ∧
    verrechneterBetrag 30 20 = 20 ∧ verrechneterBetrag 20 30 = 20 ∧ verrechneterBetrag 0 5 = 0 ∧
    postenErlaeutern .ja = .besteht ∧ postenErlaeutern .nein = .nichtGeregelt ∧ postenErlaeutern .offen = .offen ∧
    zeitpunktZulaessig false .erwerb = true ∧ zeitpunktZulaessig false .ersteinbeziehung = true ∧ zeitpunktZulaessig false .tochterGeworden = false ∧
    zeitpunktZulaessig true .tochterGeworden = true ∧ zeitpunktZulaessig true .erwerb = false ∧ zeitpunktZulaessig true .ersteinbeziehung = false ∧
    zeitpunktAnzugeben = .besteht ∧ alsEigeneAnteile true = .besteht ∧ alsEigeneAnteile false = .nichtGeregelt := by decide

/-- § 254 Abs 1 Satz 3 und 4, erste Lesart, exakt: Liegen die Anschaffungskosten unter dem Buchwert, gilt der Buchwert; sonst der Zeitwert, höchstens die Anschaffungskosten. -/
theorem konzern_eigenkapital_exakt (z a b : Nat) :
    (a < b → anzusetzendesEigenkapital z a b = b) ∧ (b ≤ a → anzusetzendesEigenkapital z a b = min z a) := by
  unfold anzusetzendesEigenkapital
  constructor <;> intro h <;> simp [h] <;> omega

/-- § 254 Abs 1, beide Lesarten: Sie unterscheiden sich genau dann, wenn Anschaffungskosten und Zeitwert unter dem Buchwert liegen; dann ergibt die erste den Buchwert, die zweite den Zeitwert. -/
theorem konzern_eigenkapital_lesarten (z a b : Nat) :
    anzusetzendesEigenkapital z a b ≠ anzusetzendesEigenkapitalLesart2 z a b ↔ a < b ∧ z < b := by
  unfold anzusetzendesEigenkapital anzusetzendesEigenkapitalLesart2
  split <;> omega

/-- § 254 Abs 1, zweite Lesart an Beispielen: Zeitwert 70, Anschaffungskosten 79, Buchwert 80 ergibt 70 (erste Lesart 80); Zeitwert 90 ergibt 80; Anschaffungskosten gleich Buchwert: Zeitwert 70 ergibt 70. -/
theorem konzern_eigenkapital_lesart2 :
    anzusetzendesEigenkapitalLesart2 70 79 80 = 70 ∧ anzusetzendesEigenkapitalLesart2 90 79 80 = 80 ∧ anzusetzendesEigenkapitalLesart2 70 80 80 = 70 ∧
    anzusetzendesEigenkapitalLesart2 100 90 80 = 90 := by decide

/-- § 254 Abs 3: Aktiv- und Passivposten schließen einander aus: Ein Unterschiedsbetrag ist höchstens einem der Posten zuzuordnen; liegt er auf der Aktivseite, ist er positiv. -/
theorem konzern_posten_ausschluss (u : Int) :
    (posten u = .geschaeftswert ↔ 0 < u) ∧ (posten u = .passiverUnterschiedsbetrag ↔ u < 0) := by
  unfold posten
  by_cases h1 : 0 < u <;> by_cases h2 : u < 0 <;> simp [h1, h2] <;> omega

/-- Die Ergebnisse, die von einer Wertung abhängen, sind monoton. -/
theorem konzern_inhalt_monoton :
    Monoton zusatzangaben ∧ Monoton abweichenZulaessig ∧ Monoton vorraeteZusammenfassen ∧ Monoton postenErlaeutern ∧ Monoton (vorgaengeBeruecksichtigen true) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> intro a a' h <;> rcases (h : Wertung.Verfeinert a a') with h | h <;> subst h <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- § 251 Abs 1: Die untere Grenze „§§ 223 bis 227“ beidseitig, und § 254 Abs 1: Sind die Anschaffungskosten dem Buchwert gleich und liegt der Zeitwert darunter, gilt der Zeitwert (Satz 2), nicht der Buchwert. -/
theorem konzern_inhalt_grenzen :
    verwiesen 222 1 = false ∧ verwiesen 223 1 = true ∧ verwiesen 210 1 = true ∧ verwiesen 193 3 = true ∧
    anzusetzendesEigenkapital 70 80 80 = 70 ∧ anzusetzendesEigenkapital 90 80 80 = 80 ∧ anzusetzendesEigenkapital 70 79 80 = 80 := by decide

/-- Die Liste der Pflichtbestandteile enthält jedes Element genau einmal. -/
theorem konzern_inhalt_bestandteile_ohne_doppelte : pflichtbestandteile.Nodup := by decide

end AustrianLawLean.UGB.KonzernabschlussInhalt
