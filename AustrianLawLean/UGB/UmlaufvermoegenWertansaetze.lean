import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wertansätze für das Umlaufvermögen, Wertaufholung und Bewertungsvereinfachung (§§ 206 bis 209 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 206 (`NOR40167598`), § 207 (`NOR40214162`), § 208 (`NOR40167600`), § 209 (`NOR40167601`).

Zitate:
* **§ 206 UGB:**
  * § 206 Abs 1: „Gegenstände des Umlaufvermögens sind mit den Anschaffungs- oder Herstellungskosten, vermindert um Abschreibungen gemäß § 207, anzusetzen.“
  * § 206 Abs 2: „Auf die Feststellung der Anschaffungs- und Herstellungskosten ist § 203 Abs. 2 bis 4 sinngemäß anzuwenden.“
  * § 206 Abs 3 Satz 1: „Führt in Ausnahmefällen das Verbot der Einbeziehung von Kosten der allgemeinen Verwaltung und des Vertriebs (§ 203 Abs. 3 letzter Satz) dazu, dass ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage auch mit zusätzlichen Anhangangaben (§ 222 Abs. 2) nicht vermittelt werden kann, so können bei Aufträgen, deren Ausführung sich über mehr als zwölf Monate erstreckt, angemessene Teile der Verwaltungs- und Vertriebskosten angesetzt werden, falls eine verlässliche Kostenrechnung vorliegt und soweit aus der weiteren Auftragsabwicklung keine Verluste drohen.“
  * § 206 Abs 3 Satz 2: „Die Anwendung dieser Bestimmung ist im Anhang anzugeben und zu begründen und ihr Einfluss auf die Vermögens-, Finanz- und Ertragslage der Gesellschaft darzulegen; gleichzeitig ist der insgesamt über die Herstellungskosten hinaus angesetzte Betrag anzugeben.“
* **§ 207 UGB:**
  * § 207 Satz 1: „Bei Gegenständen des Umlaufvermögens sind Abschreibungen vorzunehmen, um sie mit dem Wert anzusetzen, der sich aus dem niedrigeren Börsenkurs oder Marktpreis am Abschlussstichtag ergibt.“
  * § 207 Satz 2: „Ist ein Börsenkurs oder Marktpreis nicht festzustellen und übersteigen die Anschaffungs- oder Herstellungskosten den beizulegenden Wert, so ist der Vermögensgegenstand auf diesen Wert abzuschreiben.“
* **§ 208 UGB:**
  * § 208 Abs 1: „Wird bei einem Vermögensgegenstand eine Abschreibung gemäß § 204 Abs. 2 oder § 207 vorgenommen und stellt sich in einem späteren Geschäftsjahr heraus, daß die Gründe dafür nicht mehr bestehen, so ist der Betrag dieser Abschreibung im Umfang der Werterhöhung unter Berücksichtigung der Abschreibungen, die inzwischen vorzunehmen gewesen wären, zuzuschreiben.“
  * § 208 Abs 2: „Abs. 1 gilt nicht bei Abschreibungen des Geschäfts(Firmen)werts.“
* **§ 209 UGB:**
  * § 209 Abs 1 Satz 1: „Gegenstände des Sachanlagevermögens sowie Roh-, Hilfs- und Betriebsstoffe können, wenn sie regelmäßig ersetzt werden und ihr Gesamtwert nicht wesentlich ist, mit einem gleichbleibenden Wert angesetzt werden, sofern ihr Bestand voraussichtlich in seiner Größe, seinem Wert und seiner Zusammensetzung nur geringen Veränderungen unterliegt.“
  * § 209 Abs 1 Satz 2: „Jedoch ist mindestens alle fünf Jahre eine Bestandsaufnahme durchzuführen.“
  * § 209 Abs 1 Satz 3: „Ergibt sich dabei eine wesentliche Änderung des mengenmäßigen Bestandes, so ist insoweit der Wert anzupassen.“
  * § 209 Abs 2 Satz 1: „Gleichartige Gegenstände des Finanzanlage- und des Vorratsvermögens, Wertpapiere (Wertrechte) sowie andere gleichartige oder annähernd gleichwertige bewegliche Vermögensgegenstände können jeweils zu einer Gruppe zusammengefaßt und mit dem gewogenen Durchschnittswert angesetzt werden.“
  * § 209 Abs 2 Satz 2: „Soweit es den Grundsätzen ordnungsmäßiger Buchführung entspricht, kann für den Wertansatz gleichartiger Vermögensgegenstände des Vorratsvermögens unterstellt werden, daß die zuerst oder zuletzt angeschafften oder hergestellten Vermögensgegenstände zuerst oder in einer sonstigen bestimmten Folge verbraucht oder veräußert worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 206 (0 Treffer), § 207 (0), § 208 (0), § 209 (0). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm ist im RIS (Justiz) nichts
verzeichnet; **keine Rechtsprechung gefunden** (nicht: es gibt keine).

## Spannungen

* **Wortlautfrage zu § 206 Abs 3 Satz 1:** „so können … angesetzt werden, falls eine verlässliche Kostenrechnung vorliegt und soweit aus der weiteren Auftragsabwicklung keine Verluste drohen“: „soweit“ verlangt eine
  betragsmäßige Begrenzung; das Modell prüft nur, ob Verluste feststehend drohen (Wertung), nicht in welcher Höhe der Ansatz begrenzt ist (nicht modelliert).
* **Wortlautfrage zu § 206 Abs 3 Satz 1 („mehr als zwölf Monate“):** Die Dauer rechnet das Modell vom Beginn der Ausführung (der Beginntag zählt mit); sie ist länger als zwölf Monate, wenn das Ende nach dem Tag vor dem entsprechenden Tag
  des Folgejahres liegt (`RechnungslegungFristen.monateAbBeginn`).
* **Wortlautfrage zu § 207 Satz 1 und 2:** Satz 1 spricht vom Börsenkurs oder Marktpreis „am Abschlussstichtag“ und Satz 2 vom beizulegenden Wert, wenn der Börsenkurs oder Marktpreis „nicht festzustellen“ ist; das Modell
  vergleicht in beiden Fällen mit den Anschaffungs- oder Herstellungskosten (dem bisherigen Ansatz).
* **Wortlautfrage zu § 208 Abs 1:** „im Umfang der Werterhöhung unter Berücksichtigung der Abschreibungen, die inzwischen vorzunehmen gewesen wären“: Das Modell liest es als Obergrenze der fortgeführten Anschaffungs- oder
  Herstellungskosten (**Lesart**, ohne Rechtsprechung); die fortgeführten Kosten liefert der Aufrufer.
* **Wortlautfrage zu § 209 Abs 1 Satz 2:** „mindestens alle fünf Jahre“: Die Bestandsaufnahme ist spätestens an dem Tag fällig, der dem Tag der letzten im fünften Jahr danach entspricht (§ 902 Abs 2 ABGB);
  fällt der Tag auf einen freien Tag, rückt er auf den nächsten Werktag (`RechnungslegungFristen.rechtzeitigBis`, Art 5 EuFrÜb, RS0017550; offen nur am Karfreitag).
* **Wortlautfrage zu § 209 Abs 2 Satz 2:** „in einer sonstigen bestimmten Folge“ nennt weitere Verbrauchsfolgen als FIFO und LIFO; das Modell rechnet nur diese beiden.
* **Redaktionelle Anmerkung zu § 208 Abs 3:** „(Anm.: aufgehoben durch BGBl. I Nr. 22/2015)“ ist keine Norm.

## Befunde

* **Anschaffungs- oder Herstellungskosten abzüglich Abschreibung (`ansatz_umlauf`):** § 206 Abs 1 und 2.
* **Verwaltungs- und Vertriebskosten nur im Ausnahmefall (`vertriebskosten_ausnahme`):** Abs 3, alle fünf Bedingungen; wird angesetzt, sind vier Anhangangaben nötig (`angaben_vertriebskosten`).
* **Strenges Niederstwertprinzip (`umlauf_abschreibungswert`):** § 207: der niedrigere Börsenkurs oder Marktpreis, sonst der niedrigere beizulegende Wert.
* **Wertaufholung (`zuschreibung_folgen`):** § 208 Abs 1 bis höchstens zu den fortgeführten Kosten; beim Firmenwert nie (Abs 2).
* **Festwert (`festwert_bedingungen`, `festwert_bestandsaufnahme_beidseitig`, `festwert_anpassung`):** § 209 Abs 1.
* **Gruppenbewertung und Verbrauchsfolge (`gruppenbewertung_durchschnitt`, `fifo_lifo`):** § 209 Abs 2: gewogener Durchschnitt, FIFO und LIFO ergeben für denselben Bestand verschiedene Werte.

**Annahmen:** Beträge in ganzen Cent. Die Wertungen (Ausnahmefall, Verlustdrohung, Wesentlichkeit, Grundsätze ordnungsmäßiger Buchführung, Gleichartigkeit) sind Eingaben ohne Voreinstellung. Der gewogene Durchschnitt wird mit
Ganzzahldivision (nach unten) gerechnet; der Text nennt keine Rundung.

## Nicht modelliert

* Die betragsmäßige Begrenzung der Verwaltungs- und Vertriebskosten („angemessene Teile“, „soweit“), die weiteren Verbrauchsfolgen und die Einzelheiten der Bestandsaufnahme beim Festwert.

@nicht-modelliert 10001702/p208/abs3: Anmerkung des RIS: „aufgehoben durch BGBl. I Nr. 22/2015“; kein Normtext.

## Mutationstest

`endbestandWert` hat keinen gültigen automatischen Mutanten; Handmutanten (FIFO und LIFO vertauscht, `reverse` weggelassen) bricht `fifo_lifo`. Der Mutant im Anfangswert der Summe in `gewogenerDurchschnitt` wird von `durchschnitt_einzeln` getötet. Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen, sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. Die Monotoniesätze (`…_monoton`, Schnittstelle `Verfeinerbar`) sind Aussagen für alle Eingaben und brechen keinen Mutanten; sie hängen an den getesteten Definitionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 206 bis 209 UGB (Umlaufvermögen, Niederstwert, Wertaufholung, Festwert und Verbrauchsfolge) | `ansatz_umlauf`, `vertriebskosten_ausnahme`, `angaben_vertriebskosten`, `umlauf_abschreibungswert`, `zuschreibung_folgen`, `festwert_bedingungen`

namespace AustrianLawLean.UGB.UmlaufvermoegenWertansaetze

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.RechnungslegungFristen (monateAbBeginn rechtzeitigBis)

/-! ## § 206: Wertansätze für Gegenstände des Umlaufvermögens -/

/-- Abs 1: Der Ansatz: Anschaffungs- oder Herstellungskosten, vermindert um Abschreibungen gemäß § 207. Die Kosten rechnet Abs 2 sinngemäß nach § 203 Abs 2 bis 4
    (`AnlagevermoegenWertansaetze.anschaffungskosten`, `AnlagevermoegenWertansaetze.herstellungskosten`).
    @key 10001702/p206/abs1, 10001702/p206/abs2 -/
def ansatzUmlauf (kosten abschreibung : Nat) : Nat := kosten - abschreibung

/-- Die Tatsachen des Abs 3. -/
structure Auftrag where
  /-- Beginn der Ausführung. -/
  beginn : Datum
  /-- Ende der Ausführung. -/
  ende : Datum
  /-- Ausnahmefall: Das Verbot (§ 203 Abs 3 Satz 5) führt dazu, dass ein möglichst getreues Bild auch mit zusätzlichen Anhangangaben nicht vermittelt werden kann (Wertung). -/
  keinGetreuesBildOhneAnsatz : Wertung
  /-- Eine verlässliche Kostenrechnung liegt vor. -/
  verlaesslicheKostenrechnung : Bool
  /-- Aus der weiteren Auftragsabwicklung drohen Verluste (Wertung). -/
  verlusteDrohen : Wertung
  deriving DecidableEq, Repr

/-- Ob sich die Ausführung über mehr als zwölf Monate erstreckt. -/
def ueberZwoelfMonate (a : Auftrag) : Bool := decide ((monateAbBeginn a.beginn 12).toTag < a.ende.toTag)

/-- Abs 3 Satz 1: Ob angemessene Teile der Verwaltungs- und Vertriebskosten angesetzt werden können (Wahlrecht, `ja`): Auftrag über mehr als zwölf Monate, Ausnahmefall, verlässliche Kostenrechnung, keine drohenden
    Verluste. Fehlt eine Bedingung feststehend, bleibt es beim Verbot des § 203 Abs 3 Satz 5 (`nein`).
    @key 10001702/p206/abs3/satz1 -/
def vertriebskostenAnsetzbar (a : Auftrag) : Wertung :=
  Wertung.und (Wertung.ofBool (ueberZwoelfMonate a)) <|
  Wertung.und a.keinGetreuesBildOhneAnsatz <|
  Wertung.und (Wertung.ofBool a.verlaesslicheKostenrechnung) (Wertung.nicht a.verlusteDrohen)

/-- Die Angaben im Anhang bei Anwendung des Abs 3. -/
inductive Angabe where
  | anwendungAngeben
  | anwendungBegruenden
  | einflussAufLageDarlegen
  | ueberHerstellungskostenHinausAngesetzterBetrag
  deriving DecidableEq, Repr

/-- Abs 3 Satz 2: Die Anwendung ist im Anhang anzugeben und zu begründen, ihr Einfluss darzulegen, und der über die Herstellungskosten hinaus angesetzte Betrag anzugeben.
    @key 10001702/p206/abs3/satz2 -/
def angabenVertriebskosten (angewandt : Bool) : List Angabe :=
  if angewandt then [.anwendungAngeben, .anwendungBegruenden, .einflussAufLageDarlegen, .ueberHerstellungskostenHinausAngesetzterBetrag] else []

/-! ## § 207 und § 208: Abschreibung und Wertaufholung -/

/-- § 207: Der Wert, mit dem ein Gegenstand des Umlaufvermögens anzusetzen ist: der niedrigere Börsenkurs oder Marktpreis am Abschlussstichtag (Satz 1); ist keiner festzustellen,
    der beizulegende Wert, wenn er niedriger ist als die Anschaffungs- oder Herstellungskosten (Satz 2).
    @key 10001702/p207/t1/satz1, 10001702/p207/t1/satz2 -/
def umlaufAbschreibungswert (kosten : Nat) (boerseOderMarkt : Option Nat) (beizulegenderWert : Nat) : Nat :=
  match boerseOderMarkt with
  | some m => min kosten m
  | none => min kosten beizulegenderWert

/-- Die Folge einer Wertaufholung. -/
inductive Zuschreibung where
  /-- Zuzuschreiben ist der Betrag. -/
  | pflicht (betrag : Nat)
  /-- Keine Zuschreibung. -/
  | keine
  /-- Ob die Gründe der Abschreibung nicht mehr bestehen, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 208 Abs 1 und 2: Wird eine Abschreibung nach § 204 Abs 2 oder § 207 vorgenommen und bestehen die Gründe später nicht mehr, ist im Umfang der Werterhöhung zuzuschreiben, höchstens bis zu den fortgeführten Kosten
    (**Lesart**); beim Geschäfts(Firmen)wert nie.
    @key 10001702/p208/abs1, 10001702/p208/abs2 -/
def zuschreibung (buchwert fortgefuehrteKosten beizulegenderWert : Nat) (gruendeBestehenNichtMehr : Wertung) (geschaeftswert : Bool) : Zuschreibung :=
  if geschaeftswert then .keine
  else
    match gruendeBestehenNichtMehr with
    | .ja => .pflicht (min fortgefuehrteKosten beizulegenderWert - buchwert)
    | .nein => .keine
    | .offen => .offen

/-! ## § 209: Bewertungsvereinfachungsverfahren -/

/-- Abs 1 Satz 1: Ob ein Festwert angesetzt werden kann (Wahlrecht, `ja`): Sachanlagen oder Roh-, Hilfs- und Betriebsstoffe, regelmäßig ersetzt, Gesamtwert nicht wesentlich, Bestand nur geringen Veränderungen unterliegend.
    @key 10001702/p209/abs1/satz1 -/
def festwertZulaessig (sachanlageOderStoffe regelmaessigErsetzt : Bool) (gesamtwertNichtWesentlich bestandGeringeVeraenderung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (sachanlageOderStoffe && regelmaessigErsetzt)) (Wertung.und gesamtwertNichtWesentlich bestandGeringeVeraenderung)

/-- Abs 1 Satz 2: Ob die Bestandsaufnahme am `tag` noch rechtzeitig ist: mindestens alle fünf Jahre nach der letzten (Fristende am entsprechenden Tag des fünften Jahres danach).
    @key 10001702/p209/abs1/satz2 -/
def bestandsaufnahmeRechtzeitig (letzte tag : Datum) : Wertung := rechtzeitigBis (letzte.plusJahre 5) tag

/-- Abs 1 Satz 3: Der Festwert nach einer Bestandsaufnahme: bei wesentlicher Änderung des mengenmäßigen Bestandes angepasst (`neu`), sonst bisher; offen und verschieden: nicht bestimmt (`none`).
    @key 10001702/p209/abs1/satz3 -/
def festwertNachBestandsaufnahme (bisher neu : Nat) (wesentlicheAenderung : Wertung) : Option Nat :=
  match wesentlicheAenderung with
  | .ja => some neu
  | .nein => some bisher
  | .offen => if bisher = neu then some bisher else none

/-- Abs 2 Satz 1: Ob Gegenstände zu einer Gruppe zusammengefasst und mit dem gewogenen Durchschnittswert angesetzt werden können: drei Gruppen, `ja` wenn eine feststeht, `nein` nur, wenn keine feststeht.
    (1) gleichartige Gegenstände des Finanzanlage- oder des Vorratsvermögens, (2) Wertpapiere (Wertrechte), (3) andere gleichartige oder annähernd gleichwertige **bewegliche** Vermögensgegenstände;
    „beweglich“ gehört nur zur dritten Gruppe.
    @key 10001702/p209/abs2/satz1 -/
def gruppenbewertungZulaessig (gleichartig gleichwertig : Wertung) (finanzanlageOderVorrat wertpapier beweglich : Bool) : Wertung :=
  Wertung.oder (Wertung.oder (Wertung.und gleichartig (Wertung.ofBool finanzanlageOderVorrat)) (Wertung.ofBool wertpapier))
    (Wertung.und (Wertung.oder gleichartig gleichwertig) (Wertung.ofBool beweglich))

/-- Abs 2 Satz 1: Der gewogene Durchschnittswert je Einheit aus Zugängen (Menge, Preis je Einheit), mit Ganzzahldivision (nach unten). -/
def gewogenerDurchschnitt (zugaenge : List (Nat × Nat)) : Nat :=
  (zugaenge.foldl (fun s z => s + z.1 * z.2) 0) / (zugaenge.foldl (fun s z => s + z.1) 0)

/-- Der Wert der ersten `menge` Einheiten einer Reihenfolge von Zugängen (Menge, Preis je Einheit). -/
def wertErsterEinheiten : List (Nat × Nat) → Nat → Nat
  | [], _ => 0
  | (q, p) :: rest, m => min q m * p + wertErsterEinheiten rest (m - min q m)

/-- Die Verbrauchsfolge. -/
inductive Verbrauchsfolge where
  /-- Die zuerst angeschafften Gegenstände werden zuerst verbraucht. -/
  | fifo
  /-- Die zuletzt angeschafften Gegenstände werden zuerst verbraucht. -/
  | lifo
  deriving DecidableEq, Repr

/-- Abs 2 Satz 2: Der Wert des Endbestands (`menge` Einheiten) bei unterstellter Verbrauchsfolge: bei FIFO stammt der Rest aus den letzten Zugängen, bei LIFO aus den ersten.
    @key 10001702/p209/abs2/satz2 -/
def endbestandWert (folge : Verbrauchsfolge) (zugaenge : List (Nat × Nat)) (menge : Nat) : Nat :=
  match folge with
  | .fifo => wertErsterEinheiten zugaenge.reverse menge
  | .lifo => wertErsterEinheiten zugaenge menge

/-- Abs 2 Satz 2: Ob die Verbrauchsfolge unterstellt werden kann: gleichartige Gegenstände des Vorratsvermögens, soweit es den Grundsätzen ordnungsmäßiger Buchführung entspricht.
    @key 10001702/p209/abs2/satz2 -/
def verbrauchsfolgeZulaessig (gleichartigeVorraete : Bool) (gob : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool gleichartigeVorraete) gob

/-! ## Sätze -/

/-- § 206 Abs 1: Kosten minus Abschreibung. -/
theorem ansatz_umlauf : ansatzUmlauf 1000 300 = 700 ∧ ansatzUmlauf 1000 0 = 1000 ∧ ansatzUmlauf 1000 1000 = 0 ∧ ansatzUmlauf 1000 2000 = 0 := by decide

/-- Ein Auftrag von 1. 3. 2027 bis 1. 3. 2028 dauert mehr als zwölf Monate (zwölf Monate enden am 29. 2. 2028, Schaltjahr); die Fälle um die Grenze: 29. 2. 2028 ist noch zwölf Monate, 2. 3. 2028 mehr. -/
def beispielAuftrag : Auftrag where
  beginn := ⟨2027, 3, 1⟩
  ende := ⟨2028, 3, 1⟩
  keinGetreuesBildOhneAnsatz := .ja
  verlaesslicheKostenrechnung := true
  verlusteDrohen := .nein

/-- Abs 3: Alle Bedingungen erfüllt: Ansatz möglich; jede fehlende macht ihn feststehend unmöglich; die Dauer an der Grenze beidseitig. -/
theorem vertriebskosten_ausnahme :
    vertriebskostenAnsetzbar beispielAuftrag = .ja ∧
    vertriebskostenAnsetzbar { beispielAuftrag with ende := ⟨2028, 2, 29⟩ } = .nein ∧
    vertriebskostenAnsetzbar { beispielAuftrag with ende := ⟨2028, 3, 2⟩ } = .ja ∧
    vertriebskostenAnsetzbar { beispielAuftrag with keinGetreuesBildOhneAnsatz := .nein } = .nein ∧
    vertriebskostenAnsetzbar { beispielAuftrag with verlaesslicheKostenrechnung := false } = .nein ∧
    vertriebskostenAnsetzbar { beispielAuftrag with verlusteDrohen := .ja } = .nein ∧
    vertriebskostenAnsetzbar { beispielAuftrag with verlusteDrohen := .offen } = .offen := by decide +kernel

/-- Abs 3 Satz 2: Bei Anwendung vier Angaben, sonst keine. -/
theorem angaben_vertriebskosten :
    angabenVertriebskosten true = [.anwendungAngeben, .anwendungBegruenden, .einflussAufLageDarlegen, .ueberHerstellungskostenHinausAngesetzterBetrag] ∧
    angabenVertriebskosten false = [] := by decide

/-- § 207: Der niedrigere Wert; ohne Börsenkurs oder Marktpreis der beizulegende Wert, wenn niedriger als die Kosten; ein höherer Kurs oder Wert hebt den Ansatz nicht über die Kosten. -/
theorem umlauf_abschreibungswert :
    umlaufAbschreibungswert 1000 (some 800) 100 = 800 ∧ umlaufAbschreibungswert 1000 (some 1200) 100 = 1000 ∧
    umlaufAbschreibungswert 1000 (some 1000) 100 = 1000 ∧
    umlaufAbschreibungswert 1000 none 700 = 700 ∧ umlaufAbschreibungswert 1000 none 1500 = 1000 ∧ umlaufAbschreibungswert 1000 none 1000 = 1000 := by decide

/-- § 208: Wertaufholung bis höchstens zu den fortgeführten Kosten; Gründe bestehen fort: keine Zuschreibung; Firmenwert nie; offen bleibt offen. -/
theorem zuschreibung_folgen :
    zuschreibung 600 1000 900 .ja false = .pflicht 300 ∧ zuschreibung 600 1000 1500 .ja false = .pflicht 400 ∧
    zuschreibung 600 1000 600 .ja false = .pflicht 0 ∧ zuschreibung 600 1000 900 .nein false = .keine ∧
    zuschreibung 600 1000 900 .ja true = .keine ∧ zuschreibung 600 1000 900 .offen false = .offen ∧
    zuschreibung 600 1000 900 .offen true = .keine := by decide

/-- § 209 Abs 1: Alle vier Bedingungen sind nötig. -/
theorem festwert_bedingungen :
    festwertZulaessig true true .ja .ja = .ja ∧ festwertZulaessig false true .ja .ja = .nein ∧ festwertZulaessig true false .ja .ja = .nein ∧
    festwertZulaessig true true .nein .ja = .nein ∧ festwertZulaessig true true .ja .nein = .nein ∧ festwertZulaessig true true .offen .ja = .offen := by decide

/-- § 209 Abs 1 Satz 2: Letzte Bestandsaufnahme am 15. 6. 2027: spätestens am 15. 6. 2032 die nächste, einen Tag später nicht mehr. Letzte am 29. 2. 2028: das Ende ist der 28. 2. 2033 (Montag), der 1. 3. 2033 ist zu spät. -/
theorem festwert_bestandsaufnahme_beidseitig :
    bestandsaufnahmeRechtzeitig ⟨2027, 6, 15⟩ ⟨2032, 6, 15⟩ = .ja ∧ bestandsaufnahmeRechtzeitig ⟨2027, 6, 15⟩ ⟨2032, 6, 16⟩ = .nein ∧
    bestandsaufnahmeRechtzeitig ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = .ja ∧ bestandsaufnahmeRechtzeitig ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ = .nein := by decide +kernel

/-- § 209 Abs 1 Satz 3: Bei wesentlicher Änderung wird angepasst, sonst bleibt der Festwert; offen und verschieden ist nicht bestimmt. -/
theorem festwert_anpassung :
    festwertNachBestandsaufnahme 1000 1200 .ja = some 1200 ∧ festwertNachBestandsaufnahme 1000 1200 .nein = some 1000 ∧
    festwertNachBestandsaufnahme 1000 1200 .offen = none ∧ festwertNachBestandsaufnahme 1000 1000 .offen = some 1000 := by decide

/-- § 209 Abs 2 Satz 1: Der gewogene Durchschnitt: 10 Stück zu 100 und 30 Stück zu 200 ergeben (1000 + 6000) / 40 = 175. -/
theorem gruppenbewertung_durchschnitt :
    gewogenerDurchschnitt [(10, 100), (30, 200)] = 175 ∧ gewogenerDurchschnitt [(5, 100)] = 100 ∧
    -- Gruppe 1: gleichartige Finanzanlagen oder Vorräte, auch nicht beweglich (etwa Anteile)
    gruppenbewertungZulaessig .ja .nein true false false = .ja ∧ gruppenbewertungZulaessig .nein .nein true false false = .nein ∧
    gruppenbewertungZulaessig .offen .nein true false false = .offen ∧
    -- Gruppe 2: Wertpapiere
    gruppenbewertungZulaessig .nein .nein false true false = .ja ∧
    -- Gruppe 3: gleichartig oder gleichwertig und beweglich; ohne „beweglich“ keine dritte Gruppe
    gruppenbewertungZulaessig .nein .ja false false true = .ja ∧ gruppenbewertungZulaessig .ja .nein false false true = .ja ∧
    gruppenbewertungZulaessig .nein .ja false false false = .nein ∧ gruppenbewertungZulaessig .ja .ja false false false = .nein ∧
    gruppenbewertungZulaessig .nein .nein false false true = .nein ∧ gruppenbewertungZulaessig .nein .offen false false true = .offen := by decide

/-- § 209 Abs 2 Satz 2: Bei 10 Stück zu 100 und 30 Stück zu 200 und einem Endbestand von 15 Stück: FIFO bewertet aus den letzten Zugängen (15 mal 200), LIFO aus den ersten (10 mal 100 und 5 mal 200). -/
theorem fifo_lifo :
    endbestandWert .fifo [(10, 100), (30, 200)] 15 = 3000 ∧ endbestandWert .lifo [(10, 100), (30, 200)] 15 = 2000 ∧
    endbestandWert .fifo [(10, 100), (30, 200)] 40 = 7000 ∧ endbestandWert .lifo [(10, 100), (30, 200)] 40 = 7000 ∧
    endbestandWert .fifo [(10, 100), (30, 200)] 0 = 0 ∧
    verbrauchsfolgeZulaessig true .ja = .ja ∧ verbrauchsfolgeZulaessig false .ja = .nein ∧ verbrauchsfolgeZulaessig true .nein = .nein ∧
    verbrauchsfolgeZulaessig true .offen = .offen := by decide

/-- Der Durchschnitt ohne Mengenrabatt: eine Einheit zu 5 gibt 5 (nicht 6). -/
theorem durchschnitt_einzeln : gewogenerDurchschnitt [(1, 5)] = 5 ∧ gewogenerDurchschnitt [(2, 5), (2, 7)] = 6 := by decide

/-- `Zuschreibung` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Zuschreibung.offen` (Schnittstelle `Verfeinerbar`). -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Zuschreibung := AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Zuschreibung.offen

/-- **Monotonie (§ 208):** Entscheidet man, ob die Gründe der Abschreibung nicht mehr bestehen, verfeinert sich die Zuschreibung. -/
theorem zuschreibung_monoton (b k v : Nat) (g : Bool) : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w => zuschreibung b k v w g) := by
  intro a a' h
  cases a <;> cases a' <;> simp_all [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, AustrianLawLean.Grundlagen.Wertung.Wertung.Verfeinert, zuschreibung] <;> (repeat' split) <;> simp_all

end AustrianLawLean.UGB.UmlaufvermoegenWertansaetze
