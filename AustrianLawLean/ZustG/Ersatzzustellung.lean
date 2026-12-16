import AustrianLawLean.ZustG.Grundsaetze

/-!
# Zustellung an Anstaltsinsassen und Soldaten, Ersatzzustellung (§§ 14, 15, 16 ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`): § 14 (`NOR40096029`) und § 16 (`NOR40096030`) in der Fassung BGBl. I Nr. 5/2008
(seit 1. 1. 2008), § 15 (`NOR12066873`) in der Fassung BGBl. I Nr. 158/1998 (seit 1. 1. 1998); dazu § 13 (`NOR40096028`) und § 21 (`NOR40096035`).

Zitate:
* **§ 14 ZustG:** „Untersteht der Empfänger einer Anstaltsordnung und dürfen ihm auf Grund gesetzlicher Bestimmungen Dokumente nur durch den Leiter der Anstalt oder durch eine von diesem bestimmte Person oder durch den
  Untersuchungsrichter ausgehändigt werden, so ist das Dokument dem Leiter der Anstalt oder der von ihm bestimmten Person vom Zusteller zur Vornahme der Zustellung zu übergeben.“
* **§ 15 Abs 1 ZustG:** „Zustellungen an Soldaten, die Präsenz- oder Ausbildungsdienst leisten, sind durch das unmittelbar vorgesetzte Kommando vorzunehmen.“
* **§ 15 Abs 2 ZustG:** „Bei sonstigen Zustellungen in Kasernen oder auf anderen militärisch genutzten Liegenschaften ist das für deren Verwaltung zuständige Kommando vorher davon in Kenntnis zu setzen. Auf Verlangen des
  Kommandos ist ein von ihm zu bestimmender Soldat oder Bediensteter der Heeresverwaltung dem Zusteller beizugeben.“
* **§ 16 Abs 1 ZustG:** „Kann das Dokument nicht dem Empfänger zugestellt werden und ist an der Abgabestelle ein Ersatzempfänger anwesend, so darf an diesen zugestellt werden (Ersatzzustellung), sofern der Zusteller Grund zur
  Annahme hat, daß sich der Empfänger oder ein Vertreter im Sinne des § 13 Abs. 3 regelmäßig an der Abgabestelle aufhält.“
* **§ 16 Abs 2 ZustG:** „Ersatzempfänger kann jede erwachsene Person sein, die an derselben Abgabestelle wie der Empfänger wohnt oder Arbeitnehmer oder Arbeitgeber des Empfängers ist und die – außer wenn sie mit dem Empfänger
  im gemeinsamen Haushalt lebt – zur Annahme bereit ist.“
* **§ 16 Abs 3 ZustG:** „Durch Organe eines Zustelldienstes darf an bestimmte Ersatzempfänger nicht oder nur an bestimmte Ersatzempfänger zugestellt werden, wenn der Empfänger dies schriftlich beim Zustelldienst verlangt hat.“
* **§ 16 Abs 4 ZustG:** „Die Behörde hat Personen wegen ihres Interesses an der Sache oder auf Grund einer schriftlichen Erklärung des Empfängers durch einen Vermerk auf dem Dokument und dem Zustellnachweis von der
  Ersatzzustellung auszuschließen; an sie darf nicht zugestellt werden.“
* **§ 16 Abs 5 ZustG:** „Eine Ersatzzustellung gilt als nicht bewirkt, wenn sich ergibt, daß der Empfänger oder dessen Vertreter im Sinne des § 13 Abs. 3 wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom
  Zustellvorgang Kenntnis erlangen konnte, doch wird die Zustellung mit dem der Rückkehr an die Abgabestelle folgenden Tag wirksam.“
* **§ 21 ZustG:** „Dem Empfänger zu eigenen Handen zuzustellende Dokumente dürfen nicht an einen Ersatzempfänger zugestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "ZustG §16" --gericht Vwgh` (160 Treffer, die ersten zehn mit Text gelesen), `ris.py judikatur "ZustG §16 Abs1" --gericht Vwgh` (zehn mit Text gelesen) und die Volltextsuche
`"Grund zur Annahme" Ersatzzustellung Abgabestelle regelmäßig` beim VwGH (kein Treffer). Zu §§ 14 und 15 wurde nicht abgefragt.
* **Regelmäßiger Aufenthalt (VwGH Ra 2023/09/0049, 9. 5. 2023; Stammrechtssatz Ra 2017/02/0085):** »Ein ‚regelmäßiger Aufenthalt‘ liegt dann vor, wenn der Empfänger, von kurzfristigen - auch periodischen - Abwesenheiten
  abgesehen, immer wieder an die Abgabestelle zurückkehrt. Allein aus dem Umstand der Abwesenheit während eines Tages ist noch nicht der Schluss auf das Fehlen eines ‚regelmäßigen Aufenthaltes‘ an der Abgabestelle zu ziehen«
  (ECLI:AT:VWGH:2023:RA2023090049.L02). Ob er vorliegt, beurteile das Verwaltungsgericht »anhand der Umstände des konkreten Einzelfalls« (ebenda L03, Stammrechtssatz Ra 2018/03/0125).
* **Maßstab des Aufenthalts (VwGH Ra 2025/22/0068, 11. 12. 2025):** »Eine Zustellung gemäß § 16 Abs. 1 ZustG ist rechtswidrig, wenn sich der Empfänger nicht mehr regelmäßig an der Abgabestelle aufhält«
  (ECLI:AT:VWGH:2025:RA2025220068.L02; mit Hinweis auf VwGH Ro 2024/09/0003). Siehe Spannungen.
* **Eigenschaft des Ersatzempfängers (VwGH Ra 2023/09/0049, Stammrechtssatz Ra 2018/03/0125):** »Eine Ersatzzustellung ist nur unter den in § 16 Abs. 2 des ZustG normierten Voraussetzungen zulässig […]. In diesem
  Zusammenhang kommt es nicht darauf an, ob (objektiv gesehen fälschlich) die Eigenschaft des Ersatzempfängers auf dem Rückschein angegeben wird, sondern darauf, ob die in § 16 Abs. 2 des ZustG normierten Voraussetzungen
  für den Ersatzempfänger tatsächlich gegeben sind« (ECLI:AT:VWGH:2023:RA2023090049.L04).
* **Annahmebereitschaft ersetzt nichts (ebenda, ECLI:AT:VWGH:2023:RA2023090049.L06):** »Eine allfällige Annahmebereitschaft eines Übernehmers […] vermag die genannten (alternativen) Voraussetzungen des § 16 Abs. 2
  zweiter Halbsatz des ZustG für einen Ersatzempfänger nicht zu ersetzen.« (`annahmebereitschaft_ersetzt_nichts`.)
* **Heilung einer unzulässigen Ersatzzustellung (ebenda, ECLI:AT:VWGH:2023:RA2023090049.L05):** Sollte eine Ersatzzustellung unzulässigerweise erfolgt sein, bedürfe es »ergänzender Erhebungen darüber, ob und
  bejahendenfalls wann und in welcher Form dem Empfänger dieser Bescheid tatsächlich zugekommen ist, um beurteilen zu können, ob allenfalls eine Heilung der Zustellmängel gemäß § 7 des ZustG eingetreten ist«
  (`unzulaessige_ersatzzustellung_heilung_beispiel`).
* **Abwesenheit, § 16 Abs 5 letzter Satz (VwGH Ra 2022/11/0123, 5. 6. 2023; Stammrechtssatz Ra 2017/11/0211):** Der Satz »kann von vornherein nur dann einschlägig sein, wenn im Fall einer Zustellung an einen
  Ersatzempfänger davon auszugehen ist, dass der Empfänger oder dessen Vertreter im Sinne des § 13 Abs. 3 wegen der Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen konnte, weil
  andernfalls die Rechtsmittelfrist eben mit der wirksamen Ersatzzustellung zu laufen beginnt« (ECLI:AT:VWGH:2023:RA2022110123.L01). Das Modell nimmt genau dies als Eingabe (`rueckkehr`).
* **Zustellung an Bevollmächtigte (VwGH Ro 2024/09/0003, 20. 2. 2025; Stammrechtssatz 2009/11/0022):** »Die Zustellung an einen Bevollmächtigten gemäß § 13 Abs. 2 ZustG ist auch dann wirksam, wenn sich der Empfänger nicht
  regelmäßig an der Abgabestelle aufhält und daher eine Ersatzzustellung gemäß § 16 leg. cit. unzulässig wäre« (ECLI:AT:VWGH:2025:RO2024090003.J01). Das ist keine Ersatzzustellung und hier nicht modelliert.

## Spannungen

* **„Grund zur Annahme“ gegen tatsächlichen Aufenthalt (Abs 1).** Nach dem Wortlaut kommt es darauf an, ob der **Zusteller Grund zur Annahme hat**, dass sich der Empfänger regelmäßig an der Abgabestelle aufhält (die
  Sicht des Zustellers im Zeitpunkt der Zustellung). Der VwGH sagt in Ra 2025/22/0068 (L02), die Zustellung sei **rechtswidrig, wenn sich der Empfänger nicht mehr regelmäßig an der Abgabestelle aufhält**, und prüft
  den Aufenthalt als Tatsache des Einzelfalls (Ra 2023/09/0049, L02 und L03). Beide Sätze lassen sich zusammenlesen, wenn der Maßstab des Zustellers ein objektiver ist, nach dem der Aufenthalt tatsächlich bestehen
  muss; sie weichen aber ab, wenn ein Zusteller mit gutem Grund einen Aufenthalt annimmt, der in Wahrheit nicht besteht. Eine Entscheidung, die diesen Fall ausdrücklich entscheidet, wurde nicht gefunden. Das Modell
  führt beide Maßstäbe (`Massstab`) und zeigt, wann sie auseinandergehen (`massstaebe_weichen_ab_gdw`, `massstaebe_beispiel`). Entschieden ist die Frage dadurch nicht.

## Befunde

* **Voraussetzungen (`zulaessig_gdw`):** Die Ersatzzustellung ist im Modell genau dann zulässig, wenn die Zustellungsart sie zulässt (nicht zu eigenen Handen, nicht ohne Nachweis, § 21 und § 26 ZustG), der Aufenthalt nach dem
  gewählten Maßstab gegeben ist, die Person geeignet ist (erwachsen, wohnt dort oder Arbeitnehmer oder Arbeitgeber, im gemeinsamen Haushalt oder annahmebereit) und weder nach Abs 3 noch nach Abs 4 ausgeschlossen ist.
* **Annahmebereitschaft allein genügt nicht (`annahmebereitschaft_ersetzt_nichts`), im gemeinsamen Haushalt ist sie nicht nötig (`haushalt_ohne_annahmebereitschaft`).**
* **Eigene Hände (`eigene_haende_nie`).**
* **Abwesenheit (`rueckkehr_nie_frueher`, `ersatzzustellung_beispiele`):** Die Zustellung wird nie früher als am Tag nach der Rückkehr wirksam und nie vor der Übernahme.
  Dauert die Abwesenheit an, ist die zulässige Ersatzzustellung noch nicht bewirkt (`andauernd_noch_nicht_zugestellt`).
* **Unzulässige Ersatzzustellung und Heilung (`unzulaessige_ersatzzustellung_heilung_beispiel`):** Eine unzulässige Ersatzzustellung bleibt unwirksam, bis das Original dem Empfänger festgestellt zukommt; dann gilt sie an
  diesem Tag als bewirkt (`ZustG.Grundsaetze.mitHeilung`).

**Annahmen:** (1) Die Rolle des Vertreters im Sinn des § 13 Abs 3 (Empfänger keine natürliche Person) ist im Feld `aufenthalt` mitgemeint: es gilt für den Empfänger oder diesen Vertreter. (2) Ein Tag der Abwesenheit
ist ein Kalendertag; der Tag nach der Rückkehr ist der Tag nach dem Rückkehrtag, ohne Verschiebung bei Samstag, Sonntag oder Feiertag (der Wortlaut sagt ‚dem … folgenden Tag‘; anders als bei § 17 Abs 3 Satz 4 fehlt der
Zusatz, an welchem Tag das Dokument behoben werden könnte). (3) Die Zustellungsart ist durch `Zustellung.Art` abgebildet; eine Zustellung durch Hinterlegung nach § 17 ist keine Ersatzzustellung.

## Nicht modelliert

* § 14 und § 15: Wer mit der Zustellung an Anstaltsinsassen und an Soldaten befasst wird (Leiter der Anstalt, unmittelbar vorgesetztes Kommando), ist eine Organisationsregel für den Zustellvorgang, keine Rechenregel; was
  sie für die Wirksamkeit bedeutet (etwa die Zustellung an den Soldaten selbst), wurde nicht abgefragt und ist nicht modelliert. Ebenso, wann ein Dokument bei der Anstaltsordnung „nur durch den Leiter“ ausgehändigt werden
  darf (das richtet sich nach anderen Gesetzen) und die Benachrichtigung des Kommandos nach § 15 Abs 2.
* § 16: Ob der Zusteller „Grund zur Annahme“ hatte und ob sich der Empfänger regelmäßig aufhält, sind Tatsachen- oder Wertungsfragen des Einzelfalls und Eingaben (`zustellerHatteGrund`, `aufenthalt`); wer „Arbeitnehmer
  oder Arbeitgeber“ ist, ebenso. Die schriftliche Verlangung nach Abs 3 und der Vermerk nach Abs 4 sind Tatsachen (Eingaben). Die Beurkundung der Ersatzzustellung auf dem Zustellnachweis (§ 22) ist nicht modelliert.
* Das Verhältnis zur Hinterlegung (§ 17): Nur wenn keine Ersatzzustellung zulässig ist, kommt Hinterlegung in Frage; das ist nicht Teil dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15, 16 ZustG (Ersatzzustellung, Ersatzempfänger), § 13, § 21, VwGH Ra 2025/22/0068 | `zulaessig_gdw`, `eigene_haende_nie`, `massstaebe_weichen_ab_gdw`, `rueckkehr_nie_frueher`, `andauernd_noch_nicht_zugestellt`

namespace AustrianLawLean.ZustG.Ersatzzustellung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZustG.Zustellung
open AustrianLawLean.ZustG.Grundsaetze

/-! ## Der Ersatzempfänger (§ 16 Abs 2) -/

/-- Eine Person, an die als Ersatzempfänger zugestellt werden soll. Alle Felder sind Tatsachen des Falles (keine
    Voreinstellungen). -/
structure Ersatzempfaenger where
  /-- Erwachsene Person (Abs 2). -/
  erwachsen : Bool
  /-- Wohnt an derselben Abgabestelle wie der Empfänger (Abs 2). -/
  wohntAnDerselbenAbgabestelle : Bool
  /-- Arbeitnehmer oder Arbeitgeber des Empfängers (Abs 2). -/
  arbeitnehmerOderArbeitgeber : Bool
  /-- Lebt mit dem Empfänger im gemeinsamen Haushalt (Abs 2: dann ist Annahmebereitschaft nicht nötig). -/
  imGemeinsamenHaushalt : Bool
  /-- Zur Annahme bereit (Abs 2). -/
  annahmebereit : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 2 ZustG: Ersatzempfänger kann jede erwachsene Person sein, die an derselben Abgabestelle wie der
    Empfänger wohnt oder Arbeitnehmer oder Arbeitgeber des Empfängers ist und die, außer wenn sie mit dem Empfänger
    im gemeinsamen Haushalt lebt, zur Annahme bereit ist. -/
def Ersatzempfaenger.geeignet (p : Ersatzempfaenger) : Bool :=
  p.erwachsen && (p.wohntAnDerselbenAbgabestelle || p.arbeitnehmerOderArbeitgeber) &&
    (p.imGemeinsamenHaushalt || p.annahmebereit)

/-- Befund (Rechtsprechung, VwGH Ra 2023/09/0049 L06): Eine Annahmebereitschaft ersetzt nicht die Voraussetzung, an
    derselben Abgabestelle zu wohnen oder Arbeitnehmer oder Arbeitgeber zu sein. -/
theorem annahmebereitschaft_ersetzt_nichts (p : Ersatzempfaenger)
    (h1 : p.wohntAnDerselbenAbgabestelle = false) (h2 : p.arbeitnehmerOderArbeitgeber = false) :
    p.geeignet = false := by
  simp [Ersatzempfaenger.geeignet, h1, h2]

/-- Befund (Abs 2 Halbsatz „außer wenn sie mit dem Empfänger im gemeinsamen Haushalt lebt“): Wer als
    Erwachsene oder Erwachsener an der Abgabestelle wohnt und im gemeinsamen Haushalt lebt, ist auch ohne
    Annahmebereitschaft geeignet; ohne gemeinsamen Haushalt ist sie nötig. -/
theorem haushalt_ohne_annahmebereitschaft (p : Ersatzempfaenger) (he : p.erwachsen = true)
    (hw : p.wohntAnDerselbenAbgabestelle = true) (hh : p.imGemeinsamenHaushalt = true) :
    p.geeignet = true := by
  simp [Ersatzempfaenger.geeignet, he, hw, hh]

/-- Gegenstück: Ohne gemeinsamen Haushalt und ohne Annahmebereitschaft ist die Person nicht geeignet. -/
theorem ohne_haushalt_ohne_bereitschaft (p : Ersatzempfaenger) (hh : p.imGemeinsamenHaushalt = false)
    (hb : p.annahmebereit = false) : p.geeignet = false := by
  simp [Ersatzempfaenger.geeignet, hh, hb]

/-! ## Die Voraussetzungen (§ 16 Abs 1 bis 4) und die Lesarten zu Abs 1 -/

/-- Die Lesarten zu „sofern der Zusteller Grund zur Annahme hat, daß sich der Empfänger … regelmäßig an der
    Abgabestelle aufhält“ (siehe Spannungen im Dateikopf). -/
inductive Massstab where
  /-- Es kommt darauf an, ob der Zusteller Grund zur Annahme eines regelmäßigen Aufenthalts hatte (Wortlaut). -/
  | zustellerAnnahme
  /-- Es kommt darauf an, ob sich der Empfänger tatsächlich regelmäßig aufhält (VwGH Ra 2025/22/0068). -/
  | tatsaechlicherAufenthalt
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Ersatzzustellung. Alle Felder sind Tatsachen des Falles (keine Voreinstellungen). -/
structure Fall where
  /-- Die Zustellungsart (§ 21: zu eigenen Handen; § 26: ohne Nachweis). -/
  art : Art
  /-- Der Zusteller hatte Grund zur Annahme, dass sich der Empfänger oder dessen Vertreter regelmäßig an der
      Abgabestelle aufhält (Abs 1, Wortlaut). -/
  zustellerHatteGrund : Bool
  /-- Der Empfänger oder dessen Vertreter hält sich tatsächlich regelmäßig an der Abgabestelle auf. -/
  aufenthalt : Bool
  /-- Die Person, an die zugestellt wird (anwesend an der Abgabestelle). -/
  person : Ersatzempfaenger
  /-- Die Zustellung erfolgt durch Organe eines Zustelldienstes (Abs 3). -/
  durchZustelldienst : Bool
  /-- Der Empfänger hat beim Zustelldienst schriftlich verlangt, dass an diese Person nicht zugestellt wird oder
      nur an andere (Abs 3). -/
  ausschlussBeimZustelldienstVerlangt : Bool
  /-- Die Behörde hat die Person durch Vermerk auf dem Dokument und dem Zustellnachweis ausgeschlossen (Abs 4). -/
  ausschlussVermerk : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 3 ZustG: Die Person ist ausgeschlossen, weil die Zustellung durch Organe eines Zustelldienstes erfolgt
    und der Empfänger beim Zustelldienst schriftlich den Ausschluss verlangt hat. -/
def Fall.ausschlussAbs3 (f : Fall) : Bool := f.durchZustelldienst && f.ausschlussBeimZustelldienstVerlangt

/-- Ist der Aufenthalt (Abs 1) nach dem gewählten Maßstab gegeben? -/
def aufenthaltOk (m : Massstab) (f : Fall) : Bool :=
  match m with
  | .zustellerAnnahme => f.zustellerHatteGrund
  | .tatsaechlicherAufenthalt => f.aufenthalt

/-- Warum eine Ersatzzustellung unzulässig ist (in der Reihenfolge der Prüfung im Modell). -/
inductive Hindernis where
  /-- Die Zustellungsart schließt die Ersatzzustellung aus (§ 21: eigene Hände; § 26: ohne Nachweis). -/
  | artSchliesstAus
  /-- Kein (Grund zur Annahme eines) regelmäßigen Aufenthalts (Abs 1). -/
  | keinRegelmaessigerAufenthalt
  /-- Die Person ist kein geeigneter Ersatzempfänger (Abs 2). -/
  | personUngeeignet
  /-- Der Empfänger hat den Ausschluss beim Zustelldienst verlangt (Abs 3). -/
  | ausgeschlossenBeimZustelldienst
  /-- Die Behörde hat die Person ausgeschlossen (Abs 4). -/
  | ausgeschlossenDurchVermerk
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Voraussetzungen. -/
inductive Pruefung where
  /-- Die Ersatzzustellung ist zulässig. -/
  | zulaessig
  /-- Die Ersatzzustellung ist unzulässig, aus dem genannten (zuerst geprüften) Grund. -/
  | unzulaessig (grund : Hindernis)
  deriving DecidableEq, Repr

/-- § 16 Abs 1 bis 4 ZustG und § 21: Prüfung der Voraussetzungen der Ersatzzustellung (der erste Mangel in der
    Reihenfolge der Deklaration von `Hindernis` wird genannt). -/
def pruefe (m : Massstab) (f : Fall) : Pruefung :=
  if ersatzempfaengerZulaessig f.art ≠ some true then .unzulaessig .artSchliesstAus
  else if aufenthaltOk m f = false then .unzulaessig .keinRegelmaessigerAufenthalt
  else if f.person.geeignet = false then .unzulaessig .personUngeeignet
  else if f.ausschlussAbs3 = true then
    .unzulaessig .ausgeschlossenBeimZustelldienst
  else if f.ausschlussVermerk = true then .unzulaessig .ausgeschlossenDurchVermerk
  else .zulaessig

/-- Befund: Die Ersatzzustellung ist genau dann zulässig, wenn alle Voraussetzungen erfüllt sind. -/
theorem zulaessig_gdw (m : Massstab) (f : Fall) :
    pruefe m f = .zulaessig ↔
      (ersatzempfaengerZulaessig f.art = some true ∧ aufenthaltOk m f = true ∧ f.person.geeignet = true ∧
        f.ausschlussAbs3 = false ∧ f.ausschlussVermerk = false) := by
  unfold pruefe
  by_cases h1 : ersatzempfaengerZulaessig f.art = some true
  · by_cases h2 : aufenthaltOk m f = true
    · by_cases h3 : f.person.geeignet = true
      · by_cases h4 : f.ausschlussAbs3 = true
        · simp [h1, h2, h3, h4]
        · by_cases h5 : f.ausschlussVermerk = true
          · simp [h1, h2, h3, h4, h5]
          · simp [h1, h2, h3, h4, h5]
      · simp [h1, h2, h3]
    · simp [h1, h2]
  · simp [h1]

/-- Befund (§ 21): Zu eigenen Handen ist die Ersatzzustellung in keiner Lesart zulässig. -/
theorem eigene_haende_nie (m : Massstab) (f : Fall) (h : f.art = .eigeneHaende) :
    pruefe m f = .unzulaessig .artSchliesstAus := by
  simp [pruefe, h, ersatzempfaengerZulaessig]

/-- Befund (Lesarten zu Abs 1): Die Maßstäbe für den Aufenthalt weichen genau dann ab, wenn die Annahme des
    Zustellers und die Wirklichkeit auseinanderfallen. -/
theorem massstaebe_weichen_ab_gdw (f : Fall) :
    aufenthaltOk .zustellerAnnahme f ≠ aufenthaltOk .tatsaechlicherAufenthalt f ↔
      f.zustellerHatteGrund ≠ f.aufenthalt := by
  simp [aufenthaltOk]

/-- Beispiel (Lesarten): Ein Ehegatte, der an der Abgabestelle wohnt und im gemeinsamen Haushalt lebt, übernimmt
    ein Dokument mit Zustellnachweis. Der Zusteller hatte Grund zur Annahme des Aufenthalts (der Name stand am
    Briefkasten), der Empfänger wohnt aber längst woanders. Maßstab Annahme des Zustellers: zulässig; Maßstab
    tatsächlicher Aufenthalt: unzulässig wegen fehlenden Aufenthalts. -/
theorem massstaebe_beispiel :
    let f : Fall := { art := .mitNachweis, zustellerHatteGrund := true, aufenthalt := false,
                      person := { erwachsen := true, wohntAnDerselbenAbgabestelle := true,
                                  arbeitnehmerOderArbeitgeber := false, imGemeinsamenHaushalt := true,
                                  annahmebereit := false },
                      durchZustelldienst := false, ausschlussBeimZustelldienstVerlangt := false,
                      ausschlussVermerk := false }
    pruefe .zustellerAnnahme f = .zulaessig ∧
    pruefe .tatsaechlicherAufenthalt f = .unzulaessig .keinRegelmaessigerAufenthalt := by
  decide

/-! ## Wann die Ersatzzustellung wirksam wird (§ 16 Abs 5) -/

/-- § 16 Abs 5 ZustG: Tag, an dem eine zulässige Ersatzzustellung, die am Tag `uebernahme` erfolgt, wirksam wird.
    Hat der Empfänger wegen Abwesenheit von der Abgabestelle nicht rechtzeitig Kenntnis erlangen können
    (VwGH Ra 2022/11/0123), gilt sie bei fortdauernder Abwesenheit (`Rueckkehr.andauernd`) als noch nicht
    bewirkt (`Zustellung.nochNichtZugestellt`) und wird bei Rückkehr (`Rueckkehr.zurueckAm r`) mit dem der
    Rückkehr folgenden Tag wirksam, nie früher als an der Übernahme. -/
def wirksamAm (uebernahme : Tag) (rueckkehr : Rueckkehr) : Zustellung :=
  match rueckkehr with
  | .keine => .zugestellt uebernahme
  | .andauernd => .nochNichtZugestellt
  | .zurueckAm r => .zugestellt (max uebernahme (r + 1))

/-- Die Zustellung durch Ersatzzustellung: Ist sie zulässig, wirkt sie nach Abs 5; sonst nicht (`nichtZugestellt`
    heißt: diese Ersatzzustellung greift nicht, Heilung nach § 7 bleibt offen; auch bei fortdauernder
    Abwesenheit). -/
def zustellungDurchErsatz (m : Massstab) (f : Fall) (uebernahme : Tag) (rueckkehr : Rueckkehr) : Zustellung :=
  match pruefe m f with
  | .zulaessig => wirksamAm uebernahme rueckkehr
  | .unzulaessig _ => .nichtZugestellt

/-- Befund (§ 16 Abs 5): Die Zustellung wird nie vor der Übernahme und nie vor dem Tag nach der Rückkehr wirksam. -/
theorem rueckkehr_nie_frueher (u r t : Tag) (h : wirksamAm u (.zurueckAm r) = .zugestellt t) :
    u ≤ t ∧ r + 1 ≤ t := by
  simp only [wirksamAm, Zustellung.zugestellt.injEq] at h
  subst h
  exact ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Befund (§ 16 Abs 5): Ohne Abwesenheit wirkt die Ersatzzustellung am Tag der Übernahme. -/
theorem ohne_abwesenheit_am_uebernahmetag (u : Tag) : wirksamAm u .keine = .zugestellt u := rfl

/-- Befund (§ 16 Abs 5): Dauert die Abwesenheit an (`Rueckkehr.andauernd`), ist die zulässige
    Ersatzzustellung noch nicht wirksam (`Zustellung.nochNichtZugestellt`). -/
theorem andauernd_noch_nicht_zugestellt (u : Tag) : wirksamAm u .andauernd = .nochNichtZugestellt := rfl

/-- Befund: Eine unzulässige Ersatzzustellung wirkt nie (ohne Heilung), auch bei fortdauernder Abwesenheit. -/
theorem unzulaessig_wirkt_nie (m : Massstab) (f : Fall) (u : Tag) (r : Rueckkehr) (g : Hindernis)
    (h : pruefe m f = .unzulaessig g) : zustellungDurchErsatz m f u r = .nichtZugestellt := by
  simp [zustellungDurchErsatz, h]

/-- Beispiele: Übernahme am Freitag 4. Dezember 2026 durch eine geeignete Person: ohne Abwesenheit wirksam am
    4. Dezember; bei fortdauernder Abwesenheit noch nicht zugestellt (bei unzulässiger Ersatzzustellung nicht
    zugestellt); bei Rückkehr des Empfängers am Mittwoch 9. Dezember am Donnerstag 10. Dezember; bei Rückkehr
    schon am 3. Dezember (vor der Übernahme) am 4. Dezember. -/
theorem ersatzzustellung_beispiele :
    let f : Fall := { art := .mitNachweis, zustellerHatteGrund := true, aufenthalt := true,
                      person := { erwachsen := true, wohntAnDerselbenAbgabestelle := true,
                                  arbeitnehmerOderArbeitgeber := false, imGemeinsamenHaushalt := false,
                                  annahmebereit := true },
                      durchZustelldienst := true, ausschlussBeimZustelldienstVerlangt := false,
                      ausschlussVermerk := false }
    zustellungDurchErsatz .tatsaechlicherAufenthalt f (tagNr 2026 12 4) .keine = .zugestellt (tagNr 2026 12 4) ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt f (tagNr 2026 12 4) .andauernd = .nochNichtZugestellt ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt { f with ausschlussVermerk := true } (tagNr 2026 12 4) .andauernd
      = .nichtZugestellt ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt f (tagNr 2026 12 4) (.zurueckAm (tagNr 2026 12 9))
      = .zugestellt (tagNr 2026 12 10) ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt f (tagNr 2026 12 4) (.zurueckAm (tagNr 2026 12 3))
      = .zugestellt (tagNr 2026 12 4) ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt { f with ausschlussVermerk := true } (tagNr 2026 12 4) .keine
      = .nichtZugestellt ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt { f with art := .eigeneHaende } (tagNr 2026 12 4) .keine
      = .nichtZugestellt ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt
      { f with ausschlussBeimZustelldienstVerlangt := true } (tagNr 2026 12 4) .keine = .nichtZugestellt ∧
    zustellungDurchErsatz .tatsaechlicherAufenthalt
      { f with person := { f.person with erwachsen := false } } (tagNr 2026 12 4) .keine = .nichtZugestellt := by
  decide

/-- Beispiel (Rechtsprechung, VwGH Ra 2023/09/0049 L05): Ist die Ersatzzustellung am 4. Dezember 2026 unzulässig
    (die Person wohnt nicht an der Abgabestelle und ist nicht Arbeitnehmer oder Arbeitgeber), gilt sie nicht. Kommt
    das Original dem Empfänger festgestellt am 12. Dezember zu, ist die Zustellung nach § 7 an diesem Tag bewirkt;
    kommt nur eine Kopie zu oder ist nichts festgestellt, bleibt sie unwirksam. -/
theorem unzulaessige_ersatzzustellung_heilung_beispiel :
    let f : Fall := { art := .mitNachweis, zustellerHatteGrund := true, aufenthalt := true,
                      person := { erwachsen := true, wohntAnDerselbenAbgabestelle := false,
                                  arbeitnehmerOderArbeitgeber := false, imGemeinsamenHaushalt := false,
                                  annahmebereit := true },
                      durchZustelldienst := false, ausschlussBeimZustelldienstVerlangt := false,
                      ausschlussVermerk := false }
    let z := zustellungDurchErsatz .tatsaechlicherAufenthalt f (tagNr 2026 12 4) .keine
    z = .nichtZugestellt ∧
    mitHeilung { ohneHeilung := z, zukommen := .originalFestgestellt (tagNr 2026 12 12),
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .zugestellt (tagNr 2026 12 12) ∧
    mitHeilung { ohneHeilung := z, zukommen := .nurKopieOderKenntnis,
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .nichtZugestellt ∧
    mitHeilung { ohneHeilung := z, zukommen := .nichtFestgestellt,
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .nichtZugestellt := by
  decide

end AustrianLawLean.ZustG.Ersatzzustellung
