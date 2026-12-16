import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.KommissionProvisionPfandrecht
import AustrianLawLean.UGB.Speditionsgeschaeft
import AustrianLawLean.UGB.Frachtgeschaeft

/-!
# Pfandrecht des Frachtführers, Einziehung durch den letzten Frachtführer, Verantwortlichkeit und Rang der Pfandrechte (§§ 440 bis 443 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 440 (`NOR40070064`), § 441 (`NOR40070065`), § 442 (`NOR40070066`), § 443 (`NOR40070067`).

Viertes Buch, Sechster Abschnitt „Frachtgeschäft“, fünfter Teil. Modelliert ist, wegen welcher Forderungen der Frachtführer ein Pfandrecht am Gut hat und wann es besteht, solange er das Gut im Besitz hat oder mittels Papier darüber verfügen kann, und nach der Ablieferung, wenn er es binnen drei Tagen gerichtlich geltend macht und das Gut noch im Besitz des Empfängers ist, sowie an wen die Androhung des Pfandverkaufs zu richten ist (§ 440); dass der letzte Frachtführer die Forderungen der Vormänner einzieht und deren Rechte ausübt, wie lange das Pfandrecht der Vormänner besteht und wie Forderung und Pfandrecht auf den Nachfolgenden übergehen (§ 441); die Verantwortlichkeit des Frachtführers gegenüber den Vormännern, wenn er das Gut ohne Bezahlung abliefert und das Pfandrecht nicht binnen drei Tagen gerichtlich geltend macht, samt dem Verlust des Rückgriffs und dem fortbestehenden Anspruch gegen den Empfänger (§ 442); und der Rang mehrerer Pfandrechte an demselben Gut nach den §§ 397, 410, 421 und 440 (§ 443). Die Frist von drei Tagen rechnet nach `Grundlagen.Datum` und `Grundlagen.Fristende` (Art 5 EuFrÜb als Voreinstellung des Zivilrechts, Karfreitag offen). Die Besitzformel ist die der §§ 397 und 410 (`KommissionProvisionPfandrecht.besitzOderVerfuegungsmacht`), der Übergang der Forderung der von § 411 (`Speditionsgeschaeft.uebergang`). Der Frachtvertrag steht in `Frachtgeschaeft`, die Ablieferungshindernisse in `Ablieferungshindernisse`, der Ladeschein in `Ladeschein`. Beträge sind ganze Cent. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung der Vorschrift fehlt feststehend.

Zitate:
* **§ 440 UGB:**
  * § 440 Abs 1: „Der Frachtführer hat wegen aller durch den Frachtvertrag begründeten Forderungen, insbesondere der Fracht- und Liegegelder, der Zollgelder und anderer Auslagen, sowie wegen der auf das Gut geleisteten Vorschüsse ein Pfandrecht an dem Gute.“
  * § 440 Abs 2: „Das Pfandrecht besteht, solange der Frachtführer das Gut noch im Besitze hat, insbesondere mittelst Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann.“
  * § 440 Abs 3: „Auch nach der Ablieferung dauert das Pfandrecht fort, sofern der Frachtführer es binnen drei Tagen nach der Ablieferung gerichtlich geltend macht und das Gut noch im Besitze des Empfängers ist.“
  * § 440 Abs 4 Satz 1: „Die Androhung des Pfandverkaufs und die übrigen in § 466b ABGB genannten Benachrichtigungen sind an den Empfänger zu richten.“
  * § 440 Abs 4 Satz 2: „Ist dieser nicht zu ermitteln oder verweigert er die Annahme des Gutes, so hat die Androhung und Benachrichtigung gegenüber dem Absender zu erfolgen.“
* **§ 441 UGB:**
  * § 441 Abs 1 Satz 1: „Der letzte Frachtführer hat, falls nicht im Frachtbrief ein anderes bestimmt ist, bei der Ablieferung auch die Forderungen der Vormänner sowie die auf dem Gute haftenden Nachnahmen einzuziehen und die Rechte der Vormänner, insbesondere auch das Pfandrecht, auszuüben.“
  * § 441 Abs 1 Satz 2: „Das Pfandrecht der Vormänner besteht so lange als das Pfandrecht des letzten Frachtführers.“
  * § 441 Abs 2: „Wird der vorhergehende Frachtführer von dem nachfolgenden befriedigt, so gehen seine Forderung und sein Pfandrecht auf den letzteren über.“
  * § 441 Abs 3: „In gleicher Art gehen die Forderung und das Pfandrecht des Spediteurs auf den nachfolgenden Spediteur und den nachfolgenden Frachtführer über.“
* **§ 442 UGB:**
  * § 442 Satz 1: „Der Frachtführer, welcher das Gut ohne Bezahlung abliefert und das Pfandrecht nicht binnen drei Tagen nach der Ablieferung gerichtlich geltend macht, ist den Vormännern verantwortlich.“
  * § 442 Satz 2: „Er wird, ebenso wie die vorhergehenden Frachtführer und Spediteure, des Rückgriffs gegen die Vormänner verlustig.“
  * § 442 Satz 3: „Der Anspruch gegen den Empfänger bleibt in Kraft.“
* **§ 443 UGB:**
  * § 443 Abs 1: „Bestehen an demselben Gut mehrere nach den §§ 397, 410, 421, 440 begründete Pfandrechte, so geht unter denjenigen Pfandrechten, welche durch die Versendung oder durch die Beförderung des Gutes entstanden sind, das später entstandene dem früher entstandenen vor.“
  * § 443 Abs 2: „Diese Pfandrechte haben sämmtlich den Vorrang vor dem nicht aus der Versendung entstandenen Pfandrechte des Kommissionärs und des Lagerhalters sowie vor dem Pfandrechte des Spediteurs und des Frachtführers für Vorschüsse.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 440 bis § 443 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu den §§ 440 bis 443 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §440“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 440 Abs 1 sichert „aller durch den Frachtvertrag begründeten Forderungen“ Fracht- und Liegegelder, Zollgelder und andere Auslagen, sowie „auf das Gut geleisteten Vorschüsse“: Das Modell führt die genannten Arten (`Forderung`); eine Forderung, die nicht aus dem Frachtvertrag stammt, ist nicht geregelt (`offen`).
* § 440 Abs 2 sagt, das Pfandrecht „besteht, solange“ der Frachtführer das Gut im Besitz hat oder darüber verfügen kann; das ist eine hinreichende Bedingung für den Bestand während des Besitzes, nach Abs 3 dauert es auch nach der Ablieferung fort. Ohne Besitz und Verfügungsmacht sagt Abs 2 nichts über den Bestand (`offen`, nicht `nein`; `pfandrechtNachAbs2`); `pfandrechtBestehtNachAbs2und3` verbindet beide Absätze. Als Beispiel der Verfügungsmacht nennt Abs 2 ‚Konnossement, Ladeschein oder Lagerschein‘: Das Modell nimmt Besitz oder Verfügungsmacht mittels Papier gleichwertig (wie bei § 397 und § 410); eine Verfügungsmacht auf andere Weise kennt es nicht.
* § 440 Abs 3 sagt, das Pfandrecht „dauert fort, sofern“ es binnen drei Tagen nach der Ablieferung gerichtlich geltend gemacht wird und das Gut noch im Besitz des Empfängers ist: Das Modell liest beide Bedingungen als notwendig (ohne sie `nein`). Den Zeitpunkt, zu dem das Gut noch im Besitz des Empfängers sein muss (bei der Geltendmachung oder danach), nennt der Text nicht; das Modell nimmt ihn als Eingabe zur Zeit der Geltendmachung.
* § 440 Abs 3 und § 442 Satz 1: „Binnen drei Tagen nach der Ablieferung“ endet nach § 903 ABGB mit dem Ende des dritten Tages nach dem Tag der Ablieferung; weil die Handlung (die gerichtliche Geltendmachung) vor Ablauf der Frist vorzunehmen ist, rückt ein Ende am Samstag, Sonntag oder Feiertag nach der Regel aus `Grundlagen.Fristende` (Eingabe `r`, Voreinstellung `Regel.zivilrecht`, Art 5 EuFrÜb; das UGB ordnet dazu nichts an; dieselbe Voreinstellung rechnen alle Fristen dieses Pakets) auf den nächsten Werktag (`geltendmachungsfristEnde`); ob der Karfreitag als freier Tag gilt, ist offen.
* § 440 Abs 4 spricht von der „Androhung des Pfandverkaufs und die übrigen in § 466b ABGB genannten Benachrichtigungen“: Das Modell bestimmt nur, an wen sie zu richten sind (`adressatDerAndrohung`); ihr Inhalt und die Voraussetzungen des Verkaufs stehen in `ABGB.PfandVerwertungAussergerichtlich`.
* § 441 Abs 1 Satz 1 sagt, der letzte Frachtführer „hat … einzuziehen“ und auszuüben, „falls nicht im Frachtbrief ein anderes bestimmt ist“: Das Modell nimmt eine Pflicht an (nur für den letzten Frachtführer, nicht bei anderer Bestimmung im Frachtbrief); zur Rechtsfolge einer Verletzung sagt der Text nichts.
* § 441 Abs 2 sagt: „Wird der vorhergehende Frachtführer von dem nachfolgenden befriedigt, so gehen seine Forderung und sein Pfandrecht auf den letzteren über“, und Abs 3 „in gleicher Art“; anders als § 411 Abs 2 („Soweit … befriedigt wird“) nennt er keinen Teil. Bei voller Befriedigung geht die ganze Forderung über; ob bei Teilbefriedigung nur ein Teil übergeht (Analogie zu § 411 Abs 2, `Speditionsgeschaeft.uebergang`) oder nichts, sagt der Text nicht: Das Modell führt die Lesart als Eingabe `Teilbefriedigungslesart` mit der Voreinstellung `.offen` (Ergebnis `none`); `uebergang_anteilig_wie_411` zeigt, dass die Lesart `anteilig` die Analogie zu § 411 ist.
* § 441 Abs 1 Satz 2 sagt, das Pfandrecht der Vormänner bestehe „so lange als das Pfandrecht des letzten Frachtführers“: Das Modell liest das als Obergrenze (es besteht nicht länger als das des letzten, und nur, wenn der Vormann eines hat); ob es kürzer enden kann, sagt der Text nicht.
* § 442 Satz 1 nennt Bedingungen, unter denen der Frachtführer den Vormännern verantwortlich ist (hinreichende Bedingung): Sind sie nicht erfüllt, sagt der Satz nichts über eine Verantwortlichkeit aus anderem Grund (`offen`, `verantwortlichNachSatz1`). Er sagt nur „ist den Vormännern verantwortlich“; Höhe und Art der Verantwortlichkeit nennt der Text nicht (nur dem Grunde nach). Satz 2 nennt neben dem Frachtführer „die vorhergehenden Frachtführer und Spediteure“ als solche, die des Rückgriffs verlustig werden; für andere Personen sagt der Text nichts (`offen`).
* § 443: Ob ein Pfandrecht ‚durch die Versendung oder Beförderung‘ entstanden ist, ist eine Rechtsfrage der Zuordnung; das Modell führt sie als Wertung der Eingabe (`einordnung`; bei `offen` ist das Pfandrecht nicht eingeordnet, `none`), nicht als `Bool`.
* § 443 Abs 1 ordnet unter den durch ‚Versendung oder Beförderung‘ entstandenen Pfandrechten das später entstandene vor; Abs 2 stellt sie vor das „nicht aus der Versendung entstandene“ Pfandrecht von Kommissionär und Lagerhalter und das Pfandrecht von Spediteur und Frachtführer „für Vorschüsse“. Das Modell nimmt die Zuordnung nach der Entstehung als Eingabe (`einordnung`) und liest das Pfandrecht des Spediteurs und des Frachtführers für andere Forderungen als Vorschüsse als durch die Versendung oder Beförderung entstanden, wenn die Eingabe es sagt. Für Pfandrechte derselben nachrangigen Klasse sagt der Text nichts (`offen`); für gleichzeitig entstandene (derselbe Tag) ist die Reihenfolge nicht bestimmt (`offen`).

## Befunde

* **Pfandrecht (`pfandrecht_beispiele`, `pfandrecht_ohne_besitz`, `pfandrecht_gesamt`, `pfandrecht_nach_ablieferung_beispiele`, `geltendmachungsfrist_beispiele`, `geltendmachungsfrist_wochenende`, `geltendmachungsfrist_regel_unterscheidet`, `geltendmachungsfrist_karfreitag`):** Das Pfandrecht besteht für alle Forderungen aus dem Frachtvertrag, solange Besitz oder Verfügungsmacht vorliegt (ohne beides sagt Abs 2 nichts: `offen`); nach der Ablieferung nur bei rechtzeitiger gerichtlicher Geltendmachung binnen drei Tagen (Ende am Wochenende rückt nach der Regel, Voreinstellung `Regel.zivilrecht`, auf den Werktag) und bei Besitz des Empfängers; `pfandrechtBestehtNachAbs2und3` verbindet beide.
* **Androhung (`adressat_beispiele`):** Die Androhung ist an den Empfänger zu richten, ist er nicht zu ermitteln oder verweigert er die Annahme, an den Absender.
* **Letzter Frachtführer (`einziehung_beispiele`, `pfandrecht_vormann_beispiele`, `uebergang_beispiele`):** Der letzte Frachtführer zieht die Forderungen der Vormänner und die Nachnahmen ein; deren Pfandrecht besteht nur so lange wie das seine; Forderung und Pfandrecht gehen bei voller Befriedigung auf den Nachfolgenden über; bei Teilbefriedigung hängt es von der Lesart ab (Voreinstellung `offen`).
* **Verantwortlichkeit (`verantwortlich_beispiele`, `rueckgriff_beispiele`, `anspruch_empfaenger_beispiele`):** Ohne Bezahlung abgeliefert und nicht binnen drei Tagen geltend gemacht: verantwortlich und des Rückgriffs verlustig, der Anspruch gegen den Empfänger bleibt; sind die Bedingungen nicht erfüllt, sagt § 442 nichts (`offen`).
* **Rang (`vorrang_beispiele`, `vorrang_gegenseitig`, `einordnung_beispiele`):** Unter den durch Versendung oder Beförderung entstandenen Pfandrechten geht das später entstandene vor (am selben Tag `offen`); sie gehen den nicht aus der Versendung entstandenen Pfandrechten von Kommissionär und Lagerhalter und dem Pfandrecht für Vorschüsse vor; der Rang der nachrangigen untereinander ist nicht geregelt.

**Annahmen:**
* Geld in ganzen Cent; Tage sind Kalendertage; Fristen rechnen nach `Grundlagen.Datum` (drei Tage nach dem Tag der Ablieferung) und `Grundlagen.Fristende` (Art 5 EuFrÜb als Voreinstellung des Zivilrechts).
* Ob das Gut noch im Besitz des Empfängers ist, wann geltend gemacht wurde und wann ein Pfandrecht entstanden ist, sind Eingaben.

## Nicht modelliert

* Der Inhalt der Androhung und die Voraussetzungen der Verwertung (§ 466b ABGB), Höhe und Art der Verantwortlichkeit nach § 442, die Nachnahmen im Einzelnen (§ 441 Abs 1 Satz 1 nennt „auf dem Gute haftenden Nachnahmen“: sie gelten im Modell wie Forderungen der Vormänner).
* Das Pfandrecht an anderen Gegenständen als dem Gut und die Rangfolge gegenüber Pfandrechten Dritter außerhalb der §§ 397, 410, 421, 440.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 440 bis 443 UGB (Pfandrecht des Frachtführers mit Besitz und Dreitagesfrist, Adressat der Androhung, Einziehung durch den letzten Frachtführer, Verantwortlichkeit, Rang der Pfandrechte) | `pfandrecht_beispiele`, `pfandrecht_nach_ablieferung_beispiele`, `geltendmachungsfrist_beispiele`, `geltendmachungsfrist_karfreitag`, `adressat_beispiele`, `einziehung_beispiele`, `uebergang_beispiele`, `verantwortlich_beispiele`, `rueckgriff_beispiele`, `vorrang_beispiele`, `vorrang_gegenseitig`

namespace AustrianLawLean.UGB.PfandrechtFrachtfuehrer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende)
open AustrianLawLean.UGB.Frachtgeschaeft (Beteiligter)

/-! ## § 440: Pfandrecht des Frachtführers -/

/-- Die Forderungen, wegen derer das Pfandrecht des Frachtführers besteht (§ 440 Abs 1), und eine Forderung, die nicht aus dem Frachtvertrag stammt. -/
inductive Forderung where
  /-- Die Fracht. -/
  | fracht
  /-- Liegegelder. -/
  | liegegeld
  /-- Zollgelder. -/
  | zollgeld
  /-- Andere Auslagen. -/
  | andereAuslage
  /-- Auf das Gut geleistete Vorschüsse. -/
  | vorschuss
  /-- Eine sonstige durch den Frachtvertrag begründete Forderung. -/
  | sonstigeAusFrachtvertrag
  /-- Eine Forderung, die nicht aus dem Frachtvertrag stammt. -/
  | nichtAusFrachtvertrag
  deriving DecidableEq, Repr

/-- § 440 Abs 1: Der Frachtführer hat wegen aller durch den Frachtvertrag begründeten Forderungen, insbesondere der Fracht- und Liegegelder, der Zollgelder und anderer Auslagen, sowie wegen der auf das Gut geleisteten Vorschüsse ein Pfandrecht: diese sind gesichert (`ja`); eine Forderung außerhalb des Frachtvertrags ist nicht geregelt (`offen`).
    @key p440/abs1 -/
def gesichertDurchPfandrecht : Forderung → Wertung
  | .nichtAusFrachtvertrag => .offen
  | _ => .ja

/-- § 440 Abs 2: Das Pfandrecht besteht, solange der Frachtführer das Gut noch im Besitz hat, insbesondere mittels Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann (Besitzformel wie bei § 397): mit Besitz oder Verfügungsmacht wegen der gesicherten Forderungen `ja`. Ohne beides sagt Abs 2 nichts über den Bestand (`offen`, nicht `nein`: nach Abs 3 dauert das Pfandrecht auch nach der Ablieferung fort; `pfandrechtBestehtNachAbs2und3` verbindet beide).
    @key p440/abs2 -/
def pfandrechtNachAbs2 (imBesitz verfuegtMittelsPapier : Bool) (f : Forderung) : Wertung :=
  if KommissionProvisionPfandrecht.besitzOderVerfuegungsmacht imBesitz verfuegtMittelsPapier then gesichertDurchPfandrecht f else .offen

theorem pfandrecht_beispiele :
    pfandrechtNachAbs2 true false .fracht = .ja ∧ pfandrechtNachAbs2 false true .liegegeld = .ja ∧ pfandrechtNachAbs2 true false .zollgeld = .ja ∧
    pfandrechtNachAbs2 true false .andereAuslage = .ja ∧ pfandrechtNachAbs2 true false .vorschuss = .ja ∧ pfandrechtNachAbs2 true false .sonstigeAusFrachtvertrag = .ja ∧
    pfandrechtNachAbs2 true false .nichtAusFrachtvertrag = .offen ∧ pfandrechtNachAbs2 false false .fracht = .offen := by decide

/-- Ohne Besitz und ohne Verfügungsmacht sagt Abs 2 für keine Forderung etwas über den Bestand (`offen`). -/
theorem pfandrecht_ohne_besitz (f : Forderung) : pfandrechtNachAbs2 false false f = .offen := by
  cases f <;> rfl

/-- Das Ende der Frist von drei Tagen nach der Ablieferung (§ 440 Abs 3, § 442 Satz 1): drei Tage nach dem Tag der Ablieferung, mit Fristende nach der Regel `r` aus `Grundlagen.Fristende` (Voreinstellung `Regel.zivilrecht`, Art 5 EuFrÜb: die Handlung ist vor Ablauf der Frist vorzunehmen; das UGB ordnet zum Samstag nichts an), Karfreitag offen.
    @key p440/abs3, p442/t1/satz1 -/
def geltendmachungsfristEnde (ablieferung : Datum) (r : Regel := Regel.zivilrecht) : Ende :=
  r.ende (argKalender .offen) (Datum.plusTage ablieferung 3).toTag

/-- § 440 Abs 3 und § 442 Satz 1 („binnen drei Tagen nach der Ablieferung gerichtlich geltend macht“): Ist das Pfandrecht rechtzeitig geltend gemacht? Ohne Geltendmachung `nein`; sonst `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen`.
    @key p440/abs3, p442/t1/satz1 -/
def innerhalbDreiTage (ablieferung : Datum) (geltendGemachtAm : Option Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  match geltendGemachtAm with
  | none => .nein
  | some t => (geltendmachungsfristEnde ablieferung r).rechtzeitig t.toTag

/-- § 440 Abs 3: Auch nach der Ablieferung dauert das Pfandrecht fort, sofern der Frachtführer es binnen drei Tagen nach der Ablieferung gerichtlich geltend macht und das Gut noch im Besitz des Empfängers ist (beide Bedingungen notwendig, ohne sie `nein`), wegen der gesicherten Forderungen.
    @key p440/abs3 -/
def pfandrechtNachAblieferung (ablieferung : Datum) (geltendGemachtAm : Option Datum) (gutImBesitzDesEmpfaengers : Bool) (f : Forderung)
    (r : Regel := Regel.zivilrecht) : Wertung :=
  Wertung.und (innerhalbDreiTage ablieferung geltendGemachtAm r) (Wertung.und (Wertung.ofBool gutImBesitzDesEmpfaengers) (gesichertDurchPfandrecht f))

/-- § 440 Abs 2 und 3 zusammen: Das Pfandrecht besteht, wenn es nach Abs 2 (Besitz oder Verfügungsmacht) oder nach Abs 3 (fortdauernd nach der Ablieferung) besteht (Kleene-„oder“: Ein feststehendes `ja` entscheidet); bei Abs 2 `offen` und Abs 3 `nein` bleibt es `offen`.
    @key p440/abs2, p440/abs3 -/
def pfandrechtBestehtNachAbs2und3 (imBesitz verfuegtMittelsPapier : Bool) (ablieferung : Datum) (geltendGemachtAm : Option Datum)
    (gutImBesitzDesEmpfaengers : Bool) (f : Forderung) (r : Regel := Regel.zivilrecht) : Wertung :=
  Wertung.oder (pfandrechtNachAbs2 imBesitz verfuegtMittelsPapier f) (pfandrechtNachAblieferung ablieferung geltendGemachtAm gutImBesitzDesEmpfaengers f r)

/-- Nach der Ablieferung (kein Besitz mehr) besteht das Pfandrecht bei rechtzeitiger Geltendmachung und Besitz des Empfängers fort (`ja`); fehlt die Geltendmachung, ist es ohne Besitz `offen`, nicht `nein` (andere Gründe sagt das Gesetz nicht); mit Besitz bleibt es `ja`. -/
theorem pfandrecht_gesamt :
    pfandrechtBestehtNachAbs2und3 false false ⟨2027, 4, 12⟩ (some ⟨2027, 4, 14⟩) true .fracht = .ja ∧
    pfandrechtBestehtNachAbs2und3 false false ⟨2027, 4, 12⟩ (some ⟨2027, 4, 16⟩) true .fracht = .offen ∧
    pfandrechtBestehtNachAbs2und3 false false ⟨2027, 4, 12⟩ none true .fracht = .offen ∧
    pfandrechtBestehtNachAbs2und3 false false ⟨2027, 4, 12⟩ (some ⟨2027, 4, 14⟩) false .fracht = .offen ∧
    pfandrechtBestehtNachAbs2und3 true false ⟨2027, 4, 12⟩ none false .fracht = .ja ∧
    pfandrechtBestehtNachAbs2und3 false false ⟨2027, 4, 12⟩ (some ⟨2027, 4, 14⟩) true .nichtAusFrachtvertrag = .offen := by decide +kernel

theorem pfandrecht_nach_ablieferung_beispiele :
    pfandrechtNachAblieferung ⟨2027, 4, 12⟩ (some ⟨2027, 4, 14⟩) true .fracht = .ja ∧
    pfandrechtNachAblieferung ⟨2027, 4, 12⟩ (some ⟨2027, 4, 15⟩) true .fracht = .ja ∧
    pfandrechtNachAblieferung ⟨2027, 4, 12⟩ (some ⟨2027, 4, 16⟩) true .fracht = .nein ∧
    pfandrechtNachAblieferung ⟨2027, 4, 12⟩ none true .fracht = .nein ∧
    pfandrechtNachAblieferung ⟨2027, 4, 12⟩ (some ⟨2027, 4, 14⟩) false .fracht = .nein ∧
    pfandrechtNachAblieferung ⟨2027, 4, 12⟩ (some ⟨2027, 4, 14⟩) true .nichtAusFrachtvertrag = .offen := by decide +kernel

/-- Beispiele (Ablieferung Montag, 12. 4. 2027, Ende Donnerstag, 15. 4. 2027): am 15. 4. noch rechtzeitig, am 16. 4. nicht mehr; am Tag der Ablieferung selbst ebenfalls rechtzeitig. -/
theorem geltendmachungsfrist_beispiele :
    innerhalbDreiTage ⟨2027, 4, 12⟩ (some ⟨2027, 4, 12⟩) = .ja ∧ innerhalbDreiTage ⟨2027, 4, 12⟩ (some ⟨2027, 4, 15⟩) = .ja ∧
    innerhalbDreiTage ⟨2027, 4, 12⟩ (some ⟨2027, 4, 16⟩) = .nein ∧ innerhalbDreiTage ⟨2027, 4, 12⟩ none = .nein := by decide +kernel

/-- Fällt das Ende auf einen Samstag (Ablieferung Mittwoch, 14. 4. 2027, Ende am Samstag, 17. 4.), rückt es auf Montag, 19. 4. 2027: die Geltendmachung am Montag ist rechtzeitig, am Dienstag nicht mehr. -/
theorem geltendmachungsfrist_wochenende :
    innerhalbDreiTage ⟨2027, 4, 14⟩ (some ⟨2027, 4, 17⟩) = .ja ∧ innerhalbDreiTage ⟨2027, 4, 14⟩ (some ⟨2027, 4, 19⟩) = .ja ∧
    innerhalbDreiTage ⟨2027, 4, 14⟩ (some ⟨2027, 4, 20⟩) = .nein := by decide +kernel

/-- Die Regel ist Eingabe: Fällt das Ende auf einen Samstag (Ablieferung Mittwoch, 14. 4. 2027, Ende Samstag, 17. 4.), rückt es unter `Regel.zivilrecht` auf Montag, 19. 4.; unter `Regel.abgb903` (Samstag nicht erwähnt) endet die Frist am Samstag, die Geltendmachung am Montag ist zu spät. Auf einen Sonntag (Ablieferung Donnerstag, 15. 4., Ende Sonntag 18. 4.) rückt es unter beiden auf Montag, 19. 4. -/
theorem geltendmachungsfrist_regel_unterscheidet :
    innerhalbDreiTage ⟨2027, 4, 14⟩ (some ⟨2027, 4, 17⟩) Regel.abgb903 = .ja ∧ innerhalbDreiTage ⟨2027, 4, 14⟩ (some ⟨2027, 4, 19⟩) Regel.abgb903 = .nein ∧
    innerhalbDreiTage ⟨2027, 4, 14⟩ (some ⟨2027, 4, 19⟩) Regel.zivilrecht = .ja ∧
    innerhalbDreiTage ⟨2027, 4, 15⟩ (some ⟨2027, 4, 19⟩) Regel.abgb903 = .ja ∧ innerhalbDreiTage ⟨2027, 4, 15⟩ (some ⟨2027, 4, 20⟩) Regel.abgb903 = .nein := by decide +kernel

/-- Fällt das Ende auf den Karfreitag (Ablieferung Dienstag, 23. 3. 2027, Ende Freitag, 26. 3. 2027), bleibt offen, ob er als freier Tag gilt: am Karfreitag rechtzeitig, bis Dienstag, 30. 3. (nach Ostermontag) `offen`, danach nicht mehr. -/
theorem geltendmachungsfrist_karfreitag :
    innerhalbDreiTage ⟨2027, 3, 23⟩ (some ⟨2027, 3, 26⟩) = .ja ∧ innerhalbDreiTage ⟨2027, 3, 23⟩ (some ⟨2027, 3, 27⟩) = .offen ∧
    innerhalbDreiTage ⟨2027, 3, 23⟩ (some ⟨2027, 3, 30⟩) = .offen ∧ innerhalbDreiTage ⟨2027, 3, 23⟩ (some ⟨2027, 3, 31⟩) = .nein := by decide +kernel

/-- § 440 Abs 4: Die Androhung des Pfandverkaufs und die übrigen in § 466b ABGB genannten Benachrichtigungen sind an den Empfänger zu richten (Satz 1); ist dieser nicht zu ermitteln oder verweigert er die Annahme des Gutes, gegenüber dem Absender (Satz 2): der Adressat; ist offen, ob einer der beiden Fälle vorliegt, ist der Adressat nicht bestimmt (`none`).
    @key p440/abs4/satz1, p440/abs4/satz2 -/
def adressatDerAndrohung (empfaengerNichtZuErmitteln annahmeVerweigert : Wertung) : Option Beteiligter :=
  match Wertung.oder empfaengerNichtZuErmitteln annahmeVerweigert with
  | .ja => some .absender
  | .nein => some .empfaenger
  | .offen => none

theorem adressat_beispiele :
    adressatDerAndrohung .nein .nein = some .empfaenger ∧ adressatDerAndrohung .ja .nein = some .absender ∧
    adressatDerAndrohung .nein .ja = some .absender ∧ adressatDerAndrohung .ja .ja = some .absender ∧
    adressatDerAndrohung .offen .nein = none ∧ adressatDerAndrohung .nein .offen = none ∧ adressatDerAndrohung .offen .ja = some .absender := by decide

/-! ## § 441: Einziehung durch den letzten Frachtführer -/

/-- § 441 Abs 1 Satz 1: Der letzte Frachtführer hat, falls nicht im Frachtbrief ein anderes bestimmt ist, bei der Ablieferung auch die Forderungen der Vormänner sowie die auf dem Gut haftenden Nachnahmen einzuziehen und die Rechte der Vormänner, insbesondere auch das Pfandrecht, auszuüben: die Pflicht besteht für den letzten Frachtführer ohne andere Bestimmung im Frachtbrief (`ja`), sonst nicht (`nein`).
    @key p441/abs1/satz1 -/
def einziehungspflicht (istLetzterFrachtfuehrer frachtbriefBestimmtAnderes : Bool) : Wertung :=
  Wertung.ofBool (istLetzterFrachtfuehrer && !frachtbriefBestimmtAnderes)

/-- § 441 Abs 1 Satz 2: Das Pfandrecht der Vormänner besteht so lange als das Pfandrecht des letzten Frachtführers: es besteht nur, wenn der Vormann eines hat, und nicht länger als das des letzten.
    @key p441/abs1/satz2 -/
def pfandrechtDerVormaenner (vormannHatPfandrecht pfandrechtDesLetzten : Wertung) : Wertung :=
  Wertung.und vormannHatPfandrecht pfandrechtDesLetzten

/-- Die Lesarten zur Teilbefriedigung bei § 441 Abs 2 und 3: Der Text („Wird … befriedigt, so gehen seine Forderung und sein Pfandrecht … über“) nennt anders als § 411 Abs 2 („Soweit … befriedigt wird“) keinen Teil. Das Modell entscheidet nicht (Voreinstellung `.offen`). -/
inductive Teilbefriedigungslesart where
  /-- Offen, was bei Teilbefriedigung übergeht (Voreinstellung). -/
  | offen
  /-- Nur der befriedigte Teil geht über (Analogie zu § 411 Abs 2: „soweit“). -/
  | anteilig
  /-- Es geht nur bei voller Befriedigung etwas über; bei Teilbefriedigung nichts. -/
  | nurBeiVollerBefriedigung
  deriving DecidableEq, Repr

/-- Der Betrag, der bei Befriedigung des Vormanns übergeht: bei voller Befriedigung (Befriedigung mindestens die Forderung) die ganze Forderung; ohne Befriedigung nichts; bei Teilbefriedigung nach der Lesart (`offen`: `none`, `anteilig`: der befriedigte Teil, `nurBeiVollerBefriedigung`: nichts). -/
def uebergangBetrag (forderung befriedigt : Nat) (l : Teilbefriedigungslesart) : Option Nat :=
  if forderung ≤ befriedigt then some forderung
  else if befriedigt = 0 then some 0
  else (match l with
    | .offen => none
    | .anteilig => some befriedigt
    | .nurBeiVollerBefriedigung => some 0)

/-- § 441 Abs 2: Wird der vorhergehende Frachtführer von dem nachfolgenden befriedigt, so gehen seine Forderung und sein Pfandrecht auf den letzteren über: der übergehende Betrag; bei voller Befriedigung die ganze Forderung, bei Teilbefriedigung nach der Lesart `l` (Voreinstellung `.offen`: `none`).
    @key p441/abs2 -/
def uebergangVomFrachtfuehrer (forderungDesVormanns befriedigtDurchNachfolger : Nat) (l : Teilbefriedigungslesart := .offen) : Option Nat :=
  uebergangBetrag forderungDesVormanns befriedigtDurchNachfolger l

/-- § 441 Abs 3: In gleicher Art gehen die Forderung und das Pfandrecht des Spediteurs auf den nachfolgenden Spediteur und den nachfolgenden Frachtführer über: der übergehende Betrag, wie bei Abs 2 (bei Teilbefriedigung nach der Lesart `l`).
    @key p441/abs3 -/
def uebergangVomSpediteur (forderungDesSpediteurs befriedigtDurchNachfolger : Nat) (l : Teilbefriedigungslesart := .offen) : Option Nat :=
  uebergangBetrag forderungDesSpediteurs befriedigtDurchNachfolger l

theorem einziehung_beispiele :
    einziehungspflicht true false = .ja ∧ einziehungspflicht true true = .nein ∧ einziehungspflicht false false = .nein ∧ einziehungspflicht false true = .nein := by decide

theorem pfandrecht_vormann_beispiele :
    pfandrechtDerVormaenner .ja .ja = .ja ∧ pfandrechtDerVormaenner .ja .nein = .nein ∧ pfandrechtDerVormaenner .nein .ja = .nein ∧
    pfandrechtDerVormaenner .ja .offen = .offen ∧ pfandrechtDerVormaenner .offen .ja = .offen := by decide

theorem uebergang_beispiele :
    uebergangVomFrachtfuehrer 100 100 = some 100 ∧ uebergangVomFrachtfuehrer 100 150 = some 100 ∧ uebergangVomFrachtfuehrer 100 0 = some 0 ∧
    uebergangVomFrachtfuehrer 100 99 = none ∧ uebergangVomFrachtfuehrer 100 60 = none ∧ uebergangVomFrachtfuehrer 100 1 = none ∧
    uebergangVomFrachtfuehrer 100 60 .anteilig = some 60 ∧ uebergangVomFrachtfuehrer 100 99 .anteilig = some 99 ∧ uebergangVomFrachtfuehrer 100 100 .anteilig = some 100 ∧
    uebergangVomFrachtfuehrer 100 60 .nurBeiVollerBefriedigung = some 0 ∧ uebergangVomFrachtfuehrer 100 99 .nurBeiVollerBefriedigung = some 0 ∧
    uebergangVomFrachtfuehrer 100 100 .nurBeiVollerBefriedigung = some 100 ∧ uebergangVomFrachtfuehrer 0 100 = some 0 ∧
    uebergangVomSpediteur 100 100 = some 100 ∧ uebergangVomSpediteur 100 60 = none ∧ uebergangVomSpediteur 100 60 .anteilig = some 60 ∧
    uebergangVomSpediteur 100 60 .nurBeiVollerBefriedigung = some 0 ∧ uebergangVomSpediteur 60 100 = some 60 ∧ uebergangVomSpediteur 100 0 = some 0 := by decide

/-- Die Lesart `anteilig` ist die Analogie zu § 411 Abs 2 („soweit“, `Speditionsgeschaeft.uebergang`, der kleinere von Forderung und Befriedigung); sie ist hier keine Aussage des Textes von § 441 Abs 2 und 3, sondern eine der drei Lesarten. -/
theorem uebergang_anteilig_wie_411 (a b : Nat) :
    uebergangVomFrachtfuehrer a b .anteilig = some (Speditionsgeschaeft.uebergang a b) ∧
    uebergangVomSpediteur a b .anteilig = some (Speditionsgeschaeft.uebergang a b) := by
  simp only [uebergangVomFrachtfuehrer, uebergangVomSpediteur, uebergangBetrag, Speditionsgeschaeft.uebergang]
  constructor <;> (split <;> (try split) <;> simp_all <;> omega)

/-- Bei voller Befriedigung geht in jeder Lesart die ganze Forderung über; ein bestimmter Betrag ist nie größer als die Forderung oder die Befriedigung. -/
theorem uebergang_begrenzt (a b : Nat) (l : Teilbefriedigungslesart) :
    (a ≤ b → uebergangVomFrachtfuehrer a b l = some a ∧ uebergangVomSpediteur a b l = some a) ∧
    (∀ x, uebergangVomFrachtfuehrer a b l = some x → x ≤ a ∧ x ≤ b) ∧
    (∀ x, uebergangVomSpediteur a b l = some x → x ≤ a ∧ x ≤ b) := by
  simp only [uebergangVomFrachtfuehrer, uebergangVomSpediteur, uebergangBetrag]
  refine ⟨fun h => by simp [h], ?_, ?_⟩ <;> intro x hx <;> (split at hx <;> (try split at hx) <;> (try split at hx) <;> simp_all <;> omega)

/-! ## § 442: Verantwortlichkeit gegenüber den Vormännern -/

/-- § 442 Satz 1: Der Frachtführer, der das Gut ohne Bezahlung abliefert und das Pfandrecht nicht binnen drei Tagen nach der Ablieferung gerichtlich geltend macht, ist den Vormännern verantwortlich (dem Grunde nach): beide Bedingungen zugleich `ja`; ist eine nicht gegeben, sagt Satz 1 nichts über eine Verantwortlichkeit aus anderem Grund (`offen`, nicht `nein`; die Bedingungen sind hinreichend); bei offener Frist ist es `offen`.
    @key p442/t1/satz1 -/
def verantwortlichNachSatz1 (ohneBezahlungAbgeliefert : Bool) (ablieferung : Datum) (geltendGemachtAm : Option Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  match Wertung.und (Wertung.ofBool ohneBezahlungAbgeliefert) (Wertung.nicht (innerhalbDreiTage ablieferung geltendGemachtAm r)) with
  | .ja => .ja
  | _ => .offen

/-- Wer von § 442 Satz 2 betroffen ist: der Frachtführer, der abliefert, die vorhergehenden Frachtführer und Spediteure, und andere Personen. -/
inductive Rolle where
  /-- Der abliefernde (letzte) Frachtführer. -/
  | abliefernderFrachtfuehrer
  /-- Ein vorhergehender Frachtführer. -/
  | vorhergehenderFrachtfuehrer
  /-- Ein vorhergehender Spediteur. -/
  | vorhergehenderSpediteur
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 442 Satz 2: Er wird, ebenso wie die vorhergehenden Frachtführer und Spediteure, des Rückgriffs gegen die Vormänner verlustig: bei Verantwortlichkeit nach Satz 1 verlieren der abliefernde und die vorhergehenden Frachtführer und Spediteure den Rückgriff; für andere Personen sagt der Text nichts (`offen`).
    @key p442/t1/satz2 -/
def rueckgriffVerloren (rolle : Rolle) (verantwortlich : Wertung) : Wertung :=
  match rolle with
  | .andere => .offen
  | _ => verantwortlich

/-- § 442 Satz 3: Der Anspruch gegen den Empfänger bleibt in Kraft: wenn das Gut ohne Bezahlung abgeliefert wurde, bleibt er (`ja`), unabhängig von der Verantwortlichkeit und dem Rückgriffsverlust; sonst sagt der Satz nichts (`offen`).
    @key p442/t1/satz3 -/
def anspruchGegenEmpfaengerBleibt (ohneBezahlungAbgeliefert : Bool) : Wertung :=
  if ohneBezahlungAbgeliefert then .ja else .offen

theorem verantwortlich_beispiele :
    verantwortlichNachSatz1 true ⟨2027, 4, 12⟩ none = .ja ∧ verantwortlichNachSatz1 true ⟨2027, 4, 12⟩ (some ⟨2027, 4, 16⟩) = .ja ∧
    verantwortlichNachSatz1 true ⟨2027, 4, 12⟩ (some ⟨2027, 4, 15⟩) = .offen ∧ verantwortlichNachSatz1 false ⟨2027, 4, 12⟩ none = .offen ∧
    verantwortlichNachSatz1 false ⟨2027, 4, 12⟩ (some ⟨2027, 4, 16⟩) = .offen ∧
    verantwortlichNachSatz1 true ⟨2027, 3, 23⟩ (some ⟨2027, 3, 27⟩) = .offen ∧ verantwortlichNachSatz1 true ⟨2027, 3, 23⟩ (some ⟨2027, 3, 31⟩) = .ja := by decide +kernel

theorem rueckgriff_beispiele :
    rueckgriffVerloren .abliefernderFrachtfuehrer .ja = .ja ∧ rueckgriffVerloren .vorhergehenderFrachtfuehrer .ja = .ja ∧
    rueckgriffVerloren .vorhergehenderSpediteur .ja = .ja ∧ rueckgriffVerloren .andere .ja = .offen ∧
    rueckgriffVerloren .abliefernderFrachtfuehrer .nein = .nein ∧ rueckgriffVerloren .vorhergehenderSpediteur .offen = .offen := by decide

theorem anspruch_empfaenger_beispiele :
    anspruchGegenEmpfaengerBleibt true = .ja ∧ anspruchGegenEmpfaengerBleibt false = .offen := by decide

/-! ## § 443: Rang mehrerer Pfandrechte -/

/-- Wer ein Pfandrecht nach den §§ 397, 410, 421 oder 440 hat. -/
inductive Grundlage where
  /-- Der Kommissionär (§ 397). -/
  | kommissionaer
  /-- Der Spediteur (§ 410). -/
  | spediteur
  /-- Der Lagerhalter (§ 421). -/
  | lagerhalter
  /-- Der Frachtführer (§ 440). -/
  | frachtfuehrer
  deriving DecidableEq, Repr

/-- Die Klasse eines Pfandrechts für den Rang nach § 443. -/
inductive Pfandrecht where
  /-- Durch die Versendung oder Beförderung des Gutes entstanden, am Tag `entstanden` (Abs 1). -/
  | ausVersendung (entstanden : Datum)
  /-- Das nicht aus der Versendung entstandene Pfandrecht des Kommissionärs oder des Lagerhalters (Abs 2). -/
  | kommissionaerLagerhalterOhneVersendung
  /-- Das Pfandrecht des Spediteurs oder des Frachtführers für Vorschüsse (Abs 2). -/
  | spediteurFrachtfuehrerVorschuss
  deriving DecidableEq, Repr

/-- § 443 Abs 1 und 2 (Zuordnung): Die Klasse eines Pfandrechts aus der Grundlage, der Art der Forderung und der Entstehung: Kommissionär und Lagerhalter: aus der Versendung entstanden (am Tag) oder nicht; Spediteur und Frachtführer: für Vorschüsse, sonst aus der Versendung oder Beförderung entstanden (am Tag); ob das Pfandrecht ‚durch die Versendung oder Beförderung‘ entstanden ist, ist eine Wertung der Eingabe (Rechtsfrage der Zuordnung); ist sie `offen`, oder ist keines davon der Fall, ist das Pfandrecht nicht eingeordnet (`none`). Bei Spediteur und Frachtführer für Vorschüsse steht die Klasse fest, gleich wie die Wertung ausgeht.
    @key p443/abs1, p443/abs2 -/
def einordnung (g : Grundlage) (fuerVorschuss : Bool) (durchVersendungOderBefoerderungEntstanden : Wertung) (entstanden : Datum) : Option Pfandrecht :=
  match g with
  | .kommissionaer | .lagerhalter =>
      (match durchVersendungOderBefoerderungEntstanden with
        | .ja => some (.ausVersendung entstanden)
        | .nein => some .kommissionaerLagerhalterOhneVersendung
        | .offen => none)
  | .spediteur | .frachtfuehrer =>
      if fuerVorschuss then some .spediteurFrachtfuehrerVorschuss
      else (match durchVersendungOderBefoerderungEntstanden with | .ja => some (.ausVersendung entstanden) | _ => none)

/-- § 443 Abs 1 und 2: Geht das Pfandrecht `a` dem Pfandrecht `b` vor? Unter den durch die Versendung oder Beförderung entstandenen das später entstandene (`ja`; am selben Tag `offen`); diese sämtlich den nicht aus der Versendung entstandenen Pfandrechten von Kommissionär und Lagerhalter und dem Pfandrecht von Spediteur und Frachtführer für Vorschüsse; für zwei der nachrangigen Klassen sagt der Text nichts (`offen`).
    @key p443/abs1, p443/abs2 -/
def vorrang (a b : Pfandrecht) : Wertung :=
  match a, b with
  | .ausVersendung x, .ausVersendung y => if Datum.lt y x then .ja else if x = y then .offen else .nein
  | .ausVersendung _, _ => .ja
  | _, .ausVersendung _ => .nein
  | _, _ => .offen

theorem vorrang_beispiele :
    vorrang (.ausVersendung ⟨2027, 4, 14⟩) (.ausVersendung ⟨2027, 4, 12⟩) = .ja ∧
    vorrang (.ausVersendung ⟨2027, 4, 12⟩) (.ausVersendung ⟨2027, 4, 14⟩) = .nein ∧
    vorrang (.ausVersendung ⟨2027, 4, 12⟩) (.ausVersendung ⟨2027, 4, 12⟩) = .offen ∧
    vorrang (.ausVersendung ⟨2027, 5, 1⟩) (.ausVersendung ⟨2027, 4, 30⟩) = .ja ∧ vorrang (.ausVersendung ⟨2028, 1, 1⟩) (.ausVersendung ⟨2027, 12, 31⟩) = .ja ∧
    vorrang (.ausVersendung ⟨2027, 4, 12⟩) .kommissionaerLagerhalterOhneVersendung = .ja ∧
    vorrang (.ausVersendung ⟨2027, 4, 12⟩) .spediteurFrachtfuehrerVorschuss = .ja ∧
    vorrang .kommissionaerLagerhalterOhneVersendung (.ausVersendung ⟨2027, 4, 12⟩) = .nein ∧
    vorrang .spediteurFrachtfuehrerVorschuss (.ausVersendung ⟨2027, 4, 12⟩) = .nein ∧
    vorrang .kommissionaerLagerhalterOhneVersendung .spediteurFrachtfuehrerVorschuss = .offen ∧
    vorrang .kommissionaerLagerhalterOhneVersendung .kommissionaerLagerhalterOhneVersendung = .offen := by decide +kernel

/-- Hilfssatz: Zwei Tage liegen nicht beide vor dem jeweils anderen. -/
theorem lt_nicht_beidseitig (x y : Datum) (h1 : Datum.lt y x = true) (h2 : Datum.lt x y = true) : False := by
  obtain ⟨j, m, t⟩ := x
  obtain ⟨j', m', t'⟩ := y
  simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2
  omega

/-- Hilfssatz: Kein Tag liegt vor sich selbst. -/
theorem lt_irrefl (x : Datum) : Datum.lt x x = false := by
  obtain ⟨j, m, t⟩ := x
  simp [Datum.lt]

/-- Hilfssatz: Liegt keiner der beiden Tage vor dem anderen, sind sie gleich. -/
theorem gleich_wenn_keiner_vor (x y : Datum) (h1 : Datum.lt y x = false) (h2 : Datum.lt x y = false) : x = y := by
  obtain ⟨j, m, t⟩ := x
  obtain ⟨j', m', t'⟩ := y
  simp only [Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at h1 h2
  have h : j = j' ∧ m = m' ∧ t = t' := by omega
  obtain ⟨rfl, rfl, rfl⟩ := h
  rfl

/-- Der Vorrang ist gegenseitig: Geht `a` vor `b`, geht `b` nicht vor `a` (und umgekehrt); ist es offen, ist es beidseitig offen. -/
theorem vorrang_gegenseitig (a b : Pfandrecht) : vorrang a b = Wertung.nicht (vorrang b a) := by
  cases a with
  | ausVersendung x =>
    cases b with
    | ausVersendung y =>
      by_cases h3 : x = y
      · subst h3
        simp [vorrang, Wertung.nicht, lt_irrefl]
      · by_cases h1 : Datum.lt y x = true
        · have h2 : Datum.lt x y = false := by
            cases h : Datum.lt x y
            · rfl
            · exact (lt_nicht_beidseitig x y h1 h).elim
          simp [vorrang, Wertung.nicht, h1, h2, Ne.symm h3]
        · have h1' : Datum.lt y x = false := by simpa using h1
          by_cases h2 : Datum.lt x y = true
          · simp [vorrang, Wertung.nicht, h1', h2, h3]
          · have h2' : Datum.lt x y = false := by simpa using h2
            exact (h3 (gleich_wenn_keiner_vor x y h1' h2')).elim
    | kommissionaerLagerhalterOhneVersendung => rfl
    | spediteurFrachtfuehrerVorschuss => rfl
  | kommissionaerLagerhalterOhneVersendung =>
    cases b <;> rfl
  | spediteurFrachtfuehrerVorschuss =>
    cases b <;> rfl

theorem einordnung_beispiele :
    einordnung .kommissionaer false .ja ⟨2027, 4, 12⟩ = some (.ausVersendung ⟨2027, 4, 12⟩) ∧
    einordnung .lagerhalter false .nein ⟨2027, 4, 12⟩ = some .kommissionaerLagerhalterOhneVersendung ∧
    einordnung .kommissionaer false .nein ⟨2027, 4, 12⟩ = some .kommissionaerLagerhalterOhneVersendung ∧
    einordnung .kommissionaer false .offen ⟨2027, 4, 12⟩ = none ∧ einordnung .lagerhalter false .offen ⟨2027, 4, 12⟩ = none ∧
    einordnung .spediteur true .ja ⟨2027, 4, 12⟩ = some .spediteurFrachtfuehrerVorschuss ∧
    einordnung .frachtfuehrer true .nein ⟨2027, 4, 12⟩ = some .spediteurFrachtfuehrerVorschuss ∧
    einordnung .frachtfuehrer true .offen ⟨2027, 4, 12⟩ = some .spediteurFrachtfuehrerVorschuss ∧
    einordnung .frachtfuehrer false .ja ⟨2027, 4, 12⟩ = some (.ausVersendung ⟨2027, 4, 12⟩) ∧
    einordnung .spediteur false .ja ⟨2027, 4, 12⟩ = some (.ausVersendung ⟨2027, 4, 12⟩) ∧
    einordnung .frachtfuehrer false .nein ⟨2027, 4, 12⟩ = none ∧ einordnung .spediteur false .nein ⟨2027, 4, 12⟩ = none ∧
    einordnung .frachtfuehrer false .offen ⟨2027, 4, 12⟩ = none ∧ einordnung .spediteur false .offen ⟨2027, 4, 12⟩ = none := by decide

end AustrianLawLean.UGB.PfandrechtFrachtfuehrer
