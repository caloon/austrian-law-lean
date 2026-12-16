import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Erwachsenenschutz

/-!
# Erwachsenenvertretung: Selbstbestimmung, Nachrang der Vertretung, Eignung, Verfügung (§§ 239, 240, 241, 243, 244 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Sechstes Hauptstück „Von der Vorsorgevollmacht und der Erwachsenenvertretung“, Erster Abschnitt „Allgemeine Bestimmungen“: § 239 (`NOR40193045`, Überschrift „Selbstbestimmung“), § 240 (`NOR40193046`, „Nachrang der Stellvertretung“), § 241 (`NOR40193047`, „Selbstbestimmung trotz Stellvertretung“), § 243 (`NOR40193049`, „Eignung“), § 244 (`NOR40193050`, „Erwachsenenvertreter-Verfügung“). Die Vertretungsarten, ihr Beginn und Ende (§§ 242, 245, 246) und die Reihenfolge der Bestellung (§ 274 Abs 1 bis 4) stehen schon in `ABGB.Erwachsenenschutz`; die Behandlung (§§ 252 bis 257) in `ABGB.ErwachsenenschutzBehandlung`. Pflichten des Vertreters (§§ 247 bis 251, 259) in `ABGB.ErwachsenenvertreterPflichten`, Bestellung und Wirkungsbereich (§§ 261, 265, 272 bis 275) in `ABGB.ErwachsenenvertretungBestellung`.

Zitate:
* **§ 239 ABGB:** „(1) Im rechtlichen Verkehr ist dafür Sorge zu tragen, dass volljährige Personen, die aufgrund einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung in ihrer Entscheidungsfähigkeit eingeschränkt sind, möglichst selbständig, erforderlichenfalls mit entsprechender Unterstützung, ihre Angelegenheiten selbst besorgen können. (2) Unterstützung kann insbesondere durch die Familie, andere nahe stehende Personen, Pflegeeinrichtungen, Einrichtungen der Behindertenhilfe und soziale und psychosoziale Dienste, Gruppen von Gleichgestellten, Beratungsstellen oder im Rahmen eines betreuten Kontos oder eines Vorsorgedialogs geleistet werden.“
* **§ 240 ABGB:** „(1) Die in § 239 Abs. 1 genannten Personen nehmen nur dann durch einen Vertreter am Rechtsverkehr teil, wenn sie dies selbst vorsehen oder eine Vertretung zur Wahrung ihrer Rechte und Interessen unvermeidlich ist. Sie können durch eine von ihnen bevollmächtigte Person (Vorsorgevollmacht) oder durch einen gewählten oder gesetzlichen oder gerichtlichen Erwachsenenvertreter vertreten werden. (2) Soweit eine volljährige Person bei Besorgung ihrer Angelegenheiten entsprechend unterstützt wird oder selbst, besonders durch eine Vorsorgevollmacht, für deren Besorgung im erforderlichen Ausmaß vorgesorgt hat, darf für sie kein Erwachsenenvertreter tätig werden.“
* **§ 241 ABGB:** „(1) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter hat danach zu trachten, dass die vertretene Person im Rahmen ihrer Fähigkeiten und Möglichkeiten ihre Lebensverhältnisse nach ihren Wünschen und Vorstellungen gestalten kann, und sie, soweit wie möglich, in die Lage zu versetzen, ihre Angelegenheiten selbst zu besorgen. (2) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter hat die vertretene Person von beabsichtigten, ihre Person oder ihr Vermögen betreffenden Entscheidungen rechtzeitig zu verständigen und ihr die Möglichkeit zu geben, sich dazu in angemessener Frist zu äußern. Die Äußerung der vertretenen Person ist zu berücksichtigen, es sei denn, ihr Wohl wäre hierdurch erheblich gefährdet.“
* **§ 243 Abs 1 ABGB:** „Als Vorsorgebevollmächtigter und Erwachsenenvertreter darf nicht eingesetzt werden, wer 1. schutzberechtigt im Sinn des § 21 Abs. 1 ist, 2. eine dem Wohl der volljährigen Person förderliche Ausübung der Vertretung nicht erwarten lässt, etwa wegen einer strafgerichtlichen Verurteilung, oder 3. in einem Abhängigkeitsverhältnis oder in einer vergleichbar engen Beziehung zu einer Einrichtung steht, in der sich die volljährige Person aufhält oder von der diese betreut wird.“
* **§ 243 Abs 2 ABGB:** „Eine Person darf nur so viele Vorsorgevollmachten und Erwachsenenvertretungen übernehmen, wie sie unter Bedachtnahme auf die damit verbundenen Pflichten, insbesondere jene zur persönlichen Kontaktaufnahme, ordnungsgemäß besorgen kann. Insgesamt darf eine Person – ausgenommen ein Erwachsenenschutzverein (§ 1 ErwSchVG) – nicht mehr als 15 Vorsorgevollmachten und Erwachsenenvertretungen übernehmen. Ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) kann diese Anzahl überschreiten, wenn er aufrecht in der Liste von zur Übernahme von Vorsorgevollmachten und gerichtlichen Erwachsenenvertretungen besonders geeigneten Rechtsanwälten oder Notaren eingetragen ist.“
* **§ 243 Abs 3 ABGB:** „Mehrere Erwachsenenvertreter können für eine Person nur mit jeweils unterschiedlichem Wirkungsbereich eingesetzt und im Österreichischen Zentralen Vertretungsverzeichnis eingetragen werden.“
* **§ 244 Abs 1 ABGB:** „Eine Person kann in einer Erwachsenenvertreter-Verfügung jemanden bezeichnen, der für sie als Erwachsenenvertreter tätig oder nicht tätig werden soll. Die verfügende Person muss hierfür fähig sein, die Bedeutung und Folgen einer Erwachsenenvertretung sowie der Verfügung in Grundzügen zu verstehen, ihren Willen danach zu bestimmen und sich entsprechend zu verhalten.“
* **§ 244 Abs 2 ABGB:** „Die Erwachsenenvertreter-Verfügung muss schriftlich vor einem Notar, Rechtsanwalt oder Mitarbeiter eines Erwachsenenschutzvereins errichtet und im Österreichischen Zentralen Vertretungsverzeichnis eingetragen werden. Hegt die eintragende Person Bedenken gegen das Vorliegen der Entscheidungsfähigkeit der verfügenden Person, so hat sie die Eintragung abzulehnen und bei begründeten Anhaltspunkten für eine Gefährdung des Wohles der volljährigen Person unverzüglich das Pflegschaftsgericht zu verständigen.“
* **§ 244 Abs 3 ABGB:** „Die verfügende Person kann die Erwachsenenvertreter-Verfügung jederzeit widerrufen. Der Widerruf muss von einem Notar, Rechtsanwalt oder Mitarbeiter eines Erwachsenenschutzvereins im Österreichischen Zentralen Vertretungsverzeichnis eingetragen werden. Die Eintragung hat auf Verlangen der vertretenen Person zu erfolgen. Für den Widerruf genügt es, dass die verfügende Person zu erkennen gibt, dass die Verfügung nicht mehr gelten soll. Auf diese Möglichkeiten kann sie nicht verzichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 239 und § 240 (kein Treffer), § 241 (4 Treffer, alle gelesen), § 243 (4 Treffer, alle gelesen), § 244 (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 241, OGH RS0133505** (`ECLI:AT:OGH0002:2021:RS0133505`): »Voraussetzung für die Berücksichtigung eines Wunsches des Betroffenen ist die Feststellung des aktuellen Wunsches des Betroffenen. Dabei ist auf die subjektive Meinung selbst entscheidungsunfähiger vertretener Personen iSd § 241 Abs 2 ABGB Bedacht zu nehmen. Die Frage, was der tatsächliche und aktuelle Wunsch des Betroffenen ist, hängt ebenso von den Umständen des Einzelfalls ab wie die Frage einer allfälligen Gefährdung bei Berücksichtigung dieses Wunsches, sodass im Regelfall keine Rechtsfrage in der von § 62 Abs 1 AußStrG geforderten Qualität vorliegen wird.« Das Modell setzt die Voraussetzung (aktueller Wunsch festgestellt) und die Unabhängigkeit von der Entscheidungsfähigkeit um (`aeusserung_ohne_wunsch_nicht_zu_beruecksichtigen`, `entscheidungsfaehigkeit_unerheblich`).
* **§ 243 Abs 3, OGH RS0132528** (`ECLI:AT:OGH0002:2018:RS0132528`): »Die Bestellung mehrerer gerichtlicher Erwachsenenvertreter für eine Person ist nur nach § 243 Abs 3 ABGB (idF des 2. Erwachsenenschutz-Gesetzes) möglich. Ihre Vertretungsbefugnisse müssen sich jedoch auf verschiedene Angelegenheiten beziehen und dürfen sich nicht – auch nicht teilweise – überschneiden. Aus der Möglichkeit einer Mehrfachbestellung ergibt sich aber noch kein Anspruch des Betroffenen, mehrere Erwachsenenvertreter beigestellt zu bekommen. Es liegt in der einzelfallbezogenen gebundenen Ermessensentscheidung des Gerichts, ob das Wohl des Betroffenen eine Mehrfachbestellung erfordert oder nicht.« Das Modell setzt die Überschneidungsfreiheit um (`mehrere_vertreter_ueberschneidung`).
* **§ 243 Abs 2, OGH RS0133935** (`ECLI:AT:OGH0002:2022:RS0133935`): »Auch wenn für in die Liste nach § 10b RAO eingetragene Rechtsanwälte keine strikte Obergrenze für übernommene Erwachsenenvertretungen (und Vorsorgevollmachten) nominiert ist, ist zum Wohl des Betroffenen auch bei Bestellung eines besonders qualifizierten Rechtsanwalts iSd § 10b RAO bei konkreter Behauptungslage zu prüfen, ob iSd § 10b RAO ausreichende Betreuungsmöglichkeiten des Betroffenen gegeben sind.« Das Modell führt die Prüfung als Wertung (`uebernahme243`).
* **Nicht verwertet:** **RS0099285**, **RS0102456**, **RS0008441** (zu § 241), **RS0102459**, **RS0048919** (zu § 243), **RS0102460**, **RS0048074**, **RS0048071** (zu § 244) betreffen die Fassung vor dem Zweiten Erwachsenenschutz-Gesetz (Vormundschaft, Sachwalterschaft, Jahre 1955 bis 1996).

## Spannungen

### § 243 Abs 2: Listenmitglieder ohne Obergrenze, aber mit Prüfung der Betreuungsmöglichkeiten
**Art:** Ergänzung

**Wortlaut:** § 243 Abs 2 „Insgesamt darf eine Person – ausgenommen ein Erwachsenenschutzverein (§ 1 ErwSchVG) – nicht mehr als 15 Vorsorgevollmachten und Erwachsenenvertretungen übernehmen. Ein Notar (Notariatskandidat) oder Rechtsanwalt (Rechtsanwaltsanwärter) kann diese Anzahl überschreiten, wenn er aufrecht in der Liste von zur Übernahme von Vorsorgevollmachten und gerichtlichen Erwachsenenvertretungen besonders geeigneten Rechtsanwälten oder Notaren eingetragen ist.“ (`NOR40193049`)

**Rechtsprechung:** OGH RS0133935 (`ECLI:AT:OGH0002:2022:RS0133935`): »Auch wenn für in die Liste nach § 10b RAO eingetragene Rechtsanwälte keine strikte Obergrenze für übernommene Erwachsenenvertretungen (und Vorsorgevollmachten) nominiert ist, ist zum Wohl des Betroffenen auch bei Bestellung eines besonders qualifizierten Rechtsanwalts iSd § 10b RAO bei konkreter Behauptungslage zu prüfen, ob iSd § 10b RAO ausreichende Betreuungsmöglichkeiten des Betroffenen gegeben sind.«

**Modell:** `uebernahme243` verbindet die Zahlengrenze mit der Prüfung der Betreuungsmöglichkeiten: Wer in der Liste steht, ist über 15 zulässig, aber nur, wenn die Betreuungsmöglichkeiten nicht feststehend fehlen (`liste_ueber_fuenfzehn_pruefung`). Ohne den Rechtssatz wäre das Ergebnis für Listenmitglieder über 15 immer zulässig (`ohne_pruefung_unbegrenzt`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 240 Abs 2 sagt, für eine unterstützte oder selbst vorsorgende Person „darf für sie kein Erwachsenenvertreter tätig werden“, auch wenn sie selbst einen gewählten Erwachsenenvertreter vorsieht (Abs 1 Satz 1: „wenn sie dies selbst vorsehen“); wie beides zusammenpasst, sagt der Wortlaut nicht. Das Modell führt beide Aussagen getrennt (`teilnahmeDurchVertreter`, `erwachsenenvertreterDarfTaetigSein`).
* § 244 Abs 3 sagt, der Widerruf „muss“ eingetragen werden, aber auch, es „genügt“ zu erkennen zu geben, dass die Verfügung nicht mehr gelten soll; ob der nicht eingetragene Widerruf wirkt, sagt der Wortlaut nicht. Das Modell führt beide Lesarten (`LesartWiderruf`) und beweist, wann sie auseinandergehen (`lesarten_widerruf_weichen_ab_gdw`).
* § 243 Abs 2 Satz 1 sagt „so viele … wie sie … ordnungsgemäß besorgen kann“ (Wertung) und Satz 2 „nicht mehr als 15“ (Zahl); beide gelten nebeneinander (`uebernahme243`).

## Befunde

* **§ 240: Die Teilnahme durch einen Vertreter ist erlaubt, wenn die Person es selbst vorsieht oder die Vertretung unvermeidlich ist; ein Erwachsenenvertreter darf nicht tätig sein, soweit die Person unterstützt wird oder vorgesorgt hat (`teilnahme_gdw`, `unterstuetzt_kein_vertreter`, `vorgesorgt_kein_vertreter`, `erwachsenenvertreter_nur_ohne_unterstuetzung`).**
* **§ 241 Abs 2: Die Äußerung ist zu berücksichtigen, außer das Wohl wäre erheblich gefährdet; ohne festgestellten aktuellen Wunsch gibt es nichts zu berücksichtigen (`aeusserung_ohne_wunsch_nicht_zu_beruecksichtigen`, `entscheidungsfaehigkeit_unerheblich`, `erhebliche_gefaehrdung_keine_beruecksichtigung`); die Verständigung ist rechtzeitig und mit Gelegenheit zur Äußerung zu geben (`verstaendigung_verletzt`).**
* **§ 243: Ausschlussgründe (`geeignet243`), Zahlengrenze 15 mit Grenzfall (`uebernahme243`, `grenze_fuenfzehn`), mehrere Vertreter nur ohne Überschneidung (`mehrere_vertreter_ueberschneidung`).**
* **§ 244: Die Verfügung ist wirksam bei Fähigkeit, Schriftform vor Berufsperson und Eintragung (`verfuegung_wirksam_gdw`); der Verzicht auf den Widerruf ist ausgeschlossen (`verzicht_auf_widerruf_unzulaessig`); der Widerruf wirkt je nach Lesart schon mit Zu-erkennen-Geben oder erst mit Eintragung (`widerrufWirkt`, `lesarten_widerruf_weichen_ab_gdw`).**

**Annahmen:** (1) „Entscheidungsfähigkeit eingeschränkt“, „entsprechend unterstützt“, ‚vorgesorgt im erforderlichen Ausmaß‘, „unvermeidlich“, „Wohl erheblich gefährdet“, ‚förderliche Ausübung zu erwarten‘, „ordnungsgemäß besorgen“ und „Fähigkeit“ sind Wertungen (`Wertung`), nie vorbelegt; Tatsachen wie Volljährigkeit, Schriftform, Eintragung und die Zahl der übernommenen Vertretungen sind Eingaben ohne Voreinstellung. (2) Die Zahl „nicht mehr als 15“ zählt die bisher übernommenen Vertretungen; die Übernahme einer weiteren ist zulässig, wenn die Zahl danach höchstens 15 beträgt (14 bisher: zulässig, 15 bisher: nicht, außer Verein oder Listenmitglied). (3) Die Wirkungsbereiche werden mit dem Katalog des § 269 Abs 1 (`Erwachsenenschutz.Bereich`) beschrieben; zwei Wirkungsbereiche überschneiden sich, wenn sie einen Bereich gemeinsam haben.

## Nicht modelliert

* § 239: Der Grundsatz (Absatz 1) und die Beispiele der Unterstützung (Absatz 2) sind Zielbestimmungen ohne Rechtsfolge; sie sind nur zitiert (die Beispielliste ist nicht abschließend: „insbesondere“).
* § 241 Abs 1: Das „Trachten“ nach Selbstbestimmung ist eine Pflicht ohne bestimmten Inhalt.
* § 243: Wer „schutzberechtigt“ ist (§ 21 Abs 1) und was ein Abhängigkeitsverhältnis zu einer Einrichtung ist; die Eintragung im ÖZVV im Einzelnen und die Liste nach § 10b RAO.
* § 244: Der Inhalt der Verfügung („tätig oder nicht tätig werden“), die Verständigung des Pflegschaftsgerichts, die Eintragung des Widerrufs im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 239, 240, 241, 243, 244 ABGB, OGH RS0133505, RS0132528, RS0133935 | `erwachsenenvertreter_nur_ohne_unterstuetzung`, `entscheidungsfaehigkeit_unerheblich`, `grenze_fuenfzehn`, `liste_ueber_fuenfzehn_pruefung`, `lesarten_widerruf_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.ErwachsenenvertretungGrundsaetze

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.ABGB.Erwachsenenschutz

/-! ## § 240: Nachrang der Stellvertretung -/

/-- § 240 Abs 1 Satz 1: Die Person nimmt nur dann durch einen Vertreter am Rechtsverkehr teil, wenn sie es selbst vorsieht oder eine Vertretung unvermeidlich ist. -/
def teilnahmeDurchVertreter (selbstVorgesehen : Bool) (unvermeidlich : Wertung) : Wertung :=
  oder (ofBool selbstVorgesehen) unvermeidlich

/-- **Befund (§ 240 Abs 1):** Die Teilnahme durch einen Vertreter steht fest genau dann, wenn die Person es selbst vorsieht oder die Unvermeidlichkeit feststeht. -/
theorem teilnahme_gdw (s : Bool) (u : Wertung) :
    teilnahmeDurchVertreter s u = ja ↔ (s = true ∨ u = ja) := by
  cases s <;> cases u <;> simp [teilnahmeDurchVertreter, Wertung.oder, ofBool]

/-- § 240 Abs 2: Soweit die Person entsprechend unterstützt wird oder selbst im erforderlichen Ausmaß vorgesorgt hat, darf kein Erwachsenenvertreter tätig werden
    (`ja`: er darf tätig sein; `nein`: er darf nicht). -/
def erwachsenenvertreterDarfTaetigSein (unterstuetzt vorgesorgt : Wertung) : Wertung :=
  nicht (oder unterstuetzt vorgesorgt)

/-- **Befund (§ 240 Abs 2):** Wird die Person im erforderlichen Ausmaß unterstützt, darf kein Erwachsenenvertreter tätig werden. -/
theorem unterstuetzt_kein_vertreter (v : Wertung) : erwachsenenvertreterDarfTaetigSein ja v = nein := by
  cases v <;> rfl

/-- **Befund (§ 240 Abs 2 „besonders durch eine Vorsorgevollmacht“):** Hat die Person im erforderlichen Ausmaß vorgesorgt, darf kein Erwachsenenvertreter tätig werden. -/
theorem vorgesorgt_kein_vertreter (u : Wertung) : erwachsenenvertreterDarfTaetigSein u ja = nein := by
  cases u <;> rfl

/-- **Befund (§ 240 Abs 2):** Ein Erwachsenenvertreter darf nur tätig sein, wenn weder Unterstützung noch Vorsorge feststehen. -/
theorem erwachsenenvertreter_nur_ohne_unterstuetzung (u v : Wertung) :
    erwachsenenvertreterDarfTaetigSein u v = ja ↔ (u = nein ∧ v = nein) := by
  cases u <;> cases v <;> simp [erwachsenenvertreterDarfTaetigSein, Wertung.oder, Wertung.nicht]

/-- Beispiele (alle Ausgänge): selbst vorgesehen, unvermeidlich, offen; Vertreter zulässig, unzulässig, offen. -/
theorem nachrang_beispiele :
    teilnahmeDurchVertreter true nein = ja ∧ teilnahmeDurchVertreter false ja = ja ∧ teilnahmeDurchVertreter false nein = nein ∧
    teilnahmeDurchVertreter false offen = offen ∧ erwachsenenvertreterDarfTaetigSein nein nein = ja ∧
    erwachsenenvertreterDarfTaetigSein offen nein = offen ∧ erwachsenenvertreterDarfTaetigSein nein ja = nein := by
  decide

/-! ## § 241 Abs 2: Verständigung und Berücksichtigung der Äußerung -/

/-- § 241 Abs 2 Satz 1: Die vertretene Person ist von beabsichtigten Entscheidungen rechtzeitig zu verständigen und ihr ist Gelegenheit zur Äußerung in angemessener Frist zu geben.
    `true`: die Pflicht ist verletzt. -/
def verstaendigungVerletzt (beabsichtigteEntscheidung rechtzeitigVerstaendigt gelegenheitZurAeusserung : Bool) : Bool :=
  beabsichtigteEntscheidung && !(rechtzeitigVerstaendigt && gelegenheitZurAeusserung)

/-- **Befund (§ 241 Abs 2 Satz 1):** Die Pflicht ist verletzt genau dann, wenn eine Entscheidung beabsichtigt ist und die Verständigung oder die Gelegenheit zur Äußerung fehlt. -/
theorem verstaendigung_verletzt (e r g : Bool) :
    verstaendigungVerletzt e r g = true ↔ (e = true ∧ (r = false ∨ g = false)) := by
  cases e <;> cases r <;> cases g <;> simp [verstaendigungVerletzt]

/-- § 241 Abs 2 Satz 2: Die Äußerung ist zu berücksichtigen, es sei denn, das Wohl wäre erheblich gefährdet; nach RS0133505 setzt das die Feststellung des aktuellen Wunsches
    voraus, unabhängig von der Entscheidungsfähigkeit (daher der ungenutzte Parameter). -/
def aeusserungZuBeruecksichtigen (aktuellerWunschFestgestellt : Bool) (_entscheidungsfaehig : Bool) (wohlErheblichGefaehrdet : Wertung) : Wertung :=
  if aktuellerWunschFestgestellt then nicht wohlErheblichGefaehrdet else nein

/-- **Befund (RS0133505):** Ohne festgestellten aktuellen Wunsch ist nichts zu berücksichtigen, was immer die Gefährdung ist. -/
theorem aeusserung_ohne_wunsch_nicht_zu_beruecksichtigen (e : Bool) (g : Wertung) : aeusserungZuBeruecksichtigen false e g = nein := rfl

/-- **Befund (RS0133505 »selbst entscheidungsunfähiger vertretener Personen«):** Ob die vertretene Person entscheidungsfähig ist, ändert das Ergebnis nicht. -/
theorem entscheidungsfaehigkeit_unerheblich (w : Bool) (g : Wertung) :
    aeusserungZuBeruecksichtigen w true g = aeusserungZuBeruecksichtigen w false g := rfl

/-- **Befund (§ 241 Abs 2 Satz 2):** Bei festgestelltem Wunsch ist die Äußerung zu berücksichtigen, außer das Wohl wäre erheblich gefährdet; ist die Gefährdung offen, bleibt es offen. -/
theorem erhebliche_gefaehrdung_keine_beruecksichtigung (e : Bool) :
    aeusserungZuBeruecksichtigen true e nein = ja ∧ aeusserungZuBeruecksichtigen true e ja = nein ∧
    aeusserungZuBeruecksichtigen true e offen = offen := by
  cases e <;> exact ⟨rfl, rfl, rfl⟩

/-! ## § 243: Eignung -/

/-- § 243 Abs 1: Als Vorsorgebevollmächtigter oder Erwachsenenvertreter darf nicht eingesetzt werden, wer schutzberechtigt ist (Z 1), eine dem Wohl förderliche Ausübung nicht erwarten lässt
    (Z 2) oder in einem Abhängigkeitsverhältnis zu einer Einrichtung steht (Z 3). `ja`: geeignet. -/
def geeignet243 (schutzberechtigt : Bool) (foerderlicheAusuebungZuErwarten : Wertung) (abhaengigVonEinrichtung : Bool) : Wertung :=
  und (und (ofBool (!schutzberechtigt)) foerderlicheAusuebungZuErwarten) (ofBool (!abhaengigVonEinrichtung))

/-- **Befund (§ 243 Abs 1):** Geeignet ist, wer nicht schutzberechtigt ist, von dem eine förderliche Ausübung zu erwarten ist und der nicht abhängig ist. -/
theorem geeignet243_gdw (s : Bool) (f : Wertung) (a : Bool) : geeignet243 s f a = ja ↔ (s = false ∧ f = ja ∧ a = false) := by
  cases s <;> cases f <;> cases a <;> simp [geeignet243, Wertung.und, ofBool]

/-- **Befund (§ 243 Abs 1, feststehend schlägt offen):** Ein feststehender Ausschlussgrund (Z 1 oder 3) schließt die Eignung aus, auch wenn die förderliche Ausübung offen ist. -/
theorem ausschlussgrund_schlaegt_offen (f : Wertung) (x : Bool) : geeignet243 true f x = nein ∧ geeignet243 false f true = nein := by
  cases f <;> cases x <;> exact ⟨rfl, rfl⟩

/-- § 243 Abs 2: Zulässigkeit der Übernahme einer weiteren Vertretung, wenn bisher `bisher` übernommen sind: Erwachsenenschutzverein ohne Grenze; Listenmitglied (Notar, Rechtsanwalt)
    über 15 nur bei ausreichenden Betreuungsmöglichkeiten (RS0133935); sonst höchstens 15, jeweils auch nur, soweit ordnungsgemäß besorgbar (Wertung). -/
def uebernahme243 (bisher : Nat) (istVerein listenmitglied : Bool) (ordnungsgemaessBesorgbar betreuungsmoeglichkeiten : Wertung) : Wertung :=
  if istVerein then ordnungsgemaessBesorgbar
  else if bisher + 1 ≤ 15 then ordnungsgemaessBesorgbar
  else if listenmitglied then und ordnungsgemaessBesorgbar betreuungsmoeglichkeiten
  else nein

/-- **Befund (§ 243 Abs 2 „nicht mehr als 15“):** Grenzfälle: Mit 14 bisher ist die 15. Übernahme (bei ordnungsgemäßer Besorgung) zulässig, mit 15 bisher nicht, außer
    Verein oder Listenmitglied. -/
theorem grenze_fuenfzehn :
    uebernahme243 14 false false ja ja = ja ∧ uebernahme243 15 false false ja ja = nein ∧ uebernahme243 15 true false ja ja = ja ∧
    uebernahme243 15 false true ja ja = ja ∧ uebernahme243 100 false false ja ja = nein := by
  decide

/-- **Befund (§ 243 Abs 2, RS0133935):** Ein Listenmitglied über 15 ist nur zulässig, wenn die Betreuungsmöglichkeiten nicht feststehend fehlen; fehlen sie, ist es unzulässig. -/
theorem liste_ueber_fuenfzehn_pruefung :
    uebernahme243 20 false true ja nein = nein ∧ uebernahme243 20 false true ja ja = ja ∧ uebernahme243 20 false true ja offen = offen := by
  decide

/-- **Befund (Spannung zu § 243 Abs 2):** Ohne die Prüfung nach RS0133935 wäre ein Listenmitglied über 15 stets zulässig; mit ihr nicht. -/
theorem ohne_pruefung_unbegrenzt :
    uebernahme243 20 false true ja nein ≠ ja ∧ ∀ b : Nat, uebernahme243 b false true ja ja = ja := by
  refine ⟨by decide, fun b => ?_⟩
  unfold uebernahme243
  by_cases h : b + 1 ≤ 15 <;> simp [h, Wertung.und]

/-- **Befund (§ 243 Abs 2 Satz 1):** In keinem Fall ist die Übernahme zulässig, wenn die ordnungsgemäße Besorgung feststehend nicht möglich ist. -/
theorem nicht_besorgbar_nie_zulaessig (b : Nat) (v l : Bool) (t : Wertung) :
    uebernahme243 b v l nein t = nein := by
  unfold uebernahme243
  by_cases h : b + 1 ≤ 15 <;> cases v <;> cases l <;> simp [h, Wertung.und]

/-- § 243 Abs 3: Mehrere Erwachsenenvertreter für eine Person nur mit jeweils unterschiedlichem Wirkungsbereich; nach RS0132528 dürfen sich die Bereiche auch nicht teilweise überschneiden. -/
def mehrereVertreterZulaessig (bereiche1 bereiche2 : List Bereich) : Bool :=
  bereiche1.all (fun b => !bereiche2.contains b)

/-- **Befund (§ 243 Abs 3, RS0132528):** Haben zwei Vertreter auch nur einen Bereich gemeinsam, ist die Bestellung unzulässig; überschneidungsfreie Bereiche sind zulässig. -/
theorem mehrere_vertreter_ueberschneidung :
    mehrereVertreterZulaessig [.vermoegen, .gerichtsverfahren] [.medizin] = true ∧
    mehrereVertreterZulaessig [.vermoegen, .gerichtsverfahren] [.medizin, .gerichtsverfahren] = false ∧
    mehrereVertreterZulaessig [.vermoegen] [.vermoegen] = false ∧ mehrereVertreterZulaessig [] [.vermoegen] = true := by
  decide

/-! ## § 244: Erwachsenenvertreter-Verfügung -/

/-- § 244 Abs 1 und 2: Die Verfügung ist wirksam, wenn die verfügende Person fähig ist (Wertung), sie schriftlich vor einem Notar, Rechtsanwalt oder Mitarbeiter eines
    Erwachsenenschutzvereins errichtet und im ÖZVV eingetragen wurde. -/
def verfuegungWirksam (faehig : Wertung) (schriftlich vorBerufsperson eingetragen : Bool) : Wertung :=
  und faehig (ofBool (schriftlich && vorBerufsperson && eingetragen))

/-- **Befund (§ 244 Abs 1 und 2):** Die Verfügung ist feststehend wirksam genau dann, wenn die Fähigkeit feststeht und Form und Eintragung vorliegen. -/
theorem verfuegung_wirksam_gdw (f : Wertung) (s v e : Bool) :
    verfuegungWirksam f s v e = ja ↔ (f = ja ∧ s = true ∧ v = true ∧ e = true) := by
  cases f <;> cases s <;> cases v <;> cases e <;> simp [verfuegungWirksam, Wertung.und, ofBool]

/-- **Befund (§ 244 Abs 2, feststehend schlägt offen):** Fehlt die Eintragung, ist die Verfügung unwirksam, auch wenn die Fähigkeit offen ist. -/
theorem ohne_eintragung_unwirksam (f : Wertung) (s v : Bool) : verfuegungWirksam f s v false = nein := by
  cases f <;> cases s <;> cases v <;> rfl

/-- § 244 Abs 3 Satz 5: Auf die Möglichkeit des Widerrufs (und auf die Eintragung) kann die verfügende Person nicht verzichten. -/
def verzichtAufWiderrufMoeglich : Bool := false

/-- **Befund (§ 244 Abs 3 Satz 5):** Der Verzicht auf den Widerruf ist unzulässig. -/
theorem verzicht_auf_widerruf_unzulaessig : verzichtAufWiderrufMoeglich = false := rfl

/-- Wie die Wirkung des Widerrufs gelesen wird (siehe Wortlautfragen). -/
inductive LesartWiderruf where
  /-- „Für den Widerruf genügt es, dass die verfügende Person zu erkennen gibt, dass die Verfügung nicht mehr gelten soll.“ -/
  | erkennenGenuegt
  /-- „Der Widerruf muss … im Österreichischen Zentralen Vertretungsverzeichnis eingetragen werden.“ Erst mit der Eintragung wirkt er. -/
  | eintragungNoetig
  deriving DecidableEq, Repr

/-- § 244 Abs 3: Wirkt der Widerruf nach der Lesart? -/
def widerrufWirkt (l : LesartWiderruf) (zuErkennenGegeben eingetragen : Bool) : Bool :=
  match l with
  | .erkennenGenuegt => zuErkennenGegeben
  | .eintragungNoetig => zuErkennenGegeben && eingetragen

/-- **Befund (§ 244 Abs 3):** Die Lesarten gehen genau dann auseinander, wenn der Widerruf zu erkennen gegeben, aber nicht eingetragen ist. -/
theorem lesarten_widerruf_weichen_ab_gdw (z e : Bool) :
    widerrufWirkt .erkennenGenuegt z e ≠ widerrufWirkt .eintragungNoetig z e ↔ (z = true ∧ e = false) := by
  cases z <;> cases e <;> simp [widerrufWirkt]

/-- Beispiele (alle Ausgänge): wirksame Verfügung, fehlende Form, offene Fähigkeit; Widerruf ohne Eintragung in beiden Lesarten. -/
theorem verfuegung_beispiele :
    verfuegungWirksam ja true true true = ja ∧ verfuegungWirksam ja false true true = nein ∧ verfuegungWirksam offen true true true = offen ∧
    widerrufWirkt .erkennenGenuegt true false = true ∧ widerrufWirkt .eintragungNoetig true false = false ∧
    widerrufWirkt .eintragungNoetig true true = true := by
  decide

end AustrianLawLean.ABGB.ErwachsenenvertretungGrundsaetze
