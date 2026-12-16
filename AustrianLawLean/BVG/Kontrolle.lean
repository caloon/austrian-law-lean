import AustrianLawLean.BVG.ParlamentOrganisation

/-!
# Kontrolle der Vollziehung: Auskunftsrechte, Untersuchungsausschüsse und Hauptausschuss (Art 52 bis 55 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 52 (`NOR40260254`), Art. 52a (`NOR40045776`), Art. 52b (`NOR40045777`), Art. 53 (`NOR40166546`), Art. 55 (`NOR40045779`).

Das Modul erfasst, was an Art 52 bis 55 eine Rechenregel hat: die Kontrollrechte und ihre Träger, die Beteiligungsschwelle von 50 vH, die Gründe, aus denen die Auskunftspflicht entfällt, das Viertel für den Untersuchungsausschuss und das Quorum des Hauptausschusses. Zusammensetzung der Unterausschüsse und ihre Mitwirkung nach Auflösung stehen als Baustein in `ParlamentOrganisation` (`jedeParteiVertreten`, `mitwirkungNachPeriodenende`).

Zitate:
* **Art. 52 B-VG:**
  * Art 52 Abs 1: „Der Nationalrat und der Bundesrat sind befugt, die Geschäftsführung der Bundesregierung zu überprüfen, deren Mitglieder über alle Gegenstände der Vollziehung zu befragen und alle einschlägigen Auskünfte zu verlangen sowie ihren Wünschen über die Ausübung der Vollziehung in Entschließungen Ausdruck zu geben.“
  * Art 52 Abs 1a: „Die zuständigen Ausschüsse des Nationalrates und des Bundesrates sind befugt, die Anwesenheit des Leiters eines gemäß Art. 20 Abs. 2 weisungsfreien Organs in den Sitzungen der Ausschüsse zu verlangen und diesen zu allen Gegenständen der Geschäftsführung zu befragen.“
  * Art 52 Abs 2 Satz 1: „Kontrollrechte gemäß Abs. 1 bestehen gegenüber der Bundesregierung und ihren Mitgliedern auch in bezug auf Unternehmungen, an denen der Bund mit mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals beteiligt ist und die der Kontrolle des Rechnungshofes unterliegen.“
  * Art 52 Abs 2 Satz 2: „Einer solchen finanziellen Beteiligung ist die Beherrschung von Unternehmungen durch andere finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen gleichzuhalten.“
  * Art 52 Abs 2 Satz 3: „Dies gilt auch für Unternehmungen jeder weiteren Stufe, bei denen die Voraussetzungen gemäß diesem Absatz vorliegen.“
  * Art 52 Abs 3: „Jedes Mitglied des Nationalrates und des Bundesrates ist befugt, in den Sitzungen des Nationalrates oder des Bundesrates kurze mündliche Anfragen an die Mitglieder der Bundesregierung zu richten.“
  * Art 52 Abs 3a Satz 1: „Die Verpflichtung zur Erteilung von Auskünften gemäß den Abs. 1 bis 3 besteht nicht, soweit“
  * Art 52 Abs 3a Z 1: „sie Quellen betreffen, deren Bekanntwerden die nationale Sicherheit oder die Sicherheit von Menschen gefährden würde,“
  * Art 52 Abs 3a Z 2: „die rechtmäßige Willensbildung der Bundesregierung oder von einzelnen ihrer Mitglieder oder ihre unmittelbare Vorbereitung beeinträchtigt wird,“
  * Art 52 Abs 3a Z 3: „ihre Geheimhaltung zur Wahrung überwiegender berechtigter Interessen eines anderen erforderlich ist oder“
  * Art 52 Abs 3a Z 4: „sie Maßnahmen gemäß Art. 52a Abs. 1 betreffen.“
  * Art 52 Abs 4: „Die nähere Regelung hinsichtlich des Fragerechtes wird durch das Bundesgesetz über die Geschäftsordnung des Nationalrates sowie durch die Geschäftsordnung des Bundesrates getroffen.“
* **Art. 52a B-VG:**
  * Art 52a Abs 1 Satz 1: „Zur Überprüfung von Maßnahmen zum Schutz der verfassungsmäßigen Einrichtungen und ihrer Handlungsfähigkeit sowie von nachrichtendienstlichen Maßnahmen zur Sicherung der militärischen Landesverteidigung wählen die zuständigen Ausschüsse des Nationalrates je einen ständigen Unterausschuss.“
  * Art 52a Abs 1 Satz 2: „Jedem Unterausschuss muss mindestens ein Mitglied jeder im Hauptausschuss des Nationalrates vertretenen Partei angehören.“
  * Art 52a Abs 2 Satz 1: „Die ständigen Unterausschüsse sind befugt, von den zuständigen Bundesministern alle einschlägigen Auskünfte und Einsicht in die einschlägigen Unterlagen zu verlangen.“
  * Art 52a Abs 2 Satz 2: „Dies gilt nicht für Auskünfte und Unterlagen, insbesondere über Quellen, deren Bekanntwerden die nationale Sicherheit oder die Sicherheit von Menschen gefährden würde.“
  * Art 52a Abs 3: „Die ständigen Unterausschüsse können auch außerhalb der Tagungen des Nationalrates zusammentreten, wenn sich die Notwendigkeit hiezu ergibt.“
  * Art 52a Abs 4: „Nähere Bestimmungen trifft das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
* **Art. 52b B-VG:**
  * Art 52b Abs 1 Satz 1: „Zur Überprüfung eines bestimmten Vorganges in einer der Kontrolle des Rechnungshofes unterliegenden Angelegenheit der Bundesgebarung wählt der Ausschuss gemäß Art. 126d Abs. 2 einen ständigen Unterausschuss.“
  * Art 52b Abs 1 Satz 2: „Diesem Unterausschuss muss mindestens ein Mitglied jeder im Hauptausschuss des Nationalrates vertretenen Partei angehören.“
  * Art 52b Abs 2: „Nähere Bestimmungen trifft das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
* **Art. 53 B-VG:**
  * Art 53 Abs 1 Satz 1: „Der Nationalrat kann durch Beschluss Untersuchungsausschüsse einsetzen.“
  * Art 53 Abs 1 Satz 2: „Darüber hinaus ist auf Verlangen eines Viertels seiner Mitglieder ein Untersuchungsausschuss einzusetzen.“
  * Art 53 Abs 2 Satz 1: „Gegenstand der Untersuchung ist ein bestimmter abgeschlossener Vorgang im Bereich der Vollziehung des Bundes.“
  * Art 53 Abs 2 Satz 2: „Das schließt alle Tätigkeiten von Organen des Bundes, durch die der Bund, unabhängig von der Höhe der Beteiligung, wirtschaftliche Beteiligungs- und Aufsichtsrechte wahrnimmt, ein.“
  * Art 53 Abs 2 Satz 3: „Eine Überprüfung der Rechtsprechung ist ausgeschlossen.“
  * Art 53 Abs 3 Satz 1: „Alle Organe des Bundes, der Länder, der Gemeinden und der Gemeindeverbände sowie der sonstigen Selbstverwaltungskörper haben einem Untersuchungsausschuss auf Verlangen im Umfang des Gegenstandes der Untersuchung ihre Akten und Unterlagen vorzulegen und dem Ersuchen eines Untersuchungsausschusses um Beweiserhebungen im Zusammenhang mit dem Gegenstand der Untersuchung Folge zu leisten.“
  * Art 53 Abs 3 Satz 2: „Dies gilt nicht für die Vorlage von Akten und Unterlagen, deren Bekanntwerden Quellen im Sinne des Art. 52a Abs. 2 gefährden würde.“
  * Art 53 Abs 4: „Die Verpflichtung gemäß Abs. 3 besteht nicht, soweit die rechtmäßige Willensbildung der Bundesregierung oder von einzelnen ihrer Mitglieder oder ihre unmittelbare Vorbereitung beeinträchtigt wird.“
  * Art 53 Abs 5 Satz 1: „Nähere Bestimmungen trifft das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
  * Art 53 Abs 5 Satz 2: „In diesem können eine Mitwirkung der Mitglieder der Volksanwaltschaft sowie besondere Bestimmungen über die Vertretung des Vorsitzenden und die Vorsitzführung vorgesehen werden.“
  * Art 53 Abs 5 Satz 3: „Es hat auch vorzusehen, in welchem Umfang der Untersuchungsausschuss Zwangsmaßnahmen beschließen und um deren Anordnung oder Durchführung ersuchen kann.“
* **Art. 55 B-VG:**
  * Art 55 Abs 1: „Der Nationalrat wählt aus seiner Mitte nach dem Grundsatz der Verhältniswahl den Hauptausschuss.“
  * Art 55 Abs 2: „Der Hauptausschuss ist auch außerhalb der Tagungen des Nationalrates (Art. 28) einzuberufen, wenn sich die Notwendigkeit hiezu ergibt.“
  * Art 55 Abs 3 Satz 1: „Der Hauptausschuss wählt einen ständigen Unterausschuss, dem die in diesem Gesetz vorgesehenen Befugnisse obliegen.“
  * Art 55 Abs 3 Satz 2: „Die Wahl erfolgt nach dem Grundsatz der Verhältniswahl; bei Bedachtnahme auf diesen Grundsatz muss jedoch dem Unterausschuss mindestens ein Mitglied jeder im Hauptausschuss vertretenen Partei angehören.“
  * Art 55 Abs 3 Satz 3: „Das Bundesgesetz über die Geschäftsordnung des Nationalrates hat Vorsorge zu treffen, dass der ständige Unterausschuss jederzeit einberufen werden und zusammentreten kann.“
  * Art 55 Abs 3 Satz 4: „Wird der Nationalrat nach Art. 29 Abs. 1 vom Bundespräsidenten aufgelöst, so obliegt dem ständigen Unterausschuss die Mitwirkung an der Vollziehung, die nach diesem Gesetz sonst dem Nationalrat (Hauptausschuss) zusteht.“
  * Art 55 Abs 4 Satz 1: „Durch Bundesgesetz kann festgesetzt werden, dass bestimmte allgemeine Akte der Bundesregierung oder eines Bundesministers des Einvernehmens mit dem Hauptausschuss bedürfen sowie dass dem Hauptausschuss von Seiten der Bundesregierung oder eines Bundesministers Berichte zu erstatten sind.“
  * Art 55 Abs 4 Satz 2: „Nähere Bestimmungen, insbesondere für den Fall, dass kein Einvernehmen zustande kommt, trifft das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
  * Art 55 Abs 5 Satz 1: „Für Verordnungen des zuständigen Bundesministers über Lenkungsmaßnahmen zur Sicherung einer ungestörten Produktion oder der Versorgung der Bevölkerung und sonstiger Bedarfsträger mit wichtigen Wirtschafts- und Bedarfsgütern ist die Zustimmung des Hauptausschusses des Nationalrates vorzusehen, wobei für den Fall von Gefahr im Verzug und über die Aufhebung solcher Verordnungen besondere gesetzliche Regelungen getroffen werden können.“
  * Art 55 Abs 5 Satz 2: „Beschlüsse des Hauptausschusses, mit denen derartigen Verordnungen die Zustimmung erteilt wird, können nur in Anwesenheit von mindestens der Hälfte seiner Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen gefasst werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (OGH, `ris.py judikatur`, je Artikel): Art 52, 52a, 52b und 55 ohne Treffer, Art 53 ein Treffer. VwGH und VfGH nicht abgefragt. Gelesen und eingeordnet:

* OGH RS0053457 (`ECLI:AT:OGH0002:1990:RS0053457`, 12Os81/90): »Die in Art 53 Abs 3 B-VG und § 33 Abs 4 NRGOG verankerte Verpflichtung (ua) der Gerichte, dem Ersuchen von Untersuchungsausschüssen um Beweiserhebungen Folge zu leisten, erstreckt sich nicht auch auf solche zwangsweisen Maßnahmen zur Beweissicherung, zu denen Untersuchungsausschüsse nicht selbst gesetzlich befugt sind.« Der Rechtssatz bezieht sich auf die Fassung von 1990 (Art 53 Abs 3 und § 33 Abs 4 NRGOG in der damaligen Fassung, vor der Neuregelung der Untersuchungsausschüsse); der geltende Art 53 Abs 5 Satz 3 überlässt den Umfang der Zwangsmaßnahmen dem Geschäftsordnungsgesetz. Ob der Rechtssatz unter der geltenden Fassung weiter gilt, ist nicht geprüft. Im Modell: `beweisersuchenFolge` ergibt für eine Zwangsmaßnahme `offen`; der Rechtssatz wird nicht als geltendes Recht angewendet.

## Spannungen

### Der Wortlaut von Art 53 Abs 3 verpflichtet zur Folgeleistung, die Rechtsprechung zur früheren Fassung nahm Zwangsmaßnahmen aus
**Art:** Einschränkung

**Wortlaut:** Art 53 Abs 3 Satz 1 B-VG: „[…] dem Ersuchen eines Untersuchungsausschusses um Beweiserhebungen im Zusammenhang mit dem Gegenstand der Untersuchung Folge zu leisten.“ (`NOR40166546`)

**Rechtsprechung:** OGH 12Os81/90, RS0053457: »[…] erstreckt sich nicht auch auf solche zwangsweisen Maßnahmen zur Beweissicherung, zu denen Untersuchungsausschüsse nicht selbst gesetzlich befugt sind.«

**Fassung:** Der Rechtssatz stammt aus 1990 und bezieht sich auf Art 53 Abs 3 B-VG und § 33 Abs 4 NRGOG in der damaligen Fassung; der heutige Art 53 Abs 5 Satz 3 überlässt die Zwangsmaßnahmen dem Geschäftsordnungsgesetz.

**Modell:** `beweisersuchenFolge` ergibt für Zwangsmaßnahmen `offen`, ohne den Rechtssatz als geltend anzuwenden (`beweisersuchen_beispiele`).

## Befunde

* **Das Quorum des Hauptausschusses ist wieder Hälfte anwesend, zwei Drittel der Stimmen (`zustimmungHauptausschuss`, `hauptausschuss_wie_verfassungsgesetz`)**, dieses Mal mit der Mitgliederzahl des Hauptausschusses als Parameter. Der Baustein ist `Bundesrat.zweidrittelBeschluss`; derselbe Gedanke steht in Art 30 Abs 2, 30a, 37 Abs 2 und 50 Abs 4.
* **Die Beteiligungsschwelle für die Kontrolle von Unternehmungen ist 50 vH (`kontrollierbar_grenzen`):** genau 50 genügen, 49 nicht; Beherrschung ersetzt die Beteiligung; die Rechnungshofkontrolle ist zusätzliche Voraussetzung.
* **Art 52 Abs 2 Satz 3 lässt offen, ob eine unterbrochene Beteiligungskette spätere Stufen ausschließt (`kettePruefen_vs_einzeln`):** Das Modell rechnet beide Lesarten (`kettePruefenDurchgehend`, `kettePruefenEinzeln`) und liefert `offen`, wo sie verschieden ausgehen. Die Beteiligung steht in Basispunkten (49,99 vH sind darstellbar); ob sie unmittelbar oder mittelbar gemeint ist, sagt der Text nicht.
* **Die Gründe des Art 52 Abs 3a schlagen offene Wertungen (`auskunftspflicht_beispiele`):** ein feststehender Grund beseitigt die Pflicht auch bei offenen anderen; ohne Gründe besteht sie.
* **Ein Viertel der Mitglieder (46) erzwingt den Untersuchungsausschuss (`einsetzung_grenzen`);** das ist weniger als das Drittel für die außerordentliche Tagung (`Nationalrat.mindestensViertel`, `Nationalrat.mindestensDrittel`).

**Annahmen:** (1) Die Mitgliederzahl des Nationalrates ist 183 (NRWO); die Zahl der Mitglieder des Hauptausschusses ist Parameter. (2) „Abgegebene Stimmen“ sind Ja plus Nein; mindestens eine Ja-Stimme ist Modellannahme. (3) Wertungen (Gefährdung der nationalen Sicherheit, Willensbildung der Bundesregierung, überwiegende Geheimhaltungsinteressen, bestimmter und abgeschlossener Vorgang, Beherrschung) sind Eingaben. (4) Art 52 Abs 3a nennt nur diese vier Gründe für den Wegfall der Auskunftspflicht; andere Schranken (etwa aus anderen Verfassungsbestimmungen) sind nicht geprüft.

**Mutationstest** (`tools/mutiere.py`): 55 Mutanten, 51 gültig, 48 getötet, 3 überlebt. Die drei Überlebenden vertauschen die Argumente von `Wertung.und` (`kettePruefenDurchgehend`, `aktenvorlage`, `beweisersuchenFolge`); `Wertung.und` ist die Kleene-Konjunktion und vertauschbar, die Mutanten sind gleichwertig. Satz ohne brechenden Mutanten: `unterausschussAuskunft_beispiele`; die Definition `unterausschussAuskunft` ruft nur `Wertung.nicht` auf und hat keine mutierbare Stelle (von Hand ohne `nicht`: getötet).

## Nicht modelliert

* @nicht-modelliert art52/abs4: Verweis auf das Geschäftsordnungsgesetz und die Geschäftsordnung des Bundesrates für das Fragerecht; der Inhalt steht nicht im B-VG
* @nicht-modelliert art52a/abs1/satz1: Wahl je eines ständigen Unterausschusses durch die zuständigen Ausschüsse, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art52a/abs4: Verweis auf das Geschäftsordnungsgesetz für nähere Bestimmungen; der Inhalt steht nicht im B-VG
* @nicht-modelliert art52b/abs1/satz1: Wahl eines ständigen Unterausschusses durch den Ausschuss nach Art 126d Abs 2, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art52b/abs2: Verweis auf das Geschäftsordnungsgesetz für nähere Bestimmungen; der Inhalt steht nicht im B-VG
* @nicht-modelliert art53/abs5/satz1: Verweis auf das Geschäftsordnungsgesetz für nähere Bestimmungen; der Inhalt steht nicht im B-VG
* @nicht-modelliert art53/abs5/satz2: Ermächtigung des Geschäftsordnungsgesetzes (Mitwirkung der Volksanwaltschaft, Vertretung des Vorsitzenden), ohne Voraussetzung
* @nicht-modelliert art53/abs5/satz3: Auftrag an das Geschäftsordnungsgesetz zu regeln, in welchem Umfang Zwangsmaßnahmen beschlossen werden können; der Inhalt steht nicht im B-VG (siehe `beweisersuchenFolge`)
* @nicht-modelliert art55/abs1: Wahl des Hauptausschusses nach dem Grundsatz der Verhältniswahl, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art55/abs3/satz1: Wahl eines ständigen Unterausschusses durch den Hauptausschuss, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art55/abs3/satz3: Auftrag an das Geschäftsordnungsgesetz zur Vorsorge für die jederzeitige Einberufung; der Inhalt steht nicht im B-VG
* @nicht-modelliert art55/abs4/satz1: Ermächtigung des Bundesgesetzgebers, das Einvernehmen mit dem Hauptausschuss und Berichte vorzusehen, ohne Voraussetzung
* @nicht-modelliert art55/abs4/satz2: Verweis auf das Geschäftsordnungsgesetz für nähere Bestimmungen; der Inhalt steht nicht im B-VG
* @nicht-modelliert art55/abs5/satz1: Auftrag an den Gesetzgeber, die Zustimmung des Hauptausschusses für Lenkungsverordnungen vorzusehen (Gefahr im Verzug und Aufhebung besonders regelbar); ohne Zahl oder Frist, der Beschluss selbst steht in Satz 2

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 52 bis 55 B-VG: Kontrollrechte, Unternehmungen ab 50 vH, Gründe für den Wegfall der Auskunftspflicht, Aktenvorlage und Beweisersuchen (OGH RS0053457 zur früheren Fassung, im Modell offen), Untersuchungsausschuss (Viertel), Quorum des Hauptausschusses | `kontrollierbar_grenzen`, `kettePruefen_vs_einzeln`, `auskunftspflicht_beispiele`, `einsetzung_grenzen`, `hauptausschuss_grenzen`

namespace AustrianLawLean.BVG.Kontrolle

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton Verfeinerbar)
open Nationalrat (mindestensViertel)
open Verfassungsgesetz (mitglieder)

/-! ## Kontrollrechte (Art 52 Abs 1, 1a, 3) -/

/-- Wer kontrolliert. -/
inductive Kontrollorgan where
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Der Bundesrat. -/
  | bundesrat
  /-- Ein zuständiger Ausschuss des Nationalrates oder des Bundesrates. -/
  | ausschuss
  /-- Ein einzelnes Mitglied des Nationalrates oder des Bundesrates. -/
  | einzelnesMitglied
  deriving DecidableEq, Repr

/-- Kontrollinstrumente des Art 52. -/
inductive Instrument where
  /-- Die Geschäftsführung der Bundesregierung überprüfen (Abs 1). -/
  | geschaeftsfuehrungUeberpruefen
  /-- Mitglieder der Bundesregierung über alle Gegenstände der Vollziehung befragen (Abs 1). -/
  | regierungBefragen
  /-- Einschlägige Auskünfte verlangen (Abs 1). -/
  | auskuenfteVerlangen
  /-- Den Wünschen über die Ausübung der Vollziehung in Entschließungen Ausdruck geben (Abs 1). -/
  | entschliessung
  /-- Die Anwesenheit des Leiters eines weisungsfreien Organs verlangen und ihn befragen (Abs 1a). -/
  | weisungsfreiesOrganBefragen
  /-- Kurze mündliche Anfragen in den Sitzungen an Mitglieder der Bundesregierung richten (Abs 3). -/
  | kurzeMuendlicheAnfrage
  deriving DecidableEq, Repr

/-- Art 52 Abs 1, 1a und 3: Der Nationalrat und der Bundesrat sind zu den vier Instrumenten des Abs 1
    befugt, die zuständigen Ausschüsse zur Befragung weisungsfreier Organe (Abs 1a), jedes Mitglied zur
    kurzen mündlichen Anfrage (Abs 3). Was Art 52 einem anderen Organ nicht ausdrücklich zuspricht, bleibt
    offen (der Text sagt nicht, dass es ausgeschlossen ist).
    @key art52/abs1
    @key art52/abs1a
    @key art52/abs3 -/
def befugt (o : Kontrollorgan) (i : Instrument) : Wertung :=
  match o, i with
  | .nationalrat, .geschaeftsfuehrungUeberpruefen => .ja
  | .nationalrat, .regierungBefragen => .ja
  | .nationalrat, .auskuenfteVerlangen => .ja
  | .nationalrat, .entschliessung => .ja
  | .bundesrat, .geschaeftsfuehrungUeberpruefen => .ja
  | .bundesrat, .regierungBefragen => .ja
  | .bundesrat, .auskuenfteVerlangen => .ja
  | .bundesrat, .entschliessung => .ja
  | .ausschuss, .weisungsfreiesOrganBefragen => .ja
  | .einzelnesMitglied, .kurzeMuendlicheAnfrage => .ja
  | _, _ => .offen

/-- Beispiele für beide Ausgänge. -/
theorem befugt_beispiele :
    befugt .nationalrat .entschliessung = .ja ∧ befugt .bundesrat .auskuenfteVerlangen = .ja ∧
    befugt .ausschuss .weisungsfreiesOrganBefragen = .ja ∧
    befugt .einzelnesMitglied .kurzeMuendlicheAnfrage = .ja ∧
    befugt .einzelnesMitglied .entschliessung = .offen ∧
    befugt .nationalrat .weisungsfreiesOrganBefragen = .offen := by
  decide

/-! ## Unternehmungen (Art 52 Abs 2) -/

/-- Eine Unternehmung auf einer Stufe der Beteiligungskette. -/
structure Unternehmung where
  /-- Beteiligung des Bundes am Stamm-, Grund- oder Eigenkapital in Basispunkten (100 Basispunkte sind
      1 vH; 4999 sind 49,99 vH; Art 52 Abs 2 Satz 1). Ob die Beteiligung unmittelbar oder mittelbar gemeint ist,
      sagt der Text nicht; das Modell nimmt die Zahl als gegeben. -/
  beteiligungBasispunkte : Nat
  /-- Beherrschung durch andere finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen
      (Satz 2); Wertung. -/
  beherrscht : Wertung
  /-- Unterliegt sie der Kontrolle des Rechnungshofes? -/
  unterRechnungshof : Bool
  deriving DecidableEq, Repr

/-- Art 52 Abs 2 Satz 1 und 2: Kontrollrechte bestehen auch in Bezug auf Unternehmungen, an denen der Bund mit
    mindestens 50 vH (5000 Basispunkte) des Kapitals beteiligt ist und die der Kontrolle des Rechnungshofes unterliegen;
    der Beteiligung ist die Beherrschung gleichzuhalten. Fehlt die Rechnungshofkontrolle, fehlt es
    feststehend.
    @key art52/abs2/satz1
    @key art52/abs2/satz2 -/
def kontrollierbar (u : Unternehmung) : Wertung :=
  Wertung.und (Wertung.ofBool u.unterRechnungshof)
    (Wertung.oder (Wertung.ofBool (decide (5000 ≤ u.beteiligungBasispunkte))) u.beherrscht)

/-- Art 52 Abs 2 Satz 3, Lesart A: Jede Stufe muss die Voraussetzungen selbst erfüllen und die Kette darf nicht
    unterbrochen sein (`und` über alle Stufen). -/
def kettePruefenDurchgehend : List Unternehmung → Wertung
  | [] => .ja
  | u :: rest => Wertung.und (kontrollierbar u) (kettePruefenDurchgehend rest)

/-- Art 52 Abs 2 Satz 3, Lesart B: Es zählt nur die letzte Stufe für sich („bei denen die Voraussetzungen
    gemäß diesem Absatz vorliegen“); eine unterbrochene Kette davor schadet nicht. -/
def kettePruefenEinzeln (us : List Unternehmung) : Wertung :=
  match us.getLast? with
  | none => .ja
  | some u => kontrollierbar u

/-- Art 52 Abs 2 Satz 3: Dies gilt auch für Unternehmungen jeder weiteren Stufe, bei denen die
    Voraussetzungen des Absatzes vorliegen. Der Wortlaut sagt nicht, ob eine unterbrochene Kette die späteren
    Stufen ausschließt. Das Ergebnis steht nur fest, wenn beide Lesarten (`kettePruefenDurchgehend`,
    `kettePruefenEinzeln`) dasselbe ergeben; sonst ist es `offen` (`kettePruefen_vs_einzeln`).
    @key art52/abs2/satz3 -/
def kettePruefen (us : List Unternehmung) : Wertung :=
  if kettePruefenDurchgehend us = kettePruefenEinzeln us then kettePruefenDurchgehend us else .offen

/-- Die beiden Lesarten kommen zu verschiedenen Ergebnissen: Die mittlere Stufe fehlt (nur 40 vH und nicht
    beherrscht), die letzte erfüllt die Voraussetzungen für sich. Dann ist das Ergebnis offen. -/
theorem kettePruefen_vs_einzeln :
    kettePruefenDurchgehend [⟨6000, .nein, true⟩, ⟨4000, .nein, true⟩, ⟨7000, .nein, true⟩] = .nein ∧
    kettePruefenEinzeln [⟨6000, .nein, true⟩, ⟨4000, .nein, true⟩, ⟨7000, .nein, true⟩] = .ja ∧
    kettePruefen [⟨6000, .nein, true⟩, ⟨4000, .nein, true⟩, ⟨7000, .nein, true⟩] = .offen := by
  decide

/-- Grenzfälle beidseitig: Genau 50 vH genügen, 49 nicht; Beherrschung ersetzt die Beteiligung; ohne
    Rechnungshofkontrolle gibt es keine Kontrolle nach Abs 2; offene Beherrschung bei weniger als 50 vH
    ist offen. -/
theorem kontrollierbar_grenzen :
    kontrollierbar ⟨5000, .nein, true⟩ = .ja ∧ kontrollierbar ⟨4999, .nein, true⟩ = .nein ∧ kontrollierbar ⟨4900, .nein, true⟩ = .nein ∧
    kontrollierbar ⟨1000, .ja, true⟩ = .ja ∧ kontrollierbar ⟨10000, .ja, false⟩ = .nein ∧
    kontrollierbar ⟨4900, .offen, true⟩ = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Beherrschung, ändert sich ein entschiedenes Ergebnis nie. -/
theorem kontrollierbar_monoton (b : Nat) (r : Bool) :
    Monoton (fun w : Wertung => kontrollierbar ⟨b, w, r⟩) := by
  intro w w' h
  exact Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.oder_mono (Wertung.verfeinert_refl _) h)

/-! ## Auskunftspflicht und ihre Grenzen (Art 52 Abs 3a, 52a Abs 2, 53 Abs 3 und 4) -/

/-- Art 52 Abs 3a: Die Verpflichtung zur Erteilung von Auskünften nach Abs 1 bis 3 besteht nicht, soweit
    1. sie Quellen betreffen, deren Bekanntwerden die nationale Sicherheit oder die Sicherheit von Menschen
    gefährden würde, 2. die rechtmäßige Willensbildung der Bundesregierung oder ihre unmittelbare Vorbereitung
    beeinträchtigt wird, 3. ihre Geheimhaltung zur Wahrung überwiegender berechtigter Interessen eines
    anderen erforderlich ist oder 4. sie Maßnahmen nach Art 52a Abs 1 betreffen. Die Pflicht besteht (`ja`),
    wenn keiner der Gründe vorliegt; liegt einer feststehend vor, entfällt sie (`nein`), sonst ist es offen.
    Weitere Schranken außerhalb von Art 52 sind nicht geprüft.
    @key art52/abs3a/satz1
    @key art52/abs3a/z1
    @key art52/abs3a/z2
    @key art52/abs3a/z3
    @key art52/abs3a/z4 -/
def auskunftspflicht (quellenGefaehrdet willensbildung geheimhaltungsinteresse : Wertung)
    (massnahmenNachArt52a : Bool) : Wertung :=
  Wertung.und (Wertung.nicht quellenGefaehrdet)
    (Wertung.und (Wertung.nicht willensbildung)
      (Wertung.und (Wertung.nicht geheimhaltungsinteresse) (Wertung.ofBool (!massnahmenNachArt52a))))

/-- **Satz (Monotonie):** Entscheidet man einen Grund, ändert sich ein entschiedenes Ergebnis nie. -/
theorem auskunftspflicht_monoton (m : Bool) :
    Monoton (fun p : Wertung × Wertung × Wertung => auskunftspflicht p.1 p.2.1 p.2.2 m) := by
  intro p p' h
  obtain ⟨a, b, c⟩ := p
  obtain ⟨a', b', c'⟩ := p'
  obtain ⟨h1, h2, h3⟩ := h
  exact Wertung.und_mono (Wertung.nicht_mono h1) (Wertung.und_mono (Wertung.nicht_mono h2)
    (Wertung.und_mono (Wertung.nicht_mono h3) (Wertung.verfeinert_refl _)))

/-- Alle Ausgänge: ohne Gründe besteht die Pflicht, jeder einzelne feststehende Grund beseitigt sie auch bei
    offenen anderen, offene Gründe machen es offen. -/
theorem auskunftspflicht_beispiele :
    auskunftspflicht .nein .nein .nein false = .ja ∧
    auskunftspflicht .ja .offen .offen false = .nein ∧
    auskunftspflicht .offen .nein .ja false = .nein ∧
    auskunftspflicht .nein .nein .nein true = .nein ∧
    auskunftspflicht .nein .offen .nein false = .offen := by
  decide

/-- Art 52a Abs 2: Die ständigen Unterausschüsse sind befugt, von den zuständigen Bundesministern alle
    einschlägigen Auskünfte und Einsicht in Unterlagen zu verlangen (Satz 1); das gilt nicht für Auskünfte und
    Unterlagen, insbesondere über Quellen, deren Bekanntwerden die nationale Sicherheit oder die Sicherheit
    von Menschen gefährden würde (Satz 2).
    @key art52a/abs2/satz1
    @key art52a/abs2/satz2 -/
def unterausschussAuskunft (quellenGefaehrdet : Wertung) : Wertung := Wertung.nicht quellenGefaehrdet

/-- Alle Ausgänge. -/
theorem unterausschussAuskunft_beispiele :
    unterausschussAuskunft .nein = .ja ∧ unterausschussAuskunft .ja = .nein ∧
    unterausschussAuskunft .offen = .offen := by
  decide

/-- Art 53 Abs 3 Satz 1 und 2 und Abs 4: Alle Organe haben einem Untersuchungsausschuss auf Verlangen im
    Umfang des Gegenstandes ihre Akten und Unterlagen vorzulegen; das gilt nicht für Akten, deren Bekanntwerden
    Quellen im Sinne des Art 52a Abs 2 gefährden würde, und nicht, soweit die rechtmäßige Willensbildung der
    Bundesregierung oder ihre unmittelbare Vorbereitung beeinträchtigt wird. Außerhalb des Umfangs besteht
    keine Pflicht nach Abs 3 (`nein`: Abs 3 verlangt nur im Umfang des Gegenstandes).
    @key art53/abs3/satz1
    @key art53/abs3/satz2
    @key art53/abs4 -/
def aktenvorlage (imUmfangDesGegenstandes : Bool) (quellenGefaehrdet willensbildung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool imUmfangDesGegenstandes)
    (Wertung.und (unterausschussAuskunft quellenGefaehrdet) (Wertung.nicht willensbildung))

/-- Alle Ausgänge. -/
theorem aktenvorlage_beispiele :
    aktenvorlage true .nein .nein = .ja ∧ aktenvorlage false .nein .nein = .nein ∧
    aktenvorlage true .ja .nein = .nein ∧ aktenvorlage true .nein .ja = .nein ∧
    aktenvorlage true .offen .nein = .offen := by
  decide

/-- Art 53 Abs 3 Satz 1 (zweiter Teil): Dem Ersuchen eines Untersuchungsausschusses um Beweiserhebungen im
    Zusammenhang mit dem Gegenstand ist Folge zu leisten. Für zwangsweise Maßnahmen zur Beweissicherung sagt
    der Wortlaut nichts, und Art 53 Abs 5 Satz 3 überlässt ihren Umfang dem Geschäftsordnungsgesetz (`offen`).
    OGH RS0053457 (12Os81/90) hat sie für die Fassung von 1990 (Art 53 Abs 3 und § 33 Abs 4 NRGOG, vor der
    Neuregelung der Untersuchungsausschüsse) ausgenommen; das Modell wendet den Rechtssatz auf die geltende
    Fassung nicht an.
    @key art53/abs3/satz1 -/
def beweisersuchenFolge (zwangsmassnahme : Bool) (quellenGefaehrdet willensbildung : Wertung) :
    Wertung :=
  if zwangsmassnahme then .offen
  else Wertung.und (unterausschussAuskunft quellenGefaehrdet) (Wertung.nicht willensbildung)

/-- Alle Ausgänge. -/
theorem beweisersuchen_beispiele :
    beweisersuchenFolge false .nein .nein = .ja ∧
    beweisersuchenFolge true .nein .nein = .offen ∧
    beweisersuchenFolge false .ja .nein = .nein ∧
    beweisersuchenFolge false .nein .ja = .nein ∧
    beweisersuchenFolge false .offen .nein = .offen := by
  decide

/-! ## Untersuchungsausschüsse (Art 53) -/

/-- Wie ein Untersuchungsausschuss zustande kommt. -/
inductive Einsetzung where
  /-- Durch Beschluss des Nationalrates (Art 53 Abs 1 Satz 1). -/
  | durchBeschluss
  /-- Auf Verlangen eines Viertels der Mitglieder einzusetzen (Art 53 Abs 1 Satz 2). -/
  | aufVerlangenZwingend
  /-- Weder Beschluss noch ein Viertel: Art 53 Abs 1 sieht keine Einsetzung vor. -/
  | keine
  deriving DecidableEq, Repr

/-- Art 53 Abs 1: Der Nationalrat kann durch Beschluss Untersuchungsausschüsse einsetzen; darüber hinaus ist auf
    Verlangen eines Viertels seiner Mitglieder (bei 183 Mitgliedern 46) ein Untersuchungsausschuss einzusetzen.
    @key art53/abs1/satz1
    @key art53/abs1/satz2 -/
def einsetzung (beschluss : Bool) (verlangende : Nat) : Einsetzung :=
  if beschluss then .durchBeschluss
  else if mindestensViertel mitglieder verlangende then .aufVerlangenZwingend else .keine

/-- Grenzfälle beidseitig: 46 Mitglieder genügen, 45 nicht; ein Beschluss genügt auch ohne Viertel. -/
theorem einsetzung_grenzen :
    einsetzung false 46 = .aufVerlangenZwingend ∧ einsetzung false 45 = .keine ∧
    einsetzung true 0 = .durchBeschluss := by
  decide

/-- Art 53 Abs 2: Gegenstand der Untersuchung ist ein bestimmter abgeschlossener Vorgang im Bereich der
    Vollziehung des Bundes (Satz 1); das schließt alle Tätigkeiten von Organen des Bundes ein, durch die der
    Bund, unabhängig von der Höhe der Beteiligung, wirtschaftliche Beteiligungs- und Aufsichtsrechte
    wahrnimmt (Satz 2); eine Überprüfung der Rechtsprechung ist ausgeschlossen (Satz 3). Die Merkmale sind
    Wertungen; betrifft der Gegenstand die Rechtsprechung (feststehend), ist er nicht zulässig.
    @key art53/abs2/satz1
    @key art53/abs2/satz2
    @key art53/abs2/satz3 -/
def gegenstandZulaessig (bestimmterVorgang abgeschlossen vollziehungDesBundes : Wertung)
    (beteiligungsUndAufsichtsrechte betrifftRechtsprechung : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (!betrifftRechtsprechung))
    (Wertung.und bestimmterVorgang
      (Wertung.und abgeschlossen
        (Wertung.oder vollziehungDesBundes (Wertung.ofBool beteiligungsUndAufsichtsrechte))))

/-- Grenzfälle: Rechtsprechung schließt aus, auch bei offenen Merkmalen; Beteiligungs- und Aufsichtsrechte
    zählen zur Vollziehung. -/
theorem gegenstand_beispiele :
    gegenstandZulaessig .ja .ja .ja false false = .ja ∧
    gegenstandZulaessig .offen .offen .offen false true = .nein ∧
    gegenstandZulaessig .ja .ja .nein true false = .ja ∧
    gegenstandZulaessig .ja .ja .nein false false = .nein ∧
    gegenstandZulaessig .ja .nein .ja false false = .nein ∧
    gegenstandZulaessig .ja .offen .ja false false = .offen := by
  decide

/-- **Satz (Monotonie).** -/
theorem gegenstand_monoton (b1 b2 : Bool) :
    Monoton (fun p : Wertung × Wertung × Wertung => gegenstandZulaessig p.1 p.2.1 p.2.2 b1 b2) := by
  intro p p' h
  obtain ⟨a, b, c⟩ := p
  obtain ⟨a', b', c'⟩ := p'
  obtain ⟨h1, h2, h3⟩ := h
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h1 (Wertung.und_mono h2
    (Wertung.oder_mono h3 (Wertung.verfeinert_refl _))))

/-! ## Hauptausschuss (Art 55) -/

/-- Art 55 Abs 5 Satz 2: Beschlüsse des Hauptausschusses, mit denen Verordnungen über Lenkungsmaßnahmen die
    Zustimmung erteilt wird, können nur in Anwesenheit von mindestens der Hälfte seiner Mitglieder
    (`m` Mitglieder des Hauptausschusses) und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen
    gefasst werden: das Quorum `Bundesrat.zweidrittelBeschluss` mit der Mitgliederzahl des Ausschusses.
    @key art55/abs5/satz2 -/
def zustimmungHauptausschuss (m anwesend ja nein : Nat) : Bool :=
  decide (Bundesrat.zweidrittelBeschluss m anwesend ja nein)

/-- Grenzfälle beidseitig bei 30 Mitgliedern: 15 Anwesende mit 10 zu 5 genügen, 14 nicht, 9 zu 6 nicht. -/
theorem hauptausschuss_grenzen :
    zustimmungHauptausschuss 30 15 10 5 = true ∧ zustimmungHauptausschuss 30 14 14 0 = false ∧
    zustimmungHauptausschuss 30 15 9 6 = false ∧ zustimmungHauptausschuss 30 15 0 0 = false := by
  decide

/-- Das Quorum des Hauptausschusses ist das der Verfassungsgesetze, wenn der Ausschuss so viele Mitglieder
    wie der Nationalrat hätte (Wiederverwendung von `Verfassungsgesetz.beschlossen`). -/
theorem hauptausschuss_wie_verfassungsgesetz (a j n : Nat) :
    zustimmungHauptausschuss mitglieder a j n = decide (Verfassungsgesetz.beschlossen a j n) := rfl

/-- Die Befugnisse des Art 52 Abs 1: Nationalrat und Bundesrat haben alle vier Instrumente des Abs 1. -/
theorem befugt_abs1 (i : Instrument) (h : i = .geschaeftsfuehrungUeberpruefen ∨ i = .regierungBefragen ∨
    i = .auskuenfteVerlangen ∨ i = .entschliessung) :
    befugt .nationalrat i = .ja ∧ befugt .bundesrat i = .ja := by
  rcases h with rfl | rfl | rfl | rfl <;> exact ⟨rfl, rfl⟩

/-- Für alle Paare, die Art 52 nicht nennt, ist das Ergebnis `offen` (nicht `nein`); die genannten Paare des
    Abs 1a und 3 sind `ja`. -/
theorem befugt_andere :
    befugt .ausschuss .regierungBefragen = .offen ∧ befugt .einzelnesMitglied .entschliessung = .offen ∧
    befugt .ausschuss .weisungsfreiesOrganBefragen = .ja ∧
    befugt .einzelnesMitglied .kurzeMuendlicheAnfrage = .ja ∧
    befugt .nationalrat .weisungsfreiesOrganBefragen = .offen := by
  decide

/-- Eine Kette mit mehreren Stufen: Jede Stufe geht ein; eine leere Kette ist erfüllt. -/
theorem kette_beispiele :
    kettePruefen [] = .ja ∧
    kettePruefen [⟨6000, .nein, true⟩] = .ja ∧
    kettePruefen [⟨4000, .nein, true⟩] = .nein ∧
    kettePruefen [⟨6000, .nein, true⟩, ⟨7000, .nein, true⟩, ⟨4000, .nein, true⟩] = .nein := by
  decide

/-! ## Zusammentreten außerhalb der Tagungen (Art 52a Abs 3, Art 55 Abs 2) -/

/-- Art 52a Abs 3: Die ständigen Unterausschüsse können auch außerhalb der Tagungen des Nationalrates
    zusammentreten, wenn sich die Notwendigkeit hiezu ergibt (Wertung, Eingabe). Der Baustein ist
    `ParlamentOrganisation.einberufungAusserhalbTagung`.
    @key art52a/abs3 -/
def unterausschussKannTagen (ausserhalbDerTagung : Bool) (notwendigkeit : Wertung) : Wertung :=
  ParlamentOrganisation.einberufungAusserhalbTagung ausserhalbDerTagung notwendigkeit

/-- Art 55 Abs 2: Der Hauptausschuss ist auch außerhalb der Tagungen des Nationalrates einzuberufen, wenn sich
    die Notwendigkeit hiezu ergibt (Wertung, Eingabe). Der Baustein ist
    `ParlamentOrganisation.einberufungAusserhalbTagung`.
    @key art55/abs2 -/
def hauptausschussEinzuberufen (ausserhalbDerTagung : Bool) (notwendigkeit : Wertung) : Wertung :=
  ParlamentOrganisation.einberufungAusserhalbTagung ausserhalbDerTagung notwendigkeit

/-- Alle Ausgänge beider Regeln: Außerhalb der Tagung entscheidet die Notwendigkeit, innerhalb sagt der Text
    nichts. -/
theorem ausserhalb_der_tagung :
    unterausschussKannTagen true .ja = .ja ∧ unterausschussKannTagen true .nein = .nein ∧
    unterausschussKannTagen true .offen = .offen ∧ unterausschussKannTagen false .ja = .offen ∧
    hauptausschussEinzuberufen true .ja = .ja ∧ hauptausschussEinzuberufen true .nein = .nein ∧
    hauptausschussEinzuberufen false .nein = .offen := by
  decide

end AustrianLawLean.BVG.Kontrolle
