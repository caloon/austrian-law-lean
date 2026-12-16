import AustrianLawLean.Grundlagen.Wertung

/-!
# Schriftsätze: elektronische Einbringung, Anwaltspflicht und Verbesserung (§§ 14a, 17, 18 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 14a (`NOR40201332`), § 17 (`NOR40189025`), § 18 (`NOR40189026`).

Das Modul erfasst die Pflicht zur elektronischen Einbringung (Rechtsanwälte und Behörden, soweit sie für zulässig erklärt ist und die technischen Möglichkeiten bestehen, § 14a Abs 4 mit der
Folge eines zu verbessernden Mangels), die Haftung des Bundes für Schäden aus dem Einsatz der Informations- und Kommunikationstechnik samt Beginn und Ende der Haftung bei der Übermittlung (§ 14a
Abs 5), die Anwaltspflicht für bestimmte Klagen, Anträge und Beschwerden mit ihren Ausnahmen (§ 17 Abs 2 und 3) und die Behandlung formmangelhafter Schriftsätze (§ 18). Die Gebühr für Eingaben
steht in `AustrianLawLean.VfGG.Eingabengebuehr`; die Zurückweisung wegen nicht behobener Mängel (§ 19 Abs 3 Z 2 lit c) behandelt `AustrianLawLean.VfGG.Entscheidungsform`. Die Paragraphen, auf die § 17
Abs 2 verweist (§§ 37, 46, 48, 50, 56i, 57, 57a, 62, 62a, 66, 82) und § 24 Abs 2 gehören zu anderen Paketen; sie werden hier nur im Text genannt.

Zitate:
* **§ 14a VfGG:**
  * § 14a Abs 1 Satz 1: „Schriftsätze und Beilagen zu Schriftsätzen, Ausfertigungen von Erledigungen des Verfassungsgerichtshofes sowie Kopien von Schriftsätzen und Beilagen können nach Maßgabe der technischen Möglichkeiten auf folgende Weise wirksam elektronisch eingebracht bzw. übermittelt werden:“
  * § 14a Abs 1 Z 1: „im Weg des elektronischen Rechtsverkehrs oder“
  * § 14a Abs 1 Z 2: „über elektronische Zustelldienste nach den Bestimmungen des 3. Abschnittes des Zustellgesetzes – ZustG, BGBl. Nr. 200/1982.“
  * § 14a Abs 2: „Der Präsident kann nach Anhörung der sonstigen Mitglieder durch Verordnung nach Maßgabe der technischen Möglichkeiten die Einbringung bzw. Übermittlung von Dokumenten im Sinne des Abs. 1 durch Anwendung eines anderen sicheren Verfahrens, das die Authentizität und die Integrität des übermittelten elektronischen Dokuments sicherstellt, insbesondere durch elektronische Vorschreibung im elektronischen Akt oder mit auf der Website www.vfgh.gv.at abrufbaren elektronischen Formblättern, für zulässig erklären.“
  * § 14a Abs 3 Satz 1: „Auf den elektronischen Rechtsverkehr (Abs. 1 Z 1) sind die §§ 89a Abs. 2, 89c Abs. 1 und 89d des Gerichtsorganisationsgesetzes – GOG, RGBl. Nr. 217/1896, sinngemäß anzuwenden.“
  * § 14a Abs 3 Satz 2: „Der Präsident hat nach Anhörung der sonstigen Mitglieder durch Verordnung die nähere Vorgangsweise bei der Einbringung bzw. Übermittlung von Schriftsätzen und von Beilagen zu Schriftsätzen, von Ausfertigungen von Erledigungen des Verfassungsgerichtshofes sowie von Kopien von Schriftsätzen und Beilagen im Weg des elektronischen Rechtsverkehrs (Abs. 1 Z 1) festzulegen; dazu gehören insbesondere Regelungen über die zulässigen elektronischen Formate und Signaturen sowie über die Ausgestaltung der automationsunterstützt hergestellten Ausfertigungen einschließlich der technischen Vorgaben für die elektronische Signatur des Verfassungsgerichtshofes und deren Überprüfung.“
  * § 14a Abs 3 Satz 3: „In der Verordnung kann vorgesehen werden, dass sich die Einbringer einer Übermittlungsstelle zu bedienen haben.“
  * § 14a Abs 4 Satz 1: „Soweit eine elektronische Einbringung von Schriftsätzen und von Beilagen zu Schriftsätzen für zulässig erklärt ist, sind Rechtsanwälte (§ 17 Abs. 2) zu dieser Form der Einbringung verpflichtet.“
  * § 14a Abs 4 Satz 2: „Soweit Behörden über die technischen Möglichkeiten verfügen, sind auch sie zu dieser Form der Einbringung verpflichtet.“
  * § 14a Abs 4 Satz 3: „Ein Verstoß gegen diese Verpflichtung ist wie ein Mangel im Sinne des § 18 zu behandeln, der zu verbessern ist.“
  * § 14a Abs 5 Satz 1: „Für die durch den Einsatz der Informations- und Kommunikationstechnik verursachten Schäden aus Fehlern bei der Führung der Geschäfte des Verfassungsgerichtshofes einschließlich der Angelegenheiten der Justizverwaltung haftet der Bund.“
  * § 14a Abs 5 Satz 2: „Die Haftung ist ausgeschlossen, wenn der Schaden durch ein unabwendbares Ereignis verursacht wird, das weder auf einem Fehler in der Beschaffenheit noch auf einem Versagen der Mittel der automationsunterstützten Datenverarbeitung beruht.“
  * § 14a Abs 5 Satz 3: „Im Übrigen ist das Amtshaftungsgesetz – AHG, BGBl. Nr. 20/1949, anzuwenden.“
  * § 14a Abs 5 Satz 4: „Bei Daten, die an den Verfassungsgerichtshof übermittelt worden sind, haftet der Bund im Fall des Abs. 1 Z 1 ab ihrem Einlangen bei der Bundesrechenzentrum GmbH, sonst ab ihrem Einlangen in den elektronischen Verfügungsbereich des Verfassungsgerichtshofes; bei Daten, die vom Verfassungsgerichtshof zu übermitteln sind, haftet der Bund bis zu ihrem Einlangen in den elektronischen Verfügungsbereich des Empfängers.“
  * § 14a Abs 6: „Der Bundesrechenzentrum GmbH und der ARGE ELAK GmbH & Co OG obliegt nach Maßgabe ihrer maschinellen und personellen Ausstattung die Mitwirkung an der automationsunterstützten Abwicklung von gesetzlichen Aufgaben des Verfassungsgerichtshofes als Auftragsverarbeiter (Art. 4 Z 8 der Verordnung [EU] 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG [Datenschutz-Grundverordnung] – DSGVO, ABl. Nr. L 119 vom 4. 5. 2016, S. 1), soweit dies im Interesse der Zweckmäßigkeit, Einfachheit und Kostenersparnis gelegen ist.“
* **§ 17 VfGG:**
  * § 17 Abs 1 Satz 1: „Alle Schriftsätze und Beilagen können einfach eingebracht werden.“
  * § 17 Abs 1 Satz 2: „Der Referent kann der Partei unter Setzung einer angemessenen Frist die Beibringung so vieler Ausfertigungen in Papierform auftragen, dass jeder nach dem Gesetz zu ladenden Partei (Behörde) ein Exemplar zugestellt werden kann.“
  * § 17 Abs 2: „Klagen gemäß § 37, Anträge gemäß den §§ 46, 48, 50, 57, 57a, 62, 62a und 66 und Beschwerden gemäß den §§ 56i und 82 sind durch einen bevollmächtigten Rechtsanwalt abzufassen und einzubringen (Anwaltspflicht).“
  * § 17 Abs 3 Satz 1: „Der Anwaltspflicht unterliegen nicht“
  * § 17 Abs 3 Z 1: „Anträge der in § 24 Abs. 2 genannten Körperschaften sowie von deren Behörden;“
  * § 17 Abs 3 Z 2: „Anträge gemäß § 62, die von Mitgliedern des Nationalrates, des Bundesrates oder eines Landtages gestellt werden.“
  * § 17 Abs 4: „Die Schriftsätze können auch Rechtsausführungen enthalten.“
* **§ 18 VfGG:**
  * § 18: „Schriftsätze, die den Anforderungen der §§ 15, 17, 57 Abs. 2 letzter Satz, 57a Abs. 3 und 4, 62 Abs. 2 letzter Satz und 62a Abs. 3 und 4 oder anderen durch dieses Gesetz aufgestellten Formerfordernissen nicht entsprechen, sind, sofern die Mängel voraussichtlich zu beheben sind, vom Referenten dem Einbringer zur Verbesserung innerhalb einer Frist zurückzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 14a, 17 und 18 VfGG ohne Treffer. Das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz)
nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des VfGH und des VwGH wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* **Reichweite der Ausnahme nach § 17 Abs 3 Z 1:** Die Ausnahme von der Anwaltspflicht nennt „Anträge“ der in § 24 Abs 2 genannten Körperschaften. Die Anwaltspflicht trifft aber auch Klagen (§ 37) und Beschwerden
  (§§ 56i, 82). Ob eine Klage oder Beschwerde einer solchen Körperschaft ebenfalls ausgenommen ist, sagt der Wortlaut nicht; das Modell sagt dafür `offen` (`anwaltspflicht`).
* **Abs 2 und der Antrag nach § 62 von Mitgliedern allgemeiner Vertretungskörper (Z 2):** Die Ausnahme nennt Mitglieder des Nationalrates, des Bundesrates oder eines Landtages; für Mitglieder
  anderer Vertretungskörper (etwa Gemeinderäte) sagt Z 2 nichts (`offen`).
* **§ 14a Abs 4 Satz 2:** Behörden sind zur elektronischen Einbringung verpflichtet, „soweit Behörden über die technischen Möglichkeiten verfügen“; ob die Einbringung zusätzlich für zulässig erklärt sein muss, sagt der
  Satz nicht ausdrücklich (er folgt auf Satz 1). Das Modell verlangt beides (Annahme).
* **§ 14a Abs 5 Satz 4:** Bei vom Gerichtshof zu übermittelnden Daten haftet der Bund „bis zu ihrem Einlangen“ im Verfügungsbereich des Empfängers; ob er im Augenblick des Einlangens noch haftet, sagt der Satz nicht
  (das Modell: nein, die Haftung endet mit dem Einlangen; Annahme).

## Befunde

* **Elektronische Einbringung (`elektronischePflicht`):** Rechtsanwälte sind verpflichtet, sobald die elektronische Einbringung für zulässig erklärt ist; Behörden außerdem nur, soweit sie die technischen Möglichkeiten haben; andere
  Einbringer trifft die Pflicht nach diesem Absatz nicht (`nicht verpflichtet nach § 14a Abs 4`). Ein Verstoß ist ein Mangel nach § 18 (`verstoss_ist_mangel`).
* **Anwaltspflicht (`anwaltspflicht`):** Klagen nach § 37, Anträge nach den §§ 46, 48, 50, 57, 57a, 62, 62a und 66, Beschwerden nach den §§ 56i und 82; Anträge der Körperschaften nach § 24 Abs 2 und ihrer Behörden sind
  ausgenommen, Anträge nach § 62 von Mitgliedern des Nationalrates, des Bundesrates oder eines Landtages ebenso; andere Schriftsätze unterliegen der Pflicht nicht (`nicht verpflichtet nach § 17 Abs 2`).
* **Verbesserung (`behandlung`):** Ein formmangelhafter Schriftsatz wird dem Einbringer zur Verbesserung innerhalb einer Frist zurückgestellt, wenn der Mangel voraussichtlich zu beheben ist; ist er nicht zu beheben,
  sagt § 18 nichts (`nichtGeregelt`).
* **Haftung des Bundes (`haftetBund`):** Er haftet für Schäden aus Fehlern bei der Führung der Geschäfte, außer wenn der Schaden durch ein unabwendbares Ereignis verursacht wird, das weder auf einem Fehler in der Beschaffenheit
  noch auf einem Versagen der Mittel der Datenverarbeitung beruht; die Haftung für übermittelte Daten beginnt beim Einlangen bei der Bundesrechenzentrum GmbH (im elektronischen Rechtsverkehr) bzw. im
  Verfügungsbereich des Gerichtshofes (`haftungsabschnitt`).

**Annahmen:**

* Wer „Behörde“ ist und wer als Körperschaft nach § 24 Abs 2 gilt, entscheidet der Aufrufer (Eingabe); das Modell prüft es nicht.
* Die Haftung nach § 14a Abs 5 setzt einen Schaden und die Verursachung durch den Einsatz der Informations- und Kommunikationstechnik voraus; beides sind Eingaben.

## Mutationstest

`tools/mutiere.py`: 51 Mutanten, 50 gültig, 49 getötet, 1 überlebt, 1 ungültig. Der Überlebende vertauscht Argumente in `haftetBund` (`Wertung.und`/`Wertung.nicht`, gleichwertig durch die Kommutativität).

## Nicht modelliert

* @nicht-modelliert p14a/abs3/satz1: Verweisung auf §§ 89a Abs 2, 89c Abs 1 und 89d GOG für den elektronischen Rechtsverkehr (sinngemäß); der Inhalt steht im GOG.
* @nicht-modelliert p14a/abs3/satz2: Verordnungsermächtigung des Präsidenten (nähere Vorgangsweise, Formate, Signaturen); der Inhalt steht in der Verordnung, nicht im Gesetz.
* @nicht-modelliert p14a/abs3/satz3: Ermächtigung („kann vorgesehen werden“), dass sich Einbringer einer Übermittlungsstelle zu bedienen haben, ohne Voraussetzung im Gesetz.
* @nicht-modelliert p14a/abs6: Mitwirkung der Bundesrechenzentrum GmbH und der ARGE ELAK GmbH & Co OG als Auftragsverarbeiter nach Maßgabe ihrer Ausstattung und im Interesse von Zweckmäßigkeit, Einfachheit und Kostenersparnis: Aufgabenzuweisung ohne prüfbare Größe.
* @nicht-modelliert p17/abs1/satz1: Zulässigkeit einfacher Einbringung ohne Voraussetzung und ohne Rechenregel (Erleichterung).
* @nicht-modelliert p17/abs1/satz2: Ermessen des Referenten („kann … unter Setzung einer angemessenen Frist“) ohne messbare Größe; die Frist ist „angemessen“ (Wertung) und nicht beziffert.
* @nicht-modelliert p17/abs4: Zulässigkeit von Rechtsausführungen in Schriftsätzen ohne Voraussetzung oder Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a, 17, 18 VfGG (elektronische Einbringung, Haftung, Anwaltspflicht, Behandlung der Schriftsätze) | `verstoss_ist_mangel`, `anwaltspflicht_ausnahmen`, `behandlung_beispiele`

namespace AustrianLawLean.VfGG.Schriftsaetze

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Elektronische Einbringung (§ 14a) -/

/-- Wer einbringt. -/
inductive Einbringer where
  /-- Ein Rechtsanwalt (§ 17 Abs 2). -/
  | rechtsanwalt
  /-- Eine Behörde. -/
  | behoerde
  /-- Jeder andere Einbringer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 14a Abs 4 Satz 1 und 2:** Soweit die elektronische Einbringung für zulässig erklärt ist, sind Rechtsanwälte zu ihr verpflichtet; Behörden, soweit sie auch über die technischen Möglichkeiten verfügen. Andere
Einbringer trifft die Pflicht nach diesem Absatz nicht.
@key p14a/abs4/satz1
@key p14a/abs4/satz2 -/
def elektronischePflicht (e : Einbringer) (fuerZulaessigErklaert technischeMoeglichkeiten : Bool) : Bool :=
  match e with
  | .rechtsanwalt => fuerZulaessigErklaert
  | .behoerde => fuerZulaessigErklaert && technischeMoeglichkeiten
  | .andere => false

/-- **§ 14a Abs 4 Satz 3:** Ein Verstoß gegen die Pflicht ist wie ein Mangel im Sinn des § 18 zu behandeln, der zu verbessern ist: Die Pflicht ist verletzt, wenn sie besteht und nicht elektronisch eingebracht
wurde; das ist ein Mangel.
@key p14a/abs4/satz3 -/
def verstossIstMangel (pflicht elektronischEingebracht : Bool) : Bool := pflicht && !elektronischEingebracht

/-- **§ 14a Abs 1:** Schriftsätze, Beilagen, Ausfertigungen und Kopien können nach Maßgabe der technischen Möglichkeiten wirksam im elektronischen Rechtsverkehr oder über elektronische Zustelldienste eingebracht
werden (Wirksamkeit nur über einen der beiden Wege oder, nach Abs 2, ein anderes sicheres Verfahren).
@key p14a/abs1/satz1
@key p14a/abs1/z1
@key p14a/abs1/z2
@key p14a/abs2 -/
def elektronischWirksam (technischeMoeglichkeiten rechtsverkehr zustelldienst anderesVerfahrenZugelassen : Bool) : Bool :=
  technischeMoeglichkeiten && (rechtsverkehr || zustelldienst || anderesVerfahrenZugelassen)

/-- Wo sich Daten bei der Übermittlung befinden (in der Reihenfolge der Übermittlung). -/
inductive Standort where
  /-- Beim Absender. -/
  | beimAbsender
  /-- Bei der Bundesrechenzentrum GmbH (nur im elektronischen Rechtsverkehr). -/
  | beiBundesrechenzentrum
  /-- Im elektronischen Verfügungsbereich des Verfassungsgerichtshofes. -/
  | imVerfuegungsbereichGerichtshof
  /-- Im elektronischen Verfügungsbereich des Empfängers (bei Daten vom Gerichtshof). -/
  | imVerfuegungsbereichEmpfaenger
  deriving DecidableEq, Repr

/-- Die Richtung der Übermittlung. -/
inductive Richtung where
  /-- An den Gerichtshof im elektronischen Rechtsverkehr. -/
  | anGerichtshofRechtsverkehr
  /-- An den Gerichtshof auf einem anderen Weg. -/
  | anGerichtshofSonst
  /-- Vom Gerichtshof an den Empfänger. -/
  | vomGerichtshof
  deriving DecidableEq, Repr

/-- **§ 14a Abs 5 Satz 4:** Bei Daten an den Gerichtshof haftet der Bund im elektronischen Rechtsverkehr ab dem Einlangen bei der Bundesrechenzentrum GmbH, sonst ab dem Einlangen im Verfügungsbereich
des Gerichtshofes; bei Daten vom Gerichtshof bis zum Einlangen im Verfügungsbereich des Empfängers (Annahme: mit dem Einlangen endet die Haftung). Für den Standort, an dem der Satz nichts sagt, `offen`
(etwa Daten beim Absender, oder bei der Bundesrechenzentrum außerhalb des elektronischen Rechtsverkehrs).
@key p14a/abs5/satz4 -/
def haftungsabschnitt (r : Richtung) (s : Standort) : Wertung :=
  match r with
  | .anGerichtshofRechtsverkehr =>
    match s with
    | .beimAbsender => .nein
    | .beiBundesrechenzentrum => .ja
    | .imVerfuegungsbereichGerichtshof => .ja
    | .imVerfuegungsbereichEmpfaenger => .offen
  | .anGerichtshofSonst =>
    match s with
    | .beimAbsender => .nein
    | .beiBundesrechenzentrum => .offen
    | .imVerfuegungsbereichGerichtshof => .ja
    | .imVerfuegungsbereichEmpfaenger => .offen
  | .vomGerichtshof =>
    match s with
    | .beimAbsender => .ja
    | .beiBundesrechenzentrum => .ja
    | .imVerfuegungsbereichGerichtshof => .ja
    | .imVerfuegungsbereichEmpfaenger => .nein

/-- **§ 14a Abs 5 Satz 1 bis 3:** Der Bund haftet für Schäden aus Fehlern bei der Führung der Geschäfte durch den Einsatz der Informations- und Kommunikationstechnik; ausgeschlossen ist die Haftung, wenn der
Schaden durch ein unabwendbares Ereignis verursacht wird, das weder auf einem Fehler in der Beschaffenheit noch auf einem Versagen der Mittel der Datenverarbeitung beruht. Im Übrigen gilt das AHG.
@key p14a/abs5/satz1
@key p14a/abs5/satz2
@key p14a/abs5/satz3 -/
def haftetBund (fehlerBeiGeschaeftsfuehrung unabwendbaresEreignis beruhtAufFehlerOderVersagen : Wertung) : Wertung :=
  Wertung.und fehlerBeiGeschaeftsfuehrung (Wertung.nicht (Wertung.und unabwendbaresEreignis (Wertung.nicht beruhtAufFehlerOderVersagen)))

/-! ## Anwaltspflicht (§ 17) -/

/-- Die Art des Schriftsatzes (für § 17 Abs 2). -/
inductive Schriftsatzart where
  /-- Klage nach § 37. -/
  | klage37
  /-- Antrag nach § 46. -/
  | antrag46
  /-- Antrag nach § 48. -/
  | antrag48
  /-- Antrag nach § 50. -/
  | antrag50
  /-- Antrag nach § 57. -/
  | antrag57
  /-- Antrag nach § 57a. -/
  | antrag57a
  /-- Antrag nach § 62. -/
  | antrag62
  /-- Antrag nach § 62a. -/
  | antrag62a
  /-- Antrag nach § 66. -/
  | antrag66
  /-- Beschwerde nach § 56i. -/
  | beschwerde56i
  /-- Beschwerde nach § 82. -/
  | beschwerde82
  /-- Jeder andere Schriftsatz. -/
  | andere
  deriving DecidableEq, Repr

/-- Gehört der Schriftsatz zu denen, die § 17 Abs 2 der Anwaltspflicht unterwirft? -/
def untersteht : Schriftsatzart → Bool
  | .andere => false
  | _ => true

/-- Ist der Schriftsatz ein Antrag (nicht Klage, nicht Beschwerde)? -/
def istAntrag : Schriftsatzart → Bool
  | .antrag46 | .antrag48 | .antrag50 | .antrag57 | .antrag57a | .antrag62 | .antrag62a | .antrag66 => true
  | _ => false

/-- Wer den Schriftsatz einbringt (für § 17 Abs 3). -/
inductive Antragsteller where
  /-- Eine Körperschaft nach § 24 Abs 2 oder eine ihrer Behörden. -/
  | koerperschaftNach24Abs2
  /-- Ein Mitglied des Nationalrates, des Bundesrates oder eines Landtages. -/
  | mitgliedNationalratBundesratLandtag
  /-- Ein anderer Einbringer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 17 Abs 2 und 3:** Die Klagen nach § 37, die Anträge nach den §§ 46, 48, 50, 57, 57a, 62, 62a und 66 und die Beschwerden nach den §§ 56i und 82 sind durch einen bevollmächtigten Rechtsanwalt abzufassen und
einzubringen (Anwaltspflicht). Nicht unterliegen ihr Anträge der Körperschaften nach § 24 Abs 2 und ihrer Behörden (Z 1) und Anträge nach § 62 von Mitgliedern des Nationalrates, des Bundesrates oder eines
Landtages (Z 2). Für eine Klage oder Beschwerde einer Körperschaft nennt Z 1 nichts (`offen`).
@key p17/abs2
@key p17/abs3/satz1
@key p17/abs3/z1
@key p17/abs3/z2 -/
def anwaltspflicht (s : Schriftsatzart) (a : Antragsteller) : Wertung :=
  if !untersteht s then .nein
  else match a with
    | .koerperschaftNach24Abs2 => if istAntrag s then .nein else .offen
    | .mitgliedNationalratBundesratLandtag => if s = .antrag62 then .nein else .ja
    | .andere => .ja

/-! ## Verbesserung (§ 18) -/

/-- Wie ein Schriftsatz behandelt wird. -/
inductive Behandlung where
  /-- Kein Formmangel. -/
  | keinMangel
  /-- Dem Einbringer zur Verbesserung innerhalb einer Frist zurückzustellen. -/
  | zurueckstellenZurVerbesserung
  /-- Der Mangel ist voraussichtlich nicht zu beheben; § 18 sagt dazu nichts. -/
  | nichtGeregelt
  /-- Die Behebbarkeit ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 18:** Schriftsätze, die den Formerfordernissen nicht entsprechen, sind, sofern die Mängel voraussichtlich zu beheben sind, vom Referenten dem Einbringer zur Verbesserung innerhalb einer Frist zurückzustellen.
Ohne Mangel nichts; ist der Mangel nicht zu beheben, bleibt es ungeregelt.
@key p18/t1 -/
def behandlung (formmangel : Bool) (behebbar : Wertung) : Behandlung :=
  if !formmangel then .keinMangel
  else match behebbar with
    | .ja => .zurueckstellenZurVerbesserung
    | .nein => .nichtGeregelt
    | .offen => .offen

/-! ## Sätze und Beispiele -/

/-- Pflicht zur elektronischen Einbringung: Rechtsanwälte mit Zulassung, Behörden zusätzlich mit technischen Möglichkeiten, andere nie. -/
theorem elektronisch_beispiele :
    elektronischePflicht .rechtsanwalt true false = true ∧ elektronischePflicht .rechtsanwalt false true = false ∧
    elektronischePflicht .behoerde true true = true ∧ elektronischePflicht .behoerde true false = false ∧
    elektronischePflicht .behoerde false true = false ∧ elektronischePflicht .andere true true = false := by decide

/-- Der Verstoß gegen die Pflicht ist ein Mangel: nur wenn die Pflicht besteht und nicht elektronisch eingebracht wurde. -/
theorem verstoss_ist_mangel :
    verstossIstMangel true false = true ∧ verstossIstMangel true true = false ∧ verstossIstMangel false false = false ∧
    verstossIstMangel false true = false := by decide

/-- Der Verstoß führt zur Behandlung nach § 18: Ein Mangel, der behebbar ist, wird zur Verbesserung zurückgestellt. -/
theorem verstoss_fuehrt_zur_verbesserung :
    behandlung (verstossIstMangel true false) .ja = .zurueckstellenZurVerbesserung ∧
    behandlung (verstossIstMangel true true) .ja = .keinMangel := by decide

/-- Elektronische Wirksamkeit: braucht die technischen Möglichkeiten und einen zugelassenen Weg. -/
theorem wirksam_beispiele :
    elektronischWirksam true true false false = true ∧ elektronischWirksam true false true false = true ∧
    elektronischWirksam true false false true = true ∧ elektronischWirksam true false false false = false ∧
    elektronischWirksam false true true true = false := by decide

/-- Haftungsabschnitt: alle Richtungen und Standorte. -/
theorem haftung_beispiele :
    haftungsabschnitt .anGerichtshofRechtsverkehr .beimAbsender = .nein ∧ haftungsabschnitt .anGerichtshofRechtsverkehr .beiBundesrechenzentrum = .ja ∧
    haftungsabschnitt .anGerichtshofRechtsverkehr .imVerfuegungsbereichGerichtshof = .ja ∧
    haftungsabschnitt .anGerichtshofSonst .beimAbsender = .nein ∧ haftungsabschnitt .anGerichtshofSonst .beiBundesrechenzentrum = .offen ∧
    haftungsabschnitt .anGerichtshofSonst .imVerfuegungsbereichGerichtshof = .ja ∧
    haftungsabschnitt .vomGerichtshof .imVerfuegungsbereichGerichtshof = .ja ∧ haftungsabschnitt .vomGerichtshof .imVerfuegungsbereichEmpfaenger = .nein ∧
    haftungsabschnitt .vomGerichtshof .beimAbsender = .ja ∧ haftungsabschnitt .vomGerichtshof .beiBundesrechenzentrum = .ja ∧
    haftungsabschnitt .anGerichtshofRechtsverkehr .imVerfuegungsbereichEmpfaenger = .offen ∧
    haftungsabschnitt .anGerichtshofSonst .imVerfuegungsbereichEmpfaenger = .offen := by decide

/-- Haftung des Bundes: Fehler und kein ausschließendes unabwendbares Ereignis; ein unabwendbares Ereignis ohne Fehler oder Versagen schließt aus; ohne Fehler keine Haftung. -/
theorem haftet_beispiele :
    haftetBund .ja .nein .nein = .ja ∧ haftetBund .ja .ja .nein = .nein ∧ haftetBund .ja .ja .ja = .ja ∧ haftetBund .ja .nein .ja = .ja ∧
    haftetBund .nein .nein .nein = .nein ∧ haftetBund .ja .offen .nein = .offen ∧ haftetBund .offen .nein .nein = .offen ∧
    haftetBund .ja .ja .offen = .offen ∧ haftetBund .nein .offen .offen = .nein := by decide

/-- Anwaltspflicht: jede Art mit einem anderen Einbringer ja; „andere“ Schriftsätze nein. -/
theorem anwaltspflicht_arten :
    anwaltspflicht .klage37 .andere = .ja ∧ anwaltspflicht .antrag46 .andere = .ja ∧ anwaltspflicht .antrag48 .andere = .ja ∧
    anwaltspflicht .antrag50 .andere = .ja ∧ anwaltspflicht .antrag57 .andere = .ja ∧ anwaltspflicht .antrag57a .andere = .ja ∧
    anwaltspflicht .antrag62 .andere = .ja ∧ anwaltspflicht .antrag62a .andere = .ja ∧ anwaltspflicht .antrag66 .andere = .ja ∧
    anwaltspflicht .beschwerde56i .andere = .ja ∧ anwaltspflicht .beschwerde82 .andere = .ja ∧ anwaltspflicht .andere .andere = .nein := by decide

/-- Ausnahmen: Körperschaften bei Anträgen nein, bei Klagen und Beschwerden offen; Mitglieder der Vertretungskörper nur beim Antrag nach § 62 nein (nicht bei § 62a oder anderen Anträgen); andere Schriftsätze nie. -/
theorem anwaltspflicht_ausnahmen :
    anwaltspflicht .antrag46 .koerperschaftNach24Abs2 = .nein ∧ anwaltspflicht .antrag62 .koerperschaftNach24Abs2 = .nein ∧
    anwaltspflicht .klage37 .koerperschaftNach24Abs2 = .offen ∧ anwaltspflicht .beschwerde82 .koerperschaftNach24Abs2 = .offen ∧
    anwaltspflicht .beschwerde56i .koerperschaftNach24Abs2 = .offen ∧ anwaltspflicht .andere .koerperschaftNach24Abs2 = .nein ∧
    anwaltspflicht .antrag62 .mitgliedNationalratBundesratLandtag = .nein ∧ anwaltspflicht .antrag62a .mitgliedNationalratBundesratLandtag = .ja ∧
    anwaltspflicht .antrag46 .mitgliedNationalratBundesratLandtag = .ja ∧ anwaltspflicht .klage37 .mitgliedNationalratBundesratLandtag = .ja ∧
    anwaltspflicht .andere .mitgliedNationalratBundesratLandtag = .nein := by decide

/-- Die Anträge, die zu den Anträgen zählen, sind genau die acht genannten. -/
theorem antraege_beispiele :
    istAntrag .antrag46 = true ∧ istAntrag .antrag66 = true ∧ istAntrag .antrag62a = true ∧ istAntrag .klage37 = false ∧
    istAntrag .beschwerde56i = false ∧ istAntrag .beschwerde82 = false ∧ istAntrag .andere = false := by decide

/-- Verbesserung: alle Ausgänge. -/
theorem behandlung_beispiele :
    behandlung false .ja = .keinMangel ∧ behandlung false .nein = .keinMangel ∧ behandlung false .offen = .keinMangel ∧
    behandlung true .ja = .zurueckstellenZurVerbesserung ∧ behandlung true .nein = .nichtGeregelt ∧ behandlung true .offen = .offen := by decide

end AustrianLawLean.VfGG.Schriftsaetze
