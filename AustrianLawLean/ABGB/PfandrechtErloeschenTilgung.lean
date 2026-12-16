import AustrianLawLean.ABGB.Pfandrecht
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pfandrecht: Erlöschen, Tilgung der Schuld, Hypothek und Verfügungsrecht des Eigentümers (§§ 467, 468, 469, 469a, 470 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 467 (`NOR12018194`), § 468 (`NOR12018195`), § 469 (`NOR12018197`), § 469a (`NOR12039920`), § 470 (`NOR12018198`). Begriff, Titel und Erwerb des Pfandrechts stehen in `ABGB.Pfandrecht`, der Pfandvertrag in `ABGB.Pfandvertrag`; die Verwertung (§§ 461 bis 466c) ist nicht Teil dieses Moduls.

Zitate:
* **§ 467 ABGB:** „Wenn die verpfändete Sache zerstört wird; wenn sich der Gläubiger seines Rechtes darauf gesetzmäßig begibt; oder, wenn er sie dem Schuldner ohne Vorbehalt zurückstellt; so erlischt zwar das Pfandrecht, aber die Schuldforderung besteht noch.“
* **§ 468 ABGB:** „Das Pfandrecht erlischt ferner mit der Zeit, auf welche es eingeschränkt war, folglich auch mit dem zeitlichen Rechte des Pfandgebers auf die verpfändete Sache, wenn anders dieser Umstand dem Gläubiger bekannt war, oder aus den öffentlichen Büchern bekannt seyn konnte.“
* **§ 469 ABGB:** „Durch Tilgung der Schuld hört das Pfandrecht auf. Der Pfandgeber ist aber die Schuld nur gegen dem zu tilgen verbunden, daß ihm das Pfand zugleich zurückgestellt werde. Zur Aufhebung einer Hypothek ist die Tilgung der Schuld allein nicht hinreichend. Ein Hypothekargut bleibt so lange verhaftet, bis die Schuld aus den öffentlichen Büchern gelöscht ist. Bis dahin kann der Eigentümer des Gutes auf Grund einer Quittung oder einer anderen, das Erlöschen der Pfandschuld dartuenden Urkunde das Pfandrecht auf eine neue Forderung übertragen, die den Betrag der eingetragenen Pfandforderung nicht übersteigt.“
* **§ 469a ABGB:** „Bei Bestellung des Pfandrechtes kann auf dieses Verfügungsrecht nicht verzichtet werden. Ist jedoch im öffentlichen Buch ein der Hypothek im Rang nachfolgendes oder ihr gleichrangiges, rechtsgeschäftlich bestelltes Recht eingetragen, so kann der Eigentümer über die Hypothek nur dann verfügen, wenn er sich das Verfügungsrecht gegenüber dem Buchberechtigten vertraglich vorbehalten hat und dieser Vorbehalt im öffentlichen Buch bei der Hypothek angemerkt ist.“
* **§ 470 ABGB:** „Wird nach Tilgung der Schuld (§ 469) oder eingetretener Vereinigung (§ 1446), bevor das Pfandrecht bücherlich gelöscht oder die Liegenschaft oder das Pfandrecht übertragen worden ist, das Hypothekargut zwangsweise versteigert oder dessen Zwangsverwaltung bewilligt, so ist bei Verteilung des Erlöses auf dieses Pfandrecht keine Rücksicht zu nehmen. Nur insoweit die durch das Pfandrecht gesicherte Forderung gegen einen Dritten noch fortbesteht oder dem Eigentümer der Ersatz für deren Tilgung gebührt (§ 1358), wird der darauf entfallende Teil dem Eigentümer zugewiesen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 467 (11 Treffer), § 469 (55 Treffer), § 469a (12 Treffer): je die ersten zehn gelesen. § 468 (3 Treffer) und § 470 (1 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 467, OGH RS0010363** (`ECLI:AT:OGH0002:1968:RS0010363`): »Stellt der Gläubiger eine ihm zur Sicherheit übereignete oder verpfändete Sache dem Schuldner ( wenn auch unter Vorbehalt seiner Rechte ) nicht bloß vorübergehend, sondern auf unbestimmte Zeit zurück, so erlischt das Eigentum oder das Pfandrecht am Gegenstand.« Das geht über den Wortlaut („ohne Vorbehalt“) hinaus, siehe Spannungen.
* **§ 467, OGH RS0015189** (`ECLI:AT:OGH0002:1952:RS0015189`, zuletzt 17 Ob 11/25d): »Durch vorübergehende Überlassung des Pfandgegenstandes an den Pfandgeber unter der von letzterem übernommenen Verpflichtung zur Rückstellung auf Verlangen des Gläubigers, jedenfalls bei Nichtzahlung der Schuld am Fälligkeitstag, geht das Pfandrecht nicht verloren.« **RS0011459** (`ECLI:AT:OGH0002:1985:RS0011459`): »Kommt das Pfand dem Pfandgläubiger ohne seinen Willen anhanden, wird es ihm etwa entwendet oder geht es ihm verloren, erlischt das Pfandrecht nicht.«
* **§ 467, OGH RS0087235** (`ECLI:AT:OGH0002:1995:RS0087235`): Ein Gläubiger handle rechtswidrig, wenn er durch Verzicht auf eine dingliche Haftung in die Rückgriffshaftung oder Weitergriffshaftung Mithaftender eingreift; er werde in analoger Anwendung des § 1360 schadenersatzpflichtig. **RS0016491**: Symbolisch erworbene Pfandrechte erlöschen, wenn Einzelstücke mit Duldung des Vertrauensmannes aus dem gekennzeichneten Warenlager in den nicht gekennzeichneten Verkaufsraum gebracht werden. **RS0037821** (Enteignung), **RS0107696**, **RS0011382**, **RS0011366**, **RS0015190**: nicht modelliert.
* **§ 468, OGH RS0011460** (`ECLI:AT:OGH0002:1976:RS0011460`): »Die zeitliche Beschränkung eines Pfandrechtes kann im Grundbuch miteinverleibt werden; nach Ablauf der bestimmten Zeit ist das Pfandrecht im Grundbuch auf ein bloßes Grundbuchsgesuch hin zu löschen.« **RS0002486**, **RS0002498**: Vertrauensschutz des gutgläubigen Erwerbers einer Hypothek. Nicht modelliert.
* **§ 469, OGH RS0107989** (`ECLI:AT:OGH0002:1997:RS0107989`): »Das dem Liegenschaftseigentümer durch § 469 letzter Satz ABGB eingeräumte Verfügungsrecht über eine freigewordene Pfandstelle verlangt, nur eben diesem Liegenschaftseigentümer das Recht auf Löschung einer Hypothek einzuräumen.« Im Modell: `kannUebertragen469` mit der Eingabe, dass der Verfügende der Eigentümer ist. **RS0011343** (`ECLI:AT:OGH0002:1985:RS0011343`): »Der Grundsatz der Akzessorietät besagt, daß ein Pfandrecht ohne Forderung nicht entstehen und fortbestehen kann.«
* **§ 469, OGH RS0003367** (`ECLI:AT:OGH0002:1991:RS0003367`): Für das Verteilungsverfahren genüge es, dass die Übertragung des Pfandrechts auf eine neue Forderung desselben Gläubigers bis zum Zuschlag zwischen den Parteien erfolgt ist; die Einverleibung sei nicht erforderlich. **RS0011341**: ungeteilte Pfandhaftung. **RS0104885**: Kredithypothek mit Höchstbetrag und Kontokorrentkredit. **RS0003457**: Verzicht des Gläubigers auf das Pfandrecht, Simultanpfandgläubiger. **RS0011465**, **RS0060428**, **RS0133819**, **RS0110931**: Rang, Löschungsbegehren, Hypothekenregister, Wohnungseigentümergemeinschaft. Nicht modelliert.
* **§ 469a, OGH RS0110765** (`ECLI:AT:OGH0002:1998:RS0110765`): »Die Übergangsregelung des Art VI § 2 Abs 2 der Grundbuchsnovelle 1997 schließt generell die Möglichkeit aus, nach dem 31. 12. 1997 weiterhin Anträge auf Anmerkung von Löschungsverpflichtungen nach der alten Fassung des § 469 a ABGB zu stellen.« Siehe Spannungen.
* **§ 469a, OGH RS0011475** (`ECLI:AT:OGH0002:1987:RS0011475`): »Die Pfandrechtslöschpflicht nach § 469 a ABGB kommt bei einer Höchstbetragshypothek erst mit dem Erlöschen des Grundverhältnisses zum Tragen.« **RS0107990**, **RS0011473**, **RS0011472**, **RS0011471**, **RS0011432**, **RS0011474**, **RS0011476**, **RS0015208**: zur Löschungsverpflichtung, zum Begünstigten und zur Anmerkung. Nicht modelliert; sie betreffen großteils die Fassung vor der Grundbuchsnovelle 1997.
* **§ 470, OGH RS0115423** (`ECLI:AT:OGH0002:2001:RS0115423`): Dient das bücherliche Pfandrecht der Besicherung eines eigenkapitalersetzenden Darlehens, kämen vorrangige Pfandgläubiger nicht gemäß § 217 Abs 1 Z 2 EO zum Zug, weil kein Fall des § 470 vorliege. Nicht modelliert (Konkursrecht).

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 467 sagt „ohne Vorbehalt zurückstellt“; die Rückstellung unter Vorbehalt ist nicht geregelt. Das Modell führt beide Lesarten (`Lesart467`, `lesarten_467_weichen_nur_ab`).
* § 467: „gesetzmäßig“ ist ein unbestimmter Rechtsbegriff und im Modell eine Wertung der Eingabe (`verzichtGesetzmaessig`); ist sie offen, bleibt die Folge offen, außer das Pfandrecht erlischt ohnehin aus einem anderen Grund (`verzicht_offen_bleibt_offen`). Dass die Schuldforderung nach dem Erlöschen „noch besteht“ (Halbsatz 2), ist nicht modelliert: Das Modul rechnet nur das Pfandrecht.
* § 468: „wenn anders dieser Umstand dem Gläubiger bekannt war“ steht nach „folglich auch mit dem zeitlichen Rechte des Pfandgebers“; das Modell bezieht die Bedingung nur auf das Recht des Pfandgebers, nicht auf die Zeit, auf die das Pfandrecht eingeschränkt war (`folge468`).
* § 469 Satz 2 sagt „nur gegen“: Das ist eine notwendige Bedingung der Tilgungspflicht. Fehlt die Rückstellung des Pfandes, besteht die Pflicht nicht (`some false`); ist es zurückgestellt, folgt aus Satz 2 keine Pflicht (`none`), ob sie besteht, hängt von der Schuld ab (`tilgungspflicht469`, `ohne_rueckstellung_keine_tilgungspflicht`). „Pfand“ ist nach § 448 im engen Sinn das Handpfand; ob die Rückstellung Zug um Zug auch bei der Hypothek (löschungsfähige Urkunde) gilt, sagt der Wortlaut nicht. Das Modell wendet Satz 2 allgemein an.
* § 469 Satz 4: Das Hypothekargut bleibt verhaftet, „bis die Schuld aus den öffentlichen Büchern gelöscht ist“; der Wortlaut spricht von der Schuld, nicht vom Pfandrecht. Das Modell setzt die Löschung des Pfandrechts im Grundbuch gleich (Eingabe „buchlich gelöscht“).
* § 469a Satz 2 sagt „nur dann … wenn“: Das ist eine notwendige Bedingung. Fehlt der vertragliche Vorbehalt oder seine Anmerkung, darf der Eigentümer nicht verfügen (`some false`); sind beide vorhanden, folgt daraus allein noch kein Verfügungsrecht (`none`, andere Voraussetzungen offen; `darfVerfuegen469a`).
* § 469a Satz 1: „auf dieses Verfügungsrecht“ verweist auf das Verfügungsrecht des Eigentümers nach § 469; das Modell liest es so. Für einen späteren Verzicht sagt der Satz nichts (`verzichtWirksam469a`).
* § 470 Satz 2: „insoweit“ lässt offen, ob die Zuweisung an den Eigentümer den fortbestehenden oder zu ersetzenden Betrag deckelt; das Modell liest es als Obergrenze (`zuweisungAnEigentuemer470`, `zuweisung_obergrenzen`).

### Rückstellung unter Vorbehalt: Wortlaut und Rechtsprechung
**Art:** Höchstgericht

**Wortlaut:** § 467 ABGB: „oder, wenn er sie dem Schuldner ohne Vorbehalt zurückstellt; so erlischt zwar das Pfandrecht“ (`NOR12018194`).

**Rechtsprechung:** OGH RS0010363 (`ECLI:AT:OGH0002:1968:RS0010363`): »Stellt der Gläubiger eine ihm zur Sicherheit übereignete oder verpfändete Sache dem Schuldner ( wenn auch unter Vorbehalt seiner Rechte ) nicht bloß vorübergehend, sondern auf unbestimmte Zeit zurück, so erlischt das Eigentum oder das Pfandrecht am Gegenstand.« Dagegen RS0015189: Bei vorübergehender Überlassung unter Rückstellungspflicht »geht das Pfandrecht nicht verloren«.

**Modell:** Der Wortlaut lässt das Pfandrecht nur bei der Rückstellung ohne Vorbehalt erlöschen; die Rechtsprechung lässt es auch bei der unbefristeten Rückgabe unter Vorbehalt erlöschen und bei bloß vorübergehender Überlassung bestehen. Die beiden Lesarten (`Lesart467`) weichen genau dort ab (`lesarten_467_weichen_nur_ab`, `beispiele_pfand_erloeschen`).

### Eigentümerverfügung über die Hypothek: Wortlaut heute und ältere Rechtssätze zur früheren Fassung
**Art:** Novelle

**Wortlaut:** § 469a ABGB: „so kann der Eigentümer über die Hypothek nur dann verfügen, wenn er sich das Verfügungsrecht gegenüber dem Buchberechtigten vertraglich vorbehalten hat und dieser Vorbehalt im öffentlichen Buch bei der Hypothek angemerkt ist“ (`NOR12039920`).

**Rechtsprechung:** OGH RS0110765 (`ECLI:AT:OGH0002:1998:RS0110765`): »Die Übergangsregelung des Art VI § 2 Abs 2 der Grundbuchsnovelle 1997 schließt generell die Möglichkeit aus, nach dem 31. 12. 1997 weiterhin Anträge auf Anmerkung von Löschungsverpflichtungen nach der alten Fassung des § 469 a ABGB zu stellen.« Ältere Rechtssätze, die noch von der „Pfandrechtslöschpflicht“ sprechen (RS0011475), betreffen diese frühere Fassung.

**Modell:** Das Modell folgt dem geltenden Wortlaut (`darfVerfuegen469a`: Vorbehalt und Anmerkung). Welche der älteren Rechtssätze zur Löschungsverpflichtung heute noch Bedeutung haben, prüft das Modell nicht.

## Befunde

* **§ 467: Zerstörung der Sache und gesetzmäßiger Verzicht lassen das Pfandrecht erlöschen (`zerstoerung_erloescht`, `verzicht_erloescht`); die Rückstellung nur ohne Vorbehalt (`rueckstellung_wortlaut`); die Lesarten weichen nur bei Rückgabe unter Vorbehalt, vorübergehender Überlassung oder Abhandenkommen ab (`lesarten_467_weichen_nur_ab`); bei offener Wertung, ob der Verzicht gesetzmäßig ist, bleibt die Folge offen, wenn nichts anderes das Pfandrecht beendet (`verzicht_offen_bleibt_offen`).**
* **§ 468: Der Zeitablauf lässt das Pfandrecht erlöschen (`zeitablauf_erloescht`); das Ende des zeitlichen Rechts des Pfandgebers nur bei Kenntnis oder Erkennbarkeit aus den Büchern (`pfandgeberrecht_nur_bei_kenntnis`, `unbekanntes_ende_keine_aussage`).**
* **§ 469: Die Tilgung beendet ein Handpfand, eine Hypothek bleibt bis zur Löschung verhaftet (`tilgung_handpfand_hypothek`, `hypothek_erloescht_gdw`, `tilgung_allein_hebt_hypothek_nicht_auf`); ohne Rückstellung des Pfandes besteht keine Tilgungspflicht („nur gegen“, `ohne_rueckstellung_keine_tilgungspflicht`); die Übertragung auf eine neue Forderung ist bis zum eingetragenen Betrag möglich (`uebertragung469_grenze`, `uebertragung_voraussetzungen`).**
* **§ 469a: Der Verzicht bei der Bestellung ist unwirksam (`verzicht_bei_bestellung_unwirksam`); mit einem eingetragenen nachfolgenden Recht darf der Eigentümer „nur dann“ verfügen, wenn der Vorbehalt vertraglich vereinbart und angemerkt ist: Fehlt einer, darf er nicht; sind beide da, sagt § 469a nichts weiter (`verfuegung_braucht_vorbehalt_und_anmerkung`, `ohne_buchrecht_keine_aussage`).**
* **§ 470: Das getilgte Pfandrecht bekommt bei der Verteilung nichts (`getilgtes_pfandrecht_bekommt_nichts`); der Eigentümer bekommt höchstens den kleineren der beiden Beträge (`zuweisung_obergrenzen`, `zuweisung_ist_minimum`); ohne die Voraussetzungen sagt § 470 nichts (`ohne_voraussetzung_keine_aussage`).**

**Annahmen:** (1) Alle Tatsachen (Zerstörung, Verzicht, Rückgabe, Zeitablauf, Kenntnis, Tilgung, Löschung, Urkunde, Eintragungen, Pfandart, Beträge in Cent) sind Eingaben ohne Voreinstellung; ob ein Verzicht gesetzmäßig ist, ist eine Wertung der Eingabe. (2) „Keine Aussage“ heißt nur: Die Vorschrift regelt den Fall nicht; es heißt nicht „besteht fort“ oder „darf nicht“. (3) § 470 wird auf eine Verteilung mit einem einzigen auf das Pfandrecht entfallenden Betrag angewandt.

## Nicht modelliert

* § 467: Dass die Schuldforderung nach dem Erlöschen des Pfandrechts „noch besteht“ (Halbsatz 2), Verzichtserklärung und Löschung im Einzelnen, symbolische Übergabe (RS0016491, RS0107696), Enteignung (RS0037821), Rückgriffshaftung Mithaftender (RS0087235), Novation (RS0011366).
* § 468: Eintragung der Befristung im Grundbuch und Löschung (RS0011460), Vertrauensschutz (RS0002486, RS0002498).
* § 469: Kredithypothek und Kontokorrent (RS0104885), Pfandentlassung (RS0003457), Rang und Verteilungsverfahren (RS0011465, RS0003367), Wohnungseigentümergemeinschaft (RS0110931), Hypothekenregister (RS0133819), Löschungsbegehren (RS0060428), ungeteilte Pfandhaftung (RS0011341).
* § 469a: Löschungsverpflichtung der früheren Fassung (RS0011475, RS0107990, RS0011473, RS0011472, RS0011471, RS0011432, RS0011474, RS0011476, RS0015208).
* § 470: Verteilungsverfahren nach der Exekutionsordnung, Konkurs (RS0115423), die Vereinigung nach § 1446 und der Rückgriff nach § 1358 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 467 bis 470, 469a ABGB (Erlöschen des Pfandrechts, Rückstellung, Tilgung, Übertragung, Verzicht, Zuweisung an den Eigentümer), OGH RS0010363, RS0015189, RS0110765 | `zerstoerung_erloescht`, `lesarten_467_weichen_nur_ab`, `hypothek_erloescht_gdw`, `uebertragung469_grenze`, `verfuegung_braucht_vorbehalt_und_anmerkung`, `zuweisung_ist_minimum`

namespace AustrianLawLean.ABGB.PfandrechtErloeschenTilgung

open AustrianLawLean.ABGB.Pfandrecht (Pfandart)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ausgang der Erlöschensregeln der §§ 467 und 468: erloschen, besteht weiter, die Vorschrift trifft keine Aussage oder das Ergebnis ist offen, weil eine
    Wertung offen ist. -/
inductive Folge where
  | erloschen
  | besteht
  | keineAussage
  /-- Offen, weil die Wertung, ob der Verzicht gesetzmäßig ist, offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-! ## Erlöschen durch Untergang, Verzicht oder Rückstellung (§ 467 ABGB) -/

/-- Wie die verpfändete Sache an den Schuldner zurückgelangt ist (§ 467 und die Rechtssätze RS0010363, RS0015189). -/
inductive Rueckgabe where
  /-- Keine Rückgabe an den Schuldner. -/
  | keine
  /-- „ohne Vorbehalt zurückstellt“ (§ 467). -/
  | ohneVorbehalt
  /-- Zurückgestellt unter Vorbehalt der Rechte, aber nicht bloß vorübergehend, sondern auf unbestimmte Zeit (RS0010363). -/
  | unterVorbehaltAufUnbestimmteZeit
  /-- Vorübergehend überlassen mit der Verpflichtung zur Rückstellung auf Verlangen (RS0015189). -/
  | voruebergehendMitRueckgabepflicht
  /-- Die Sache ist dem Gläubiger ohne seinen Willen abhandengekommen (entwendet oder verloren, RS0011459). -/
  | ohneWillenDesGlaeubigersAbhanden
  deriving DecidableEq, Repr

/-- Lesart der Rückstellung nach § 467: nur der Wortlaut („ohne Vorbehalt“) oder auch die Rechtsprechung (siehe Spannungen). -/
inductive Lesart467 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 467. Keine Voreinstellungen. -/
structure Vorgang467 where
  /-- „Wenn die verpfändete Sache zerstört wird“. -/
  zerstoert : Bool
  /-- „wenn sich der Gläubiger seines Rechtes darauf gesetzmäßig begibt“; ob der Verzicht gesetzmäßig ist, ist eine Wertung der Eingabe. -/
  verzichtGesetzmaessig : Wertung
  /-- Rückgabe an den Schuldner. -/
  rueckgabe : Rueckgabe
  deriving DecidableEq, Repr

/-- § 467 ABGB: Das Pfandrecht erlischt, wenn die Sache zerstört wird, der Gläubiger sich seines Rechtes gesetzmäßig begibt oder die Sache dem
    Schuldner ohne Vorbehalt zurückstellt. Die Rechtsprechung erweitert die Rückstellung auf die unbefristete Rückgabe unter Vorbehalt (RS0010363)
    und lässt das Pfandrecht bei bloß vorübergehender Überlassung (RS0015189) und beim Abhandenkommen ohne Willen des Gläubigers (RS0011459)
    bestehen. Sonst trifft § 467 keine Aussage. Steht der Untergang der Sache oder ein gesetzmäßiger Verzicht fest, erlischt das Pfandrecht (feststehend
    schlägt offen); ist die Gesetzmäßigkeit des Verzichts offen und erlischt das Pfandrecht nicht ohnehin durch die Rückgabe, bleibt die Folge offen. -/
def folge467 (l : Lesart467) (v : Vorgang467) : Folge :=
  if v.zerstoert then .erloschen
  else
    let ohneVerzicht : Folge :=
      match l, v.rueckgabe with
      | _, .ohneVorbehalt => .erloschen
      | .rechtsprechung, .unterVorbehaltAufUnbestimmteZeit => .erloschen
      | .rechtsprechung, .voruebergehendMitRueckgabepflicht => .besteht
      | .rechtsprechung, .ohneWillenDesGlaeubigersAbhanden => .besteht
      | _, _ => .keineAussage
    match v.verzichtGesetzmaessig with
    | ja => .erloschen
    | nein => ohneVerzicht
    | offen => if ohneVerzicht = .erloschen then .erloschen else .offen

/-- **Befund (§ 467):** Zerstörung der Sache lässt das Pfandrecht in jeder Lesart und bei jeder Rückgabe erlöschen. -/
theorem zerstoerung_erloescht (l : Lesart467) (g : Wertung) (r : Rueckgabe) :
    folge467 l ⟨true, g, r⟩ = .erloschen := by
  simp [folge467]

/-- **Befund (§ 467):** Der gesetzmäßige Verzicht des Gläubigers lässt das Pfandrecht in jeder Lesart erlöschen. -/
theorem verzicht_erloescht (l : Lesart467) (z : Bool) (r : Rueckgabe) :
    folge467 l ⟨z, ja, r⟩ = .erloschen := by
  cases z <;> simp [folge467]

/-- **Befund (§ 467):** Ohne Zerstörung und ohne Verzicht erlischt das Pfandrecht nach dem Wortlaut genau bei der Rückstellung ohne Vorbehalt. -/
theorem rueckstellung_wortlaut (r : Rueckgabe) :
    folge467 .wortlaut ⟨false, nein, r⟩ = .erloschen ↔ r = .ohneVorbehalt := by
  cases r <;> simp [folge467]

/-- **Befund (Lesarten zu § 467):** Die beiden Lesarten weichen nur ab, wenn weder Zerstörung noch Verzicht vorliegen und die Sache unter Vorbehalt
    unbefristet, bloß vorübergehend oder ohne Willen des Gläubigers aus dessen Gewahrsam gelangt ist. -/
theorem lesarten_467_weichen_nur_ab (v : Vorgang467) (h : folge467 .wortlaut v ≠ folge467 .rechtsprechung v) :
    v.zerstoert = false ∧ v.verzichtGesetzmaessig ≠ ja ∧
      (v.rueckgabe = .unterVorbehaltAufUnbestimmteZeit ∨ v.rueckgabe = .voruebergehendMitRueckgabepflicht ∨
        v.rueckgabe = .ohneWillenDesGlaeubigersAbhanden) := by
  obtain ⟨a, b, r⟩ := v
  cases a <;> cases b <;> cases r <;> simp_all [folge467]

/-- **Befund (§ 467):** Ist offen, ob der Verzicht gesetzmäßig ist, bleibt die Folge offen, wenn die Rückgabe das Pfandrecht nicht ohnehin erlöschen lässt;
    erlischt es ohnehin (Rückgabe ohne Vorbehalt), bleibt es beim Erlöschen. -/
theorem verzicht_offen_bleibt_offen :
    folge467 .wortlaut ⟨false, offen, .keine⟩ = .offen ∧ folge467 .wortlaut ⟨false, offen, .unterVorbehaltAufUnbestimmteZeit⟩ = .offen ∧
    folge467 .rechtsprechung ⟨false, offen, .voruebergehendMitRueckgabepflicht⟩ = .offen ∧
    folge467 .wortlaut ⟨false, offen, .ohneVorbehalt⟩ = .erloschen ∧
    folge467 .rechtsprechung ⟨false, offen, .unterVorbehaltAufUnbestimmteZeit⟩ = .erloschen ∧
    folge467 .wortlaut ⟨true, offen, .keine⟩ = .erloschen := by
  decide

/-! ## Erlöschen durch Zeitablauf (§ 468 ABGB) -/

/-- Der Sachverhalt zu § 468. Keine Voreinstellungen. -/
structure Befristung where
  /-- Die Zeit, auf die das Pfandrecht eingeschränkt war, ist abgelaufen. -/
  zeitAbgelaufen : Bool
  /-- Das zeitliche Recht des Pfandgebers an der Sache ist beendet. -/
  rechtDesPfandgebersBeendet : Bool
  /-- Der Gläubiger kannte den Umstand, dass das Recht des Pfandgebers zeitlich begrenzt war. -/
  glaeubigerKannteUmstand : Bool
  /-- Der Umstand konnte dem Gläubiger aus den öffentlichen Büchern bekannt sein. -/
  ausBuechernErkennbar : Bool
  deriving DecidableEq, Repr

/-- § 468 ABGB: Das Pfandrecht erlischt mit der Zeit, auf die es eingeschränkt war, und mit dem zeitlichen Recht des Pfandgebers, wenn der Umstand
    dem Gläubiger bekannt war oder aus den öffentlichen Büchern bekannt sein konnte. Sonst trifft § 468 keine Aussage. -/
def folge468 (b : Befristung) : Folge :=
  if b.zeitAbgelaufen then .erloschen
  else if b.rechtDesPfandgebersBeendet && (b.glaeubigerKannteUmstand || b.ausBuechernErkennbar) then .erloschen
  else .keineAussage

/-- **Befund (§ 468):** Ist die vereinbarte Zeit abgelaufen, erlischt das Pfandrecht. -/
theorem zeitablauf_erloescht (a b c : Bool) : folge468 ⟨true, a, b, c⟩ = .erloschen := by
  simp [folge468]

/-- **Befund (§ 468):** Endet nur das Recht des Pfandgebers, erlischt das Pfandrecht genau dann, wenn der Umstand dem Gläubiger bekannt war oder
    aus den Büchern erkennbar war. -/
theorem pfandgeberrecht_nur_bei_kenntnis (k e : Bool) :
    folge468 ⟨false, true, k, e⟩ = .erloschen ↔ (k = true ∨ e = true) := by
  cases k <;> cases e <;> simp [folge468]

/-- **Befund (§ 468):** Ein Pfandgeberrecht, das endet, ohne dass der Gläubiger davon wusste oder wissen konnte, lässt das Pfandrecht nach § 468
    nicht erlöschen (§ 468 sagt dazu nichts). -/
theorem unbekanntes_ende_keine_aussage :
    folge468 ⟨false, true, false, false⟩ = .keineAussage := by
  decide

/-! ## Tilgung der Schuld und Hypothek (§ 469 ABGB) -/

/-- Bestand des Pfandrechts nach Tilgung (§ 469). -/
inductive Bestand469 where
  /-- „hört das Pfandrecht auf“. -/
  | erloschen
  /-- Die Hypothek bleibt trotz Tilgung verhaftet, bis sie aus den öffentlichen Büchern gelöscht ist. -/
  | verhaftetBisLoeschung
  /-- § 469 trifft keine Aussage (die Schuld ist nicht getilgt). -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 469 ABGB Sätze 1, 3 und 4: Durch Tilgung der Schuld hört das Pfandrecht auf; zur Aufhebung einer Hypothek genügt die Tilgung allein nicht,
    das Hypothekargut bleibt verhaftet, bis die Schuld aus den öffentlichen Büchern gelöscht ist. -/
def bestand469 (art : Pfandart) (schuldGetilgt buchlichGeloescht : Bool) : Bestand469 :=
  if !schuldGetilgt then .keineAussage
  else match art with
    | .handpfand => .erloschen
    | .hypothek => if buchlichGeloescht then .erloschen else .verhaftetBisLoeschung

/-- § 469 ABGB Satz 2: Der Pfandgeber ist die Schuld „nur gegen“ die Zug um Zug zu bewirkende Rückstellung des Pfandes zu tilgen verbunden. Das ist eine
    notwendige Bedingung: Wird das Pfand nicht zugleich zurückgestellt, besteht die Pflicht nicht (`some false`); wird es zurückgestellt, folgt daraus allein
    keine Pflicht (`none`). -/
def tilgungspflicht469 (pfandZugleichZurueckgestellt : Bool) : Option Bool :=
  if pfandZugleichZurueckgestellt then none else some false

/-- § 469 ABGB Satz 5 (Hypothekargut): Bis zur Löschung kann der Eigentümer des Gutes auf Grund einer Quittung oder einer anderen, das Erlöschen der
    Pfandschuld dartuenden Urkunde das Pfandrecht auf eine neue Forderung übertragen, die den Betrag der eingetragenen Pfandforderung nicht
    übersteigt (Beträge in Cent). Sonst gibt § 469 dieses Recht nicht (`none`); beim Handpfand gilt Satz 5 nicht. -/
def kannUebertragen469 (art : Pfandart) (istEigentuemer buchlichGeloescht urkundeUeberErloeschen : Bool) (neueForderungCent eingetrageneCent : Nat) : Option Bool :=
  if art = .hypothek && istEigentuemer && !buchlichGeloescht && urkundeUeberErloeschen && neueForderungCent ≤ eingetrageneCent then some true else none

/-- **Befund (§ 469):** Bei getilgter Schuld erlischt ein Handpfand, eine Hypothek bleibt bis zur Löschung verhaftet. -/
theorem tilgung_handpfand_hypothek (g : Bool) :
    bestand469 .handpfand true g = .erloschen ∧
    bestand469 .hypothek true false = .verhaftetBisLoeschung ∧
    bestand469 .hypothek true true = .erloschen := by
  cases g <;> decide

/-- **Befund (§ 469):** Eine Hypothek erlischt nach § 469 genau dann, wenn die Schuld getilgt und die Hypothek gelöscht ist. -/
theorem hypothek_erloescht_gdw (t g : Bool) :
    bestand469 .hypothek t g = .erloschen ↔ (t = true ∧ g = true) := by
  cases t <;> cases g <;> simp [bestand469]

/-- **Befund (§ 469):** Die Tilgung allein hebt eine Hypothek nie auf. -/
theorem tilgung_allein_hebt_hypothek_nicht_auf (g : Bool) (h : g = false) :
    bestand469 .hypothek true g ≠ .erloschen := by
  subst h; decide

/-- **Befund (§ 469):** Ohne Rückstellung des Pfandes ist der Pfandgeber nicht zur Tilgung verbunden („nur gegen“); mit Rückstellung folgt aus Satz 2 allein
    keine Pflicht. -/
theorem ohne_rueckstellung_keine_tilgungspflicht : tilgungspflicht469 false = some false ∧ tilgungspflicht469 true = none := by
  decide

/-- **Befund (§ 469):** Übertragen werden darf höchstens bis zum Betrag der eingetragenen Forderung (Grenzfall beidseitig). -/
theorem uebertragung469_grenze (e : Nat) :
    kannUebertragen469 .hypothek true false true e e = some true ∧ kannUebertragen469 .hypothek true false true (e + 1) e = none := by
  simp [kannUebertragen469]

/-- **Befund (§ 469):** Nach der Löschung kann nicht mehr übertragen werden, ebenso wenig durch einen Nichteigentümer, ohne Urkunde oder beim Handpfand. -/
theorem uebertragung_voraussetzungen (n e : Nat) :
    kannUebertragen469 .hypothek true true true n e = none ∧ kannUebertragen469 .hypothek false false true n e = none ∧
    kannUebertragen469 .hypothek true false false n e = none ∧ kannUebertragen469 .handpfand true false true n e = none := by
  simp [kannUebertragen469]

/-! ## Verfügungsrecht über die Hypothek (§ 469a ABGB) -/

/-- Ein im öffentlichen Buch eingetragenes Recht, das § 469a einschränkt. -/
structure Buchrecht where
  /-- Es ist der Hypothek im Rang nachfolgend oder gleichrangig. -/
  nachfolgendOderGleichrangig : Bool
  /-- Es ist rechtsgeschäftlich bestellt. -/
  rechtsgeschaeftlichBestellt : Bool
  /-- Es ist im öffentlichen Buch eingetragen. -/
  eingetragen : Bool
  deriving DecidableEq, Repr

/-- § 469a ABGB Satz 1: Bei Bestellung des Pfandrechts kann auf das Verfügungsrecht nicht verzichtet werden (`some false`: der Verzicht wirkt nicht).
    Für einen späteren Verzicht sagt der Satz nichts (`none`). -/
def verzichtWirksam469a (beiBestellung : Bool) : Option Bool :=
  if beiBestellung then some false else none

/-- § 469a ABGB Satz 2: Ist ein solches Recht eingetragen, kann der Eigentümer über die Hypothek „nur dann“ verfügen, wenn er sich das Verfügungsrecht
    gegenüber dem Buchberechtigten vertraglich vorbehalten hat und der Vorbehalt bei der Hypothek angemerkt ist. Das ist eine notwendige Bedingung: Fehlt einer
    der beiden Vorbehalte, darf er nicht verfügen (`some false`); sind beide vorhanden, folgt daraus allein noch kein Verfügungsrecht (`none`). Ohne ein
    solches Buchrecht regelt § 469a das Verfügungsrecht nicht (`none`). -/
def darfVerfuegen469a (r : Buchrecht) (vorbehaltVertraglich vorbehaltAngemerkt : Bool) : Option Bool :=
  if r.nachfolgendOderGleichrangig && r.rechtsgeschaeftlichBestellt && r.eingetragen then
    (if vorbehaltVertraglich && vorbehaltAngemerkt then none else some false)
  else none

/-- **Befund (§ 469a):** Bei der Bestellung ist ein Verzicht auf das Verfügungsrecht unwirksam. -/
theorem verzicht_bei_bestellung_unwirksam : verzichtWirksam469a true = some false := rfl

/-- **Befund (§ 469a):** Mit einem eingetragenen nachfolgenden Recht darf der Eigentümer „nur dann“ verfügen, wenn der Vorbehalt vertraglich vereinbart und
    angemerkt ist: Fehlt einer, darf er nicht verfügen; das Vertragliche allein genügt nicht. Sind beide vorhanden, sagt § 469a nichts weiter. -/
theorem verfuegung_braucht_vorbehalt_und_anmerkung (v a : Bool) :
    darfVerfuegen469a ⟨true, true, true⟩ v a = some false ↔ (v = false ∨ a = false) := by
  cases v <;> cases a <;> simp [darfVerfuegen469a]

/-- **Befund (§ 469a):** Sind Vorbehalt und Anmerkung vorhanden, schweigt § 469a zum Verfügungsrecht (kein „darf“). -/
theorem mit_beiden_vorbehalten_keine_aussage : darfVerfuegen469a ⟨true, true, true⟩ true true = none := by
  decide

/-- **Befund (§ 469a):** Fehlt eine der Eigenschaften des Buchrechts, sagt § 469a nichts. -/
theorem ohne_buchrecht_keine_aussage (v a : Bool) :
    darfVerfuegen469a ⟨false, true, true⟩ v a = none ∧ darfVerfuegen469a ⟨true, false, true⟩ v a = none ∧
    darfVerfuegen469a ⟨true, true, false⟩ v a = none := by
  simp [darfVerfuegen469a]

/-! ## Verteilung des Erlöses nach Tilgung (§ 470 ABGB) -/

/-- Die Lage nach § 470. Keine Voreinstellungen. -/
structure Lage470 where
  /-- Die Schuld ist getilgt (§ 469) oder die Vereinigung ist eingetreten (§ 1446). -/
  getilgtOderVereinigt : Bool
  /-- Das Pfandrecht ist noch nicht bücherlich gelöscht. -/
  nochNichtGeloescht : Bool
  /-- Weder die Liegenschaft noch das Pfandrecht ist übertragen worden. -/
  nochNichtUebertragen : Bool
  /-- Das Hypothekargut wird zwangsweise versteigert oder die Zwangsverwaltung wird bewilligt. -/
  zwangsverwertung : Bool
  deriving DecidableEq, Repr

/-- Alle Voraussetzungen des § 470 liegen vor. -/
def Lage470.voraussetzung (l : Lage470) : Bool :=
  l.getilgtOderVereinigt && l.nochNichtGeloescht && l.nochNichtUebertragen && l.zwangsverwertung

/-- § 470 ABGB Satz 1: Bei der Verteilung des Erlöses ist auf dieses Pfandrecht „keine Rücksicht zu nehmen“; es bekommt nichts (`some 0`). Liegen
    die Voraussetzungen nicht vor, regelt § 470 nichts (`none`). -/
def anteilPfandrecht470 (l : Lage470) : Option Nat :=
  if l.voraussetzung then some 0 else none

/-- § 470 ABGB Satz 2: Soweit die gesicherte Forderung gegen einen Dritten fortbesteht oder dem Eigentümer der Ersatz für die Tilgung gebührt,
    wird der darauf entfallende Teil dem Eigentümer zugewiesen. Das Modell liest „insoweit“ als Obergrenze: der kleinere der beiden Beträge (in
    Cent). -/
def zuweisungAnEigentuemer470 (l : Lage470) (entfallendCent fortbestehendOderErsatzCent : Nat) : Option Nat :=
  if l.voraussetzung then some (min entfallendCent fortbestehendOderErsatzCent) else none

/-- **Befund (§ 470):** Das getilgte Pfandrecht bekommt bei der Verteilung nichts. -/
theorem getilgtes_pfandrecht_bekommt_nichts (l : Lage470) (h : l.voraussetzung = true) : anteilPfandrecht470 l = some 0 := by
  simp [anteilPfandrecht470, h]

/-- **Befund (§ 470):** Der Eigentümer bekommt nie mehr als den auf das Pfandrecht entfallenden Teil und nie mehr als den fortbestehenden oder
    zu ersetzenden Betrag. -/
theorem zuweisung_obergrenzen (l : Lage470) (e f z : Nat) (h : zuweisungAnEigentuemer470 l e f = some z) : z ≤ e ∧ z ≤ f := by
  unfold zuweisungAnEigentuemer470 at h
  split at h
  · simp at h; omega
  · simp at h

/-- **Befund (§ 470):** Die Zuweisung gleicht genau dem kleineren Betrag (Grenzfälle beidseitig). -/
theorem zuweisung_ist_minimum (e f : Nat) :
    zuweisungAnEigentuemer470 ⟨true, true, true, true⟩ e f = some (min e f) := by
  simp [zuweisungAnEigentuemer470, Lage470.voraussetzung]

/-- **Befund (§ 470):** Fehlt eine Voraussetzung, trifft § 470 keine Aussage. -/
theorem ohne_voraussetzung_keine_aussage (e f : Nat) :
    zuweisungAnEigentuemer470 ⟨false, true, true, true⟩ e f = none ∧ zuweisungAnEigentuemer470 ⟨true, false, true, true⟩ e f = none ∧
    zuweisungAnEigentuemer470 ⟨true, true, false, true⟩ e f = none ∧ zuweisungAnEigentuemer470 ⟨true, true, true, false⟩ e f = none := by
  simp [zuweisungAnEigentuemer470, Lage470.voraussetzung]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen dieses Moduls. -/
theorem beispiele_pfand_erloeschen :
    folge467 .wortlaut ⟨true, nein, .keine⟩ = .erloschen ∧
    folge467 .wortlaut ⟨false, nein, .ohneVorbehalt⟩ = .erloschen ∧
    folge467 .wortlaut ⟨false, nein, .unterVorbehaltAufUnbestimmteZeit⟩ = .keineAussage ∧
    folge467 .rechtsprechung ⟨false, nein, .unterVorbehaltAufUnbestimmteZeit⟩ = .erloschen ∧
    folge467 .rechtsprechung ⟨false, nein, .voruebergehendMitRueckgabepflicht⟩ = .besteht ∧
    folge467 .wortlaut ⟨false, nein, .voruebergehendMitRueckgabepflicht⟩ = .keineAussage ∧
    folge467 .rechtsprechung ⟨false, nein, .ohneWillenDesGlaeubigersAbhanden⟩ = .besteht ∧
    folge467 .wortlaut ⟨false, nein, .ohneWillenDesGlaeubigersAbhanden⟩ = .keineAussage ∧
    folge467 .wortlaut ⟨false, offen, .keine⟩ = .offen ∧ folge467 .wortlaut ⟨false, ja, .keine⟩ = .erloschen ∧
    folge468 ⟨true, false, false, false⟩ = .erloschen ∧
    folge468 ⟨false, true, true, false⟩ = .erloschen ∧
    folge468 ⟨false, true, false, true⟩ = .erloschen ∧
    folge468 ⟨false, false, false, false⟩ = .keineAussage ∧
    bestand469 .handpfand false false = .keineAussage ∧
    tilgungspflicht469 false = some false ∧ tilgungspflicht469 true = none ∧
    kannUebertragen469 .hypothek true false true 100 100 = some true ∧ kannUebertragen469 .handpfand true false true 100 100 = none ∧
    verzichtWirksam469a false = none ∧
    darfVerfuegen469a ⟨true, true, true⟩ true false = some false ∧
    darfVerfuegen469a ⟨true, true, true⟩ true true = none ∧ darfVerfuegen469a ⟨true, true, true⟩ false true = some false ∧
    anteilPfandrecht470 ⟨true, true, true, true⟩ = some 0 ∧
    zuweisungAnEigentuemer470 ⟨true, true, true, true⟩ 500 300 = some 300 ∧
    zuweisungAnEigentuemer470 ⟨true, true, true, true⟩ 200 300 = some 200 ∧
    anteilPfandrecht470 ⟨true, false, true, true⟩ = none := by
  decide

end AustrianLawLean.ABGB.PfandrechtErloeschenTilgung
