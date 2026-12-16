import AustrianLawLean.ZustG.Grundsaetze
import AustrianLawLean.Grundlagen.Wertung

/-!
# Elektronische Zustellung: Zustellwege, Teilnehmerverzeichnis, Zustellung ohne Nachweis, elektronische Zustelladresse, unmittelbare Ausfolgung (§§ 28, 28b, 34, 36, 37, 37a ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`): § 28 (`NOR40249211`) und § 34 (`NOR40249212`) in der Fassung BGBl. I Nr. 205/2022
(seit 1. 7. 2023), § 28b (`NOR40211395`, seit 1. 12. 2019), § 36 (`NOR40211389`) und § 37 (`NOR40211390`) in der Fassung BGBl. I Nr. 104/2018 (seit 1. 12. 2019), § 37a (`NOR40096053`) in der Fassung BGBl. I Nr. 5/2008
(seit 1. 1. 2008); dazu § 26 (`NOR40096041`) und § 35 (`NOR40211388`) als Vergleich.

Zitate:
* **§ 28 Abs 1 ZustG:** „Soweit die für das Verfahren geltenden Vorschriften nicht anderes bestimmen, ist eine elektronische Zustellung nach den Bestimmungen dieses Abschnitts vorzunehmen.“
* **§ 28 Abs 3 ZustG:** „Die elektronische Zustellung hat über eine elektronische Zustelladresse gemäß § 37 Abs. 1 iVm. § 2 Z 5, durch unmittelbare elektronische Ausfolgung gemäß § 37a oder durch eines der folgenden
  Zustellsysteme zu erfolgen: 1. zugelassener Zustelldienst gemäß § 30, 2. Kommunikationssystem der Behörde gemäß § 37, 3. elektronischer Rechtsverkehr gemäß den §§ 89a ff GOG.“ Und: „Die Auswahl des Zustellsystems
  obliegt dem Absender.“
* **§ 28 Abs 4 ZustG:** „Elektronische Zustellungen mit Zustellnachweis sind ausschließlich durch Zustellsysteme gemäß Abs. 3 Z 1 und 3 sowie im Fall des § 37a zweiter Satz zulässig.“
* **§ 28b Abs 1 Satz 2 ZustG:** „Die Anmeldung gilt als Einwilligung zum Empfang von Zustellstücken in elektronischer Form.“
* **§ 28b Abs 2 ZustG:** „Der Teilnehmer hat über das Anzeigemodul Änderungen der in Abs. 1 genannten Daten dem Teilnehmerverzeichnis unverzüglich bekanntzugeben, sofern dies nicht jene Daten betrifft, die durch Abfragen
  von Registern von Verantwortlichen des öffentlichen Bereichs automationsunterstützt aktualisiert werden. Darüber hinaus kann er dem Teilnehmerverzeichnis mitteilen, dass die Zustellung oder Zusendung innerhalb bestimmter
  Zeiträume ausgeschlossen sein soll.“
* **§ 28b Abs 6 ZustG:** „Soweit die Gesetze nicht anderes bestimmen, kann eine vollständige oder teilweise Abmeldung vom Teilnehmerverzeichnis unter Verwendung der Authentifizierungsmethoden gemäß Abs. 1 oder durch eine
  vom Teilnehmer unterschriebene schriftliche Erklärung erfolgen. Sie wird zwei Wochen nach dem Einlangen beim Teilnehmerverzeichnis wirksam. Der Teilnehmer ist über seine elektronische Adresse gemäß Abs. 1 Z 4 über die
  Abmeldung unverzüglich zu informieren und hat die Möglichkeit, diese binnen zwei Wochen ab Einlangen der Information rückgängig zu machen.“
* **§ 34 Abs 1 Satz 1 ZustG:** „Die zustellende Behörde oder in ihrem Auftrag ein Zustellsystem gemäß § 28 Abs. 3 Z 1 bis 3 hat durch elektronische Abfrage des Teilnehmerverzeichnisses zu ermitteln, ob der Empfänger 1. beim
  Teilnehmerverzeichnis angemeldet ist und 2. die Zustellung nicht gemäß § 28b Abs. 2 zweiter Satz ausgeschlossen hat.“
* **§ 36 Abs 3 und 4 ZustG:** „Das Zustellsystem hat das Dokument zehn Wochen zur Abholung bereitzuhalten und danach zu löschen. (4) Das Dokument gilt mit dem Zeitpunkt der erstmaligen Bereithaltung zur Abholung als
  zugestellt. Bestehen Zweifel darüber, ob bzw. wann das Dokument für den Empfänger zur Abholung bereitgehalten wurde, hat die Behörde Tatsache und Zeitpunkt der Bereithaltung von Amts wegen festzustellen.“
* **§ 37 Abs 1 ZustG:** „Zustellungen ohne Zustellnachweis können auch an einer elektronischen Zustelladresse oder über das elektronische Kommunikationssystem der Behörde erfolgen. Das Dokument gilt mit dem Zeitpunkt des
  Einlangens bzw. nach dem erstmaligen Bereithalten des Dokuments beim bzw. für den Empfänger als zugestellt. Bestehen Zweifel darüber, ob bzw. wann das Dokument beim Empfänger eingelangt ist bzw. für ihn bereitgehalten wird,
  hat die Behörde Tatsache und Zeitpunkt des Einlangens bzw. der Bereithaltung von Amts wegen festzustellen.“
* **§ 37 Abs 4 ZustG:** „Zustellungen ohne Zustellnachweis können auch über ein zur Verfügung stehendes Kommunikationssystem einer anderen Behörde im selben Vollziehungsbereich erfolgen.“
* **§ 37a ZustG:** „Versandbereite Dokumente können dem Empfänger unmittelbar elektronisch ausgefolgt werden, wenn dieser bei der Antragstellung seine Identität und die Authentizität der Kommunikation nachgewiesen hat und
  die Ausfolgung in einem so engen zeitlichen Zusammenhang mit der Antragstellung steht, dass sie von diesem Nachweis umfasst ist. Wenn mit Zustellnachweis zuzustellen ist, sind die Identität und die Authentizität der
  Kommunikation mit der Bürgerkarte (§ 2 Z 10 E-GovG) nachzuweisen.“
* **§ 26 Abs 2 Satz 1 ZustG (zum Vergleich):** „Die Zustellung gilt als am dritten Werktag nach der Übergabe an das Zustellorgan bewirkt.“
* **§ 35 Abs 7 Z 1 ZustG:** „Die Zustellung gilt als nicht bewirkt, wenn sich ergibt, dass der Empfänger 1. von den elektronischen Verständigungen keine Kenntnis hatte oder“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026 (beim VwGH, jeweils die ersten zehn Treffer mit Text gelesen): `ris.py judikatur "ZustG §37"` (33 Treffer), `"ZustG §28b"` (10 Treffer) und `"ZustG §36"` (kein Treffer). Zu §§ 28, 34 und 37a wurde nicht
gesondert abgefragt.
* **§ 28 Abs 1 (VwGH Ro 2023/02/0017, 12. 12. 2024):** »Nach § 28 Abs. 1 ZustG ist, soweit die für das Verfahren geltenden Vorschriften nicht anderes bestimmen, eine elektronische Zustellung nach den Bestimmungen des 3.
  Abschnittes („Elektronische Zustellung“) des ZustG vorzunehmen. […] Die nachweisliche elektronische Zustellung erfolgt nach § 35 ZustG über einen (gemäß § 30 ZustG zugelassenen) Zustelldienst« (ECLI:AT:VWGH:2024:RO2023020017.J01).
* **§ 37 Abs 1, Zeitpunkt des Einlangens (VwGH Fr 2023/18/0014, 13. 9. 2023):** »Gemäß § 37 Abs. 1 ZustG gilt die Sendung bei Zustellungen (ohne Zustellnachweis) an einer elektronischen Zustelladresse mit dem Zeitpunkt des
  Einlangens bzw. nach dem erstmaligen Bereithalten des Dokuments beim bzw. für den Empfänger als zugestellt. Dass auch bei Einlangen der Sendung im ‚Spam-Ordner‘ des Empfängers an seiner elektronischen Zustelladresse von
  einem wirksamen Zugang auszugehen ist, wurde in der Rechtsprechung bereits erkannt« (ECLI:AT:VWGH:2023:FR2023180014.F01).
* **§ 37 Abs 1, tatsächliches Zukommen bei elektronischer Zustellung (VwGH Ra 2020/22/0102, 11. 7. 2023):** »Zwar gilt gemäß § 37 Abs. 1 ZustG bei Vornahme einer Zustellung (ohne Zustellnachweis) im Wege einer elektronischen
  Zustelladresse das Dokument grundsätzlich bereits mit dem Zeitpunkt des Einlangens beim Empfänger als zugestellt. Für die Frage des tatsächlichen Zukommens einer elektronischen Zustellung ist jener Zeitpunkt maßgeblich, in
  dem der Empfänger durch Zugriff auf das elektronisch bereitgehaltene amtssignierte […] Dokument von diesem Kenntnis erlangt hat« (ECLI:AT:VWGH:2023:RA2020220102.L04). Beweislast für ein Zukommen bei der Behörde: ebenda
  L06 (siehe `ZustG.Grundsaetze`).
* **§ 37 Abs 1 mit § 2 Z 5, Angabe der Adresse (VwGH Ra 2020/22/0028, 28. 12. 2023):** »Durch die Anführung einer E-Mail-Adresse in einem anhängigen Verfahren […] wird eine elektronische Zustelladresse iSd § 2 Z 5 ZustG
  angegeben« (ECLI:AT:VWGH:2023:RA2020220028.L02; ebenso Ra 2020/22/0102, ECLI:AT:VWGH:2023:RA2020220102.L03: angegeben, wenn sie etwa im Briefkopf eines Anbringens angeführt oder der Behörde zur Vornahme elektronischer
  Zustellungen sonst bekannt gegeben wurde). Ohne Bekanntgabe ist die Zustellung unter der Adresse nicht zulässig (VwGH Ra 2024/18/0543, siehe `ZustG.Grundsaetze`).
* **§ 28b Abs 2, Aktualisierungspflicht (VwGH Ro 2023/02/0017, 12. 12. 2024):** »Hat der Teilnehmer seine Verpflichtung zur unverzüglichen Bekanntgabe der Änderung seiner elektronischen Adresse im Sinne des § 28b Abs. 2 erster
  Satz ZustG verletzt und werden auch keine Umstände vorgebracht, die dafür sprechen, dass der Behörde die Deaktivierung seiner bisherigen E-Mailadresse (und damit die Untauglichkeit dieser Adresse, elektronische Zustellungen
  zu empfangen) bekannt gewesen wäre, kann die Zustellung durch Übermittlung der Verständigung über bereitliegende Dokumente an die bisherige elektronische Adresse rechtswirksam erfolgen, auch wenn der Teilnehmer als
  Empfänger dort nicht mehr erreichbar ist. Obwohl diese rechtliche Konsequenz im ZustG nicht ausdrücklich angeordnet ist, ergibt sie sich schon daraus, dass der Gesetzgeber die Verantwortung dafür, dass die im
  Teilnehmerverzeichnis gespeicherten Daten richtig und aktuell sind, eindeutig dem Teilnehmer zuweist. […] Wenn der Behörde oder dem in ihrem Auftrag tätigen Zustelldienst die Änderung oder die Aufgabe der elektronischen
  Adresse allerdings auch ohne diese Mitteilung bekannt waren, kommt dieser (unterlassenen Mitteilung) insoweit keine Bedeutung zu« (ECLI:AT:VWGH:2024:RO2023020017.J04; ebenso Ra 2024/02/0006, 3. 3. 2025, L01).
* **§ 28b Abs 2 und § 35 Abs 7 Z 1 (VwGH Ra 2024/02/0006, 3. 3. 2025):** »Nach § 35 Abs. 7 Z 1 ZustG gilt eine Zustellung dann nicht als bewirkt, wenn sich ergibt, dass der Empfänger von der elektronischen Verständigung
  keine Kenntnis gehabt hat. Dabei handelt es sich jedoch um eine Schutzbestimmung zugunsten des Empfängers im Falle technischer Gebrechen oder Ortsabwesenheit mit mangelhafter Internetverbindung. Die selbst verschuldete
  Unkenntnis aufgrund der Verletzung der Aktualisierungspflichten nach § 28b Abs. 2 ZustG wird davon jedenfalls nicht erfasst« (ECLI:AT:VWGH:2025:RA2024020006.L03).

## Spannungen

* **Zeitpunkt der elektronischen Zustellung: Einlangen oder Zugriff (§ 37 Abs 1).** Nach dem Wortlaut gilt das Dokument mit dem Zeitpunkt des Einlangens bzw. der erstmaligen Bereithaltung als zugestellt. Für die Frage des
  tatsächlichen Zukommens (Heilung nach § 7) zählt dagegen der Zugriff des Empfängers auf das bereitgehaltene Dokument (VwGH Ra 2020/22/0102, L04). Das sind zwei Fragen mit zwei Zeitpunkten, und das Modell hält sie
  getrennt: Die gewöhnliche Zustellung wirkt am Tag des Einlangens (`zustellungElektronisch`), die Heilung am Tag des Zugriffs (`ZustG.Grundsaetze.mitHeilung`; `einlangen_gegen_zugriff_beispiel`). Eine Entscheidung, die
  beides in einem Fall zusammen behandelt, wurde nicht gefunden.
* **Unkenntnis von der elektronischen Verständigung (§ 35 Abs 7 Z 1) und Aktualisierungspflicht (§ 28b Abs 2).** § 35 Abs 7 Z 1 sagt ohne Einschränkung, die Zustellung gelte als nicht bewirkt, wenn sich ergibt, dass der
  Empfänger von den Verständigungen keine Kenntnis hatte. Der VwGH nimmt die selbst verschuldete Unkenntnis wegen Verletzung der Aktualisierungspflicht aus, obwohl diese Folge ‚im ZustG nicht ausdrücklich angeordnet ist‘
  (Ro 2023/02/0017, J04). Das Modell folgt der Rechtsprechung (`schutz_bei_unkenntnis`, `selbstverschuldet_kein_schutz`) und hält fest, dass der Wortlaut dafür keine Handhabe bietet; die Auslegung ist Rechtsprechung, nicht Gesetz.
* **Wann wird die Abmeldung wirksam (§ 28b Abs 6)?** Der Text sagt, sie werde „zwei Wochen nach dem Einlangen beim Teilnehmerverzeichnis wirksam“. Ob das mit Beginn des Tages geschieht, der durch seine Benennung dem Tag des
  Einlangens entspricht (14 Tage nach dem Einlangen), oder erst mit dessen Ablauf (am 15. Tag), sagt der Wortlaut nicht. Eine Entscheidung dazu wurde nicht gefunden. Das Modell führt beide Lesarten (`Wirksamkeit`) und
  zeigt, dass sie sich genau um einen Tag unterscheiden (`abmeldung_lesarten_ein_tag`). Entschieden ist die Frage dadurch nicht. Dieselbe Frage wurde bei der öffentlichen Bekanntmachung (§ 25 Abs 1 ZustG,
  `ZustG.OeffentlicheBekanntmachung`) gestellt.
* **Wie lange ist bereitzuhalten (§ 36 Abs 3)?** „Zehn Wochen“ ab der erstmaligen Bereithaltung: Zählt der Tag der erstmaligen Bereithaltung mit (letzter Tag der Bereithaltung am 70. Tag, also Beginn plus 69), oder endet die
  Frist erst am Tag gleicher Benennung nach zehn Wochen (Beginn plus 70, § 32 Abs 2 AVG sinngemäß)? Eine Entscheidung wurde nicht gefunden (`ZustG §36`: kein Treffer). Das Modell führt beide Zählungen (`Zaehlung`;
  `bereithaltung_lesarten_ein_tag`). Die Zustellung selbst hängt davon nicht ab (Abs 4: Zeitpunkt der erstmaligen Bereithaltung).

## Befunde

* **Zustellung mit Nachweis (`mit_nachweis_gdw`, `kommunikationssystem_nie_mit_nachweis`, `adresse_nie_mit_nachweis`):** Elektronisch mit Zustellnachweis zuzustellen ist nur über einen zugelassenen Zustelldienst, den
  elektronischen Rechtsverkehr oder (unmittelbare Ausfolgung) mit Bürgerkarte; über die elektronische Zustelladresse und das Kommunikationssystem der Behörde nie.
* **Zustellung ohne Nachweis (`zustellung_am_bereithaltungstag`, `elektronisch_nie_spaeter_als_physisch`):** Das Dokument gilt mit dem Tag der Bereithaltung oder des Einlangens als zugestellt, nie später als bei der
  physischen Zustellung ohne Zustellnachweis (§ 26 Abs 2: dritter Werktag nach der Übergabe) für dasselbe Datum der Übergabe.
* **Teilnehmerverzeichnis (`adressierbar_gdw`):** Der Empfänger ist elektronisch adressierbar, wenn er angemeldet ist und die Zustellung nicht für den Zeitraum ausgeschlossen hat.
* **Aktualisierungspflicht (`gefahr_beim_teilnehmer_gdw`, `behoerde_kannte_aenderung`):** Die Gefahr, dass die Behörde die Änderung nicht erkennt, trägt der Teilnehmer, wenn er die Pflicht verletzt hat und die Behörde die
  Änderung nicht kannte.
* **Unmittelbare Ausfolgung (`ausfolgung_ohne_nachweis_nein`, `ausfolgung_offen`, `ausfolgung_ja`):** Ist die Identität nicht nachgewiesen, ist die Ausfolgung nicht zulässig, auch wenn der zeitliche Zusammenhang offen ist
  (feststehend schlägt offen); mit Nachweis hängt sie am zeitlichen Zusammenhang (unbestimmter Begriff, Eingabe als Wertung).

**Annahmen:** (1) `Weg.ausfolgungMitBuergerkarte` ist der Fall des § 37a zweiter Satz (Zustellnachweis, Identität mit Bürgerkarte); `Weg.ausfolgungOhneNachweis` die Ausfolgung ohne Zustellnachweis. (2) Elektronische
Zustellung ohne Zustellnachweis über ein Zustellsystem nach § 36 und über eine elektronische Zustelladresse nach § 37 Abs 1 sind im Modell gleich geregelt (`zustellungElektronisch`); die Unterschiede (Abholung über das
Anzeigemodul, Verständigung) sind nicht modelliert. (3) Der Teilnehmerverzeichnis-Abfrage (`adressierbar`) liegen nur die zwei Voraussetzungen des § 34 Abs 1 Satz 1 zugrunde; die übermittelten Daten (Satz 2) und die
Zulässigkeit der Abfrage (Abs 2) nicht.

## Nicht modelliert

* § 28: Das Verhältnis zu Verfahrensvorschriften, die anderes bestimmen (Abs 1), zur GOG-Zustellung, zur BAO und zum BDG 1979 (Abs 2), und die Auswahl des Zustellsystems durch den Absender (Abs 3 letzter Satz).
* § 28b: Die Anmeldung selbst (Authentifizierung, Bürgerkarte, Datenarten), die Übernahme von Daten aus anderen Systemen (Abs 3 bis 5), die Löschung nach Tod oder Ende einer juristischen Person und die Rückgängigmachung der
  Abmeldung binnen zwei Wochen (Abs 6 Satz 3) als Verfahren; modelliert ist nur, ab wann die Abmeldung wirkt. Auch der Inhalt der Einwilligung (Abs 1 Satz 2).
* § 34: Die Daten, die bei der Abfrage übermittelt werden (Satz 2 und 3), die Zulässigkeit von Abfragen (Abs 2), die Zustellung an verpflichtete Teilnehmer des elektronischen Rechtsverkehrs (Abs 3), die Information über eine
  beabsichtigte elektronische Zustellung (Abs 4) und die Abfrageberechtigung der Portalbetreiber (Abs 5).
* § 36: Die elektronische Verständigung (Inhalt, Zeitpunkt der Versendung, Sammelverständigung), die Abholung über das Anzeigemodul, die Protokollierung und die Löschung nach der Bereithaltung; die Feststellung von Amts wegen
  bei Zweifeln (Abs 4 Satz 2) nur als Eingabe (`bereithaltung` ist `none`, wenn sie nicht festgestellt ist).
* § 37: Die Leistungen des Kommunikationssystems der Behörde und seine Anzeige beim Bundesminister (Abs 1a, 2, 2a, 3), die Zustellung über das Kommunikationssystem einer anderen Behörde (Abs 4) als Verfahren, die
  Barrierefreiheit (Abs 5). Nicht modelliert ist auch, ab wann ein Dokument „eingelangt“ ist (Spam-Ordner: nach VwGH Fr 2023/18/0014 wirksamer Zugang).
* § 37a: Was „versandbereit“ ist, wie der Nachweis von Identität und Authentizität erbracht wird, und die Verbindung zum Antrag; der Zeitpunkt der Zustellung bei Ausfolgung (der Tag der Ausfolgung wäre eine Anwendung,
  nicht belegt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 28b, 34, 36, 37, 37a ZustG (elektronische Zustellung, Abmeldung, Bereithaltungsfrist), § 26 Abs 2, § 35 Abs 7, VwGH Ro 2023/02/0017, Ra 2020/22/0102, Ra 2024/02/0006 | `mit_nachweis_gdw`, `adressierbar_gdw`, `abmeldung_lesarten_ein_tag`, `bereithaltung_lesarten_ein_tag`, `zustellung_am_bereithaltungstag`

namespace AustrianLawLean.ZustG.ElektronischeZustellung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ZustG.Zustellung
open AustrianLawLean.ZustG.Grundsaetze

/-! ## Zustellwege und Zustellnachweis (§ 28 Abs 3 und 4, § 37a) -/

/-- Die Wege der elektronischen Zustellung nach § 28 Abs 3 ZustG und § 37a. -/
inductive Weg where
  /-- Zugelassener Zustelldienst (Abs 3 Z 1, § 30). -/
  | zugelassenerZustelldienst
  /-- Kommunikationssystem der Behörde (Abs 3 Z 2, § 37). -/
  | kommunikationssystemBehoerde
  /-- Elektronischer Rechtsverkehr nach den §§ 89a ff GOG (Abs 3 Z 3). -/
  | rechtsverkehrGOG
  /-- Elektronische Zustelladresse nach § 37 Abs 1 mit § 2 Z 5 (Abs 3 Satz 1). -/
  | elektronischeZustelladresse
  /-- Unmittelbare elektronische Ausfolgung mit Zustellnachweis, Identität mit Bürgerkarte nachgewiesen
      (§ 37a zweiter Satz). -/
  | ausfolgungMitBuergerkarte
  /-- Unmittelbare elektronische Ausfolgung ohne Zustellnachweis (§ 37a erster Satz). -/
  | ausfolgungOhneNachweis
  deriving DecidableEq, Repr

/-- § 28 Abs 4 ZustG: Elektronische Zustellungen mit Zustellnachweis sind ausschließlich durch Zustellsysteme nach
    Abs 3 Z 1 und 3 (zugelassener Zustelldienst, elektronischer Rechtsverkehr) sowie im Fall des § 37a zweiter Satz
    zulässig. -/
def Weg.mitZustellnachweisZulaessig : Weg → Bool
  | .zugelassenerZustelldienst => true
  | .rechtsverkehrGOG => true
  | .ausfolgungMitBuergerkarte => true
  | .kommunikationssystemBehoerde => false
  | .elektronischeZustelladresse => false
  | .ausfolgungOhneNachweis => false

/-- Befund (§ 28 Abs 4): Mit Zustellnachweis nur über die genannten Wege. -/
theorem mit_nachweis_gdw (w : Weg) :
    w.mitZustellnachweisZulaessig = true ↔
      (w = .zugelassenerZustelldienst ∨ w = .rechtsverkehrGOG ∨ w = .ausfolgungMitBuergerkarte) := by
  cases w <;> simp [Weg.mitZustellnachweisZulaessig]

/-- Befund (§ 28 Abs 4 gegen § 37 Abs 1): Das Kommunikationssystem der Behörde (Abs 3 Z 2) ist kein Weg für die
    Zustellung mit Zustellnachweis. -/
theorem kommunikationssystem_nie_mit_nachweis : Weg.kommunikationssystemBehoerde.mitZustellnachweisZulaessig = false :=
  rfl

/-- Befund (§ 28 Abs 4 gegen § 37 Abs 1): An einer elektronischen Zustelladresse ist keine Zustellung mit
    Zustellnachweis möglich. -/
theorem adresse_nie_mit_nachweis : Weg.elektronischeZustelladresse.mitZustellnachweisZulaessig = false := rfl

/-! ## Das Teilnehmerverzeichnis (§ 34 Abs 1, § 28b Abs 2) -/

/-- § 34 Abs 1 Satz 1 ZustG: Ob der Empfänger elektronisch adressierbar ist, ergibt die Abfrage des
    Teilnehmerverzeichnisses: Er muss angemeldet sein und darf die Zustellung für den Zeitraum nicht nach § 28b
    Abs 2 zweiter Satz ausgeschlossen haben. -/
def adressierbar (angemeldet zeitraumAusgeschlossen : Bool) : Bool := angemeldet && !zeitraumAusgeschlossen

/-- Befund (§ 34 Abs 1): Adressierbar ist genau, wer angemeldet ist und nicht für den Zeitraum ausgeschlossen hat. -/
theorem adressierbar_gdw (a z : Bool) : adressierbar a z = true ↔ (a = true ∧ z = false) := by
  cases a <;> cases z <;> simp [adressierbar]

/-- Rechtsprechung (VwGH Ro 2023/02/0017 J04, Ra 2024/02/0006 L01) zu § 28b Abs 2 Satz 1: Hat der Teilnehmer die
    Pflicht, Änderungen der elektronischen Adresse unverzüglich bekanntzugeben, verletzt, trägt er die Gefahr, dass
    die Behörde die Änderung nicht erkennt, und die Zustellung an die bisherige Adresse kann wirksam sein; das gilt
    nicht, wenn der Behörde die Änderung bekannt war (dann kommt der unterlassenen Mitteilung keine Bedeutung zu). -/
def gefahrBeimTeilnehmer (pflichtVerletzt behoerdeKannteAenderung : Bool) : Bool :=
  pflichtVerletzt && !behoerdeKannteAenderung

/-- Befund (Rechtsprechung): Die Gefahr trägt der Teilnehmer genau dann, wenn er die Pflicht verletzt hat und die
    Behörde die Änderung nicht kannte. -/
theorem gefahr_beim_teilnehmer_gdw (p b : Bool) : gefahrBeimTeilnehmer p b = true ↔ (p = true ∧ b = false) := by
  cases p <;> cases b <;> simp [gefahrBeimTeilnehmer]

/-- Befund (Rechtsprechung, VwGH Ro 2023/02/0017 J04): Kannte die Behörde die Änderung, trifft den Teilnehmer
    aus der Pflichtverletzung keine Gefahr. -/
theorem behoerde_kannte_aenderung (p : Bool) : gefahrBeimTeilnehmer p true = false := by
  simp [gefahrBeimTeilnehmer]

/-- Rechtsprechung (VwGH Ra 2024/02/0006 L03) zu § 35 Abs 7 Z 1: Die Schutzbestimmung (Zustellung als nicht bewirkt,
    wenn der Empfänger von der elektronischen Verständigung keine Kenntnis hatte) gilt nicht für selbst verschuldete
    Unkenntnis aus der Verletzung der Aktualisierungspflicht nach § 28b Abs 2. Der Wortlaut des § 35 Abs 7 Z 1 enthält
    diese Ausnahme nicht (siehe Spannungen). -/
def schutzBeiUnkenntnis (keineKenntnis verletzungAktualisierungspflicht : Bool) : Bool :=
  keineKenntnis && !verletzungAktualisierungspflicht

/-- Befund (§ 35 Abs 7 Z 1): Wer ohne Verschulden keine Kenntnis hatte, dem nützt der Schutz. -/
theorem schutz_bei_unkenntnis : schutzBeiUnkenntnis true false = true := rfl

/-- Befund (Rechtsprechung): Der Schutz entfällt bei Unkenntnis aus der Verletzung der Aktualisierungspflicht; ohne
    Unkenntnis gibt es nichts zu schützen. -/
theorem selbstverschuldet_kein_schutz :
    schutzBeiUnkenntnis true true = false ∧ schutzBeiUnkenntnis false false = false ∧
    schutzBeiUnkenntnis false true = false := by
  decide

/-! ## Wirksamkeit der Abmeldung (§ 28b Abs 6): zwei Lesarten -/

/-- Die Lesarten zu „wird zwei Wochen nach dem Einlangen beim Teilnehmerverzeichnis wirksam“ (siehe Spannungen). -/
inductive Wirksamkeit where
  /-- Mit Beginn des Tages gleicher Benennung nach zwei Wochen (14 Tage nach dem Einlangen). -/
  | amTagGleicherBenennung
  /-- Erst mit Ablauf dieses Tages (am 15. Tag nach dem Einlangen). -/
  | amTagDanach
  deriving DecidableEq, Repr

/-- § 28b Abs 6 ZustG: Der erste Tag, an dem die Abmeldung wirksam ist, wenn sie am Tag `einlangen` beim
    Teilnehmerverzeichnis eingelangt ist, je nach Lesart. -/
def abmeldungWirksamAb (w : Wirksamkeit) (einlangen : Tag) : Tag :=
  match w with
  | .amTagGleicherBenennung => einlangen + 14
  | .amTagDanach => einlangen + 15

/-- Ob die Abmeldung am Tag `t` wirksam ist. -/
def abmeldungWirksam (w : Wirksamkeit) (einlangen t : Tag) : Bool := decide (abmeldungWirksamAb w einlangen ≤ t)

/-- Befund (Lesarten): Die Lesarten unterscheiden sich um genau einen Tag. -/
theorem abmeldung_lesarten_ein_tag (e : Tag) :
    abmeldungWirksamAb .amTagDanach e = abmeldungWirksamAb .amTagGleicherBenennung e + 1 := rfl

/-- Beispiel (Grenzen beidseitig): Die Abmeldung langt am Montag 7. Dezember 2026 ein. Lesart 14 Tage: am 20. Dezember
    noch nicht, am 21. Dezember (Montag) wirksam; Lesart 15 Tage: am 21. Dezember noch nicht, am 22. Dezember
    wirksam. Die Rückgängigmachung ist eine Frage des Verfahrens (nicht modelliert). -/
theorem abmeldung_grenzen :
    abmeldungWirksam .amTagGleicherBenennung (tagNr 2026 12 7) (tagNr 2026 12 20) = false ∧
    abmeldungWirksam .amTagGleicherBenennung (tagNr 2026 12 7) (tagNr 2026 12 21) = true ∧
    abmeldungWirksam .amTagDanach (tagNr 2026 12 7) (tagNr 2026 12 21) = false ∧
    abmeldungWirksam .amTagDanach (tagNr 2026 12 7) (tagNr 2026 12 22) = true := by
  decide

/-! ## Zustellung ohne Zustellnachweis (§ 36 Abs 3 und 4, § 37 Abs 1) -/

/-- § 36 Abs 4 Satz 1 und § 37 Abs 1 Satz 2 ZustG: Das Dokument gilt mit dem Zeitpunkt der erstmaligen
    Bereithaltung zur Abholung bzw. des Einlangens (hier: dem Tag) als zugestellt. `none` heißt: Tatsache und Zeitpunkt
    sind nicht festgestellt (die Behörde hat sie von Amts wegen festzustellen); dann ist nicht zugestellt. -/
def zustellungElektronisch (bereithaltungOderEinlangen : Option Tag) : Zustellung :=
  match bereithaltungOderEinlangen with
  | some t => .zugestellt t
  | none => .nichtZugestellt

/-- Befund (§ 36 Abs 4, § 37 Abs 1): Die Zustellung wirkt am Tag der Bereithaltung (oder des Einlangens), unabhängig
    von der Abholung. -/
theorem zustellung_am_bereithaltungstag (t : Tag) : zustellungElektronisch (some t) = .zugestellt t := rfl

/-- Befund (§ 36 Abs 4 gegen § 26 Abs 2): Wird ein Dokument am Tag `u` elektronisch bereitgehalten (oder an die
    Adresse gesandt) und am selben Tag `u` physisch der Post übergeben, gilt es elektronisch nie später als
    physisch ohne Zustellnachweis. -/
theorem elektronisch_nie_spaeter_als_physisch (w : Tag → Bool) (u : Tag) (r : Rueckkehr) (t : Tag)
    (h : zustellungOhneNachweis w u r = .zugestellt t) :
    zustellungElektronisch (some u) = .zugestellt u ∧ u ≤ t :=
  ⟨rfl, ohne_nachweis_nie_vor_uebergabe w u r t h⟩

/-- Beispiel (Rechtsprechung, VwGH Ra 2020/22/0102 L04 und Fr 2023/18/0014): Das Dokument langt am Montag 7. Dezember
    2026 elektronisch ein und gilt an diesem Tag als zugestellt. Hatte die Zustellung einen Mangel (nicht
    zulässig, aber durch Zugriff geheilt), zählt der Tag des Zugriffs, hier Freitag 11. Dezember 2026, und nicht der
    Tag des Einlangens. Ohne festgestellten Zugriff und mit Mangel gibt es keine Heilung. -/
theorem einlangen_gegen_zugriff_beispiel :
    zustellungElektronisch (some (tagNr 2026 12 7)) = .zugestellt (tagNr 2026 12 7) ∧
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .originalFestgestellt (tagNr 2026 12 11),
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .zugestellt (tagNr 2026 12 11) ∧
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .nichtFestgestellt,
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .nichtZugestellt ∧
    zustellungElektronisch none = .nichtZugestellt := by
  decide

/-- Die Lesarten zur Dauer der Bereithaltung („zehn Wochen“, § 36 Abs 3; siehe Spannungen). -/
inductive Zaehlung where
  /-- Der Tag der erstmaligen Bereithaltung zählt mit: Der letzte Tag der Bereithaltung ist Beginn plus 69. -/
  | beginntagZaehltMit
  /-- Der Tag der erstmaligen Bereithaltung zählt nicht mit: Der letzte Tag ist Beginn plus 70 (Tag gleicher Benennung
      nach zehn Wochen). -/
  | beginntagZaehltNicht
  deriving DecidableEq, Repr

/-- § 36 Abs 3 ZustG: Der letzte Tag, an dem das Dokument abgeholt werden können muss (danach darf es gelöscht werden),
    wenn es am Tag `beginn` erstmals bereitgehalten wird, je nach Lesart. -/
def bereithaltungEnde (z : Zaehlung) (beginn : Tag) : Tag :=
  match z with
  | .beginntagZaehltMit => beginn + 69
  | .beginntagZaehltNicht => beginn + 70

/-- Befund (Lesarten): Die Lesarten unterscheiden sich um genau einen Tag, und beide liegen mindestens zehn Wochen
    (70 Tage minus den Beginntag) nach dem Beginn. -/
theorem bereithaltung_lesarten_ein_tag (b : Tag) :
    bereithaltungEnde .beginntagZaehltNicht b = bereithaltungEnde .beginntagZaehltMit b + 1 ∧
    b + 69 ≤ bereithaltungEnde .beginntagZaehltMit b := by
  simp [bereithaltungEnde]

/-- Beispiel (Grenzen): Erstmals bereitgehalten am Montag 7. Dezember 2026: Der letzte Tag der Bereithaltung ist in
    der ersten Lesart Sonntag 14. Februar 2027 (Beginn plus 69), in der zweiten Montag 15. Februar 2027. -/
theorem bereithaltung_grenzen :
    bereithaltungEnde .beginntagZaehltMit (tagNr 2026 12 7) = tagNr 2027 2 14 ∧
    bereithaltungEnde .beginntagZaehltNicht (tagNr 2026 12 7) = tagNr 2027 2 15 := by
  decide

/-! ## Unmittelbare elektronische Ausfolgung (§ 37a) -/

/-- § 37a Satz 1 ZustG: Versandbereite Dokumente können unmittelbar elektronisch ausgefolgt werden, wenn der
    Empfänger bei der Antragstellung seine Identität und die Authentizität der Kommunikation nachgewiesen hat und die
    Ausfolgung in so engem zeitlichen Zusammenhang mit der Antragstellung steht, dass sie vom Nachweis umfasst ist
    (unbestimmter Begriff: Wertung des Falles). -/
def ausfolgungZulaessig (nachweisErbracht : Bool) (engerZusammenhang : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool nachweisErbracht) engerZusammenhang

/-- § 37a Satz 2 ZustG: Mit Zustellnachweis sind Identität und Authentizität mit der Bürgerkarte nachzuweisen. -/
def ausfolgungMitNachweisZulaessig (nachweisErbracht buergerkarte : Bool) (engerZusammenhang : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool buergerkarte) (ausfolgungZulaessig nachweisErbracht engerZusammenhang)

/-- Befund (feststehend schlägt offen): Fehlt der Nachweis, ist die Ausfolgung nicht zulässig, auch wenn der
    zeitliche Zusammenhang offen ist. -/
theorem ausfolgung_ohne_nachweis_nein (z : Wertung) : ausfolgungZulaessig false z = .nein := by
  cases z <;> rfl

/-- Befund: Mit Nachweis und offenem zeitlichem Zusammenhang bleibt die Zulässigkeit offen. -/
theorem ausfolgung_offen : ausfolgungZulaessig true .offen = .offen := rfl

/-- Befund: Mit Nachweis und engem zeitlichem Zusammenhang ist die Ausfolgung zulässig; mit Zustellnachweis nur mit
    Bürgerkarte (ohne sie nicht, auch bei engem Zusammenhang). -/
theorem ausfolgung_ja :
    ausfolgungZulaessig true .ja = .ja ∧ ausfolgungMitNachweisZulaessig true true .ja = .ja ∧
    ausfolgungMitNachweisZulaessig true false .ja = .nein ∧ ausfolgungZulaessig true .nein = .nein := by
  decide

end AustrianLawLean.ZustG.ElektronischeZustellung
