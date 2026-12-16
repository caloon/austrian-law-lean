import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Berufsgeheimnisse und Geschäftsgeheimnisse (§§ 121, 122, 123, 124 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 121 (`NOR40254200`), § 122 (`NOR40254201`), § 123 (`NOR40254202`), § 124 (`NOR40254203`).

§ 121 schützt Geheimnisse des Gesundheitszustands (Offenbaren oder Verwerten durch Angehörige von Gesundheitsberufen, Krankenanstalts- und Versicherungspersonal sowie gerichtliche Sachverständige, Abs 1 und 3; Verlangen der Offenbarung,
Abs 1a). § 122 schützt Geschäfts- und Betriebsgeheimnisse, die bei einer gesetzlich vorgeschriebenen Aufsicht, Überprüfung oder Erhebung zugänglich wurden. § 123 und § 124 bestrafen das Auskundschaften solcher Geheimnisse, § 124 zugunsten des
Auslands. Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen), vom **Ausschluss der Strafbarkeit bei Interesse** (§ 121 Abs 5, § 122 Abs 4)
und von der **Verfolgbarkeit** (Ermächtigung). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden.

Zitate:
* **§ 121 Abs 1 StGB:** „Wer ein Geheimnis offenbart oder verwertet, das den Gesundheitszustand einer Person betrifft und das ihm bei berufsmäßiger Ausübung eines gesetzlich geregelten Gesundheitsberufes oder bei berufsmäßiger Beschäftigung mit Aufgaben der Verwaltung einer Krankenanstalt oder eines anderen Gesundheitsdiensteanbieters (§ 2 Z 2 des Gesundheitstelematikgesetzes 2012, BGBl. I Nr. 111/2012) oder mit Aufgaben der Kranken-, der Unfall-, der Lebens- oder der Sozialversicherung ausschließlich kraft seines Berufes anvertraut worden oder zugänglich geworden ist und dessen Offenbarung oder Verwertung geeignet ist, ein berechtigtes Interesse der Person zu verletzen, die seine Tätigkeit in Anspruch genommen hat oder für die sie in Anspruch genommen worden ist, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 121 Abs 1a StGB:** „Ebenso ist zu bestrafen, wer widerrechtlich von einer Person die Offenbarung (Einsichtnahme oder Verwertung) von Geheimnissen ihres Gesundheitszustandes in der Absicht verlangt, den Erwerb oder das berufliche Fortkommen dieser oder einer anderen Person für den Fall der Weigerung zu schädigen oder zu gefährden.“
* **§ 121 Abs 2 StGB:** „Wer die Tat begeht, um sich oder einem anderen einen Vermögensvorteil zuzuwenden oder einem anderen einen Nachteil zuzufügen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 121 Abs 3 StGB:** „Ebenso ist ein von einem Gericht oder einer anderen Behörde für ein bestimmtes Verfahren bestellter Sachverständiger zu bestrafen, der ein Geheimnis offenbart oder verwertet, das ihm ausschließlich kraft seiner Sachverständigentätigkeit anvertraut worden oder zugänglich geworden ist und dessen Offenbarung oder Verwertung geeignet ist, ein berechtigtes Interesse der Person zu verletzen, die seine Tätigkeit in Anspruch genommen hat oder für die sie in Anspruch genommen worden ist.“
* **§ 121 Abs 4 StGB:** „Den Personen, die eine der in den Abs. 1 und 3 bezeichneten Tätigkeiten ausüben, stehen ihre Hilfskräfte, auch wenn sie nicht berufsmäßig tätig sind, sowie die Personen gleich, die an der Tätigkeit zu Ausbildungszwecken teilnehmen.“
* **§ 121 Abs 5 StGB:** „Der Täter ist nicht zu bestrafen, wenn die Offenbarung oder Verwertung nach Inhalt und Form durch ein öffentliches oder ein berechtigtes privates Interesse gerechtfertigt ist.“
* **§ 121 Abs 6 StGB:** „Der Täter ist nur mit Ermächtigung des in seinem Interesse an der Geheimhaltung Verletzten (Abs. 1 und 3) zu verfolgen.“
* **§ 122 Abs 1 StGB:** „Wer ein Geschäfts- oder Betriebsgeheimnis (Abs. 3) offenbart oder verwertet, das ihm bei seiner Tätigkeit in Durchführung einer durch Gesetz oder behördlichen Auftrag vorgeschriebenen Aufsicht, Überprüfung oder Erhebung anvertraut oder zugänglich geworden ist, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 122 Abs 2 StGB:** „Wer die Tat begeht, um sich oder einem anderen einen Vermögensvorteil zuzuwenden oder einem anderen einen Nachteil zuzufügen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 122 Abs 3 StGB:** „Unter Abs. 1 fällt nur ein Geschäfts- oder Betriebsgeheimnis, das der Täter kraft Gesetzes zu wahren verpflichtet ist und dessen Offenbarung oder Verwertung geeignet ist, ein berechtigtes Interesse des von der Aufsicht, Überprüfung oder Erhebung Betroffenen zu verletzen.“
* **§ 122 Abs 4 StGB:** „Der Täter ist nicht zu bestrafen, wenn die Offenbarung oder Verwertung nach Inhalt und Form durch ein öffentliches oder ein berechtigtes privates Interesse gerechtfertigt ist.“
* **§ 122 Abs 5 StGB:** „Der Täter ist nur mit Ermächtigung des in seinem Interesse an der Geheimhaltung Verletzten (Abs. 3) zu verfolgen.“
* **§ 123 Abs 1 StGB:** „Wer ein Geschäfts- oder Betriebsgeheimnis mit dem Vorsatz auskundschaftet, es zu verwerten, einem anderen zur Verwertung zu überlassen oder der Öffentlichkeit preiszugeben, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 123 Abs 2 StGB:** „Der Täter ist nur mit Ermächtigung des Verletzten zu verfolgen.“
* **§ 124 Abs 1 StGB:** „Wer ein Geschäfts- oder Betriebsgeheimnis mit dem Vorsatz auskundschaftet, daß es im Ausland verwertet, verwendet oder sonst ausgewertet werde, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 124 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer ein Geschäfts- oder Betriebsgeheimnis, zu dessen Wahrung er verpflichtet ist, der Verwertung, Verwendung oder sonstigen Auswertung im Ausland preisgibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 121 (4 Treffer, 4 gelesen), § 122 (0 Treffer), § 123 (0 Treffer), § 124 (4 Treffer, 4 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 121, OGH RS0105775** (`ECLI:AT:AUSL002:1975:RS0105775`, P 111/74; 1975-02-05): »Geheimnis ist alles, was der Patient dem Arzt zwecks Ausführung des Auftrages anvertraut oder was der Arzt in Ausübung seines Berufes wahrnimmt. Was hingegen dem Arzt als Privatmann mitgeteilt wird, fällt nicht unter das Berufsgeheimnis, es sei denn, es werde ihm erkennbar deshalb offenbart, weil er Arzt ist. Der Inhalt der geheimzuhaltenden Tatsachen ist nicht streng auf das Medizinische beschränkt. Dem Arzt werden oft eheliche, berufliche oder andere persönliche Schwierigkeiten offenbart. Sie gehören ebenfalls zu dem geheimzuhaltenden Gegenständen. Veröff: EuGRZ 1975,297« Das trägt den Begriff „Geheimnis“ im Feld `geheimnisAnvertraut`: Auch Nichtmedizinisches, das dem Arzt als Arzt anvertraut wurde, gehört dazu (Rechtssatz einer ausländischen Entscheidung; das Modell überlässt die Wertung dem Aufrufer).
* **§ 121, OGH RS0093020** (`ECLI:AT:OGH0002:1977:RS0093020`, 12Os15/77; 13Os174/81; 1982-01-28): »Berechtigtes privates Interesse ist ein solches, das über das bloße Interesse der Geheimhaltung hinausgeht.« Das trägt die Auslegung des berechtigten privaten Interesses in Abs 5 (Feld `berechtigtesPrivatesInteresse`): Es muss über das bloße Geheimhaltungsinteresse hinausgehen.
* **§ 121, OGH RS0089728** (`ECLI:AT:OGH0002:1977:RS0089728`, 12Os15/77; 1977-03-24): »Ein Angestellter der Sozialversicherungsanstalt, der als Prüfer mit der Kontrolle der Ausfertigung von Bescheiden betraut ist, fällt unter den Beamtenbegriff des § 74 Z 4 StGB. Wenn ein solcher Angestellter in einem privaten Zivilprozeß Pensionsakten seines Prozeßgegners dem Gericht als Beweismittel vorlegt, verletzt er seine Geheimhaltungspflicht nach § 460 a ASVG und macht sich des Vergehens der Verletzung des Amtsgeheimnisses nach § 310 Abs 1 StGB schuldig. Die Bestimmung des § 121 StGB (Verletzung von Berufsgeheimnissen) tritt gegenüber § 310 StGB zurück (materielle Subsidiarität). Schuldausschließungsgrund des Rechtsirrtums nach § 9 Abs 1 StGB, wenn die Vorlage der Akten über Anraten des Rechtsvertreters erfolgte.« Das trägt die Subsidiarität gegenüber § 310 als materielle Subsidiarität (Feld `amtsgeheimnisVorrang`, Ergebnis `verdraengt`); der Rechtssatz sagt nichts über „strenger bedroht“.
* **§ 121, OGH RS0051635** (`ECLI:AT:OGH0002:1979:RS0051635`, 10Os59/79; 9Os79/80; 9Os104/80; …; 1997-10-28): »Die ärztliche Schweigepflicht befreit nicht von der Pflicht zur Ablegung eines Zeugnisses.« Zeugnispflicht vor Gericht; nicht modelliert.
* **§ 124, OGH RS0125292** (`ECLI:AT:OGH0002:2009:RS0125292`, 11Os74/09f (11Os75/09b); 2009-09-08): »Der Begriff Ausland in § 124 StGB ist nicht auf den Bereich außerhalb der EU (sogenannte Drittstaaten) beschränkt, sondern bezeichnet jeden Ort, der nicht Inland im Sinn des § 62 StGB ist, somit nicht zum Bundesgebiet gehört.« Das trägt das Feld `verwertungImAusland`: „Ausland“ ist jeder Ort, der nicht Inland im Sinn des § 62 ist, auch innerhalb der EU.
* **§ 124, OGH RS0125351** (`ECLI:AT:OGH0002:2009:RS0125351`, 15Os67/09f; 2009-08-19): »jeden Ort, der nicht Inland im Sinn des § 62 StGB ist, somit nicht zum Bundesgebiet gehört« Bestätigt RS0125292.
* **§ 124, OGH RS0125352** (`ECLI:AT:OGH0002:2009:RS0125352`, 15Os67/09f; 2009-08-19): »besteht kein Anlass, weil die vorliegende Strafbestimmung nicht in den Anwendungsbereich des Gemeinschaftsrechts fällt« Keine unionsrechtskonforme Einschränkung des Begriffs „Ausland“; im Modell nicht abgebildet, die Wertung `verwertungImAusland` bleibt bei der Rechtsanwendung.
* **§ 124, OGH RS0125353** (`ECLI:AT:OGH0002:2009:RS0125353`, 15Os67/09f; 2009-08-19): »Normadressat des § 124 StGB ist ausschließlich der (im Hinblick auf die darin bezeichneten Tathandlungen jeweilige) präsumtive Straftäter, nicht aber ein innerstaatlich rechtlichen Beschränkungen (vorliegend unter dem Gesichtspunkt der Verfolgung einer Verletzung von Geschäfts- oder Betriebsgeheimnissen) unterworfenes EU-Unternehmen.« Normadressat ist der präsumtive Straftäter (hier nicht modelliert; das Modell prüft nur die Merkmale des Sachverhalts).

## Spannungen

* **Abs 2 des § 121 und Abs 1a:** Abs 2 spricht von „die Tat“; ob die Absicht, einen Vermögensvorteil zuzuwenden oder einen Nachteil zuzufügen, auch das Verlangen nach Abs 1a qualifiziert, sagt der Wortlaut nicht. Das Modell wendet die Qualifikation nur auf Abs 1 und 3 an (Lesart; keine Rechtsprechung abgefragt). Ist Abs 1a der einzige erfüllte Weg, gilt der Rahmen des Abs 1.
* **Subsidiaritätsvoraussetzung (RS0089728):** Der Rechtssatz sagt, § 121 trete hinter § 310 zurück; im Wortlaut des § 121 steht keine Subsidiaritätsklausel. Das Modell bildet das als Wertung `amtsgeheimnisVorrang` ab (die Tat ist nach § 310 zu beurteilen und § 121 tritt zurück); ob dazu der Vergleich der Strafdrohungen nötig ist, sagt der Rechtssatz nicht, die Reichweite entscheidet der Aufrufer.
* **Subsidiaritätswirkung beim Ausland (§ 124):** Der Wortlaut nennt „im Ausland verwertet, verwendet oder sonst ausgewertet“; die Reichweite der Auswertung bleibt eine Wertung (RS0125292).

## Befunde

* **Rahmen (`rahmen_grenzen`, `rahmen_deliktsart`):** § 121 Abs 1, 1a, 3 bis zwei Jahre, Abs 2 bis drei Jahre; § 122 Abs 1 bis zwei Jahre, Abs 2 bis drei Jahre; § 123 bis drei Jahre; § 124 sechs Monate bis fünf Jahre (Verbrechen).
* **Interesse schließt die Strafbarkeit aus (`rechtfertigendes_interesse_nie_strafbar`):** Rechtfertigt ein öffentliches oder berechtigtes privates Interesse die Offenbarung nach Inhalt und Form, ist der Täter nicht zu bestrafen (§ 121 Abs 5, § 122 Abs 4): `nichtZuBestrafenInteresse`, nicht „kein Tatbestand“.
* **§ 121 Subsidiarität (`verdraengt_nie_straflos`):** Greift § 310, ist das Ergebnis `verdraengt`.
* **§ 122 Abs 3 beschränkt den Tatbestand (`ohne_gesetzliche_pflicht_kein_tatbestand122`):** Besteht keine gesetzliche Pflicht zur Wahrung, ist Abs 1 nicht erfüllt.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Geheimnis, Offenbaren, Verwerten, Eignung zur Verletzung eines berechtigten Interesses, Hilfskraft, Absicht, Auskundschaften, Ausland), sind Wertungen des Aufrufers.

## Nicht modelliert

* Die Berufsgruppen im Einzelnen (Gesundheitsberufsgesetze, Gesundheitstelematikgesetz 2012), das Zeugnisverweigerungsrecht (RS0051635), Konkurrenz, Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121, 122, 123, 124 StGB, OGH RS0105775, RS0093020, RS0089728, RS0051635, RS0125292, RS0125351, RS0125352, RS0125353 | `rahmen_grenzen`, `rahmen_deliktsart`, `ermaechtigung_ausgaenge`, `rechtfertigendes_interesse_nie_strafbar`, `beurteile121_ausgaenge`, `verdraengt_nie_straflos`

namespace AustrianLawLean.StGB.Berufsgeheimnisse

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen. -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob der höhere oder der niedrigere Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  /-- § 121 Abs 5, § 122 Abs 4: Die Offenbarung oder Verwertung ist nach Inhalt und Form durch ein öffentliches oder berechtigtes privates Interesse gerechtfertigt; der Täter ist nicht zu bestrafen (der Tatbestand ist erfüllt). -/
  | nichtZuBestrafenInteresse
  /-- Die Tat ist nach § 310 zu beurteilen und § 121 tritt zurück (materielle Subsidiarität, RS0089728). Nie „straflos“. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- § 121 Abs 1, 1a und 3: bis zu zwei Jahren.
    @key p121/abs1 @key p121/abs1a @key p121/abs3 -/
def rahmen121Abs1 : Strafrahmen := ⟨0, 24, none⟩

/-- § 121 Abs 2: bis zu drei Jahren.
    @key p121/abs2 -/
def rahmen121Abs2 : Strafrahmen := ⟨0, 36, none⟩

/-- § 122 Abs 1: bis zu zwei Jahren.
    @key p122/abs1 -/
def rahmen122Abs1 : Strafrahmen := ⟨0, 24, none⟩

/-- § 122 Abs 2 und § 123: bis zu drei Jahren.
    @key p122/abs2 @key p123/abs1 -/
def rahmen122Abs2 : Strafrahmen := ⟨0, 36, none⟩

/-- § 124: sechs Monate bis fünf Jahre.
    @key p124/abs1 @key p124/abs2 -/
def rahmen124 : Strafrahmen := ⟨6, 60, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Obergrenze zu und weder einen Monat darüber; Geldstrafe gibt es nirgends; der Rahmen des § 124 beginnt bei sechs Monaten. -/
theorem rahmen_grenzen :
    rahmen121Abs1.zulaessig 24 = true ∧ rahmen121Abs1.zulaessig 25 = false ∧ rahmen121Abs2.zulaessig 36 = true ∧ rahmen121Abs2.zulaessig 37 = false ∧
    rahmen122Abs1.zulaessig 24 = true ∧ rahmen122Abs1.zulaessig 25 = false ∧ rahmen122Abs2.zulaessig 36 = true ∧ rahmen122Abs2.zulaessig 37 = false ∧
    rahmen124.zulaessig 5 = false ∧ rahmen124.zulaessig 6 = true ∧ rahmen124.zulaessig 60 = true ∧ rahmen124.zulaessig 61 = false ∧
    rahmen121Abs1.geldstrafeZulaessig 1 = false ∧ rahmen121Abs2.geldstrafeZulaessig 1 = false ∧ rahmen124.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen121Abs1.zulaessig 0 = true ∧ rahmen121Abs2.zulaessig 0 = true ∧ rahmen122Abs1.zulaessig 0 = true ∧ rahmen122Abs2.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Nur der Rahmen des § 124 (bis fünf Jahre) ist ein Verbrechen; die anderen sind Vergehen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen121Abs1) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen121Abs2) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen122Abs1) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen122Abs2) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen124) = .verbrechen := by
  decide

/-- Hilfssatz: Ein verneintes linkes Glied macht das Kleene-„und“ zu `nein`, gleich wie das rechte ausfällt. -/
theorem und_nein_links (a : Wertung) : und .nein a = .nein := by
  cases a <;> rfl

/-- Die Verfolgbarkeit: Ermächtigung des in seinem Geheimhaltungsinteresse Verletzten. -/
inductive Verfolgbarkeit where
  /-- Die Ermächtigung liegt vor (feststehend): Die Tat ist zu verfolgen. -/
  | verfolgbar
  /-- Die Ermächtigung fehlt (feststehend): Die Tat ist nicht zu verfolgen. Das sagt nichts über den Tatbestand. -/
  | nichtVerfolgbar
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 121 Abs 6, § 122 Abs 5, § 123 Abs 2: nur mit Ermächtigung des Verletzten.
    @key p121/abs6 @key p122/abs5 @key p123/abs2 -/
def ermaechtigung : Wertung → Verfolgbarkeit
  | .ja => .verfolgbar
  | .nein => .nichtVerfolgbar
  | .offen => .offen

/-- Befund (Ermächtigung): ja, nein, offen. -/
theorem ermaechtigung_ausgaenge :
    ermaechtigung .ja = .verfolgbar ∧ ermaechtigung .nein = .nichtVerfolgbar ∧ ermaechtigung .offen = .offen := by
  decide

/-- Der Ausschluss durch ein rechtfertigendes Interesse (§ 121 Abs 5, § 122 Abs 4): Steht der Tatbestand nicht fest (`nein`), ist es `keinTatbestand`; sonst, wenn das Interesse feststeht, `nichtZuBestrafenInteresse`;
    ist das offen, `offen`; sonst das übergebene Ergebnis (das der Aufrufer für einen offenen Tatbestand als `offen` übergibt). -/
def mitInteresse (interesse : Wertung) (tatbestand : Wertung) (e : Ergebnis) : Ergebnis :=
  match tatbestand with
  | .nein => .keinTatbestand
  | _ =>
    match interesse with
    | .ja => .nichtZuBestrafenInteresse
    | .offen => .offen
    | .nein => e

/-- **Satz (nie ein Rahmen bei rechtfertigendem Interesse):** Steht das rechtfertigende Interesse fest, ist das Ergebnis nie ein Rahmen: `keinTatbestand` oder `nichtZuBestrafenInteresse`. -/
theorem rechtfertigendes_interesse_nie_strafbar (t : Wertung) (e : Ergebnis) :
    mitInteresse .ja t e = .keinTatbestand ∨ mitInteresse .ja t e = .nichtZuBestrafenInteresse := by
  cases t <;> simp [mitInteresse]

/-! ## § 121: Verletzung von Berufsgeheimnissen -/

/-- Der Sachverhalt für § 121. -/
structure Gesundheitsgeheimnis where
  /-- Das Geheimnis betrifft den Gesundheitszustand einer Person (Wertung; Abs 1). -/
  betrifftGesundheitszustand : Wertung := .offen
  /-- Der Täter gehört zum Täterkreis des Abs 1 (Gesundheitsberuf, Verwaltung einer Krankenanstalt, Versicherung) oder ist Hilfskraft oder Auszubildender (Abs 4; Wertung). -/
  taeterkreisAbs1 : Wertung := .offen
  /-- Der Täter ist ein von einem Gericht oder einer Behörde bestellter Sachverständiger oder Hilfskraft oder Auszubildender (Abs 3, 4; Wertung). -/
  sachverstaendiger : Wertung := .offen
  /-- Das Geheimnis ist dem Täter ausschließlich kraft seines Berufes anvertraut worden oder zugänglich geworden (Wertung; RS0105775). -/
  geheimnisAnvertraut : Wertung := .offen
  /-- Der Täter offenbart oder verwertet das Geheimnis (Wertung). -/
  offenbartOderVerwertet : Wertung := .offen
  /-- Die Offenbarung oder Verwertung ist geeignet, ein berechtigtes Interesse der betroffenen Person zu verletzen (Wertung). -/
  eignetVerletzung : Wertung := .offen
  /-- Abs 1a: Der Täter verlangt widerrechtlich die Offenbarung von Geheimnissen des Gesundheitszustands in der Absicht, Erwerb oder berufliches Fortkommen zu schädigen oder zu gefährden (Wertung). -/
  verlangtWiderrechtlich : Wertung := .offen
  /-- Abs 2: Der Täter handelt, um sich oder einem anderen einen Vermögensvorteil zuzuwenden oder einem anderen einen Nachteil zuzufügen (Wertung). -/
  absichtVorteilOderNachteil : Wertung := .offen
  /-- Abs 5: Ein öffentliches oder berechtigtes privates Interesse rechtfertigt die Offenbarung oder Verwertung nach Inhalt und Form (Wertung; RS0093020). -/
  berechtigtesInteresse : Wertung := .offen
  /-- Die Tat ist nach § 310 (Verletzung des Amtsgeheimnisses) zu beurteilen und § 121 tritt zurück: materielle Subsidiarität (Wertung; RS0089728, ohne Vergleich der Strafdrohungen). -/
  amtsgeheimnisVorrang : Wertung := .offen
  deriving Repr

/-- Der gemeinsame Kern der Abs 1 und 3: Geheimnis offenbart oder verwertet, kraft Berufes anvertraut, geeignet, ein berechtigtes Interesse zu verletzen. -/
def kern121 (s : Gesundheitsgeheimnis) : Wertung :=
  und (und s.geheimnisAnvertraut s.offenbartOderVerwertet) s.eignetVerletzung

/-- § 121 Abs 1: Gesundheitsgeheimnis durch den Täterkreis (nach Abs 4 auch Hilfskräfte und Auszubildende, Feld `taeterkreisAbs1`).
    @key p121/abs1 @key p121/abs4 -/
def tatbestandAbs1 (s : Gesundheitsgeheimnis) : Wertung := und (und s.betrifftGesundheitszustand s.taeterkreisAbs1) (kern121 s)

/-- § 121 Abs 3: Geheimnis eines Sachverständigen (nicht auf den Gesundheitszustand beschränkt; nach Abs 4 auch Hilfskräfte und Auszubildende, Feld `sachverstaendiger`).
    @key p121/abs3 -/
def tatbestandAbs3 (s : Gesundheitsgeheimnis) : Wertung := und s.sachverstaendiger (kern121 s)

/-- § 121 Abs 1a: widerrechtliches Verlangen einer Offenbarung.
    @key p121/abs1a -/
def tatbestandAbs1a (s : Gesundheitsgeheimnis) : Wertung := und s.betrifftGesundheitszustand s.verlangtWiderrechtlich

/-- § 121: einer der Wege; Rahmen bis zwei Jahre, bei Absicht (Abs 2) bis drei Jahre; bei erfülltem § 310 `verdraengt`; bei Interesse (Abs 5) `nichtZuBestrafenInteresse`.
    @key p121/abs2 @key p121/abs5 -/
def beurteile121 (s : Gesundheitsgeheimnis) : Ergebnis :=
  let t := oder (oder (tatbestandAbs1 s) (tatbestandAbs3 s)) (tatbestandAbs1a s)
  mitInteresse s.berechtigtesInteresse t
    (match t with
     | .ja =>
       match s.amtsgeheimnisVorrang with
       | .ja => .verdraengt
       | .offen => .offen
       | .nein =>
         match oder (tatbestandAbs1 s) (tatbestandAbs3 s) with
         | .ja =>
           match s.absichtVorteilOderNachteil with
           | .ja => .strafbar rahmen121Abs2
           | .nein => .strafbar rahmen121Abs1
           | .offen => .rahmenOffen
         | .nein => .strafbar rahmen121Abs1
         | .offen => .rahmenOffen
     | _ => .offen)

/-- Ein Sachverhalt, in dem § 121 Abs 1 voll erfüllt ist (Beispiel). -/
def voll121 : Gesundheitsgeheimnis :=
  { betrifftGesundheitszustand := .ja, taeterkreisAbs1 := .ja, sachverstaendiger := .nein, geheimnisAnvertraut := .ja, offenbartOderVerwertet := .ja,
    eignetVerletzung := .ja, verlangtWiderrechtlich := .nein, absichtVorteilOderNachteil := .nein, berechtigtesInteresse := .nein, amtsgeheimnisVorrang := .nein }

/-- Das Beispiel `voll121` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll121_entschieden :
    voll121.betrifftGesundheitszustand ≠ .offen ∧ voll121.taeterkreisAbs1 ≠ .offen ∧ voll121.sachverstaendiger ≠ .offen ∧ voll121.geheimnisAnvertraut ≠ .offen ∧ voll121.offenbartOderVerwertet ≠ .offen ∧ voll121.eignetVerletzung ≠ .offen ∧ voll121.verlangtWiderrechtlich ≠ .offen ∧ voll121.absichtVorteilOderNachteil ≠ .offen ∧ voll121.berechtigtesInteresse ≠ .offen ∧ voll121.amtsgeheimnisVorrang ≠ .offen := by
  decide

/-- Befund (§ 121, alle Ausgänge): Abs 1: bis zwei Jahre; mit Absicht (Abs 2): bis drei Jahre; Sachverständiger (Abs 3) auch ohne Gesundheitszustand; Verlangen (Abs 1a) allein: bis zwei Jahre; Interesse (Abs 5): `nichtZuBestrafenInteresse`; § 310: `verdraengt`;
    ohne Täterkreis, ohne Anvertrauen, ohne Eignung oder ohne Handlung: kein Tatbestand; offene Wertungen: `offen`, offene Absicht: `rahmenOffen`. -/
theorem beurteile121_ausgaenge :
    beurteile121 voll121 = .strafbar rahmen121Abs1 ∧
    beurteile121 { voll121 with absichtVorteilOderNachteil := .ja } = .strafbar rahmen121Abs2 ∧
    beurteile121 { voll121 with absichtVorteilOderNachteil := .offen } = .rahmenOffen ∧
    beurteile121 { voll121 with betrifftGesundheitszustand := .nein, taeterkreisAbs1 := .nein, sachverstaendiger := .ja } = .strafbar rahmen121Abs1 ∧
    beurteile121 { voll121 with taeterkreisAbs1 := .nein, offenbartOderVerwertet := .nein, verlangtWiderrechtlich := .ja } = .strafbar rahmen121Abs1 ∧
    beurteile121 { voll121 with berechtigtesInteresse := .ja } = .nichtZuBestrafenInteresse ∧
    beurteile121 { voll121 with berechtigtesInteresse := .offen } = .offen ∧
    beurteile121 { voll121 with amtsgeheimnisVorrang := .ja } = .verdraengt ∧
    beurteile121 { voll121 with amtsgeheimnisVorrang := .offen } = .offen ∧
    beurteile121 { voll121 with taeterkreisAbs1 := .offen, verlangtWiderrechtlich := .ja } = .rahmenOffen ∧
    beurteile121 { voll121 with taeterkreisAbs1 := .nein } = .keinTatbestand ∧
    beurteile121 { voll121 with betrifftGesundheitszustand := .nein } = .keinTatbestand ∧
    beurteile121 { voll121 with geheimnisAnvertraut := .nein } = .keinTatbestand ∧
    beurteile121 { voll121 with offenbartOderVerwertet := .nein } = .keinTatbestand ∧
    beurteile121 { voll121 with eignetVerletzung := .nein } = .keinTatbestand ∧
    beurteile121 { voll121 with taeterkreisAbs1 := .offen } = .offen ∧
    beurteile121 { voll121 with betrifftGesundheitszustand := .offen } = .offen ∧
    beurteile121 { voll121 with geheimnisAnvertraut := .offen } = .offen ∧
    beurteile121 { voll121 with eignetVerletzung := .offen } = .offen ∧
    beurteile121 { voll121 with berechtigtesInteresse := .ja, taeterkreisAbs1 := .nein } = .keinTatbestand := by
  decide

/-- **Satz (nie „straflos“ bei Verdrängung):** Ist § 121 erfüllt, geht § 310 vor und ist kein Interesse gegeben, ist das Ergebnis `verdraengt`. -/
theorem verdraengt_nie_straflos (s : Gesundheitsgeheimnis)
    (ht : oder (oder (tatbestandAbs1 s) (tatbestandAbs3 s)) (tatbestandAbs1a s) = .ja)
    (hs : s.amtsgeheimnisVorrang = .ja) (hi : s.berechtigtesInteresse = .nein) : beurteile121 s = .verdraengt := by
  unfold beurteile121
  simp only [ht, hs, hi, mitInteresse]

/-! ## § 122: Verletzung eines Geschäfts- oder Betriebsgeheimnisses -/

/-- Der Sachverhalt für § 122. -/
structure Betriebsgeheimnis where
  /-- Es ist ein Geschäfts- oder Betriebsgeheimnis (Wertung). -/
  geschaeftsOderBetriebsgeheimnis : Wertung := .offen
  /-- Es ist dem Täter bei einer gesetzlich oder behördlich vorgeschriebenen Aufsicht, Überprüfung oder Erhebung anvertraut oder zugänglich geworden (Wertung). -/
  beiAufsichtZugaenglich : Wertung := .offen
  /-- Der Täter ist kraft Gesetzes zur Wahrung verpflichtet (Wertung; Abs 3). -/
  gesetzlichVerpflichtet : Wertung := .offen
  /-- Die Offenbarung oder Verwertung ist geeignet, ein berechtigtes Interesse des Betroffenen zu verletzen (Wertung; Abs 3). -/
  eignetVerletzung : Wertung := .offen
  /-- Der Täter offenbart oder verwertet das Geheimnis (Wertung). -/
  offenbartOderVerwertet : Wertung := .offen
  /-- Abs 2: Der Täter handelt, um sich oder einem anderen einen Vermögensvorteil zuzuwenden oder einem anderen einen Nachteil zuzufügen (Wertung). -/
  absichtVorteilOderNachteil : Wertung := .offen
  /-- Abs 4: Ein öffentliches oder berechtigtes privates Interesse rechtfertigt die Offenbarung oder Verwertung nach Inhalt und Form (Wertung). -/
  berechtigtesInteresse : Wertung := .offen
  deriving Repr

/-- § 122 Abs 1 mit der Einschränkung des Abs 3.
    @key p122/abs1 @key p122/abs3 -/
def tatbestand122 (s : Betriebsgeheimnis) : Wertung :=
  und (und s.geschaeftsOderBetriebsgeheimnis s.beiAufsichtZugaenglich) (und (und s.gesetzlichVerpflichtet s.eignetVerletzung) s.offenbartOderVerwertet)

/-- § 122: bis zwei Jahre, bei Absicht (Abs 2) bis drei Jahre; bei Interesse (Abs 4) nicht zu bestrafen.
    @key p122/abs2 @key p122/abs4 -/
def beurteile122 (s : Betriebsgeheimnis) : Ergebnis :=
  mitInteresse s.berechtigtesInteresse (tatbestand122 s)
    (match tatbestand122 s with
     | .ja =>
       match s.absichtVorteilOderNachteil with
       | .ja => .strafbar rahmen122Abs2
       | .nein => .strafbar rahmen122Abs1
       | .offen => .rahmenOffen
     | _ => .offen)

/-- Ein Sachverhalt, in dem § 122 Abs 1 voll erfüllt ist (Beispiel). -/
def voll122 : Betriebsgeheimnis :=
  { geschaeftsOderBetriebsgeheimnis := .ja, beiAufsichtZugaenglich := .ja, gesetzlichVerpflichtet := .ja, eignetVerletzung := .ja, offenbartOderVerwertet := .ja,
    absichtVorteilOderNachteil := .nein, berechtigtesInteresse := .nein }

/-- Das Beispiel `voll122` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll122_entschieden :
    voll122.geschaeftsOderBetriebsgeheimnis ≠ .offen ∧ voll122.beiAufsichtZugaenglich ≠ .offen ∧ voll122.gesetzlichVerpflichtet ≠ .offen ∧ voll122.eignetVerletzung ≠ .offen ∧ voll122.offenbartOderVerwertet ≠ .offen ∧ voll122.absichtVorteilOderNachteil ≠ .offen ∧ voll122.berechtigtesInteresse ≠ .offen := by
  decide

/-- Befund (§ 122, alle Ausgänge): Abs 1: bis zwei Jahre; mit Absicht (Abs 2): bis drei Jahre; Interesse (Abs 4): nicht zu bestrafen; ohne Geheimnis, ohne Aufsicht, ohne gesetzliche Pflicht, ohne Eignung oder ohne Handlung: kein Tatbestand;
    offene Wertungen: `offen`, offene Absicht: `rahmenOffen`. -/
theorem beurteile122_ausgaenge :
    beurteile122 voll122 = .strafbar rahmen122Abs1 ∧
    beurteile122 { voll122 with absichtVorteilOderNachteil := .ja } = .strafbar rahmen122Abs2 ∧
    beurteile122 { voll122 with absichtVorteilOderNachteil := .offen } = .rahmenOffen ∧
    beurteile122 { voll122 with berechtigtesInteresse := .ja } = .nichtZuBestrafenInteresse ∧
    beurteile122 { voll122 with berechtigtesInteresse := .offen } = .offen ∧
    beurteile122 { voll122 with geschaeftsOderBetriebsgeheimnis := .nein } = .keinTatbestand ∧
    beurteile122 { voll122 with beiAufsichtZugaenglich := .nein } = .keinTatbestand ∧
    beurteile122 { voll122 with gesetzlichVerpflichtet := .nein } = .keinTatbestand ∧
    beurteile122 { voll122 with eignetVerletzung := .nein } = .keinTatbestand ∧
    beurteile122 { voll122 with offenbartOderVerwertet := .nein } = .keinTatbestand ∧
    beurteile122 { voll122 with geschaeftsOderBetriebsgeheimnis := .offen } = .offen ∧
    beurteile122 { voll122 with beiAufsichtZugaenglich := .offen } = .offen ∧
    beurteile122 { voll122 with gesetzlichVerpflichtet := .offen } = .offen ∧
    beurteile122 { voll122 with eignetVerletzung := .offen } = .offen ∧
    beurteile122 { voll122 with offenbartOderVerwertet := .offen } = .offen := by
  decide

/-- **Satz (§ 122 Abs 3):** Ohne gesetzliche Pflicht zur Wahrung ist § 122 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_gesetzliche_pflicht_kein_tatbestand122 (s : Betriebsgeheimnis) (h : s.gesetzlichVerpflichtet = .nein) :
    tatbestand122 s = .nein := by
  unfold tatbestand122
  simp [h, und]
  cases s.geschaeftsOderBetriebsgeheimnis <;> cases s.beiAufsichtZugaenglich <;> simp

/-! ## § 123 und § 124: Auskundschaftung -/

/-- Der Sachverhalt für § 123 und § 124. -/
structure Auskundschaftung where
  /-- Es ist ein Geschäfts- oder Betriebsgeheimnis (Wertung). -/
  geschaeftsOderBetriebsgeheimnis : Wertung := .offen
  /-- Der Täter kundschaftet das Geheimnis aus (Wertung). -/
  kundschaftetAus : Wertung := .offen
  /-- § 123: Vorsatz, es zu verwerten, einem anderen zur Verwertung zu überlassen oder der Öffentlichkeit preiszugeben (Wertung). -/
  vorsatzVerwertung : Wertung := .offen
  /-- § 124 Abs 1: Vorsatz, dass es im Ausland verwertet, verwendet oder sonst ausgewertet werde (Wertung; RS0125292). -/
  vorsatzAuslandsverwertung : Wertung := .offen
  /-- § 124 Abs 2: Der Täter ist zur Wahrung des Geheimnisses verpflichtet (Wertung). -/
  zurWahrungVerpflichtet : Wertung := .offen
  /-- § 124 Abs 2: Der Täter gibt das Geheimnis der Verwertung, Verwendung oder Auswertung im Ausland preis (Wertung). -/
  gibtPreisAusland : Wertung := .offen
  deriving Repr

/-- § 123 Abs 1: Auskundschaften mit Verwertungsvorsatz.
    @key p123/abs1 -/
def tatbestand123 (s : Auskundschaftung) : Wertung := und s.geschaeftsOderBetriebsgeheimnis (und s.kundschaftetAus s.vorsatzVerwertung)

/-- § 124 Abs 1: Auskundschaften mit Vorsatz der Auslandsverwertung; Abs 2: Preisgabe an das Ausland.
    @key p124/abs1 @key p124/abs2 -/
def tatbestand124 (s : Auskundschaftung) : Wertung :=
  und s.geschaeftsOderBetriebsgeheimnis (oder (und s.kundschaftetAus s.vorsatzAuslandsverwertung) (und s.zurWahrungVerpflichtet s.gibtPreisAusland))

/-- § 123: bis drei Jahre. -/
def beurteile123 (s : Auskundschaftung) : Ergebnis :=
  match tatbestand123 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen122Abs2

/-- § 124: sechs Monate bis fünf Jahre. -/
def beurteile124 (s : Auskundschaftung) : Ergebnis :=
  match tatbestand124 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => .strafbar rahmen124

/-- Ein Sachverhalt, in dem § 123 voll erfüllt ist (Beispiel). -/
def voll123 : Auskundschaftung :=
  { geschaeftsOderBetriebsgeheimnis := .ja, kundschaftetAus := .ja, vorsatzVerwertung := .ja, vorsatzAuslandsverwertung := .nein, zurWahrungVerpflichtet := .nein, gibtPreisAusland := .nein }

/-- Das Beispiel `voll123` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll123_entschieden :
    voll123.geschaeftsOderBetriebsgeheimnis ≠ .offen ∧ voll123.kundschaftetAus ≠ .offen ∧ voll123.vorsatzVerwertung ≠ .offen ∧ voll123.vorsatzAuslandsverwertung ≠ .offen ∧ voll123.zurWahrungVerpflichtet ≠ .offen ∧ voll123.gibtPreisAusland ≠ .offen := by
  decide

/-- Befund (§§ 123, 124, alle Ausgänge): § 123: bis drei Jahre; § 124 Abs 1 (Auslandsvorsatz) und Abs 2 (Preisgabe): sechs Monate bis fünf Jahre; ohne Geheimnis, ohne Auskundschaften, ohne Vorsatz: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile123_124_ausgaenge :
    beurteile123 voll123 = .strafbar rahmen122Abs2 ∧
    beurteile123 { voll123 with geschaeftsOderBetriebsgeheimnis := .nein } = .keinTatbestand ∧
    beurteile123 { voll123 with kundschaftetAus := .nein } = .keinTatbestand ∧
    beurteile123 { voll123 with vorsatzVerwertung := .nein } = .keinTatbestand ∧
    beurteile123 { voll123 with kundschaftetAus := .offen } = .offen ∧
    beurteile123 { voll123 with vorsatzVerwertung := .offen } = .offen ∧
    beurteile123 { voll123 with geschaeftsOderBetriebsgeheimnis := .offen } = .offen ∧
    beurteile124 { voll123 with vorsatzVerwertung := .nein, vorsatzAuslandsverwertung := .ja } = .strafbar rahmen124 ∧
    beurteile124 { voll123 with vorsatzVerwertung := .nein, kundschaftetAus := .nein, zurWahrungVerpflichtet := .ja, gibtPreisAusland := .ja } = .strafbar rahmen124 ∧
    beurteile124 { voll123 with vorsatzVerwertung := .nein, kundschaftetAus := .nein, zurWahrungVerpflichtet := .nein, gibtPreisAusland := .ja } = .keinTatbestand ∧
    beurteile124 { voll123 with vorsatzVerwertung := .nein, kundschaftetAus := .nein, zurWahrungVerpflichtet := .offen, gibtPreisAusland := .ja } = .offen ∧
    beurteile124 voll123 = .keinTatbestand ∧
    beurteile124 { voll123 with vorsatzAuslandsverwertung := .ja, kundschaftetAus := .nein } = .keinTatbestand ∧
    beurteile124 { voll123 with vorsatzAuslandsverwertung := .ja, geschaeftsOderBetriebsgeheimnis := .nein } = .keinTatbestand ∧
    beurteile124 { voll123 with vorsatzAuslandsverwertung := .offen } = .offen ∧
    beurteile124 { voll123 with vorsatzAuslandsverwertung := .ja, kundschaftetAus := .offen } = .offen := by
  decide

/-- **Satz (nie ohne Geheimnis):** Ohne Geheimnis sind weder § 123 noch § 124 erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_geheimnis_kein_tatbestand (s : Auskundschaftung) (h : s.geschaeftsOderBetriebsgeheimnis = .nein) :
    beurteile123 s = .keinTatbestand ∧ beurteile124 s = .keinTatbestand := by
  unfold beurteile123 beurteile124 tatbestand123 tatbestand124
  simp [h, und_nein_links]

end AustrianLawLean.StGB.Berufsgeheimnisse
