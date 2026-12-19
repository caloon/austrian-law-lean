import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Bevollmaechtigte34

/-!
# Europäisches Bagatellverfahren (§ 548 ZPO)

Das Modul erfasst die ergänzenden innerstaatlichen Regeln zum Europäischen Verfahren für geringfügige Forderungen nach der Verordnung (EG) Nr. 861/2007: den Vorrang der Verordnung (Abs 1), den Ausschluss der Fristenhemmung nach § 222 (Abs 2), die Widerklage (Abs 3), das Versäumungsurteil von Amts wegen samt Widerspruch (Abs 4) und die Überprüfung nach Art. 18 der Verordnung (Abs 5). Die Verordnung selbst ist nicht modelliert; ihre Voraussetzungen kommen als Eingaben. Bausteine: `folgeWenn` (`Revisionszulaessigkeit502`) und `Ausgang` (`Prozessfaehigkeit`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 548 (`NOR40124576`).

Zitate:
* **§ 548 ZPO:**
  * § 548 Abs 1: „Soweit die Verordnung (EG) Nr. 861/2007 zur Einführung eines europäischen Verfahrens für geringfügige Forderungen, ABl. Nr. L 199 vom 31.7.2007 S. 1, nicht anderes anordnet, sind die für den jeweiligen Verfahrensgegenstand geltenden Verfahrensvorschriften anzuwenden.“
  * § 548 Abs 2: „Auf das Verfahren nach der Verordnung finden die Bestimmungen über die Hemmung von Fristen und die Erstreckung von Tagsatzungen nach § 222 ZPO keine Anwendung.“
  * § 548 Abs 3 Satz 1: „Fällt die Widerklage nach Art. 5 Abs. 6 der Verordnung nicht in deren Anwendungsbereich, dann ist sie – außer im Fall des Art. 5 Abs. 7 der Verordnung – zurückzuweisen.“
  * § 548 Abs 3 Satz 2: „Im Fall der Widerklage nach Art. 5 Abs. 7 der Verordnung sind die Verfahren fortzuführen.“
  * § 548 Abs 4 Satz 1: „Bei Vorliegen der Voraussetzungen nach Art. 7 Abs. 3 der Verordnung hat das Gericht von Amts wegen ein Versäumungsurteil nach § 396 zu fällen.“
  * § 548 Abs 4 Satz 2: „Ein Widerspruch nach § 397a ist zulässig.“
  * § 548 Abs 5 Satz 1: „Das für das Europäische Bagatellverfahren zuständige Gericht erster Instanz ist auch für die Überprüfung nach Art. 18 der Verordnung zuständig; hiefür gelten die §§ 149 und 153 entsprechend.“
  * § 548 Abs 5 Satz 2: „Erklärt das Gericht das Urteil nach Art. 18 der Verordnung für nichtig, so tritt der Rechtsstreit in die Lage zurück, in der er sich vor dem zur Nichtigerklärung führenden Verfahrensschritt befunden hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 548 (4 Treffer). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Gelesen und gestrichen, weil ohne Bezug zur Vorschrift: RI0000038 (betrifft § 548 Z 2 ZPO in einer früheren Fassung (Eigenbestätigung beim Zahlungsauftrag im Mandatsverfahren), kein Bezug zum heutigen § 548); RS0043740 (betrifft § 516 ZPO und die Geschäftsordnung der Gerichte (§ 548 Abs 3 Geo), kein Bezug zu § 548 ZPO). Rechtssätze im Wortlaut:
* § 548, Landesgericht **RFE0100012** (`ECLI:AT:LG00929:2012:RFE0100012`, 2R131/12y; 2012-06-14): »Mangels Zuständigkeitsvorschriften in der EuBagatellVO richtet sich die internationale Zuständigkeit nach der EuGVVO. Die bloße Mitteilung des unvertretenen Beklagten, nach Klagseinbringung (Teil&#30;)Zahlung geleistet zu haben, ist noch keine Einlassung auf das Verfahren iSd Art 24 EuGVVO.« Einordnung: Mangels Zuständigkeitsvorschriften in der Verordnung richtet sich die internationale Zuständigkeit nach der EuGVVO; die bloße Mitteilung des unvertretenen Beklagten, Zahlung geleistet zu haben, ist keine Einlassung nach Art 24 EuGVVO; Zuständigkeitsrecht der Verordnung, nicht modelliert.
* § 548, Landesgericht **RSP0000082** (`ECLI:AT:LG00199:2010:RSP0000082`, 21R373/09z; 2010-01-07): »Zum Gang des Verfahrens nach der EuBagatellVO; Zuständigkeit für Klagen nach der EuBagatellVO. Für die Heilung einer (internationalen) Unzuständigkeit wäre Streiteinlassung nach Art 24 EuGVVO erforderlich, die amtswegige Wahrnehmung der (internationalen) Unzuständigkeit a limine ist - abgesehen von der Wahrnehmung ausschließlicher Zuständigkeiten (Art. 22 EuGVVO) - unzulässig. Der Erfüllungsort für Kauf- und Dienstleistungsverträge wird durch Art. 5 Z. 1 EuGVVO nun autonom anhand tatsächlicher Kriterien bestimmt, auf Art. 57 UN-KR ist nicht mehr abzustellen.« Einordnung: Zum Gang des Verfahrens und zur Zuständigkeit nach der Verordnung: Heilung der internationalen Unzuständigkeit nur durch Einlassung nach Art 24 EuGVVO, amtswegige Wahrnehmung a limine nur bei ausschließlicher Zuständigkeit; Zuständigkeitsrecht der EuGVVO, nicht modelliert (Entscheidung des Landesgerichts).

## Spannungen

Zwischen dem Wortlaut des § 548 und der ausgewerteten Rechtsprechung (zwei Entscheidungen von Landesgerichten zur internationalen Zuständigkeit nach der EuGVVO) wurde keine Spannung festgestellt; die Zuständigkeitsfragen liegen außerhalb des Modells.

## Befunde

Das Modul `EuBagatellverfahren548` bildet § 548 in Definitionen und einem Satz ab; der Satz ist ohne `sorry` bewiesen.

* **Alle Absätze (`bagatell548_beispiele`):** Der Vorrang der Verordnung ist `besteht` oder `ausgeschlossen`, je nachdem, ob die Verordnung etwas anderes anordnet; die Hemmung nach § 222 ist im Verfahren nach der Verordnung `ausgeschlossen`; die Widerklage außerhalb des Anwendungsbereichs wird nur zurückgewiesen, wenn nicht der Fall des Art. 5 Abs. 7 vorliegt; das Versäumungsurteil von Amts wegen und der Widerspruch folgen den Voraussetzungen der Verordnung; die Überprüfung nach Art. 18 ist dem Gericht des Bagatellverfahrens vorbehalten.


**Annahmen:**

* Kodierung: Pflicht erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). „Soweit … nicht anderes anordnet“ (Abs 1) wird als hinreichende Bedingung für die Geltung der innerstaatlichen Vorschriften gelesen.
* Die Voraussetzungen der Verordnung (Art. 5 Abs. 6 und 7, Art. 7 Abs. 3, Art. 18) sind Eingaben ohne Voreinstellung; das Modell prüft sie nicht am Verordnungstext.
* Der Verweis auf §§ 149 und 153 (Abs 5 Satz 1) und auf § 396 und § 397a (Abs 4) ist nicht gerechnet; die Verweisziele stehen in anderen Modulen.


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 15 Mutanten, 14 gültig, 14 getötet, 0 überlebt, 1 ungültig. Der Satz `bagatell548_beispiele` bricht Mutanten. Definitionen ohne gültigen Werkzeug-Mutanten (`innerstaatlicheVorschriften548`, `versaeumungsurteilVonAmtswegen548`): 8 Handmutanten, alle gültig und getötet.

## Nicht modelliert

Nicht abgebildet sind die Zuständigkeitsregeln der EuGVVO, die die Verordnung nicht regelt (RFE0100012, RSP0000082), und der Inhalt der Verordnung (EG) Nr. 861/2007 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 548 ZPO | `bagatell548_beispiele`

namespace AustrianLawLean.ZPO.EuBagatellverfahren548

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn)

/-! ## Das Europäische Bagatellverfahren (§ 548) -/

/-- **§ 548 Abs 1:** Soweit die Verordnung (EG) Nr. 861/2007 nicht anderes anordnet, sind die für den jeweiligen Verfahrensgegenstand geltenden Verfahrensvorschriften anzuwenden: `besteht` (die innerstaatlichen Vorschriften gelten), wenn die Verordnung nichts anderes anordnet (`nein`); `ausgeschlossen`, wenn sie es anordnet (`ja`); `offen` bei `offen`.
    * @key p548/abs1 -/
def innerstaatlicheVorschriften548 (verordnungOrdnetAnderesAn : Wertung) : Ausgang :=
  match verordnungOrdnetAnderesAn with
  | .nein => .besteht
  | .ja => .ausgeschlossen
  | .offen => .offen

/-- **§ 548 Abs 2:** Auf das Verfahren nach der Verordnung finden die Bestimmungen über die Hemmung von Fristen und die Erstreckung von Tagsatzungen nach § 222 keine Anwendung: `ausgeschlossen` ist die Anwendung, wenn das Verfahren nach der Verordnung geführt wird; sonst ‚nicht geregelt‘.
    * @key p548/abs2 -/
def hemmungNachParagraph222548 (verfahrenNachDerVerordnung : Bool) : Ausgang :=
  if verfahrenNachDerVerordnung then .ausgeschlossen else .nichtGeregelt

/-- **§ 548 Abs 3 Satz 1:** Fällt die Widerklage nach Art. 5 Abs. 6 der Verordnung nicht in deren Anwendungsbereich, ist sie, außer im Fall des Art. 5 Abs. 7, zurückzuweisen: `besteht` (Zurückweisung), wenn die Widerklage nicht in den Anwendungsbereich fällt und nicht Art. 5 Abs. 7 vorliegt; sonst ‚nicht geregelt‘.
    * @key p548/abs3/satz1 -/
def zurueckweisungDerWiderklage548 (widerklageImAnwendungsbereich fallArt5Abs7 : Bool) : Ausgang :=
  if !widerklageImAnwendungsbereich && !fallArt5Abs7 then .besteht else .nichtGeregelt

/-- **§ 548 Abs 3 Satz 2:** Im Fall der Widerklage nach Art. 5 Abs. 7 der Verordnung sind die Verfahren fortzuführen: `besteht` in diesem Fall; sonst ‚nicht geregelt‘. In diesem Fall ist die Zurückweisung nach Satz 1 ausgeschlossen (die Ausnahme „außer im Fall des Art. 5 Abs. 7“).
    * @key p548/abs3/satz2 -/
def fortfuehrungDerVerfahren548 (fallArt5Abs7 : Bool) : Ausgang :=
  if fallArt5Abs7 then .besteht else .nichtGeregelt

/-- **§ 548 Abs 4 Satz 1:** Bei Vorliegen der Voraussetzungen nach Art. 7 Abs. 3 der Verordnung hat das Gericht von Amts wegen ein Versäumungsurteil nach § 396 zu fällen: `besteht` bei `ja`, ‚nicht geregelt‘ bei `nein`, `offen` bei `offen`.
    * @key p548/abs4/satz1 -/
def versaeumungsurteilVonAmtswegen548 (voraussetzungenNachArt7Abs3 : Wertung) : Ausgang :=
  folgeWenn voraussetzungenNachArt7Abs3

/-- **§ 548 Abs 4 Satz 2:** Ein Widerspruch nach § 397a ist zulässig: `besteht` gegen ein Versäumungsurteil nach Abs 4 Satz 1; sonst ‚nicht geregelt‘.
    * @key p548/abs4/satz2 -/
def widerspruchNach397a548 (versaeumungsurteilNachAbs4Satz1 : Bool) : Ausgang :=
  if versaeumungsurteilNachAbs4Satz1 then .besteht else .nichtGeregelt

/-- **§ 548 Abs 5 Satz 1:** Das für das Europäische Bagatellverfahren zuständige Gericht erster Instanz ist auch für die Überprüfung nach Art. 18 der Verordnung zuständig (für diese Überprüfung gelten die §§ 149 und 153 entsprechend): `besteht` für dieses Gericht, `ausgeschlossen` für jedes andere Gericht.
    * @key p548/abs5/satz1 -/
def zustaendigFuerUeberpruefung548 (gerichtIstDasDesBagatellverfahrens : Bool) : Ausgang :=
  if gerichtIstDasDesBagatellverfahrens then .besteht else .ausgeschlossen

/-- **§ 548 Abs 5 Satz 2:** Erklärt das Gericht das Urteil nach Art. 18 der Verordnung für nichtig, tritt der Rechtsstreit in die Lage zurück, in der er sich vor dem zur Nichtigerklärung führenden Verfahrensschritt befunden hat: `besteht` (Rückversetzung), wenn das Urteil für nichtig erklärt ist; sonst ‚nicht geregelt‘.
    * @key p548/abs5/satz2 -/
def rueckversetzungBeiNichtigerklaerung548 (urteilNachArt18NichtigErklaert : Bool) : Ausgang :=
  if urteilNachArt18NichtigErklaert then .besteht else .nichtGeregelt

theorem bagatell548_beispiele :
    innerstaatlicheVorschriften548 .nein = .besteht ∧ innerstaatlicheVorschriften548 .ja = .ausgeschlossen ∧
    innerstaatlicheVorschriften548 .offen = .offen ∧
    hemmungNachParagraph222548 true = .ausgeschlossen ∧ hemmungNachParagraph222548 false = .nichtGeregelt ∧
    zurueckweisungDerWiderklage548 false false = .besteht ∧ zurueckweisungDerWiderklage548 false true = .nichtGeregelt ∧
    zurueckweisungDerWiderklage548 true false = .nichtGeregelt ∧
    fortfuehrungDerVerfahren548 true = .besteht ∧ fortfuehrungDerVerfahren548 false = .nichtGeregelt ∧
    versaeumungsurteilVonAmtswegen548 .ja = .besteht ∧ versaeumungsurteilVonAmtswegen548 .nein = .nichtGeregelt ∧
    versaeumungsurteilVonAmtswegen548 .offen = .offen ∧
    widerspruchNach397a548 true = .besteht ∧ widerspruchNach397a548 false = .nichtGeregelt ∧
    zustaendigFuerUeberpruefung548 true = .besteht ∧ zustaendigFuerUeberpruefung548 false = .ausgeschlossen ∧
    rueckversetzungBeiNichtigerklaerung548 true = .besteht ∧ rueckversetzungBeiNichtigerklaerung548 false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.EuBagatellverfahren548