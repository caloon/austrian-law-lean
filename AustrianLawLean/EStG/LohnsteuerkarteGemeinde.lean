import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Lohnsteuerkarte: Zuständigkeit der Gemeinde, Ausschreibung und Ersatz (§§ 49 bis 56, 60 und 61 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 49 (`NOR12051431`), § 50 (`NOR12051432`), § 51 (`NOR12049943`), § 52 (`NOR12049945`), § 53 (`NOR12051433`), § 54 (`NOR12049949`), § 55 (`NOR12049951`), § 56 (`NOR12049953`), § 60 (`NOR12049960`), § 61 (`NOR12049961`).

Dieses Modul bildet das Verfahren der Lohnsteuerkarte ab, wie es die Dokumente des RIS beschreiben:
Welche Gemeinde die Karte ausstellt (§ 49), Kennzeichnung (§ 50), Aushändigung bis 10. Dezember (§ 51), Antrag
des Arbeitnehmers (§ 52), nachträgliche Ausschreibung und Verzeichnis (§ 53), zweite und weitere Karten mit
Hinzurechnungsbeträgen in Schilling (§ 54), Ersatz (§ 55), Verbot privater Änderungen (§ 56), Vermerk in der
Haushaltsliste (§ 60) und Anweisungen des Finanzamtes (§ 61). Die Absetzbeträge der Karte (§§ 57 bis 59) stehen in
`LohnsteuerkarteAbsetzbetraege`; die Bestimmungen §§ 62 bis 67 stehen in den Modulen zum Steuerabzug
(`LohnsteuerAbzugsposten`, `Freibetragsbescheid`, `Lohnsteuertarif`, `SonstigeBezuegeSteuersaetze`). Die Pakete 1 und 2 zu den
§§ 0 bis 48 (darunter § 48 Abs 3) liegen in anderen Worktrees und werden hier nur im Text genannt.

**Geltungszeitraum.** § 127 Abs 1 EStG 1988 (`NOR12053111`, im RIS-Text gelesen) sagt: „Die §§ 48 bis 61, 65 und 71 bis 75 sind für Lohnzahlungszeiträume, die nach dem 31. Dezember 1993 enden, nicht mehr anzuwenden.“
Den Beginn regelt § 125 Z 2 (`NOR12050056`): „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden,“.
Maßgeblich ist also das Ende des Lohnzahlungszeitraums, nicht das Veranlagungsjahr. Die RIS-Dokumente tragen dazu die Hinweise „Ende des Bezugszeitraums: bis
31.12.1993“ (§§ 49 bis 56, 60, 61); bei § 50, § 53 Abs 2 und § 49 Abs 4 steht „Bezugszeitraum: ab 1.1.1993
(Veranlagungsjahr 1993)“, bei den übrigen „ab 1.1.1989 (§ 125)“. `anwendbar` ist ein eigenes Prädikat über das Jahr, in dem der Lohnzahlungszeitraum endet; es sagt „nicht
anwendbar“ und nichts über die Rechtsfolge. **Die Rechenregeln dieses Moduls prüfen `anwendbar` nicht:** Sie beschreiben das Recht des Zeitraums 1989 bis 1993 (Beträge in Schilling) und tragen keinen Zeitbezug im Typ;
nur `Freibetragsbescheid.paragraph65Anwendbar` ruft das Prädikat auf. Wer die Regeln für spätere Zeiträume ausrechnet, muss `anwendbar` selbst vorschalten.

Zitate:
* **§ 49 EStG 1988:**
  * § 49 Abs 1: „Die Lohnsteuerkarten sind unentgeltlich von jener Gemeinde auszustellen, in deren Bereich der Arbeitnehmer - ausgenommen Arbeitnehmer, die unter § 48 Abs. 3 fallen - im Zeitpunkt der Personenstandsaufnahme einen Wohnsitz oder seinen gewöhnlichen Aufenthalt hat.“
  * § 49 Abs 2 Satz 1: „Die Gemeinde hat ferner auf Antrag Lohnsteuerkarten auszuschreiben“
  * § 49 Abs 2 Z 1: „für Arbeitnehmer, die in der betreffenden Gemeinde durch die Personenstandsaufnahme zu erfassen waren, ohne Rücksicht darauf, ob sie tatsächlich erfaßt worden sind,“
  * § 49 Abs 2 Z 2: „für alle Arbeitnehmer, die in der Gemeinde einen Wohnsitz oder ihren gewöhnlichen Aufenthalt haben, es sei denn, daß nach Z 1 eine andere Gemeinde zuständig ist.“
  * § 49 Abs 3 Satz 1: „Wenn Arbeitnehmer einen mehrfachen Wohnsitz haben, ist“
  * § 49 Abs 3 Z 1: „bei verheirateten Arbeitnehmern eine Lohnsteuerkarte von der Gemeinde auszuschreiben, in der sich ihr Familienhaushalt befindet,“
  * § 49 Abs 3 Z 2: „bei unverheirateten Arbeitnehmern eine Lohnsteuerkarte von der Gemeinde auszuschreiben, von der aus sie ihrer Beschäftigung nachgehen.“
  * § 49 Abs 4: „Die Gemeinde hat entsprechend dem Vordruck der Lohnsteuerkarte den Alleinverdienerabsetzbetrag oder den Alleinerzieherabsetzbetrag (§ 57 Abs. 2) nach Maßgabe der Vorschriften des § 57 auf der Ersten Lohnsteuerkarte zu bescheinigen.“
* **§ 50 EStG 1988:**
  * § 50 Satz 1: „Die Lohnsteuerkarten sind von der Gemeinde fortlaufend mit Nummern zu versehen.“
  * § 50 Satz 2: „In den Haushaltslisten (§ 118 der Bundesabgabenordnung) sind“
  * § 50 Strich 1: „die laufende Nummer,“
  * § 50 Strich 2: „der Vermerk … StK … (Steuerkarte),“
  * § 50 Strich 3: „der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag sowie“
  * § 50 Strich 4: „das Jahr (die Jahre), für das (die) die Lohnsteuerkarte gilt, einzutragen.“
* **§ 51 EStG 1988:**
  * § 51 Abs 1: „Die Ausschreibung der Lohnsteuerkarten ist so durchzuführen, daß sich die Lohnsteuerkarten am 10. Dezember im Besitz der Arbeitnehmer befinden.“
  * § 51 Abs 2 Satz 1: „Die Gemeinde hat die Lohnsteuerkarten sofort nach der Ausschreibung durch ihr Außendienstpersonal oder durch die Post den Arbeitnehmern auszuhändigen.“
  * § 51 Abs 2 Satz 2: „Ist die Aushändigung der Lohnsteuerkarten beendet, so ist dies mit der Aufforderung, die Ausschreibung fehlender Lohnsteuerkarten zu beantragen (§ 52), öffentlich bekanntzumachen.“
* **§ 52 EStG 1988:**
  * § 52 Satz 1: „Der Arbeitnehmer hat bei der nach § 49 zuständigen Gemeinde die Ausschreibung einer Lohnsteuerkarte zu beantragen:“
  * § 52 Z 1: „Vor Beginn des Kalenderjahres, wenn ihm die Lohnsteuerkarte nicht gemäß § 51 Abs. 2 zugeht.“
  * § 52 Z 2: „Vor der erstmaligen Auszahlung von Arbeitslohn im Sinne des § 25, wenn die Lohnsteuerkarte nicht schon gemäß Z 1 ausgeschrieben worden ist.“
* **§ 53 EStG 1988:**
  * § 53 Abs 1: „Die Gemeinde hat über ausgeschriebene Lohnsteuerkarten, nachdem sie die für das Finanzamt bestimmte Ausfertigung der Haushaltslisten an dieses abgeliefert hat, die durch § 50 zweiter Satz vorgeschriebenen Vormerkungen in der bei ihr verbliebenen Ausfertigung der Haushaltsliste vorzunehmen.“
  * § 53 Abs 2 Satz 1: „Hat die Gemeinde auf der Ersten Lohnsteuerkarte des Arbeitnehmers den Alleinverdienerabsetzbetrag (§ 57 Abs. 2 Z 1) eingetragen, dann ist dieser gleichzeitig mit der Ausschreibung einer Lohnsteuerkarte nach Maßgabe des § 59 Abs. 1 zu streichen.“
  * § 53 Abs 2 Satz 2: „Die Gemeinde ist verpflichtet, dem Wohnsitzfinanzamt jährlich bis 31. Jänner ein Verzeichnis über jene Arbeitnehmer zu übersenden, auf deren Lohnsteuerkarte im abgelaufenen Kalenderjahr der Alleinverdienerabsetzbetrag zu streichen war.“
  * § 53 Abs 2 Satz 3: „Das Verzeichnis muß folgende Angaben enthalten:“
  * § 53 Abs 2 Strich 1: „Laufende Nummer der Lohnsteuerkarte“
  * § 53 Abs 2 Strich 2: „Versicherungsnummer gemäß § 31 ASVG“
  * § 53 Abs 2 Strich 3: „Name und Adresse des Arbeitnehmers.“
  * § 53 Abs 2 Schlussteil Satz 1: „Die Übermittlung eines Verzeichnisses kann entfallen, wenn die entsprechenden Daten im Wege eines Datenträgeraustausches übermittelt werden.“
  * § 53 Abs 2 Schlussteil Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, das Verfahren des Datenträgeraustausches mit Verordnung festzulegen.“
* **§ 54 EStG 1988:**
  * § 54 Abs 1: „Die Gemeinde hat einem Arbeitnehmer, der Arbeitslohn (§ 25) von mehreren Arbeitgebern oder mehrere Bezüge im Sinne des § 71 zweiter Satz vom selben Arbeitgeber erhält, eine Zweite oder weitere Lohnsteuerkarte auszuschreiben, die mit dem Vermerk … Hinzurechnungsbetrag gemäß § 54 Abs. 2 EStG … zu versehen ist.“
  * § 54 Abs 2: „Bei Vorliegen einer Zweiten Lohnsteuerkarte sind vor Anwendung des Lohnsteuertarifs dem tatsächlichen Arbeitslohn folgende Beträge hinzuzurechnen: monatlich wöchentlich täglich 2 600 S 600 S 100 S. Bei Vorliegen einer Dritten bzw. weiteren Lohnsteuerkarte sind vor Anwendung des Lohnsteuertarifs dem tatsächlichen Arbeitslohn folgende Beträge hinzuzurechnen: monatlich wöchentlich täglich 4 810 S 1 110 S 185 S. Wird der Arbeitslohn für andere als die hier genannten Lohnzahlungszeiträume gezahlt, so sind die vorstehend genannten Beträge nach § 66 Abs. 1 umzurechnen.“
  * § 54 Abs 3 Satz 1: „Erst im Zeitpunkt der Ausschreibung der Zweiten Lohnsteuerkarte ist die vorher ausgeschriebene als … Erste … zu bezeichnen.“
  * § 54 Abs 3 Satz 2: „Eine Lohnsteuerkarte ohne Ordnungszahl gilt als … Erste Lohnsteuerkarte … .“
  * § 54 Abs 4 Satz 1: „Die Gemeinde hat dem Finanzamt über die Ausstellung von Zweiten und weiteren Lohnsteuerkarten Mitteilung zu machen.“
  * § 54 Abs 4 Satz 2: „Die Mitteilung hat anläßlich der Personenstandsaufnahme und bei nachträglicher Ausschreibung bis 31. Jänner des Folgejahres durch Übermittlung eines automationsunterstützten Ausdruckes, durch Datenträgeraustausch oder durch Übersendung des hiefür aufgelegten amtlichen Vordruckes zu erfolgen.“
  * § 54 Abs 4 Satz 3: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt der Mitteilung und das Verfahren des Datenträgeraustausches mit Verordnung festzulegen.“
* **§ 55 EStG 1988:**
  * § 55: „Verlorene, unbrauchbar gewordene oder zerstörte Lohnsteuerkarten sind durch die nach § 49 für die Ausschreibung der Lohnsteuerkarte zuständige Gemeinde gegen einen Betrag von höchstens 50 S zu ersetzen, der der Gemeinde zufließt.“
* **§ 56 EStG 1988:**
  * § 56 Abs 1: „Die Eintragungen auf der Lohnsteuerkarte dürfen nur durch die zuständigen Behörden geändert oder ergänzt werden.“
  * § 56 Abs 2: „Eintragungen auf der Lohnsteuerkarte, die nachweislich unrichtig sind, sind auf Antrag oder von Amts wegen durch jene Behörde zu ändern, die die Eintragung vorgenommen hat.“
* **§ 60 EStG 1988:**
  * § 60 Satz 1: „In den Fällen des § 56 Abs. 2 hat die zuständige Behörde dafür zu sorgen, daß die Änderungen in der Haushaltsliste vermerkt werden.“
  * § 60 Satz 2: „Zu diesem Zweck hat“
  * § 60 Z 1: „die Gemeinde, wenn die für das Finanzamt bestimmte Ausfertigung der Haushaltsliste bereits an das Finanzamt abgeliefert ist, diesem eine von ihr vorgenommene Änderung zum Vermerk in der Haushaltsliste mitzuteilen,“
  * § 60 Z 2: „das Finanzamt, wenn die Haushaltsliste bei ihm noch nicht eingelangt ist, eine von ihm vorgenommene Änderung nach Eingang der Haushaltsliste in dieser nachzutragen.“
* **§ 61 EStG 1988:**
  * § 61 Satz 1: „Die Gemeinden sind verpflichtet, den Anweisungen des Finanzamtes zur Durchführung der §§ 49 bis 60 nachzukommen.“
  * § 61 Satz 2: „Das Finanzamt kann erforderlichenfalls Handlungen im Sinne dieser Anweisungen selbst vornehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 49 bis 56, 60, 61 je „EStG 1988 §<Nr>“: jeweils 0 Treffer
(0 Treffer heißt nur: unter dieser Zitierung ist im RIS Justiz nichts verzeichnet). VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gefunden).

## Befunde

* **Mehrfacher Wohnsitz entscheidet eindeutig, mehrere Gemeinden nicht (`zustaendigeGemeinde`):** Bei verheirateten
  Arbeitnehmern entscheidet der Familienhaushalt, bei unverheirateten die Gemeinde, von der aus sie ihrer Beschäftigung
  nachgehen. Fehlt diese Angabe, bleibt das Ergebnis offen und wird nicht geraten.
* **Fristen zu den Stichtagen (`rechtzeitigImBesitz`, `verzeichnisRechtzeitig`, `antragZ1Rechtzeitig`):** Der 10. Dezember und der
  31. Jänner gehören noch zur Frist, der 11. Dezember und der 1. Februar nicht; ein Antrag nach § 52 Z 1 muss spätestens am
  31. Dezember eingehen.
* **Die zweite Karte erhöht den Lohn, die erste nicht (`hinzurechnung`):** Nur zweite und weitere Karten tragen einen
  Hinzurechnungsbetrag; für andere Lohnzahlungszeiträume als Monat, Woche und Tag nennt § 54 Abs 2 nur einen Verweis auf § 66 Abs 1.
  Dessen heutiger Text enthält keine Umrechnung dieser Schilling-Beträge, deshalb liefert das Modell dafür keinen Betrag
  (`Hinzurechnung.umrechnungOffen`).
* **Ordnungszahl (`erste_ohne_zahl_gleich_erste_mit_zahl`):** Eine Karte ohne Ordnungszahl und die Karte mit Ordnungszahl 1
  nach Ausschreibung der zweiten Karte sind beide die „Erste“.

**Annahmen:** Beträge in Schilling (S) als ganze Schilling. Datumsvergleiche nach dem Kalender. Gemeinden und
Finanzämter sind Nummern. „Familienhaushalt“, „Wohnsitz“ und „gewöhnlicher Aufenthalt“ sind als Tatsachen im Eingabewert
festgestellt (keine Wertung im Modell). § 71 zweiter Satz und § 118 BAO werden nur genannt. Die Nummerierung nach § 50 liest
das Modell als lückenlos aufsteigend (Lesart von „fortlaufend“).

## Nicht modelliert

* @nicht-modelliert p53/abs2/s1/satz2: Verordnungsermächtigung für das Verfahren des Datenträgeraustausches; keine Rechenregel, keine Tatbestandsmerkmale (die Verordnung selbst ist nicht Gegenstand dieses Pakets).
* @nicht-modelliert p54/abs4/satz3: Verordnungsermächtigung für Inhalt der Mitteilung und Datenträgeraustausch; keine Rechenregel (die Formen nach Satz 2 stehen in `Mitteilungsform`).
* @nicht-modelliert p61/t1/satz1: Gehorsamspflicht der Gemeinden gegenüber Anweisungen des Finanzamtes ohne Tatbestandsmerkmal, Frist oder Ausnahme; der Text nennt keine Rechtsfolge einer Pflichtverletzung (Satz 2 regelt die Selbstvornahme).

## Mutationstest

`tools/mutiere.py`: 146 Mutanten, 132 gültig, 129 getötet. Überlebende (3), alle äquivalent: Bei `antragZ1Rechtzeitig` (Grenze Monat 0 oder Tag 0 statt 1. Jänner) und `verzeichnisRechtzeitig` (32. statt 31. Jänner) entstehen nur
ungültige Kalendertage, für gültige Daten ist das Ergebnis gleich. Sätze ohne brechenden Mutanten: `zustaendig_einziger_wohnsitz`, `zustaendig_verheiratet_familienhaushalt`, `zustaendig_unverheiratet_beschaeftigung` (allgemeine Aussagen, die konkreten Fälle belegt
`zustaendigkeit_konkret`, dort töten sie die Mutanten) und `berichtigung_monoton` (Monotonie über alle Wertungen; der Mutator erzeugt keinen Mutanten, der sie bricht). Definitionen ohne gültigen Mutanten (`nummerierungKorrekt`, `antragZ2Rechtzeitig`, `hinzurechnungsVermerk`): Jede Änderung ergibt einen Typfehler.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49 bis 56, 60, 61 EStG 1988 (Lohnsteuerkarte, nur Bezugszeitraum bis 1993) | `berichtigung_monoton`, `selbstvornahme_monoton`

namespace AustrianLawLean.EStG.LohnsteuerkarteGemeinde

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Bezugszeitraum -/

/-- Das letzte Jahr, in dem ein Lohnzahlungszeitraum noch enden darf: 1993 (§ 127 Abs 1: nach dem 31. Dezember 1993 nicht mehr anzuwenden). -/
def letztesJahr : Nat := 1993

/-- Ist eine Bestimmung der §§ 49 bis 61 und 65 anwendbar, wenn der Lohnzahlungszeitraum im Jahr `jahr` endet? `ab` ist das Jahr, ab dem die Bestimmung
    laut RIS-Hinweis gilt (1989 nach § 125 Z 2, 1993 nach dem Hinweis „Veranlagungsjahr 1993“), `none` wenn der Hinweis keinen Beginn nennt. Das Ende ist `letztesJahr`. -/
def anwendbar (ab : Option Nat) (jahr : Nat) : Bool :=
  (match ab with | none => true | some v => decide (v ≤ jahr)) && decide (jahr ≤ letztesJahr)

/-- Grenzfälle des Bezugszeitraums: 1993 ja, 1994 nein; Bestimmungen ab 1993 gelten 1992 noch nicht. -/
theorem anwendbar_grenzen :
    anwendbar (some 1989) 1993 = true ∧ anwendbar (some 1989) 1994 = false ∧
    anwendbar (some 1993) 1992 = false ∧ anwendbar (some 1993) 1993 = true ∧
    anwendbar none 1994 = false ∧ anwendbar (some 1989) 1988 = false ∧ anwendbar none 1990 = true := by
  decide

/-! ## § 49: Zuständige Gemeinde -/

/-- Familienstand des Arbeitnehmers nach § 49 Abs 3. -/
inductive Familienstand where
  | verheiratet
  | unverheiratet
  deriving DecidableEq, Repr

/-- Die Angaben zur Frage, welche Gemeinde die Lohnsteuerkarte ausschreibt (alles Nummern von Gemeinden). -/
structure Wohnlage where
  /-- Gemeinden, in denen der Arbeitnehmer im Zeitpunkt der Personenstandsaufnahme Wohnsitz oder gewöhnlichen Aufenthalt hat. -/
  wohnsitze : List Nat
  /-- Gemeinde, in der der Arbeitnehmer durch die Personenstandsaufnahme zu erfassen war (Abs 2 Z 1), falls es eine gibt. -/
  personenstandsGemeinde : Option Nat
  /-- Familienstand (Abs 3). -/
  familienstand : Familienstand
  /-- Gemeinde, in der sich der Familienhaushalt befindet (Abs 3 Z 1), falls bekannt. -/
  familienhaushalt : Option Nat
  /-- Gemeinde, von der aus der Arbeitnehmer seiner Beschäftigung nachgeht (Abs 3 Z 2), falls bekannt. -/
  beschaeftigungsGemeinde : Option Nat
  /-- Der Arbeitnehmer fällt unter § 48 Abs 3 (Paket 2, nicht hier modelliert). -/
  unterParagraph48Abs3 : Bool

/-- Wer ist für die Ausstellung zuständig? -/
inductive Zustaendigkeit where
  /-- Die Gemeinde mit dieser Nummer. -/
  | gemeinde (nr : Nat)
  /-- Abs 1 nimmt Arbeitnehmer nach § 48 Abs 3 aus; wer für sie zuständig ist, regelt § 49 nicht. -/
  | ausgenommenParagraph48Abs3
  /-- Der Text sagt es für diese Angaben nicht (kein Wohnsitz oder keine Angabe zum Familienhaushalt bzw. zur Beschäftigung). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 49 Abs 1 und 3: Die Gemeinde, die die Lohnsteuerkarte unentgeltlich auszustellen hat. Arbeitnehmer nach § 48 Abs 3 sind
    ausgenommen. Mit genau einem Wohnsitz ist es diese Gemeinde; bei mehrfachem Wohnsitz entscheidet bei Verheirateten der
    Familienhaushalt, bei Unverheirateten die Gemeinde, von der aus sie ihrer Beschäftigung nachgehen.
    @key p49/abs1
    @key p49/abs3/satz1
    @key p49/abs3/z1
    @key p49/abs3/z2 -/
def zustaendigeGemeinde (l : Wohnlage) : Zustaendigkeit :=
  if l.unterParagraph48Abs3 then .ausgenommenParagraph48Abs3
  else match l.wohnsitze with
    | [] => .nichtGeregelt
    | [g] => .gemeinde g
    | _ :: _ :: _ =>
      match l.familienstand with
      | .verheiratet =>
        match l.familienhaushalt with
        | some g => .gemeinde g
        | none => .nichtGeregelt
      | .unverheiratet =>
        match l.beschaeftigungsGemeinde with
        | some g => .gemeinde g
        | none => .nichtGeregelt

/-- § 49 Abs 2: Auf Antrag hat die Gemeinde `g` Lohnsteuerkarten auszuschreiben, wenn der Arbeitnehmer in ihr durch die
    Personenstandsaufnahme zu erfassen war (Z 1, ohne Rücksicht darauf, ob er tatsächlich erfasst wurde) oder, wenn nach Z 1 keine
    andere Gemeinde zuständig ist, wenn er dort Wohnsitz oder gewöhnlichen Aufenthalt hat (Z 2).
    @key p49/abs2/satz1
    @key p49/abs2/z1
    @key p49/abs2/z2 -/
def ausschreibungAufAntrag (g : Nat) (l : Wohnlage) : Bool :=
  match l.personenstandsGemeinde with
  | some p => p == g
  | none => l.wohnsitze.contains g

/-- Die Grenzfälle von Abs 2: Z 1 geht Z 2 vor (bei Personenstandsgemeinde 5 ist die Wohnsitzgemeinde 7 nicht zuständig), ohne
    Personenstandsgemeinde greift Z 2. -/
theorem abs2_z1_vor_z2 :
    let l : Wohnlage := { wohnsitze := [7], personenstandsGemeinde := some 5, familienstand := .unverheiratet,
                          familienhaushalt := none, beschaeftigungsGemeinde := none, unterParagraph48Abs3 := false }
    ausschreibungAufAntrag 5 l = true ∧ ausschreibungAufAntrag 7 l = false ∧
    ausschreibungAufAntrag 7 { l with personenstandsGemeinde := none } = true := by
  decide

/-- Kein Wohnsitz heißt nicht geregelt, nicht „keine Gemeinde“; ein einziger Wohnsitz bestimmt die Gemeinde. -/
theorem zustaendig_einziger_wohnsitz (g : Nat) (l : Wohnlage) (h : l.wohnsitze = [g])
    (h48 : l.unterParagraph48Abs3 = false) : zustaendigeGemeinde l = .gemeinde g := by
  unfold zustaendigeGemeinde
  rw [h48, h]
  rfl

/-- Bei mehrfachem Wohnsitz entscheidet für Verheiratete der Familienhaushalt, auch wenn er in keiner der Wohnsitzgemeinden liegt
    (der Text bindet ihn nicht an die Wohnsitzliste). -/
theorem zustaendig_verheiratet_familienhaushalt (g a b : Nat) (l : Wohnlage) (h : l.wohnsitze = [a, b])
    (h48 : l.unterParagraph48Abs3 = false) (hf : l.familienstand = .verheiratet) (hg : l.familienhaushalt = some g) :
    zustaendigeGemeinde l = .gemeinde g := by
  unfold zustaendigeGemeinde
  rw [h48, h, hf, hg]
  rfl

/-- Bei mehrfachem Wohnsitz entscheidet für Unverheiratete die Beschäftigungsgemeinde. -/
theorem zustaendig_unverheiratet_beschaeftigung (g a b : Nat) (l : Wohnlage) (h : l.wohnsitze = [a, b])
    (h48 : l.unterParagraph48Abs3 = false) (hf : l.familienstand = .unverheiratet)
    (hg : l.beschaeftigungsGemeinde = some g) : zustaendigeGemeinde l = .gemeinde g := by
  unfold zustaendigeGemeinde
  rw [h48, h, hf, hg]
  rfl

/-- Bei mehrfachem Wohnsitz und fehlender Angabe ist die Zuständigkeit nicht geregelt (nicht „keine“). -/
theorem zustaendig_mehrfach_ohne_angabe (a b : Nat) (l : Wohnlage) (h : l.wohnsitze = [a, b])
    (h48 : l.unterParagraph48Abs3 = false) (hf : l.familienstand = .verheiratet) (hg : l.familienhaushalt = none) :
    zustaendigeGemeinde l = .nichtGeregelt := by
  unfold zustaendigeGemeinde
  rw [h48, h, hf, hg]
  rfl

/-- Arbeitnehmer nach § 48 Abs 3 sind von Abs 1 ausgenommen, gleich wie viele Wohnsitze sie haben. -/
theorem zustaendig_ausgenommen (l : Wohnlage) (h : l.unterParagraph48Abs3 = true) :
    zustaendigeGemeinde l = .ausgenommenParagraph48Abs3 := by
  unfold zustaendigeGemeinde
  rw [h]
  rfl

/-- Die Ordnung einer Lohnsteuerkarte (§ 54 Abs 3). -/
inductive Kartenordnung where
  | erste
  | zweite
  | dritteOderWeitere
  deriving DecidableEq, Repr

/-- § 49 Abs 4: Die Gemeinde bescheinigt den Alleinverdiener- oder Alleinerzieherabsetzbetrag auf der Ersten Lohnsteuerkarte.
    `some true` für die erste Karte; für zweite und weitere Karten sagt der Satz nichts (`none`), er verbietet dort nichts.
    @key p49/abs4 -/
def bescheinigungAufKarte (k : Kartenordnung) : Option Bool :=
  match k with
  | .erste => some true
  | .zweite => none
  | .dritteOderWeitere => none

/-- Die Karte, auf der der Absetzbetrag bescheinigt wird: nur die Erste Karte ist geregelt. -/
theorem bescheinigung_auf_karte_beispiele :
    bescheinigungAufKarte .erste = some true ∧ bescheinigungAufKarte .zweite = none ∧
    bescheinigungAufKarte .dritteOderWeitere = none := by
  decide

/-- Konkrete Fälle der Zuständigkeit: kein Wohnsitz, mehrfacher Wohnsitz ohne Angabe (verheiratet und unverheiratet) und mit Angabe. -/
theorem zustaendigkeit_konkret :
    let l : Wohnlage := { wohnsitze := [], personenstandsGemeinde := none, familienstand := .unverheiratet,
                          familienhaushalt := none, beschaeftigungsGemeinde := none, unterParagraph48Abs3 := false }
    zustaendigeGemeinde l = .nichtGeregelt ∧
    zustaendigeGemeinde { l with wohnsitze := [3] } = .gemeinde 3 ∧
    zustaendigeGemeinde { l with wohnsitze := [3, 4] } = .nichtGeregelt ∧
    zustaendigeGemeinde { l with wohnsitze := [3, 4], familienstand := .verheiratet } = .nichtGeregelt ∧
    zustaendigeGemeinde { l with wohnsitze := [3, 4], beschaeftigungsGemeinde := some 4 } = .gemeinde 4 ∧
    zustaendigeGemeinde { l with wohnsitze := [3, 4], familienstand := .verheiratet, familienhaushalt := some 3, beschaeftigungsGemeinde := some 4 } = .gemeinde 3 ∧
    zustaendigeGemeinde { l with wohnsitze := [3, 4], unterParagraph48Abs3 := true } = .ausgenommenParagraph48Abs3 := by
  decide

/-! ## § 50: Kennzeichnung und Haushaltsliste -/

/-- Die Art des Absetzbetrags, der auf der Karte oder in der Haushaltsliste steht (§ 50 dritter Teilstrich, § 57 Abs 2). -/
inductive Absetzbetragsart where
  | alleinverdiener
  | alleinerzieher
  deriving DecidableEq, Repr

/-- Der Eintrag zu einer Lohnsteuerkarte in der Haushaltsliste (§ 118 BAO). -/
structure Haushaltslistenvermerk where
  /-- Die laufende Nummer (Strich 1), falls eingetragen. -/
  laufendeNummer : Option Nat
  /-- Der Vermerk „StK“ (Steuerkarte), Strich 2. -/
  stkVermerk : Bool
  /-- Der Absetzbetrag (Strich 3), falls eingetragen. -/
  absetzbetrag : Option Absetzbetragsart
  /-- Das Jahr oder die Jahre, für die die Karte gilt (Strich 4). -/
  jahre : List Nat

/-- § 50 Satz 2: Der Vermerk ist vollständig, wenn laufende Nummer, „StK“ und mindestens ein Geltungsjahr eingetragen sind und
    der Absetzbetrag der Karte (falls sie einen trägt) mit eingetragen ist.
    @key p50/t1/satz2
    @key p50/strich1
    @key p50/strich2
    @key p50/strich3
    @key p50/strich4 -/
def vermerkVollstaendig (v : Haushaltslistenvermerk) (karteTraegt : Option Absetzbetragsart) : Bool :=
  v.laufendeNummer.isSome && v.stkVermerk && !v.jahre.isEmpty && v.absetzbetrag == karteTraegt

/-- „Fortlaufend“ (Lesart: lückenlos aufsteigend, jede Nummer um eins größer als die vorige). -/
def fortlaufend : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => (b == a + 1) && fortlaufend (b :: rest)

/-- § 50 Satz 1: Die Karten sind von der Gemeinde fortlaufend mit Nummern zu versehen.
    @key p50/t1/satz1 -/
def nummerierungKorrekt (nummern : List Nat) : Bool := fortlaufend nummern

/-- Grenzfälle der Nummerierung: 4, 5, 6 ist fortlaufend, 4, 6 hat eine Lücke, 5, 4 ist nicht aufsteigend. -/
theorem fortlaufend_beispiele :
    nummerierungKorrekt [] = true ∧ nummerierungKorrekt [4, 5, 6] = true ∧ nummerierungKorrekt [4, 6] = false ∧ nummerierungKorrekt [5, 4] = false := by
  decide

/-- Ein Vermerk ohne „StK“ ist unvollständig (und umgekehrt reicht der Vollbestand). -/
theorem vermerk_beispiele :
    let voll : Haushaltslistenvermerk := { laufendeNummer := some 1, stkVermerk := true, absetzbetrag := none, jahre := [1993] }
    vermerkVollstaendig voll none = true ∧ vermerkVollstaendig { voll with stkVermerk := false } none = false ∧
    vermerkVollstaendig { voll with laufendeNummer := none } none = false ∧
    vermerkVollstaendig { voll with jahre := [] } none = false ∧
    vermerkVollstaendig voll (some .alleinverdiener) = false ∧
    vermerkVollstaendig { voll with absetzbetrag := some .alleinverdiener } (some .alleinverdiener) = true := by
  decide

/-! ## § 51: Aushändigung -/

/-- § 51 Abs 1: Die Karten befinden sich am 10. Dezember (des Jahres vor dem Geltungsjahr) im Besitz der Arbeitnehmer: Der Besitz
    muss spätestens am 10. Dezember des Jahres `jahr` bestehen.
    @key p51/abs1 -/
def rechtzeitigImBesitz (besitzSeit : Datum) (jahr : Nat) : Bool :=
  besitzSeit.le ⟨jahr, 12, 10⟩

/-- Beidseitige Grenzfälle: Am 10. Dezember ja, am 11. Dezember nein, am 1. Dezember ja. -/
theorem besitz_grenzen :
    rechtzeitigImBesitz ⟨1992, 12, 10⟩ 1992 = true ∧ rechtzeitigImBesitz ⟨1992, 12, 11⟩ 1992 = false ∧
    rechtzeitigImBesitz ⟨1992, 12, 1⟩ 1992 = true ∧ rechtzeitigImBesitz ⟨1993, 1, 2⟩ 1992 = false := by
  decide

/-- Die Aushändigung durch die Gemeinde. -/
structure Aushaendigung where
  /-- Durch Außendienstpersonal oder durch die Post (Abs 2 Satz 1). -/
  durchAussendienstOderPost : Bool
  /-- „Sofort nach der Ausschreibung“: eine Wertung, das Gesetz nennt keine Zahl von Tagen. -/
  sofortNachAusschreibung : Wertung
  /-- Die Aushändigung ist beendet. -/
  beendet : Bool
  /-- Das Ende wurde öffentlich bekanntgemacht. -/
  bekanntgemacht : Bool
  /-- Die Bekanntmachung enthält die Aufforderung, fehlende Karten nach § 52 zu beantragen. -/
  mitAufforderung : Bool

/-- § 51 Abs 2 Satz 1: Die Gemeinde hat sofort nach der Ausschreibung durch Außendienstpersonal oder durch die Post
    auszuhändigen. Ohne diesen Weg nein; sonst entscheidet die Wertung „sofort“.
    @key p51/abs2/satz1 -/
def aushaendigungSatz1 (a : Aushaendigung) : Wertung :=
  if a.durchAussendienstOderPost then a.sofortNachAusschreibung else .nein

/-- § 51 Abs 2 Satz 2: Nach Ende der Aushändigung ist das mit der Aufforderung, fehlende Karten zu beantragen, öffentlich bekanntzumachen.
    Vor dem Ende sagt der Satz nichts (`none`).
    @key p51/abs2/satz2 -/
def aushaendigungSatz2 (a : Aushaendigung) : Option Bool :=
  if a.beendet then some (a.bekanntgemacht && a.mitAufforderung) else none

/-- Der Satz verlangt beides: Bekanntmachung und Aufforderung; ohne Ende bleibt er unentschieden. -/
theorem aushaendigung_satz2_beispiele :
    let a : Aushaendigung := { durchAussendienstOderPost := true, sofortNachAusschreibung := .ja, beendet := true,
                               bekanntgemacht := true, mitAufforderung := true }
    aushaendigungSatz2 a = some true ∧ aushaendigungSatz2 { a with mitAufforderung := false } = some false ∧
    aushaendigungSatz2 { a with bekanntgemacht := false } = some false ∧ aushaendigungSatz2 { a with beendet := false } = none := by
  decide

/-- Ohne Außendienst und Post fehlt der Weg: nein, auch wenn „sofort“ offen ist; sonst entscheidet „sofort“. -/
theorem aushaendigung_satz1_beispiele :
    aushaendigungSatz1 { durchAussendienstOderPost := false, sofortNachAusschreibung := .offen, beendet := false,
                         bekanntgemacht := false, mitAufforderung := false } = .nein ∧
    aushaendigungSatz1 { durchAussendienstOderPost := true, sofortNachAusschreibung := .offen, beendet := false,
                         bekanntgemacht := false, mitAufforderung := false } = .offen := by
  decide

/-! ## § 52: Antrag des Arbeitnehmers -/

/-- Welche Antragspflicht nach § 52 besteht. -/
inductive Antragspflicht where
  /-- Z 1: Vor Beginn des Kalenderjahres, wenn die Karte nicht nach § 51 Abs 2 zugeht. -/
  | nachZ1
  /-- Z 2: Vor der erstmaligen Auszahlung von Arbeitslohn, wenn die Karte nicht schon nach Z 1 ausgeschrieben wurde. -/
  | nachZ2
  /-- § 52 verlangt keinen Antrag (die Karte ist zugegangen oder ausgeschrieben); mehr sagt das nicht. -/
  | keineNach52
  deriving DecidableEq, Repr

/-- § 52 Satz 1, Z 1 und Z 2: Welche Antragspflicht trifft den Arbeitnehmer? Ist die Karte nach § 51 Abs 2 zugegangen, keine;
    sonst Z 1 (Antrag vor Beginn des Kalenderjahres), und Z 2 erst, wenn die Karte nicht schon nach Z 1 ausgeschrieben wurde und
    der Arbeitslohn erstmals ausgezahlt wird.
    @key p52/t1/satz1
    @key p52/z1
    @key p52/z2 -/
def antragspflicht (zugegangenNach51Abs2 : Bool) (nachZ1SchonAusgeschrieben : Bool) (vorBeginnDesJahres : Bool) : Antragspflicht :=
  if zugegangenNach51Abs2 then .keineNach52
  else if vorBeginnDesJahres then .nachZ1
  else if nachZ1SchonAusgeschrieben then .keineNach52
  else .nachZ2

/-- Z 1: Der Antrag liegt vor Beginn des Kalenderjahres `jahr`, wenn er spätestens am 31. Dezember des Vorjahres gestellt wird. -/
def antragZ1Rechtzeitig (antrag : Datum) (jahr : Nat) : Bool := antrag.lt ⟨jahr, 1, 1⟩

/-- Z 2: Der Antrag liegt vor der erstmaligen Auszahlung, wenn er vor dem Tag der Auszahlung gestellt wird (am selben Tag ist
    „vor“ nicht erfüllt). -/
def antragZ2Rechtzeitig (antrag erstauszahlung : Datum) : Bool := antrag.lt erstauszahlung

/-- Grenzfälle: Z 1 am 31. 12. ja, am 1. 1. nein; Z 2 am Vortag ja, am Tag der Auszahlung nein. -/
theorem antrag_grenzen :
    antragZ1Rechtzeitig ⟨1992, 12, 31⟩ 1993 = true ∧ antragZ1Rechtzeitig ⟨1993, 1, 1⟩ 1993 = false ∧
    antragZ2Rechtzeitig ⟨1993, 3, 14⟩ ⟨1993, 3, 15⟩ = true ∧ antragZ2Rechtzeitig ⟨1993, 3, 15⟩ ⟨1993, 3, 15⟩ = false := by
  decide

/-- Die drei Antragspflichten treten wirklich auf. -/
theorem antragspflicht_beispiele :
    antragspflicht true false true = .keineNach52 ∧ antragspflicht false false true = .nachZ1 ∧
    antragspflicht false false false = .nachZ2 ∧ antragspflicht false true false = .keineNach52 := by
  decide

/-! ## § 53: Nachträgliche Ausschreibung und Verzeichnis -/

/-- § 53 Abs 2 Satz 2: Das Verzeichnis über Arbeitnehmer, auf deren Karte im abgelaufenen Kalenderjahr `jahr` der
    Alleinverdienerabsetzbetrag zu streichen war, geht dem Wohnsitzfinanzamt spätestens am 31. Jänner des Folgejahres zu.
    @key p53/abs2/satz2 -/
def verzeichnisRechtzeitig (uebersendet : Datum) (jahr : Nat) : Bool := uebersendet.le ⟨jahr + 1, 1, 31⟩

/-- Grenzfälle: 31. Jänner ja, 1. Februar nein. -/
theorem verzeichnis_grenzen :
    verzeichnisRechtzeitig ⟨1994, 1, 31⟩ 1993 = true ∧ verzeichnisRechtzeitig ⟨1994, 2, 1⟩ 1993 = false := by
  decide

/-- Eine Zeile des Verzeichnisses nach § 53 Abs 2 Satz 3. -/
structure Verzeichniszeile where
  /-- Laufende Nummer der Lohnsteuerkarte (Strich 1). -/
  laufendeNummer : Option Nat
  /-- Versicherungsnummer gemäß § 31 ASVG (Strich 2). -/
  versicherungsnummer : String
  /-- Name des Arbeitnehmers (Strich 3). -/
  name : String
  /-- Adresse des Arbeitnehmers (Strich 3). -/
  adresse : String

/-- § 53 Abs 2 Satz 3: Das Verzeichnis muss die drei Angaben enthalten.
    @key p53/abs2/satz3
    @key p53/abs2/strich1
    @key p53/abs2/strich2
    @key p53/abs2/strich3 -/
def zeileVollstaendig (z : Verzeichniszeile) : Bool :=
  z.laufendeNummer.isSome && z.versicherungsnummer != "" && z.name != "" && z.adresse != ""

/-- § 53 Abs 2 Schlussteil Satz 1: Die Übermittlung eines Verzeichnisses kann entfallen, wenn die Daten im Wege eines
    Datenträgeraustausches übermittelt werden.
    @key p53/abs2/s1/satz1 -/
def verzeichnisErforderlich (datentraegeraustausch : Bool) : Bool := !datentraegeraustausch

/-- Nicht-Leerheit und Grenzfälle der Verzeichniszeile und des Entfalls. -/
theorem verzeichniszeile_beispiele :
    let z : Verzeichniszeile := { laufendeNummer := some 17, versicherungsnummer := "1234", name := "Person A", adresse := "Ort B" }
    zeileVollstaendig z = true ∧ zeileVollstaendig { z with laufendeNummer := none } = false ∧
    zeileVollstaendig { z with versicherungsnummer := "" } = false ∧ zeileVollstaendig { z with name := "" } = false ∧
    zeileVollstaendig { z with adresse := "" } = false ∧
    verzeichnisErforderlich true = false ∧ verzeichnisErforderlich false = true := by
  decide

/-- Die Behörde, die handelt (§§ 56 und 60). -/
inductive Behoerde where
  | gemeinde
  | finanzamt
  deriving DecidableEq, Repr

/-- § 53 Abs 1: Nach Ablieferung der für das Finanzamt bestimmten Ausfertigung der Haushaltslisten trägt die Gemeinde die
    Vermerke nach § 50 Satz 2 in der bei ihr verbliebenen Ausfertigung nach. `some true`, wenn der Zeitpunkt abgewartet
    wurde, `some false` wenn vorher vermerkt wird; vor Ablieferung regelt der Absatz das nicht (`none`).
    @key p53/abs1 -/
def vormerkungNachAblieferung (abgeliefert : Bool) (vormerkungVorgenommen : Bool) : Option Bool :=
  if abgeliefert then some vormerkungVorgenommen else none

/-- Vor Ablieferung sagt Abs 1 nichts; nach Ablieferung zählt, ob vermerkt wurde. -/
theorem vormerkung_beispiele :
    vormerkungNachAblieferung false true = none ∧ vormerkungNachAblieferung true true = some true ∧
    vormerkungNachAblieferung true false = some false := by
  decide

/-- § 53 Abs 2 Satz 1: Hat die Gemeinde auf der Ersten Lohnsteuerkarte den Alleinverdienerabsetzbetrag eingetragen, wird er
    gleichzeitig mit der Ausschreibung einer Lohnsteuerkarte nach Maßgabe des § 59 Abs 1 gestrichen
    (die Streichung selbst: `LohnsteuerkarteAbsetzbetraege.streichungsbeginn`). Das Ergebnis sagt, ob eine Streichung
    gleichzeitig vorzunehmen ist.
    @key p53/abs2/satz1 -/
def streichungGleichzeitig (eingetragen : Option Absetzbetragsart) : Bool := eingetragen == some .alleinverdiener

/-- Nur der Alleinverdienerabsetzbetrag wird nach Satz 1 gleichzeitig gestrichen, nicht der Alleinerzieherabsetzbetrag. -/
theorem streichung_beispiele :
    streichungGleichzeitig (some .alleinverdiener) = true ∧ streichungGleichzeitig (some .alleinerzieher) = false ∧
    streichungGleichzeitig none = false := by
  decide

/-! ## § 54: Mehrere Lohnsteuerkarten -/

/-- § 54 Abs 1: Eine Zweite oder weitere Karte ist auszuschreiben, wenn der Arbeitnehmer Arbeitslohn von mehreren Arbeitgebern
    oder mehrere Bezüge im Sinne des § 71 zweiter Satz (Paket 2, nur genannt) vom selben Arbeitgeber erhält.
    @key p54/abs1 -/
def zweiteKarteAuszuschreiben (anzahlArbeitgeber : Nat) (mehrereBezuegeVomSelbenArbeitgeber : Bool) : Bool :=
  decide (2 ≤ anzahlArbeitgeber) || mehrereBezuegeVomSelbenArbeitgeber

/-- Der Vermerk, den die zweite oder weitere Karte trägt (§ 54 Abs 1). -/
def hinzurechnungsVermerk : String := "Hinzurechnungsbetrag gemäß § 54 Abs. 2 EStG"

/-- Grenzfälle: Ein Arbeitgeber ohne mehrere Bezüge: nein; zwei Arbeitgeber: ja; ein Arbeitgeber mit mehreren Bezügen: ja. -/
theorem zweite_karte_beispiele :
    zweiteKarteAuszuschreiben 1 false = false ∧ zweiteKarteAuszuschreiben 2 false = true ∧
    zweiteKarteAuszuschreiben 1 true = true ∧ zweiteKarteAuszuschreiben 0 false = false := by
  decide

/-- Der Lohnzahlungszeitraum für die Hinzurechnungsbeträge. -/
inductive Lohnzahlungszeitraum where
  | monatlich
  | woechentlich
  | taeglich
  /-- Ein anderer Zeitraum: Abs 2 Satz 3 verweist auf § 66 Abs 1. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ergebnis der Hinzurechnung nach Abs 2. -/
inductive Hinzurechnung where
  /-- Dieser Betrag in Schilling wird dem tatsächlichen Arbeitslohn vor Anwendung des Lohnsteuertarifs hinzugerechnet. -/
  | betragS (s : Nat)
  /-- Bei der Ersten Karte nennt Abs 2 keinen Betrag. -/
  | keineNach54Abs2
  /-- Andere Lohnzahlungszeiträume: „nach § 66 Abs. 1 umzurechnen“; das Modell rechnet nicht (siehe Befunde). -/
  | umrechnungOffen
  deriving DecidableEq, Repr

/-- § 54 Abs 2: Hinzurechnungsbeträge in Schilling je Lohnzahlungszeitraum. Zweite Karte: monatlich 2 600, wöchentlich 600,
    täglich 100; dritte und weitere: monatlich 4 810, wöchentlich 1 110, täglich 185.
    @key p54/abs2 -/
def hinzurechnung (k : Kartenordnung) (z : Lohnzahlungszeitraum) : Hinzurechnung :=
  match k, z with
  | .erste, _ => .keineNach54Abs2
  | _, .anderer => .umrechnungOffen
  | .zweite, .monatlich => .betragS 2600
  | .zweite, .woechentlich => .betragS 600
  | .zweite, .taeglich => .betragS 100
  | .dritteOderWeitere, .monatlich => .betragS 4810
  | .dritteOderWeitere, .woechentlich => .betragS 1110
  | .dritteOderWeitere, .taeglich => .betragS 185

/-- Die Zahlen des Gesetzes, alle sechs Beträge, und die Randfälle (erste Karte, anderer Zeitraum). -/
theorem hinzurechnung_zahlen :
    hinzurechnung .zweite .monatlich = .betragS 2600 ∧ hinzurechnung .zweite .woechentlich = .betragS 600 ∧
    hinzurechnung .zweite .taeglich = .betragS 100 ∧ hinzurechnung .dritteOderWeitere .monatlich = .betragS 4810 ∧
    hinzurechnung .dritteOderWeitere .woechentlich = .betragS 1110 ∧ hinzurechnung .dritteOderWeitere .taeglich = .betragS 185 ∧
    hinzurechnung .erste .monatlich = .keineNach54Abs2 ∧ hinzurechnung .zweite .anderer = .umrechnungOffen := by
  decide

/-- § 54 Abs 3 Satz 1: Erst im Zeitpunkt der Ausschreibung der Zweiten Karte ist die vorher ausgeschriebene als „Erste“ zu
    bezeichnen. Davor trägt sie keine Ordnungszahl, danach die 1.
    @key p54/abs3/satz1 -/
def ordnungszahlDerErsten (zweiteSchonAusgeschrieben : Bool) : Option Nat :=
  if zweiteSchonAusgeschrieben then some 1 else none

/-- § 54 Abs 3 Satz 2: Eine Karte ohne Ordnungszahl gilt als „Erste Lohnsteuerkarte“. Die Ordnungszahl 1 ist die erste, 2 die
    zweite, ab 3 dritte oder weitere; 0 gibt es nicht (`none`: nicht geregelt).
    @key p54/abs3/satz2 -/
def kartenordnung (zahl : Option Nat) : Option Kartenordnung :=
  match zahl with
  | none => some .erste
  | some 0 => none
  | some 1 => some .erste
  | some 2 => some .zweite
  | some (_ + 3) => some .dritteOderWeitere

/-- Beide Sätze stimmen überein: Vor und nach Ausschreibung der zweiten Karte ist die erste Karte die „Erste“. -/
theorem erste_ohne_zahl_gleich_erste_mit_zahl (b : Bool) :
    kartenordnung (ordnungszahlDerErsten b) = some .erste := by
  cases b <;> rfl

/-- Die Ordnungszahlen 2, 3 und 7 und die ungültige 0. -/
theorem kartenordnung_beispiele :
    kartenordnung (some 2) = some .zweite ∧ kartenordnung (some 3) = some .dritteOderWeitere ∧
    kartenordnung (some 7) = some .dritteOderWeitere ∧ kartenordnung (some 0) = none ∧
    ordnungszahlDerErsten true = some 1 ∧ ordnungszahlDerErsten false = none := by
  decide

/-- Die Form der Mitteilung der Gemeinde an das Finanzamt (§ 54 Abs 4 Satz 2). -/
inductive Mitteilungsform where
  | automationsunterstuetzterAusdruck
  | datentraegeraustausch
  | amtlicherVordruck
  deriving DecidableEq, Repr

/-- Der Anlass der Mitteilung nach § 54 Abs 4. -/
inductive Mitteilungsanlass where
  | personenstandsaufnahme
  | nachtraeglicheAusschreibung
  deriving DecidableEq, Repr

/-- § 54 Abs 4 Satz 1 und 2: Die Gemeinde teilt dem Finanzamt die Ausstellung zweiter und weiterer Karten mit; bei
    nachträglicher Ausschreibung bis 31. Jänner des Folgejahres. Für die Mitteilung anlässlich der Personenstandsaufnahme nennt der
    Text keinen Tag (`none`).
    @key p54/abs4/satz1
    @key p54/abs4/satz2 -/
def mitteilungsfrist (a : Mitteilungsanlass) (jahr : Nat) : Option Datum :=
  match a with
  | .personenstandsaufnahme => none
  | .nachtraeglicheAusschreibung => some ⟨jahr + 1, 1, 31⟩

/-- Die Frist bei nachträglicher Ausschreibung im Jahr 1992 ist der 31. 1. 1993; bei der Personenstandsaufnahme gibt es keine. -/
theorem mitteilungsfrist_beispiele :
    mitteilungsfrist .nachtraeglicheAusschreibung 1992 = some ⟨1993, 1, 31⟩ ∧
    mitteilungsfrist .personenstandsaufnahme 1992 = none := by
  decide

/-! ## § 55: Ersatz der Karte -/

/-- Der Ersatz einer verlorenen, unbrauchbar gewordenen oder zerstörten Karte. -/
structure Ersatz where
  /-- Die Karte ist verloren, unbrauchbar geworden oder zerstört. -/
  anlassGegeben : Bool
  /-- Die Gemeinde, die ersetzt. -/
  ersetzendeGemeinde : Nat
  /-- Die nach § 49 zuständige Gemeinde. -/
  zustaendigeGemeinde : Nat
  /-- Der verlangte Betrag in Schilling. -/
  betragS : Nat

/-- § 55: Der Ersatz erfolgt durch die nach § 49 zuständige Gemeinde gegen höchstens 50 S. Ohne Anlass regelt der Satz nichts
    (`none`).
    @key p55/t1 -/
def ersatzZulaessig (e : Ersatz) : Option Bool :=
  if e.anlassGegeben then some (e.ersetzendeGemeinde == e.zustaendigeGemeinde && decide (e.betragS ≤ 50)) else none

/-- Grenzfälle des Betrags: 50 S ja, 51 S nein; falsche Gemeinde nein; ohne Anlass nichts. -/
theorem ersatz_grenzen :
    let e : Ersatz := { anlassGegeben := true, ersetzendeGemeinde := 3, zustaendigeGemeinde := 3, betragS := 50 }
    ersatzZulaessig e = some true ∧ ersatzZulaessig { e with betragS := 51 } = some false ∧
    ersatzZulaessig { e with betragS := 0 } = some true ∧ ersatzZulaessig { e with ersetzendeGemeinde := 4 } = some false ∧
    ersatzZulaessig { e with anlassGegeben := false } = none := by
  decide

/-! ## § 56: Verbot privater Änderungen -/

/-- Wer eine Eintragung auf der Karte ändern will. -/
inductive Aenderer where
  | zustaendigeBehoerde
  | sonstige
  deriving DecidableEq, Repr

/-- Befugnis nach § 56 Abs 1. -/
inductive Befugnis where
  /-- Die Änderung ist ausgeschlossen. -/
  | verboten
  /-- § 56 Abs 1 schließt sie nicht aus; ob die Behörde sonst befugt ist, sagt der Satz nicht. -/
  | nichtAusgeschlossen
  deriving DecidableEq, Repr

/-- § 56 Abs 1: Eintragungen dürfen nur durch die zuständigen Behörden geändert oder ergänzt werden.
    @key p56/abs1 -/
def aenderungsBefugnis (a : Aenderer) : Befugnis :=
  match a with
  | .zustaendigeBehoerde => .nichtAusgeschlossen
  | .sonstige => .verboten

/-- Ergebnis der Prüfung einer unrichtigen Eintragung nach Abs 2. -/
inductive Berichtigung where
  /-- Zu ändern durch diese Behörde (die, die die Eintragung vorgenommen hat), auf Antrag oder von Amts wegen. -/
  | zuAendernDurch (b : Behoerde)
  /-- Abs 2 verlangt keine Änderung (die Eintragung ist nicht nachweislich unrichtig). -/
  | keineNach56Abs2
  /-- Ob die Eintragung nachweislich unrichtig ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 56 Abs 2: Nachweislich unrichtige Eintragungen sind auf Antrag oder von Amts wegen durch jene Behörde zu ändern, die die
    Eintragung vorgenommen hat. „Nachweislich unrichtig“ ist eine Wertung.
    @key p56/abs2 -/
def berichtigung (nachweislichUnrichtig : Wertung) (eintragende : Behoerde) : Berichtigung :=
  match nachweislichUnrichtig with
  | .ja => .zuAendernDurch eintragende
  | .nein => .keineNach56Abs2
  | .offen => .offen

/-- Ein Ergebnistyp mit Offen-Ausgang: flach. -/
instance : Verfeinerbar Berichtigung := Verfeinerbar.flach Berichtigung.offen

/-- **Monotonie:** Entscheidet man „nachweislich unrichtig“, ändert das ein entschiedenes Ergebnis nicht. -/
theorem berichtigung_monoton (b : Behoerde) : Monoton (fun w : Wertung => berichtigung w b) := by
  intro w w' h
  have h' : w = Wertung.offen ∨ w = w' := h
  change berichtigung w b = Berichtigung.offen ∨ berichtigung w b = berichtigung w' b
  rcases h' with rfl | rfl
  · left; rfl
  · right; rfl

/-- Die Zuständigkeit folgt der eintragenden Behörde, nicht der Wohnsitzgemeinde: ändert die Gemeinde, wenn sie eintrug,
    das Finanzamt, wenn es eintrug. -/
theorem berichtigung_beispiele :
    berichtigung .ja .gemeinde = .zuAendernDurch .gemeinde ∧ berichtigung .ja .finanzamt = .zuAendernDurch .finanzamt ∧
    berichtigung .nein .gemeinde = .keineNach56Abs2 ∧ berichtigung .offen .finanzamt = .offen := by
  decide

/-- Private Änderungen sind verboten, die der Behörde nicht ausgeschlossen. -/
theorem aenderungsBefugnis_beispiele :
    aenderungsBefugnis .sonstige = .verboten ∧ aenderungsBefugnis .zustaendigeBehoerde = .nichtAusgeschlossen := by
  decide

/-! ## § 60: Vermerk in der Haushaltsliste -/

/-- Was § 60 für eine Änderung nach § 56 Abs 2 verlangt. -/
inductive Vermerkweg where
  /-- Z 1: Die Gemeinde teilt dem Finanzamt die Änderung zum Vermerk in der Haushaltsliste mit. -/
  | gemeindeMeldetAnFinanzamt
  /-- Z 2: Das Finanzamt trägt die Änderung nach Eingang der Haushaltsliste in dieser nach. -/
  | finanzamtTraegtNach
  /-- Die Fälle Z 1 und Z 2 liegen nicht vor; Satz 1 verlangt nur allgemein, dafür zu sorgen. -/
  | nurAllgemeineSorgePflicht
  deriving DecidableEq, Repr

/-- § 60 Satz 1 und 2, Z 1 und Z 2: Hat die Gemeinde geändert und ist die Ausfertigung der Haushaltsliste bereits beim Finanzamt, meldet
    sie die Änderung (Z 1); hat das Finanzamt geändert und ist die Haushaltsliste bei ihm noch nicht eingelangt, trägt es nach Eingang
    nach (Z 2). Alle anderen Fälle: nur die allgemeine Sorgepflicht des Satzes 1.
    @key p60/t1/satz1
    @key p60/t1/satz2
    @key p60/z1
    @key p60/z2 -/
def vermerkweg (aenderndeBehoerde : Behoerde) (haushaltslisteBeimFinanzamt : Bool) : Vermerkweg :=
  match aenderndeBehoerde, haushaltslisteBeimFinanzamt with
  | .gemeinde, true => .gemeindeMeldetAnFinanzamt
  | .finanzamt, false => .finanzamtTraegtNach
  | _, _ => .nurAllgemeineSorgePflicht

/-- Alle vier Kombinationen: zwei Fälle regelt § 60 ausdrücklich, zwei nicht. -/
theorem vermerkweg_beispiele :
    vermerkweg .gemeinde true = .gemeindeMeldetAnFinanzamt ∧ vermerkweg .finanzamt false = .finanzamtTraegtNach ∧
    vermerkweg .gemeinde false = .nurAllgemeineSorgePflicht ∧ vermerkweg .finanzamt true = .nurAllgemeineSorgePflicht := by
  decide

/-! ## § 61: Anweisungen des Finanzamtes -/

/-- Was Satz 2 von § 61 deckt. -/
inductive Selbstvornahme where
  /-- Das Finanzamt darf die Handlung im Sinne der Anweisung selbst vornehmen. -/
  | gedeckt
  /-- Von Satz 2 nicht gedeckt (keine Anweisung ergangen); das heißt nicht, dass es sonst verboten wäre. -/
  | nichtGedeckt
  /-- „Erforderlichenfalls“ ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 61 Satz 2: Das Finanzamt kann erforderlichenfalls Handlungen im Sinne dieser Anweisungen selbst vornehmen; ohne Anweisung
    greift der Satz nicht, mit Anweisung entscheidet die Wertung „erforderlich“.
    @key p61/t1/satz2 -/
def selbstvornahme (anweisungErgangen : Bool) (erforderlich : Wertung) : Selbstvornahme :=
  if anweisungErgangen then
    match erforderlich with
    | .ja => .gedeckt
    | .nein => .nichtGedeckt
    | .offen => .offen
  else .nichtGedeckt

/-- Ein Ergebnistyp mit Offen-Ausgang: flach. -/
instance : Verfeinerbar Selbstvornahme := Verfeinerbar.flach Selbstvornahme.offen

/-- **Monotonie:** Entscheidet man „erforderlich“, ändert das ein entschiedenes Ergebnis nicht. -/
theorem selbstvornahme_monoton (a : Bool) : Monoton (fun w : Wertung => selbstvornahme a w) := by
  intro w w' h
  have h' : w = Wertung.offen ∨ w = w' := h
  change selbstvornahme a w = Selbstvornahme.offen ∨ selbstvornahme a w = selbstvornahme a w'
  rcases h' with rfl | rfl
  · cases a
    · right; rfl
    · left; rfl
  · right; rfl

/-- Die Drei-Wege-Antwort an allen Randfällen. -/
theorem selbstvornahme_beispiele :
    selbstvornahme true .ja = .gedeckt ∧ selbstvornahme true .nein = .nichtGedeckt ∧
    selbstvornahme true .offen = .offen ∧ selbstvornahme false .ja = .nichtGedeckt := by
  decide

end AustrianLawLean.EStG.LohnsteuerkarteGemeinde
