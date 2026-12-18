import AustrianLawLean.UGB.BuchfuehrungInventar
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Eröffnungsbilanz und Jahresabschluss: Aufstellung und Inhalt (§§ 193 bis 196a UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 193 (`NOR40069930`), § 194 (`NOR40275556`), § 195 (`NOR40069932`), § 196 (`NOR12021921`), § 196a (`NOR40214160`).

Zitate:
* **§ 193 UGB:**
  * § 193 Abs 1: „Der Unternehmer hat zu Beginn seines Unternehmens eine Eröffnungsbilanz nach den Grundsätzen ordnungsmäßiger Buchführung aufzustellen.“
  * § 193 Abs 2: „Er hat sodann für den Schluß eines jeden Geschäftsjahrs in den ersten neun Monaten des Geschäftsjahrs für das vorangegangene Geschäftsjahr einen Jahresabschluß aufzustellen.“
  * § 193 Abs 3: „Die Dauer des Geschäftsjahrs darf zwölf Monate nicht überschreiten.“
  * § 193 Abs 4: „Der Jahresabschluß besteht aus der Bilanz und der Gewinn- und Verlustrechnung; er ist in Euro und in deutscher Sprache unbeschadet der volksgruppenrechtlichen Bestimmungen in der jeweils geltenden Fassung aufzustellen.“
* **§ 194 UGB:**
  * § 194 Satz 1: „Der Unternehmer hat das Datum der Aufstellung und die aufgestellte Fassung des Jahresabschlusses zu dokumentieren.“
  * § 194 Satz 2: „§ 190 Abs. 4 ist anzuwenden.“
  * § 194 Satz 3: „Mehrere unbeschränkt haftende Gesellschafter sind gemeinsam und einvernehmlich für die Aufstellung und deren Dokumentation verantwortlich.“
* **§ 195 UGB:**
  * § 195 Satz 1: „Der Jahresabschluß hat den Grundsätzen ordnungsmäßiger Buchführung zu entsprechen.“
  * § 195 Satz 2: „Er ist klar und übersichtlich aufzustellen.“
  * § 195 Satz 3: „Er hat dem Unternehmer ein möglichst getreues Bild der Vermögens- und Ertragslage des Unternehmens zu vermitteln.“
* **§ 196 UGB:**
  * § 196 Abs 1: „Der Jahresabschluß hat sämtliche Vermögensgegenstände, Rückstellungen, Verbindlichkeiten, Rechnungsabgrenzungsposten, Aufwendungen und Erträge zu enthalten, soweit gesetzlich nichts anderes bestimmt ist.“
  * § 196 Abs 2: „Posten der Aktivseite dürfen nicht mit Posten der Passivseite, Aufwendungen dürfen nicht mit Erträgen, Grundstücksrechte nicht mit Grundstückslasten verrechnet werden.“
* **§ 196a UGB:**
  * § 196a: „Die Posten des Jahresabschlusses sind unter Berücksichtigung des wirtschaftlichen Gehalts der betreffenden Geschäftsvorfälle oder der betreffenden Vereinbarungen zu bilanzieren und darzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 193 (0 Treffer), § 194 (0), § 195 (0), § 196 (0), § 196a (0). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm ist im RIS (Justiz)
nichts verzeichnet; **keine Rechtsprechung gefunden** (nicht: es gibt keine).

## Spannungen

* **Wortlautfrage zu § 193 Abs 2:** „in den ersten neun Monaten des Geschäftsjahrs für das vorangegangene Geschäftsjahr“: Das Modell rechnet die neun Monate ab dem Beginn des folgenden Geschäftsjahrs
  (der Beginntag zählt mit; Beginn 1. 1. heißt Ende 30. 9.). Ein Fristende auf einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; OGH 1 Ob 55/13i, RS0017550, siehe `Grundlagen.Fristende`);
  das Modell rechnet es mit `RechnungslegungFristen.rechtzeitigBis`, `offen` nur bei einem Ende am Karfreitag.
* **Wortlautfrage zu § 193 Abs 4 und § 195:** Abs 4 nennt Bilanz und Gewinn- und Verlustrechnung; ob ein Anhang (§ 222) zum Jahresabschluss gehört, regelt das Dritte Buch für Kapitalgesellschaften an anderer Stelle (nicht modelliert).
* **Wortlautfrage zu § 195 Satz 3:** „möglichst getreues Bild der Vermögens- und Ertragslage“ ohne die Finanzlage, die § 222 Abs 2 für Kapitalgesellschaften nennt; das Modell folgt dem Wortlaut des § 195.
* **Wortlautfrage zu § 194 Satz 3:** „Mehrere unbeschränkt haftende Gesellschafter“: Bei einem einzigen Vollhafter sagt der Satz nichts; das Modell antwortet `offen` (nicht `nein`).

## Befunde

* **Aufstellungsfrist beidseitig (`aufstellung_frist_beidseitig`, `aufstellung_frist_samstag`):** § 193 Abs 2.
* **Geschäftsjahr höchstens zwölf Monate (`geschaeftsjahr_zwoelf_monate_beidseitig`):** Abs 3; ein kürzeres (Rumpf-)Geschäftsjahr ist nicht ausgeschlossen.
* **Bestandteile und Sprache (`abschluss_abs4`):** Bilanz, Gewinn- und Verlustrechnung, Euro, deutsche Sprache; die Volksgruppensprache ist offen.
* **Dokumentation (`dokumentation_drei_teile`):** Datum, Fassung und Veränderungsverbot nach § 190 Abs 4 (`BuchfuehrungInventar.verstoesstGegenAbs4`).
* **Verrechnungsverbot (`verrechnung_verboten`):** Abs 2 nennt drei Paare; andere Verrechnungen sind nicht geregelt (`offen`).
* **Vollständigkeit mit Ausnahmen (`vollstaendig_mit_ausnahme`):** Abs 1: weggelassene Posten sind nur zulässig, wenn gesetzlich nichts anderes bestimmt ist (kein Posten ohne gesetzliche Ausnahme).

**Annahmen:** Die Grundsätze ordnungsmäßiger Buchführung, „klar und übersichtlich“, „möglichst getreues Bild“ und der „wirtschaftliche Gehalt“ sind Wertungen ohne Voreinstellung. Das Geschäftsjahr beginnt am Beginntag und
der Tag davor ist sein Ende; Zeiten sind ganze Tage.

## Nicht modelliert

* Der Inhalt der Grundsätze ordnungsmäßiger Buchführung; die Aufstellung selbst (nur Frist, Dauer und Bestandteile); die Mitverantwortung mehrerer Gesellschafter in der Sache (Satz 3 wird als Wertung `ja`/`offen` geführt).
* § 193 Abs 4: die „volksgruppenrechtlichen Bestimmungen“ (Verweis, nicht gelesen).

## Mutationstest

`vollstaendig` hat keinen gültigen Mutanten; als Handmutanten gelten `all` zu `any` (der Satz `vollstaendig_mit_ausnahme` mit zwei Posten, einer weggelassen, bricht ihn) und die Umkehr der Bedingung (alle Beispiele brechen). `vollstaendig_mit_ausnahme` brach bisher keinen automatischen Mutanten, weil die Definition keinen hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 193 bis 196a UGB (Pflicht, Aufstellung, Inhalt und Form des Jahresabschlusses) | `aufzustellen_anlaesse`, `aufstellung_frist_beidseitig`, `aufstellung_frist_samstag`, `geschaeftsjahr_zwoelf_monate_beidseitig`, `abschluss_abs4`, `dokumentation_drei_teile`

namespace AustrianLawLean.UGB.Jahresabschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.RechnungslegungFristen (monateAbBeginn rechtzeitigBis)
open AustrianLawLean.UGB.BuchfuehrungInventar (Veraenderung verstoesstGegenAbs4)

/-! ## § 193: Pflicht zur Aufstellung -/

/-- Wann eine Aufstellung verlangt ist. -/
inductive Anlass where
  /-- Zu Beginn des Unternehmens (Abs 1). -/
  | beginnUnternehmen
  /-- Der Schluss eines jeden Geschäftsjahrs (Abs 2). -/
  | schlussGeschaeftsjahr
  /-- Ein anderer Zeitpunkt: nicht geregelt. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Was aufzustellen ist. -/
inductive Aufzustellen where
  | eroeffnungsbilanz
  | jahresabschluss
  /-- § 193 sagt hierzu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Abs 1 und Abs 2: Zu Beginn die Eröffnungsbilanz, zum Schluss jedes Geschäftsjahrs der Jahresabschluss.
    @key 10001702/p193/abs1, 10001702/p193/abs2 -/
def aufzustellen : Anlass → Aufzustellen
  | .beginnUnternehmen => .eroeffnungsbilanz
  | .schlussGeschaeftsjahr => .jahresabschluss
  | .sonstiger => .nichtGeregelt

/-- Abs 2: Ob der Jahresabschluss am `aufstellungstag` rechtzeitig aufgestellt ist: in den ersten neun Monaten des folgenden Geschäftsjahrs, das am `folgeBeginn` beginnt.
    `ja` bis zum letzten Tag der neun Monate, der nach Art 5 EuFrÜb auf den nächsten Werktag rückt, `nein` danach (`offen` nur am Karfreitag).
    @key 10001702/p193/abs2 -/
def aufgestelltRechtzeitig (folgeBeginn aufstellungstag : Datum) : Wertung :=
  rechtzeitigBis (monateAbBeginn folgeBeginn 9) aufstellungstag

/-- Abs 3: Ob die Dauer des Geschäftsjahrs von `beginn` bis `ende` zwölf Monate überschreitet (Verstoß); ein kürzeres Geschäftsjahr verstößt nicht.
    @key 10001702/p193/abs3 -/
def ueberschreitetZwoelfMonate (beginn ende : Datum) : Bool :=
  decide ((monateAbBeginn beginn 12).toTag < ende.toTag)

/-- Die Sprache des Jahresabschlusses. -/
inductive Sprache where
  | deutsch
  /-- Eine Volksgruppensprache: Die volksgruppenrechtlichen Bestimmungen bleiben unberührt; nicht gelesen, daher offen. -/
  | volksgruppensprache
  | andere
  deriving DecidableEq, Repr

/-- Die Währung des Jahresabschlusses. -/
inductive Waehrung where
  | euro
  | andere
  deriving DecidableEq, Repr

/-- Der Jahresabschluss, soweit Abs 4 ihn betrifft. -/
structure Abschluss where
  /-- Er enthält die Bilanz. -/
  bilanz : Bool
  /-- Er enthält die Gewinn- und Verlustrechnung. -/
  gewinnUndVerlustrechnung : Bool
  waehrung : Waehrung
  sprache : Sprache
  deriving DecidableEq, Repr

/-- Abs 4: Der Jahresabschluss besteht aus Bilanz und Gewinn- und Verlustrechnung und ist in Euro und in deutscher Sprache aufzustellen.
    @key 10001702/p193/abs4 -/
def abschlussEntspricht (a : Abschluss) : Wertung :=
  Wertung.und (Wertung.ofBool (a.bilanz && a.gewinnUndVerlustrechnung)) <|
  Wertung.und (Wertung.ofBool (a.waehrung == .euro)) <|
    match a.sprache with
    | .deutsch => .ja
    | .volksgruppensprache => .offen
    | .andere => .nein

/-! ## § 194: Dokumentation der Aufstellung -/

/-- § 194: Die Dokumentation genügt, wenn das Datum der Aufstellung und die aufgestellte Fassung dokumentiert sind und eine Veränderung nicht gegen § 190 Abs 4 verstößt.
    @key 10001702/p194/t1/satz1, 10001702/p194/t1/satz2 -/
def dokumentationGenuegt (datumDokumentiert fassungDokumentiert : Bool) (veraenderung : Veraenderung) : Bool :=
  datumDokumentiert && fassungDokumentiert && !verstoesstGegenAbs4 veraenderung

/-- § 194 Satz 3: Mehrere (mindestens zwei) unbeschränkt haftende Gesellschafter sind gemeinsam und einvernehmlich verantwortlich (`ja`); bei einem einzigen sagt der Satz nichts (`offen`).
    @key 10001702/p194/t1/satz3 -/
def gemeinsamVerantwortlich (anzahlUnbeschraenktHaftende : Nat) : Wertung :=
  if 2 ≤ anzahlUnbeschraenktHaftende then .ja else .offen

/-! ## § 195 bis § 196a: Inhalt des Jahresabschlusses -/

/-- Eine Verrechnung, die § 196 Abs 2 anspricht. -/
inductive Verrechnung where
  | aktivMitPassiv
  | aufwandMitErtrag
  | grundstuecksrechtMitLast
  /-- Jede andere Verrechnung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Abs 2: Ob die Verrechnung verboten ist (`ja`): die drei genannten Paare; für andere Verrechnungen sagt § 196 Abs 2 nichts (`offen`).
    @key 10001702/p196/abs2 -/
def verrechnungVerboten : Verrechnung → Wertung
  | .aktivMitPassiv => .ja
  | .aufwandMitErtrag => .ja
  | .grundstuecksrechtMitLast => .ja
  | .sonstige => .offen

/-- Die Art der Posten des Abs 1. -/
inductive Posten where
  | vermoegensgegenstand
  | rueckstellung
  | verbindlichkeit
  | rechnungsabgrenzungsposten
  | aufwand
  | ertrag
  deriving DecidableEq, Repr

/-- Abs 1: Der Jahresabschluss ist vollständig, wenn jeder weggelassene Posten gesetzlich anders bestimmt ist. Eine Liste der weggelassenen Posten mit dem Vermerk, ob das Gesetz sie ausnimmt.
    @key 10001702/p196/abs1 -/
def vollstaendig (weggelassen : List (Posten × Bool)) : Bool := weggelassen.all (fun p => p.2)

/-- Die Wertungen der §§ 195 und 196a. -/
structure Inhalt where
  /-- § 195 Satz 1: Der Jahresabschluss entspricht den Grundsätzen ordnungsmäßiger Buchführung. -/
  entsprichtGob : Wertung
  /-- § 195 Satz 2: Er ist klar und übersichtlich aufgestellt. -/
  klarUndUebersichtlich : Wertung
  /-- § 195 Satz 3: Er vermittelt ein möglichst getreues Bild der Vermögens- und Ertragslage. -/
  getreuesBild : Wertung
  /-- § 196a: Die Posten sind unter Berücksichtigung des wirtschaftlichen Gehalts bilanziert und dargestellt. -/
  wirtschaftlicherGehalt : Wertung
  deriving DecidableEq, Repr

/-- §§ 195 und 196a: Alle vier Wertungen müssen erfüllt sein; ein feststehender Mangel schlägt offene.
    @key 10001702/p195/t1/satz1, 10001702/p195/t1/satz2, 10001702/p195/t1/satz3, 10001702/p196a/t1 -/
def inhaltGenuegt (i : Inhalt) : Wertung :=
  Wertung.und i.entsprichtGob <| Wertung.und i.klarUndUebersichtlich <| Wertung.und i.getreuesBild i.wirtschaftlicherGehalt

/-! ## Sätze -/

/-- § 193 Abs 1 und 2: Die Anlässe. -/
theorem aufzustellen_anlaesse :
    aufzustellen .beginnUnternehmen = .eroeffnungsbilanz ∧ aufzustellen .schlussGeschaeftsjahr = .jahresabschluss ∧
    aufzustellen .sonstiger = .nichtGeregelt := by decide

/-- § 193 Abs 2 beidseitig: Folgejahr ab 1. 1. 2027 (Freitag), die neun Monate enden am 30. 9. 2027 (Donnerstag); am 30. 9. noch `ja`, am 1. 10. `nein`. -/
theorem aufstellung_frist_beidseitig :
    aufgestelltRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 30⟩ = .ja ∧ aufgestelltRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 10, 1⟩ = .nein ∧
    aufgestelltRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ = .ja := by decide +kernel

/-- § 193 Abs 2 bei einem Fristende auf einem Samstag: Folgejahr ab 1. 1. 2028, Ende am 30. 9. 2028 (Samstag): am Samstag und am Montag 2. 10. `ja`, am Dienstag 3. 10. `nein`. -/
theorem aufstellung_frist_samstag :
    aufgestelltRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 9, 30⟩ = .ja ∧ aufgestelltRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 10, 2⟩ = .ja ∧
    aufgestelltRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 10, 3⟩ = .nein := by decide +kernel

/-- § 193 Abs 3 beidseitig: Beginn 1. 1. 2028: Ende 31. 12. 2028 genügt, 1. 1. 2029 überschreitet; Beginn 1. 3. 2027: 29. 2. 2028 genügt, 1. 3. 2028 überschreitet; ein Rumpfgeschäftsjahr genügt. -/
theorem geschaeftsjahr_zwoelf_monate_beidseitig :
    ueberschreitetZwoelfMonate ⟨2028, 1, 1⟩ ⟨2028, 12, 31⟩ = false ∧ ueberschreitetZwoelfMonate ⟨2028, 1, 1⟩ ⟨2029, 1, 1⟩ = true ∧
    ueberschreitetZwoelfMonate ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = false ∧ ueberschreitetZwoelfMonate ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧
    ueberschreitetZwoelfMonate ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = false := by decide +kernel

/-- § 193 Abs 4: Alle vier Teile müssen stimmen. -/
theorem abschluss_abs4 :
    abschlussEntspricht ⟨true, true, .euro, .deutsch⟩ = .ja ∧ abschlussEntspricht ⟨false, true, .euro, .deutsch⟩ = .nein ∧
    abschlussEntspricht ⟨true, false, .euro, .deutsch⟩ = .nein ∧ abschlussEntspricht ⟨true, true, .andere, .deutsch⟩ = .nein ∧
    abschlussEntspricht ⟨true, true, .euro, .andere⟩ = .nein ∧ abschlussEntspricht ⟨true, true, .euro, .volksgruppensprache⟩ = .offen := by decide

/-- § 194: Datum, Fassung und keine verbotene Veränderung; ein einziger Vollhafter lässt Satz 3 offen, zwei verantworten gemeinsam. -/
theorem dokumentation_drei_teile :
    dokumentationGenuegt true true .keine = true ∧ dokumentationGenuegt false true .keine = false ∧
    dokumentationGenuegt true false .keine = false ∧ dokumentationGenuegt true true .zeitpunktUngewiss = false ∧
    dokumentationGenuegt true true .ursprungUndZeitpunktErkennbar = true ∧
    gemeinsamVerantwortlich 1 = .offen ∧ gemeinsamVerantwortlich 2 = .ja ∧ gemeinsamVerantwortlich 0 = .offen := by decide

/-- § 195 und § 196a: Alle vier Wertungen sind nötig; ein feststehender Mangel schlägt offene. -/
theorem inhalt_vier_wertungen :
    inhaltGenuegt ⟨.ja, .ja, .ja, .ja⟩ = .ja ∧ inhaltGenuegt ⟨.nein, .ja, .ja, .ja⟩ = .nein ∧ inhaltGenuegt ⟨.ja, .nein, .ja, .ja⟩ = .nein ∧
    inhaltGenuegt ⟨.ja, .ja, .nein, .ja⟩ = .nein ∧ inhaltGenuegt ⟨.ja, .ja, .ja, .nein⟩ = .nein ∧ inhaltGenuegt ⟨.ja, .ja, .ja, .offen⟩ = .offen ∧
    inhaltGenuegt ⟨.offen, .nein, .ja, .ja⟩ = .nein := by decide

/-- § 196 Abs 2: Die drei Paare sind verboten, anderes ist nicht geregelt. -/
theorem verrechnung_verboten :
    verrechnungVerboten .aktivMitPassiv = .ja ∧ verrechnungVerboten .aufwandMitErtrag = .ja ∧
    verrechnungVerboten .grundstuecksrechtMitLast = .ja ∧ verrechnungVerboten .sonstige = .offen := by decide

/-- § 196 Abs 1: Ein Posten darf nur weggelassen werden, wenn das Gesetz es bestimmt. -/
theorem vollstaendig_mit_ausnahme :
    vollstaendig [] = true ∧ vollstaendig [(.aufwand, true)] = true ∧ vollstaendig [(.aufwand, false)] = false ∧
    vollstaendig [(.ertrag, true), (.rueckstellung, false)] = false := by decide

end AustrianLawLean.UGB.Jahresabschluss
