import AustrianLawLean.Grundlagen.Wertung

/-!
# Erbschaftskauf (§§ 1278 bis 1283 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neunundzwanzigstes Hauptstück, Abschnitt „Erbschaftskauf“:
§ 1278 (`NOR40173059`), § 1279 (`NOR40173060`), § 1280 (`NOR40173061`), § 1281 (`NOR40173062`), § 1282 (`NOR40173063`), § 1283 (`NOR40173064`). Der Begriff des Glücksvertrags steht in `ABGB.Gluecksvertrag`, die Erbantrittserklärung und die Ausschlagung (§§ 799, 805) liegen außerhalb dieses Moduls.

Zitate:
* **§ 1278 ABGB:** „(1) Der Käufer einer vom Verkäufer angetretenen oder ihm wenigstens angefallenen Erbschaft tritt nicht allein in die Rechte, sondern auch in die Verbindlichkeiten des Verkäufers als Erben ein, soweit diese nicht höchstpersönlich sind. Wenn dem Kauf kein Inventar zugrunde gelegt wird, ist auch der Erbschaftskauf ein Glücksvertrag. (2) Der Erbschaftskauf bedarf zu seiner Gültigkeit eines Notariatsakts oder der Beurkundung durch gerichtliches Protokoll.“
* **§ 1279 ABGB:** „Auf Sachen, die dem Verkäufer nicht als Erben, sondern aus einem anderen Grund, etwa als Vorausvermächtnis, als Ersatz- oder Nacherbschaft oder als Schuldforderung aus der Verlassenschaft gebühren und ihm auch ohne Erbrecht gebührt hätten, hat der Erbschaftskäufer keinen Anspruch. Dagegen erhält er alles, was der Erbschaft selbst zuwächst, insbesondere durch den Ausfall eines Vermächtnisnehmers, eines Miterben oder auf was immer für eine andere Art, soweit der Verkäufer darauf Anspruch gehabt hätte.“
* **§ 1280 ABGB:** „Alles, was der Erbe aus dem Erbrecht erhält, wie etwa die bezogenen Früchte und Forderungen, zählt zur Verlassenschaft. Alle Aufwendungen, die er selbst für den Antritt der Erbschaft oder für die Verlassenschaft gemacht hat, werden hingegen von der Verlassenschaft abgezogen. Dazu gehören die bezahlten Schulden, die schon abgeführten Vermächtnisse, Steuern, Abgaben und Gerichtsgebühren und, wenn nicht ausdrücklich etwas anderes vereinbart wurde, auch die Begräbniskosten.“
* **§ 1281 ABGB:** „Sofern der Verkäufer die Verlassenschaft vor der Übergabe verwaltet hat, haftet er dem Käufer dafür wie ein anderer Verwalter.“
* **§ 1282 ABGB:** „Die Erbschaftsgläubiger und Vermächtnisnehmer können sich mit ihren Ansprüchen sowohl an den Käufer der Erbschaft als auch an den Erben selbst halten. Ihre Rechte werden so wie jene der Erbschaftsschuldner durch den Verkauf der Erbschaft nicht geändert. Die Erbantrittserklärung des Verkäufers gilt auch für den Käufer.“
* **§ 1283 ABGB:** „Wurde dem Verkauf der Erbschaft ein Inventar zugrunde gelegt, so haftet der Verkäufer für dasselbe. Andernfalls haftet er für die Richtigkeit seines Erbrechts, wie er es angegeben hat, und für jeden dem Käufer durch sein Verschulden zugefügten Schaden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1278 (29 Treffer): die ersten zehn gelesen; § 1279 (0 Treffer), § 1280 (0 Treffer), § 1281 (1 Treffer), § 1282 (3 Treffer), § 1283 (1 Treffer): alle gelesen. Nicht abgefragt: die übrigen 19 Treffer zu § 1278, VwGH und VfGH.
* **§ 1278, OGH RS0013018** (`ECLI:AT:OGH0002:1953:RS0013018`, 22 Entscheidungen, zuletzt 2Ob203/20x, 25. 3. 2021): »Eine Ausschlagung der Erbschaft ist dann anzunehmen, wenn der Ausschlagende schlechthin auf den ihm zugefallenen Nachlass verzichtet, mit der Wirkung, dass der Anfall als nicht erfolgt gilt […]. Wird aber auf die Erbschaft zugunsten bestimmter Personen verzichtet, denen die Erbschaft (Quote) des Verzichtenden bei seinem Wegfall nicht zur Gänze angefallen wäre, so liegt keine Ausschlagung, sondern bei Entgeltlichkeit des Verzichtes ein Erbschaftskauf, bei Unentgeltlichkeit eine Erbschaftsschenkung vor, die beide den Vorschriften des § 1278 ABGB unterliegen und zu ihrer Gültigkeit der Aufnahme eines Notariatsaktes oder der Beurkundung durch ein Gerichtsprotokoll bedürfen«. Das Modell führt es als Lesart mit Rechtsprechung (siehe Spannungen).
* **§ 1278, OGH RS0038221** (`ECLI:AT:OGH0002:1932:RS0038221`, 8 Entscheidungen, zuletzt 6Ob193/98w, 24. 9. 1998): »Ein unentgeltlicher Erbverzicht zugunsten eines Dritten unterliegt der Formvorschrift des § 1278 ABGB.« **RS0022350** (`ECLI:AT:OGH0002:1970:RS0022350`, 3 Entscheidungen, zuletzt 7Ob189/12p, 23. 1. 2013): »Diese Formvorschrift gilt ohne Rücksicht auf den Rechtsgrund für jeden Vertrag, mit dem der Erbe über sein Erbrecht verfügt.« **RS0041430** (`ECLI:AT:OGH0002:1995:RS0041430`, 6 Entscheidungen, zuletzt 7Ob189/12p, 23. 1. 2013): Das Formgebot solle der Klarstellung der Rechtslage dritten Personen gegenüber und dem Übereilungsschutz dienen, so dass es sich »schon auf den Vertragsabschluss erstrecken muss«.
* **§ 1278, OGH RS0013025** (`ECLI:AT:OGH0002:1967:RS0013025`, 11 Entscheidungen, zuletzt 2Ob203/20x, 25. 3. 2021): Die Erklärung, zugunsten einer anderen Person auf sein Erbrecht zu verzichten, bedürfe, anders als die bloße Erbentschlagung nach § 805, der Annahme und sei im Übrigen sinngemäß wie der Erbschaftskauf zu behandeln. **RS0025121** (`ECLI:AT:OGH0002:1994:RS0025121`, 3 Entscheidungen, zuletzt 2Ob203/20x, 25. 3. 2021, § 1282): Wird die gesamte Erbschaft oder eine Quote zugunsten bestimmter Personen ausgeschlagen, denen sie bei Wegfall des Ausschlagenden ohnedies zur Gänze angefallen wäre, liege schlichte Ausschlagung nach § 805 vor und keine Erbschaftsschenkung.
* **§ 1278, OGH RS0025410** (`ECLI:AT:OGH0002:1959:RS0025410`, 12 Entscheidungen, zuletzt 7Ob5/25y, 19. 3. 2025, auch § 1281): »Der Erbschaftskäufer wird Gesamtnachfolger. Er tritt an die Stelle des Veräußerers in die Abhandlung ein […] und erwirbt erst durch die Einantwortung das Eigentum an der Erbschaft. Er übernimmt die Erbschaft in dem Stande, in dem sie sich befindet. Insoweit der Veräußerer den Nachlass vor der Übergabe verwaltet hat, haftet er dem Käufer dafür wie ein anderer Geschäftsträger.« Das Modell führt von § 1281 nur den Wortlaut („wie ein anderer Verwalter“).
* **§ 1278, OGH RS0022346** (`ECLI:AT:OGH0002:1967:RS0022346`, 6 Entscheidungen, zuletzt 2Ob47/24m, 15. 10. 2024): Gegenstand des Veräußerungsvertrags beim Erbschaftskauf sei das Erbrecht als solches. **RS0012252** (5 Entscheidungen, zuletzt 2Ob47/24m, 15. 10. 2024): Das Erbrecht werde schon vor Einantwortung ein vermögenswertes Recht des Erben, über das er unbeschränkt verfügen könne. **RS0016860** (2 Entscheidungen, zuletzt 9Ob92/24f, 23. 10. 2024): Eine von einer dritten Person erhoffte Erbschaft dürfe zu deren Lebzeiten nicht veräußert und nicht verschenkt werden. **RS0024729** (3 Entscheidungen, zuletzt 2011): Ein Erbschaftskauf löse das Vorkaufsrecht nicht aus, falls er nicht nur zum Schein abgeschlossen wurde. Nicht modelliert.
* **§ 1282, OGH RS0015458** (`ECLI:AT:OGH0002:1953:RS0015458`, 1 Entscheidung, 3Ob503/53, 17. 9. 1953): Der Erbschaftskäufer trete an Stelle des Veräußerers in die Abhandlung ein und könne, wenn der Veräußerer die Erbserklärung noch nicht abgegeben hat, diese im eigenen Namen abgeben. **RS0007980** (`ECLI:AT:OGH0002:1957:RS0007980`, 1957, § 1282): Die Erbrechtsklage sei gegen den Käufer der Erbschaft und nicht gegen den Verkäufer zu richten. Nicht modelliert.
* **§ 1283, OGH RS0025418** (`ECLI:AT:OGH0002:1966:RS0025418`, 8Ob33/66, 15. 2. 1966): nur der Titel ‚Zur Gewährleistung für Entwährung beim Erbschaftskauf‘ gelesen. Nicht modelliert.

## Spannungen

### § 1278 Abs 2: Der Wortlaut verlangt die Form für den Erbschaftskauf, die Rechtsprechung erstreckt sie auf den Erbverzicht zugunsten bestimmter Personen und die Erbschaftsschenkung
**Art:** Ergänzung

**Wortlaut:** § 1278 Abs 2 „Der Erbschaftskauf bedarf zu seiner Gültigkeit eines Notariatsakts oder der Beurkundung durch gerichtliches Protokoll.“ (`NOR40173059`)

**Rechtsprechung:** OGH RS0013018 (3Ob271/53 u. a., zuletzt 2Ob203/20x, 25. 3. 2021): Bei einem Verzicht zugunsten bestimmter Personen liege »bei Entgeltlichkeit des Verzichtes ein Erbschaftskauf, bei Unentgeltlichkeit eine Erbschaftsschenkung vor, die beide den Vorschriften des § 1278 ABGB unterliegen und zu ihrer Gültigkeit der Aufnahme eines Notariatsaktes oder der Beurkundung durch ein Gerichtsprotokoll bedürfen«. Ebenso RS0038221 (1Ob1170/31 u. a., zuletzt 6Ob193/98w, 24. 9. 1998) und RS0022350 (6Ob299/70 u. a., zuletzt 7Ob189/12p, 23. 1. 2013): Die Formvorschrift gelte für jeden Vertrag, mit dem der Erbe über sein Erbrecht verfügt.

**Modell:** `formpflicht .wortlaut` kennt die Formpflicht nur für den Erbschaftskauf; `formpflicht .mitRechtsprechung` erstreckt sie auf den unentgeltlichen Verzicht zugunsten bestimmter Personen (`formpflicht_lesarten`). Die Rechtsprechung ergänzt nur (`rechtsprechung_nur_mehr_form`); die schlichte Ausschlagung bleibt in beiden Lesarten von dieser Regel nicht erfasst.

**Wortlautfragen, die das Modell offenlässt:**
* § 1278 Abs 1 Satz 2 sagt „Wenn dem Kauf kein Inventar zugrunde gelegt wird, ist auch der Erbschaftskauf ein Glücksvertrag.“ Wie es ist, wenn ein Inventar zugrunde gelegt wird, sagt der Wortlaut nicht; das Modell gibt dann `offen`.
* § 1278 Abs 1 Satz 1 sagt „in die Rechte … ein“ ohne Einschränkung, bei den Verbindlichkeiten „soweit diese nicht höchstpersönlich sind“; ob auch höchstpersönliche Rechte übergehen, sagt der Wortlaut nicht (das Modell lässt den Rechtsübergang unbedingt).
* § 1278 Abs 1 sagt „angetretenen oder ihm wenigstens angefallenen“; wann der Anfall vorliegt, regeln die erbrechtlichen Vorschriften (nicht modelliert).
* § 1279 Satz 2 sagt „soweit der Verkäufer darauf Anspruch gehabt hätte“; was für Sachen gilt, die weder als Erbe noch ohne Erbrecht gebühren, sagt der Wortlaut nicht; das Modell gibt dort nichtErfasst.
* § 1280 sagt „Dazu gehören“ bei den abziehbaren Aufwendungen; die Aufzählung ist danach nicht abschließend, das Modell führt die sonstigen Aufwendungen als eigenen Betrag.
* § 1282 sagt „sowohl an den Käufer … als auch an den Erben selbst halten“; ob das als Gesamtschuld oder nur nebeneinander zu verstehen ist, sagt der Wortlaut nicht.
* § 1283 Satz 1 sagt „haftet der Verkäufer für dasselbe“ (das Inventar); wofür genau (Vollständigkeit, Richtigkeit), sagt der Wortlaut nicht. § 1283 Satz 2 sagt „Andernfalls“; ob die Haftung für das Erbrecht und für das Verschulden bei zugrunde gelegtem Inventar entfällt oder daneben besteht, sagt der Wortlaut nicht; das Modell gibt dort `offen`.

## Befunde

* **§ 1278 Abs 1: Der Käufer tritt in die Rechte ein und in die Verbindlichkeiten, soweit diese nicht höchstpersönlich sind (`eintritt_beispiele`); ohne zugrunde gelegtes Inventar ist der Erbschaftskauf ein Glücksvertrag (`gluecksvertrag_ohne_inventar`).**
* **§ 1278 Abs 2: Gültig ist der Erbschaftskauf nur mit Notariatsakt oder Beurkundung durch gerichtliches Protokoll (`form_gdw`); nach der Rechtsprechung gilt das auch für den unentgeltlichen Verzicht zugunsten bestimmter Personen (`formpflicht_lesarten`, `einordnung_beispiele`).**
* **§ 1279: Auf Sachen, die dem Verkäufer aus anderem Grund und auch ohne Erbrecht gebühren, hat der Käufer keinen Anspruch; was der Erbschaft zuwächst, erhält er, soweit der Verkäufer Anspruch gehabt hätte (`anspruch_beispiele`).**
* **§ 1280: Von der Verlassenschaft werden die Aufwendungen abgezogen, Begräbniskosten nur ohne ausdrücklich abweichende Vereinbarung (`begraebnis_nur_ohne_vereinbarung`, `verlassenschaft_beispiele`); mehr Aufwendungen verringern sie (`verlassenschaft_monoton`).**
* **§ 1281: Nur zitiert (Verweis auf die Haftung eines anderen Verwalters).**
* **§ 1282: Käufer und Erbe können beide in Anspruch genommen werden (`beide_haften`); die Erbantrittserklärung des Verkäufers gilt auch für den Käufer (`erbantritt_gilt_fuer_kaeufer`).**
* **§ 1283: Mit zugrunde gelegtem Inventar haftet der Verkäufer für das Inventar, ohne Inventar für die Richtigkeit seines Erbrechts und für sein Verschulden; im jeweils anderen Fall bleibt es offen (`haftung_beispiele`).**

**Annahmen:** (1) Die Tatsachen (Inventar zugrunde gelegt, höchstpersönlich, Betrag in Cent, Entgeltlichkeit) sind Eingaben ohne Voreinstellung. (2) Beträge sind ganze Cent, das Ergebnis des § 1280 kann negativ sein (Überschuldung). (3) Die Einordnung des Verzichts (`einordnung`) setzt voraus, dass die Tatsache ‚Quote fiele den Begünstigten ohnedies zur Gänze an‘ feststeht (RS0025121). (4) Der Beginn des Formgebots schon beim Vertragsabschluss (RS0041430) ist als Bedingung der Gültigkeit nicht eigens modelliert; das Modell prüft nur die Form des Vertrags.

## Nicht modelliert

* § 1281: Verweis auf die Haftung des Verwalters („wie ein anderer Verwalter“); die Verwalterhaftung steht außerhalb dieses Pakets (siehe die Regeln über die Geschäftsführung ohne Auftrag und den Bevollmächtigten). Keine zu berechnende Rechtsfolge, deshalb nur zitiert. Der Paragraph gilt dennoch als erfasst.
* Die Erbantrittserklärung selbst, die Einantwortung, die Erbrechtsklage (RS0007980), das Vorkaufsrecht (RS0024729), die Veräußerung künftiger Erbschaften (RS0016860) und der Gegenstand des Vertrags (RS0022346, RS0012252).
* Die Gewährleistung für Entwährung beim Erbschaftskauf (RS0025418, nur Titel gelesen).
* Der Begriff des Inventars und die Inventarerrichtung (außerhalb dieses Moduls).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1278–1283 ABGB, OGH RS0013018, RS0038221, RS0022350, RS0025410 | `form_gdw`, `formpflicht_lesarten`, `anspruch_beispiele`, `begraebnis_nur_ohne_vereinbarung`, `haftung_beispiele`

namespace AustrianLawLean.ABGB.Erbschaftskauf

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Eintritt und Glücksvertrag (§ 1278 Abs 1 ABGB) -/

/-- Ein Posten, in den der Käufer eintritt. -/
inductive Posten where
  /-- Ein Recht des Verkäufers als Erben. -/
  | recht
  /-- Eine Verbindlichkeit des Verkäufers als Erben. -/
  | verbindlichkeit
  deriving DecidableEq, Repr

/-- § 1278 Abs 1 Satz 1: Der Käufer tritt in die Rechte und in die Verbindlichkeiten des Verkäufers als Erben ein, soweit diese nicht höchstpersönlich sind. -/
def kaeuferTrittEin (p : Posten) (hoechstpersoenlich : Bool) : Bool :=
  match p with
  | .recht => true
  | .verbindlichkeit => !hoechstpersoenlich

/-- **Beispiel (§ 1278 Abs 1 Satz 1):** In Rechte tritt der Käufer ein; in Verbindlichkeiten nur, wenn sie nicht höchstpersönlich sind. -/
theorem eintritt_beispiele :
    kaeuferTrittEin .recht false = true ∧ kaeuferTrittEin .verbindlichkeit false = true ∧
    kaeuferTrittEin .verbindlichkeit true = false := by
  decide

/-- § 1278 Abs 1 Satz 2: Wenn dem Kauf kein Inventar zugrunde gelegt wird, ist auch der Erbschaftskauf ein Glücksvertrag; wurde eines zugrunde gelegt, sagt der Paragraph nichts. -/
def istGluecksvertrag (inventarZugrunde : Bool) : Wertung :=
  if inventarZugrunde then .offen else .ja

/-- **Befund (§ 1278 Abs 1 Satz 2):** Ohne zugrunde gelegtes Inventar ist der Erbschaftskauf ein Glücksvertrag; mit Inventar bleibt es offen, nie „kein Glücksvertrag“. -/
theorem gluecksvertrag_ohne_inventar :
    istGluecksvertrag false = .ja ∧ istGluecksvertrag true = .offen ∧ istGluecksvertrag true ≠ .nein := by
  decide

/-! ## Form (§ 1278 Abs 2 ABGB) -/

/-- Form des Vertrags. -/
inductive Form where
  /-- Notariatsakt. -/
  | notariatsakt
  /-- Beurkundung durch gerichtliches Protokoll. -/
  | gerichtsprotokoll
  /-- Privatschriftlich. -/
  | schriftlich
  /-- Mündlich. -/
  | muendlich
  deriving DecidableEq, Repr

/-- § 1278 Abs 2: Der Erbschaftskauf bedarf zu seiner Gültigkeit eines Notariatsakts oder der Beurkundung durch gerichtliches Protokoll. -/
def formgueltig (f : Form) : Bool :=
  match f with
  | .notariatsakt => true
  | .gerichtsprotokoll => true
  | .schriftlich => false
  | .muendlich => false

/-- **Befund (§ 1278 Abs 2):** Die Form genügt genau dann, wenn es ein Notariatsakt oder ein gerichtliches Protokoll ist. -/
theorem form_gdw (f : Form) : formgueltig f = true ↔ (f = .notariatsakt ∨ f = .gerichtsprotokoll) := by
  cases f <;> simp [formgueltig]

/-- Einordnung einer Erklärung über das Erbrecht. -/
inductive Einordnung where
  /-- Schlichte Ausschlagung nach § 805. -/
  | schlichteAusschlagung
  /-- Erbschaftskauf (entgeltlicher Verzicht zugunsten bestimmter Personen). -/
  | erbschaftskauf
  /-- Erbschaftsschenkung (unentgeltlicher Verzicht zugunsten bestimmter Personen). -/
  | erbschaftsschenkung
  deriving DecidableEq, Repr

/-- RS0013018, RS0025121: Der Verzicht zugunsten bestimmter Personen, denen die Quote des Verzichtenden bei seinem Wegfall nicht zur Gänze angefallen wäre, ist bei Entgeltlichkeit ein Erbschaftskauf, bei Unentgeltlichkeit eine Erbschaftsschenkung; sonst schlichte Ausschlagung. -/
def einordnung (zugunstenBestimmterPersonen quoteFaelltOhnedies entgeltlich : Bool) : Einordnung :=
  if zugunstenBestimmterPersonen = false ∨ quoteFaelltOhnedies = true then .schlichteAusschlagung
  else if entgeltlich then .erbschaftskauf else .erbschaftsschenkung

/-- **Beispiel (RS0013018, RS0025121):** Verzicht zugunsten bestimmter Personen, denen die Quote nicht ohnedies zufiele: entgeltlich Erbschaftskauf, unentgeltlich Erbschaftsschenkung; fiele sie ihnen ohnedies zu, oder ohne Begünstigung: schlichte Ausschlagung. -/
theorem einordnung_beispiele :
    einordnung true false true = .erbschaftskauf ∧ einordnung true false false = .erbschaftsschenkung ∧
    einordnung true true false = .schlichteAusschlagung ∧ einordnung false false true = .schlichteAusschlagung := by
  decide

/-- Lesarten: nur der Wortlaut des § 1278 Abs 2 oder der Wortlaut mit den genannten Rechtssätzen. -/
inductive Lesart where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Der Wortlaut mit der Rechtsprechung. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Ob § 1278 Abs 2 die Form verlangt. -/
inductive Formpflicht where
  /-- Die Form ist erforderlich. -/
  | erforderlich
  /-- Die Regel erfasst den Fall nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1278 Abs 2 mit RS0013018, RS0038221, RS0022350: Der Erbschaftskauf braucht die Form; nach der Rechtsprechung auch die Erbschaftsschenkung. -/
def formpflicht (les : Lesart) (e : Einordnung) : Formpflicht :=
  match e with
  | .erbschaftskauf => .erforderlich
  | .erbschaftsschenkung => match les with
    | .wortlaut => .nichtErfasst
    | .mitRechtsprechung => .erforderlich
  | .schlichteAusschlagung => .nichtErfasst

/-- **Befund (Spannung zu § 1278 Abs 2):** Der Erbschaftskauf braucht die Form in beiden Lesarten; die Erbschaftsschenkung nur mit der Rechtsprechung; die schlichte Ausschlagung nie. -/
theorem formpflicht_lesarten :
    formpflicht .wortlaut .erbschaftskauf = .erforderlich ∧ formpflicht .mitRechtsprechung .erbschaftskauf = .erforderlich ∧
    formpflicht .wortlaut .erbschaftsschenkung = .nichtErfasst ∧ formpflicht .mitRechtsprechung .erbschaftsschenkung = .erforderlich ∧
    formpflicht .wortlaut .schlichteAusschlagung = .nichtErfasst ∧ formpflicht .mitRechtsprechung .schlichteAusschlagung = .nichtErfasst := by
  decide

/-- **Befund (Spannung zu § 1278 Abs 2):** Die Rechtsprechung ergänzt nur: Verlangt schon der Wortlaut die Form, verlangt sie auch die Rechtsprechung. -/
theorem rechtsprechung_nur_mehr_form (e : Einordnung) (h : formpflicht .wortlaut e = .erforderlich) :
    formpflicht .mitRechtsprechung e = .erforderlich := by
  cases e <;> simp_all [formpflicht]

/-! ## Was der Käufer erhält (§ 1279 ABGB) -/

/-- Ergebnis nach § 1279. -/
inductive Ergebnis where
  /-- Der Käufer hat Anspruch. -/
  | kaeuferHatAnspruch
  /-- Der Käufer hat keinen Anspruch. -/
  | kaeuferHatKeinen
  /-- § 1279 sagt nichts dazu. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einer Sache der Verlassenschaft; keine Voreinstellungen. -/
structure Sache where
  /-- Die Sache gebührt dem Verkäufer als Erben. -/
  gebuehrtAlsErbe : Bool
  /-- Sie hätte dem Verkäufer auch ohne Erbrecht gebührt. -/
  gebuehrtAuchOhneErbrecht : Bool
  /-- Sie wächst der Erbschaft selbst zu (etwa durch Ausfall eines Vermächtnisnehmers oder Miterben). -/
  waechstDerErbschaftZu : Bool
  /-- Der Verkäufer hätte darauf Anspruch gehabt. -/
  verkaeuferHaetteAnspruchGehabt : Bool
  deriving DecidableEq, Repr

/-- § 1279: Auf Sachen, die dem Verkäufer nicht als Erben, sondern aus anderem Grund gebühren und ihm auch ohne Erbrecht gebührt hätten, hat der Käufer keinen Anspruch; was der Erbschaft selbst zuwächst, erhält er, soweit der Verkäufer darauf Anspruch gehabt hätte. -/
def anspruch (s : Sache) : Ergebnis :=
  if s.gebuehrtAlsErbe = false ∧ s.gebuehrtAuchOhneErbrecht = true then .kaeuferHatKeinen
  else if s.waechstDerErbschaftZu = true then
    (if s.verkaeuferHaetteAnspruchGehabt then .kaeuferHatAnspruch else .kaeuferHatKeinen)
  else .nichtErfasst

/-- **Beispiel (§ 1279):** Vorausvermächtnis (nicht als Erbe, auch ohne Erbrecht): kein Anspruch; Zuwachs durch Ausfall eines Miterben, auf den der Verkäufer Anspruch gehabt hätte: Anspruch; Zuwachs ohne Anspruch des Verkäufers: keiner; sonst nicht erfasst. -/
theorem anspruch_beispiele :
    anspruch ⟨false, true, false, false⟩ = .kaeuferHatKeinen ∧
    anspruch ⟨true, false, true, true⟩ = .kaeuferHatAnspruch ∧
    anspruch ⟨true, false, true, false⟩ = .kaeuferHatKeinen ∧
    anspruch ⟨true, false, false, false⟩ = .nichtErfasst ∧
    anspruch ⟨false, true, true, true⟩ = .kaeuferHatKeinen := by
  decide

/-! ## Was die Verlassenschaft ist (§ 1280 ABGB) -/

/-- Die Beträge zu § 1280 (Cent); keine Voreinstellungen. -/
structure Rechnung where
  /-- Was der Erbe aus dem Erbrecht erhalten hat (Früchte, Forderungen). -/
  erhalten : Nat
  /-- Bezahlte Schulden. -/
  bezahlteSchulden : Nat
  /-- Schon abgeführte Vermächtnisse. -/
  abgefuehrteVermaechtnisse : Nat
  /-- Steuern, Abgaben und Gerichtsgebühren. -/
  abgaben : Nat
  /-- Sonstige Aufwendungen für den Antritt oder die Verlassenschaft. -/
  sonstigeAufwendungen : Nat
  /-- Begräbniskosten. -/
  begraebniskosten : Nat
  /-- Es wurde ausdrücklich etwas anderes zu den Begräbniskosten vereinbart. -/
  begraebnisAnderesVereinbart : Bool
  deriving DecidableEq, Repr

/-- Die abzuziehenden Aufwendungen (Cent): die Begräbniskosten nur, wenn nicht ausdrücklich etwas anderes vereinbart wurde. -/
def aufwendungen (r : Rechnung) : Nat :=
  r.bezahlteSchulden + r.abgefuehrteVermaechtnisse + r.abgaben + r.sonstigeAufwendungen
    + (if r.begraebnisAnderesVereinbart then 0 else r.begraebniskosten)

/-- § 1280: Was der Erbe aus dem Erbrecht erhält, zählt zur Verlassenschaft; die Aufwendungen werden von ihr abgezogen. Das Ergebnis (Cent) kann negativ sein. -/
def verlassenschaft (r : Rechnung) : Int := (r.erhalten : Int) - aufwendungen r

/-- **Befund (§ 1280):** Die Begräbniskosten werden nur abgezogen, wenn nicht ausdrücklich etwas anderes vereinbart wurde. -/
theorem begraebnis_nur_ohne_vereinbarung (r : Rechnung) :
    aufwendungen { r with begraebnisAnderesVereinbart := false } = aufwendungen { r with begraebnisAnderesVereinbart := true } + r.begraebniskosten := by
  simp only [aufwendungen, ite_true, Bool.false_eq_true, ite_false]
  omega

/-- **Befund (§ 1280):** Mehr Aufwendungen verringern die Verlassenschaft, mehr Erhaltenes erhöht sie. -/
theorem verlassenschaft_monoton (r : Rechnung) (mehrSchulden mehrErhalten : Nat) :
    verlassenschaft { r with bezahlteSchulden := r.bezahlteSchulden + mehrSchulden } + mehrSchulden = verlassenschaft r ∧
    verlassenschaft { r with erhalten := r.erhalten + mehrErhalten } = verlassenschaft r + mehrErhalten := by
  simp only [verlassenschaft, aufwendungen]
  omega

/-- **Beispiel (§ 1280):** Erhalten 10 000 Cent; Schulden 3 000, Vermächtnisse 1 000, Abgaben 500, sonstige 500, Begräbnis 2 000: ohne Vereinbarung 3 000 Cent, bei ausdrücklich anderer Vereinbarung 5 000 Cent; bei erhaltenen 7 000 Cent ohne Vereinbarung genau null (Grenze), bei 6 999 Cent minus 1. -/
theorem verlassenschaft_beispiele :
    verlassenschaft ⟨10000, 3000, 1000, 500, 500, 2000, false⟩ = 3000 ∧
    verlassenschaft ⟨10000, 3000, 1000, 500, 500, 2000, true⟩ = 5000 ∧
    verlassenschaft ⟨7000, 3000, 1000, 500, 500, 2000, false⟩ = 0 ∧
    verlassenschaft ⟨6999, 3000, 1000, 500, 500, 2000, false⟩ = -1 := by
  decide

/-! ## Haftung gegenüber Dritten (§ 1282 ABGB) -/

/-- Wer von den Gläubigern in Anspruch genommen werden kann. -/
inductive Schuldner where
  /-- Der Käufer der Erbschaft. -/
  | kaeufer
  /-- Der Erbe (Verkäufer) selbst. -/
  | erbe
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 1282 Satz 1: Die Erbschaftsgläubiger und Vermächtnisnehmer können sich sowohl an den Käufer der Erbschaft als auch an den Erben selbst halten. -/
def glaeubigerKannHaltenAn (s : Schuldner) : Wertung :=
  match s with
  | .kaeufer => .ja
  | .erbe => .ja
  | .andere => .offen

/-- **Befund (§ 1282 Satz 1):** Käufer und Erbe können beide in Anspruch genommen werden. -/
theorem beide_haften : glaeubigerKannHaltenAn .kaeufer = .ja ∧ glaeubigerKannHaltenAn .erbe = .ja := by
  decide

/-- § 1282 Satz 3: Die Erbantrittserklärung des Verkäufers gilt auch für den Käufer. -/
def erbantrittserklaerungGiltFuer (s : Schuldner) : Wertung :=
  match s with
  | .kaeufer => .ja
  | .erbe => .ja
  | .andere => .offen

/-- **Befund (§ 1282 Satz 3):** Die Erbantrittserklärung des Verkäufers gilt auch für den Käufer. -/
theorem erbantritt_gilt_fuer_kaeufer : erbantrittserklaerungGiltFuer .kaeufer = .ja := by
  decide

/-! ## Haftung des Verkäufers (§ 1283 ABGB) -/

/-- Wofür der Verkäufer haftet; jede Haftung ist eine Wertung. -/
structure Verkaeuferhaftung where
  /-- Haftung für das zugrunde gelegte Inventar. -/
  fuerInventar : Wertung
  /-- Haftung für die Richtigkeit seines Erbrechts, wie er es angegeben hat. -/
  fuerRichtigkeitErbrecht : Wertung
  /-- Haftung für jeden durch sein Verschulden zugefügten Schaden. -/
  fuerVerschuldenSchaden : Wertung
  deriving DecidableEq, Repr

/-- § 1283: Wurde dem Verkauf ein Inventar zugrunde gelegt, haftet der Verkäufer für dasselbe; andernfalls für die Richtigkeit seines Erbrechts und für jeden durch sein Verschulden zugefügten Schaden. Im jeweils anderen Fall sagt der Paragraph nichts: `offen`. -/
def verkaeuferHaftet (inventarZugrunde : Bool) : Verkaeuferhaftung :=
  if inventarZugrunde then ⟨.ja, .offen, .offen⟩ else ⟨.offen, .ja, .ja⟩

/-- **Beispiel (§ 1283):** Mit Inventar: Haftung für das Inventar, sonst offen; ohne Inventar: Haftung für Erbrecht und Verschulden, das Inventar offen. -/
theorem haftung_beispiele :
    verkaeuferHaftet true = ⟨.ja, .offen, .offen⟩ ∧ verkaeuferHaftet false = ⟨.offen, .ja, .ja⟩ := by
  decide

end AustrianLawLean.ABGB.Erbschaftskauf
