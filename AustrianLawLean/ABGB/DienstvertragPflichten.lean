import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstvertrag: Fürsorgepflicht, Zeugnis, zwingende Vorschriften und Dienstzettel für freie Dienstnehmer (§§ 1157, 1163, 1164, 1164a ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1157 (`NOR12018890`, Überschrift „Fürsorgepflicht des Dienstgebers“), § 1163 (`NOR12018903`, Überschrift „Zeugnis“), § 1164 (`NOR40216915`, Überschrift „Zwingende Vorschriften“) und § 1164a (`NOR40272239`, Überschrift „Dienstzettel für das freie Dienstverhältnis“), im Sechsundzwanzigsten Hauptstück, Abschnitt „1. Dienstvertrag“. Die Entgeltvorschriften stehen in `ABGB.DienstvertragEntgelt`, die Verhinderung in `ABGB.DienstvertragVerhinderung`, die Auflösung in `ABGB.DienstvertragAufloesung`; der Dienstzettel für Arbeitnehmer (§ 2 AVRAG) in `AngG.Arbeitsvertrag`.

Zitate:
* **§ 1157 Abs 1 ABGB:** „Der Dienstgeber hat die Dienstleistungen so zu regeln und bezüglich der von ihm beizustellenden oder beigestellten Räume und Gerätschaften auf seine Kosten dafür zu sorgen, daß Leben und Gesundheit des Dienstnehmers, soweit es nach der Natur der Dienstleistung möglich ist, geschützt werden.“
* **§ 1157 Abs 2 ABGB:** „Ist der Dienstnehmer in die Hausgemeinschaft des Dienstgebers aufgenommen, so hat dieser in Ansehung des Wohn- und Schlafraumes, der Verpflegung sowie der Arbeits- und Erholungszeit die mit Rücksicht auf Gesundheit, Sittlichkeit und Religion des Dienstnehmers erforderlichen Anordnungen zu treffen.“
* **§ 1163 Abs 1 ABGB:** „Bei Beendigung des Dienstverhältnisses ist dem Dienstnehmer auf sein Verlangen ein schriftliches Zeugnis über die Dauer und Art der Dienstleistung auszustellen. Verlangt der Dienstnehmer während der Dauer des Dienstverhältnisses ein Zeugnis, so ist ihm ein solches auf seine Kosten auszustellen. Eintragungen und Anmerkungen im Zeugnisse, durch die dem Dienstnehmer die Erlangung einer neuen Stellung erschwert wird, sind unzulässig.“
* **§ 1163 Abs 2 ABGB:** „Zeugnisse des Dienstnehmers, die sich in Verwahrung des Dienstgebers befinden, sind dem Dienstnehmer auf Verlangen jederzeit auszufolgen.“
* **§ 1164 Abs 1 ABGB:** „Die Berechtigungen des Dienstnehmers, die sich aus den Bestimmungen der §§ 1154 Abs. 3, § 1154b, 1156 bis 1159b, 1160 und 1162a bis 1163 ergeben, können durch den Dienstvertrag oder durch Normen der kollektiven Rechtsgestaltung nicht aufgehoben oder beschränkt werden.“
* **§ 1164 Abs 2 bis 4 ABGB (Übergangsrecht, nur zitiert):** „(2) Die §§ 1154b, 1156 und 1164 in der Fassung des Bundesgesetzes BGBl. I Nr. 44/2000 sind auf Dienstverhinderungen anzuwenden, die in nach dem 31. Dezember 2000 begonnenen Arbeitsjahren eingetreten sind. (3) Die verlängerte Anspruchsdauer nach § 1154b Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 44/2000 bewirkt keine Verlängerung einer in Normen der kollektiven Rechtsgestaltung oder Dienstverträgen vorgesehenen längeren Anspruchsdauer. Sehen Normen der kollektiven Rechtsgestaltung oder Dienstverträge einen zusätzlichen Anspruch im Anschluss an den Anspruch nach § 1154b Abs. 1 vor, wird die Gesamtdauer der Ansprüche nicht verlängert. (4) Im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 44/2000 für die Dienstnehmer günstigere Regelungen in Dienstverträgen oder in Normen der kollektiven Rechtsgestaltung werden durch die Neuregelung des Bundesgesetzes BGBl. I Nr. 44/2000 nicht berührt.“
* **§ 1164a Abs 1 Satz 1 ABGB:** „Liegt ein freies Dienstverhältnis (§ 4 Abs. 4 ASVG) vor, so hat der Dienstgeber dem freien Dienstnehmer unverzüglich nach dessen Beginn eine schriftliche Aufzeichnung über die wesentlichen Rechte und Pflichten aus dem freien Dienstvertrag (Dienstzettel) auszuhändigen oder nach Wahl des freien Dienstnehmers in elektronischer Form zu übermitteln.“
* **§ 1164a Abs 1 Z 1 bis 9 ABGB:** „1. Name und Anschrift des Dienstgebers, Sitz des Unternehmens, 2. Name und Anschrift des freien Dienstnehmers, 3. Beginn des freien Dienstverhältnisses, 4. bei freien Dienstverhältnissen auf bestimmte Zeit das Ende des freien Dienstverhältnisses, 5. Dauer der Kündigungsfrist, Kündigungstermin, 6. vorgesehene Tätigkeit und eine kurze Beschreibung dieser Tätigkeit, 7. Entgelt, Fälligkeit und Art der Auszahlung des Entgelts, 8. Name und Anschrift des Trägers der Sozialversicherung und der Betrieblichen Vorsorgekasse (BV-Kasse) des freien Dienstnehmers, 9. Bezeichnung der auf den freien Dienstvertrag allenfalls anzuwendenden Normen der kollektiven Rechtsgestaltung (Kollektivvertrag, Satzung, Mindestlohntarif) und Hinweis auf den Raum im Betrieb, in dem diese zur Einsichtnahme aufliegen.“
* **§ 1164a Abs 2 ABGB (Auslandstätigkeit, Z 1 bis 5):** „Hat der freie Dienstnehmer seine Tätigkeit länger als einen Monat im Ausland zu verrichten, so hat der vor seiner Abreise auszuhändigende Dienstzettel oder schriftliche freie Dienstvertrag zusätzlich folgende Angaben zu enthalten: 1. der Staat, in dem die Tätigkeit erbracht werden soll und deren voraussichtliche Dauer, 2. die Währung, in der das Entgelt auszuzahlen ist, 3. allenfalls Bedingungen für die Rückführung nach Österreich, 4. allfällige zusätzliche Vergütung für die Auslandstätigkeit, 5. allfälliger Aufwandersatz“ (Z 6: Hinweis auf die Website des Staates nach Art. 5 Abs. 2 der Richtlinie 2014/67/EU, gekürzt).
* **§ 1164a Abs 3 ABGB:** „Keine Verpflichtung zur Aushändigung eines Dienstzettels besteht, wenn 1. ein schriftlicher freier Dienstvertrag ausgehändigt wurde, der alle in Abs. 1 und 2 genannten Angaben enthält, oder 2. bei Auslandstätigkeit die in Abs. 2 genannten Angaben in anderen schriftlichen Unterlagen enthalten sind.“
* **§ 1164a Abs 4 ABGB:** „Jede Änderung der Angaben gemäß Abs. 1 und 2 ist dem freien Dienstnehmer unverzüglich, spätestens jedoch am Tag ihres Wirksamwerdens schriftlich mitzuteilen, es sei denn, die Änderung erfolgte durch Änderung von Gesetzen.“
* **§ 1164a Abs 5 und 6 ABGB (Abs 5 nur zitiert, Altfälle zum 1. Juli 2004):** „(5) Hat das freie Dienstverhältnis bereits am 1. Juli 2004 bestanden, so ist dem freien Dienstnehmer auf sein Verlangen binnen zwei Monaten ein Dienstzettel gemäß Abs. 1 auszuhändigen. Eine solche Verpflichtung des Dienstgebers besteht nicht, wenn ein früher ausgestellter Dienstzettel oder ein schriftlicher Vertrag über das freie Dienstverhältnis alle nach diesem Bundesgesetz erforderlichen Angaben enthält. (6) Die Bestimmungen der Abs. 1 bis 5 können durch den freien Dienstvertrag weder aufgehoben noch beschränkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1157 (120 Treffer), § 1163 (11 Treffer) und § 1164 (15 Treffer): jeweils die ersten zehn Treffer gelesen, die übrigen nicht abgefragt. § 1164a: 0 Treffer. Nicht abgefragt: VwGH und VfGH.
* **§ 1157, OGH RS0021660** (`ECLI:AT:OGH0002:1983:RS0021660`, zuletzt 2025): »Historischer Ausgangspunkt und Kernbereich der sogenannten "Fürsorgepflicht" des Arbeitgebers war der Schutz von Leben und Gesundheit des Arbeitnehmers, wie er seither vor allem in den Bestimmungen des Arbeitnehmerschutzgesetzes BGBl 1972/234 und der dazu erlassenen Verordnung konkretisiert worden ist, aber etwa auch der gesetzlichen Verpflichtung des Arbeitgebers zur Entgeltfortzahlung im Krankheitsfall oder Unglücksfall oder zur regelmäßigen Gewährung eines Erholungsurlaubes zugrunde liegt.« **RS0021480** (`ECLI:AT:OGH0002:1972:RS0021480`): Die Fürsorgepflicht beziehe sich auch auf die Sicherheit der Arbeitsstätte. **RS0119353** (`ECLI:AT:OGH0002:2004:RS0119353`): Die allgemeine Fürsorgepflicht gebiete dem Arbeitgeber, dafür zu sorgen, dass die Persönlichkeitssphäre der in seinen Betrieb eingegliederten Arbeitnehmer nicht durch unsachliche Belästigungen durch andere Arbeitnehmer beeinträchtigt wird (Wortlaut gekürzt). **RS0021602** (`ECLI:AT:OGH0002:1970:RS0021602`, zuletzt 2020): »Den Besteller eines Werkes trifft einen ähnliche Fürsorgepflicht wie den Dienstgeber, die ebenfalls unabdingbar ist und auch Sachschaden umfasst.« **RS0097388** (`ECLI:AT:OGH0002:1996:RS0097388`): Nach § 6 Abs 1 BEinstG bestehe ergänzend eine besondere Fürsorgepflicht des Dienstgebers gegenüber dem behinderten Dienstnehmer (Wortlaut gekürzt). **RS0065185** (`ECLI:AT:OGH0002:1995:RS0065185`): Eine analoge Anwendung arbeitsrechtlicher Schutzvorschriften sei auf freie Dienstnehmer nicht völlig ausgeschlossen, wenn der freie Dienstnehmer ebenso schutzbedürftig erscheint wie typischerweise der abhängig beschäftigte Arbeitnehmer (Wortlaut gekürzt).
* **§ 1163, OGH RS0030868** (`ECLI:AT:OGH0002:1954:RS0030868`, zuletzt 2011): »Das Zeugnis hat die Dauer des Dienstverhältnisses und die Art der Dienstleistung, die Gegenstand des Dienstverhältnisses war, anzugeben. Häufigere und längere Krankheiten dürfen in das Zeugnis nicht aufgenommen werden.« **RS0114814** (`ECLI:AT:OGH0002:2001:RS0114814`, 8 ObA 217/00w): Der Arbeitnehmer habe einen Anspruch auf Ausstellung eines Zeugnisses in natura; trotz rechtskräftiger Verurteilung sei das Urteil nach § 354 EO zu vollstrecken, weil das Urteil nicht nach § 367 EO die Willenserklärung ersetzen könne, wenn seine Vorlage geeignet wäre, die Erlangung eines neuen Dienstpostens zu erschweren (Wortlaut gekürzt). **RS0111190** (`ECLI:AT:OGH0002:1998:RS0111190`): Die Hauptfunktion eines Arbeitszeugnisses bestehe in seiner Verwendung als Bewerbungsunterlage (Wortlaut gekürzt). **RS0123204** (`ECLI:AT:OGH0002:2008:RS0123204`): § 39 AngG und § 1163 ABGB seien für informelle Auskünfte an potentielle neue Arbeitgeber nicht unmittelbar heranzuziehen (Wortlaut gekürzt).
* **§ 1164, OGH RS0021554** (`ECLI:AT:OGH0002:1991:RS0021554`, 9 ObA 189/91): Maßgeblich sei nicht die allgemein günstigere Norm, sondern »die für den einzelnen betroffenen Arbeitnehmer objektiv in concreto günstigere Norm«; es komme nicht auf die subjektive Meinung an, sondern auf objektive sozialpolitische Wertmaßstäbe (Wortlaut gekürzt). **RS0053059** (`ECLI:AT:OGH0002:1995:RS0053059`, 9 ObA 100/95): Bei einem Verstoß gegen zwingendes Recht sei der Arbeitsvertrag nur insoweit nichtig, als die zwingende Wirkung reicht; die nichtigen Teile würden durch das zwingende Recht ersetzt. **RS0109411** (`ECLI:AT:OGH0002:1998:RS0109411`): Der Anspruch auf Kündigungsentschädigung könne wegen des zwingenden Charakters nicht durch eine unter der gesetzlichen Höhe liegende Konventionalstrafe beschränkt werden (Wortlaut gekürzt). **RS0029720** (`ECLI:AT:OGH0002:1958:RS0029720`): Die sechsmonatige Frist des § 1162d könne für den Dienstnehmer verlängert werden. **RS0029955** (`ECLI:AT:OGH0002:1971:RS0029955`): Ein Kollektivvertrag könne von zwingenden Rechtsvorschriften nur abweichen, wenn die Vorschrift eine solche Ermächtigung ausdrücklich vorsieht oder zumindest offenhält (Wortlaut gekürzt).

## Spannungen

Keine Spannung zwischen Wortlaut und gelesener Rechtsprechung, die ich belegen könnte. Wortlautfragen, die das Modell offenlässt oder nach dem Text entscheidet (nicht als Spannung geführt):
* **§ 1157 Abs 1 und 2 verlangen Schutz „soweit es nach der Natur der Dienstleistung möglich ist“ und „erforderliche Anordnungen“.** Was möglich beziehungsweise erforderlich ist, sagt der Text nicht; das Modell führt nur den Kreis der Pflichten, nicht ihren Umfang. Die Rechtsprechung (RS0021660, RS0119353) legt den Kern auf Leben und Gesundheit und erstreckt ihn auf die Persönlichkeitssphäre; diese Erweiterung ist im Text nicht ausdrücklich genannt, das Modell übernimmt sie nicht.
* **§ 1163 Abs 1 Satz 1 sagt nicht, wer bei Beendigung die Kosten des Zeugnisses trägt.** Satz 2 nennt „auf seine Kosten“ nur für das Verlangen während des Dienstverhältnisses; das Modell lässt die Kostenfrage bei Beendigung offen (`Kostentragung.nichtGeregelt`).
* **§ 1163 Abs 1 Satz 3 verbietet Eintragungen, durch die die Erlangung einer neuen Stellung „erschwert wird“.** Ob eine Eintragung das tut, ist eine Wertung (`eintragungZulaessig`); RS0030868 nennt als Beispiel häufigere und längere Krankheiten, das Modell führt dieses Beispiel nicht als eigene Regel.
* **§ 1164 Abs 1 zählt „§§ 1154 Abs. 3, § 1154b, 1156 bis 1159b, 1160 und 1162a bis 1163“ auf.** Nicht genannt sind unter anderem §§ 1151 bis 1154 Abs 1 und 2, 1155, 1161 und 1162; sie sind nach diesem Wortlaut nicht zwingend im Sinn des § 1164 (ob sie aus anderen Gründen zwingend sind, ist eine andere Frage). Ob die Reihe „1156 bis 1159b“ auch Zwischenparagraphen mit Buchstaben erfasst, folgt aus der Reihenfolge der Paragraphen; das Modell ordnet nach Zahl und Buchstabe.
* **§ 1164 Abs 1 spricht von „nicht aufgehoben oder beschränkt“.** Eine für den Dienstnehmer günstigere Vereinbarung beschränkt die Berechtigung nicht; das Modell lässt sie zu und macht die Beschränkung zur Wertung (RS0021554: objektiv in concreto günstigere Norm).
* **§ 1164a Abs 3 Z 2 entbindet „bei Auslandstätigkeit“ von der Aushändigung „eines Dienstzettels“, wenn die Auslandsangaben in anderen schriftlichen Unterlagen stehen.** Nach dem Wortlaut entfällt der ganze Dienstzettel (Lesart A); denkbar ist auch, dass nur der Auslandsteil entfällt (Lesart B). Das Modell führt beide und beweist, wann sie auseinanderfallen (`lesarten_abs3_z2`).
* **§ 1164a Abs 1 Z 9 und Abs 2 Z 3 bis 5 enthalten „allenfalls“ beziehungsweise „allfällige“ Angaben.** Das Modell verlangt sie nur, wenn die Tatsache vorliegt (Kollektivvertrag anzuwenden, Rückführungsbedingungen, zusätzliche Vergütung, Aufwandersatz).

## Befunde

* **§ 1157: Abs 1 gilt stets, Abs 2 (Wohn- und Schlafraum, Verpflegung, Arbeits- und Erholungszeit) nur bei Aufnahme in die Hausgemeinschaft (`abs1_immer`, `abs2_nur_bei_hausgemeinschaft`).**
* **§ 1163: Das Zeugnis gebührt bei Beendigung auf Verlangen, während des Dienstverhältnisses auf Verlangen und auf Kosten des Dienstnehmers; ohne Verlangen nie; Eintragungen, die die neue Stellung erschweren, sind unzulässig; verwahrte Zeugnisse sind auf Verlangen auszufolgen (`zeugnis_nur_auf_verlangen`, `zeugnis_waehrend_dauer_auf_kosten`, `erschwerende_eintragung_unzulaessig`, `ausfolgung_nur_bei_verwahrung`).**
* **§ 1164: Zwingend sind Abs 3 des § 1154, § 1154b, §§ 1156 bis 1159b, § 1160 und §§ 1162a bis 1163; nicht zwingend im Sinn des § 1164 sind unter anderem §§ 1155, 1161 und 1162 (`zwingend_liste`, `nicht_zwingend_liste`, `bereich_1156_bis_1159b`, `zwingend_hebt_beschraenkung_auf`); die Ausschlussfrist des § 1162d ist erfasst (`frist_1162d_zwingend`).**
* **§ 1164a: Der Dienstzettel enthält die Angaben der Z 1 bis 9 (Z 4 nur bei Befristung), bei Auslandstätigkeit über einen Monat zusätzlich die des Abs 2; Änderungen sind spätestens am Tag des Wirksamwerdens mitzuteilen, nicht bei Gesetzesänderung (`angaben_grundbestand`, `z4_gdw_befristet`, `ausland_gdw`, `lesarten_abs3_z2`, `aenderung_spaetestens_am_tag`).**

**Annahmen:** (1) Alle Tatsachen (Hausgemeinschaft, Verlangen, Verwahrung, Befristung, Auslandstätigkeit, Gesetzesänderung) sind Eingaben. (2) „Erschwert“ (§ 1163) und „beschränkt“ (§ 1164) sind Wertungen (`ja`, `nein`, `offen`; Kleene-Verknüpfung). (3) Paragraphen werden als Paar (Zahl, Buchstabe) geführt: Buchstabe 0 ohne, 1 für „a“, 2 für „b“ und so weiter. (4) „Länger als einen Monat“ im Ausland (§ 1164a Abs 2) ist eine Eingabe.

## Nicht modelliert

* § 1157: Umfang und Inhalt der Schutz- und Anordnungspflicht im Einzelnen, die Verweise auf das ArbeitnehmerInnenschutzrecht (RS0021660), Persönlichkeitsschutz und Mobbing (RS0119353), die besondere Fürsorgepflicht nach dem BEinstG (RS0097388), die Fürsorgepflicht des Bestellers eines Werkes (RS0021602; siehe `ABGB.Werkvertrag` § 1169) und die Rechtsfolgen der Verletzung.
* § 1163: der Inhalt des Zeugnisses im Einzelnen (RS0030868 und die weiteren Rechtssätze), der Anspruch in natura und seine Vollstreckung (RS0114814), informelle Auskünfte (RS0123204) und der Zeitpunkt der Fälligkeit.
* § 1164: die Übergangsvorschriften der Abs 2 bis 4 (nur zitiert), die Teilnichtigkeit als Rechtsfolge (RS0053059), die Ermächtigung des Kollektivvertrags (RS0029955) und die Frage, ob eine konkrete Vereinbarung für den Dienstnehmer objektiv günstiger ist (RS0021554).
* § 1164a: Abs 5 (Altfälle zum 1. Juli 2004, nur zitiert), die Unverzüglichkeit der Aushändigung und Mitteilung als Wertung, der Inhalt der Angaben, die elektronische Form und die Gebührenbefreiung; das Verhältnis zu § 2 AVRAG (`AngG.Arbeitsvertrag`) und die Frage, wer freier Dienstnehmer ist (§ 4 Abs 4 ASVG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1157, 1163, 1164, 1164a ABGB, OGH RS0021660, RS0030868, RS0021554 | `abs2_nur_bei_hausgemeinschaft`, `zwingend_liste`, `bereich_1156_bis_1159b`, `z4_gdw_befristet`, `lesarten_abs3_z2`

namespace AustrianLawLean.ABGB.DienstvertragPflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Fürsorgepflicht (§ 1157) -/

/-- Pflichten des Dienstgebers nach § 1157. -/
inductive Fuersorge where
  /-- Abs 1: Die Dienstleistungen so regeln, dass Leben und Gesundheit geschützt werden. -/
  | dienstleistungenRegeln
  /-- Abs 1: Für beizustellende oder beigestellte Räume und Gerätschaften auf eigene Kosten sorgen. -/
  | raeumeUndGeraeteAufEigeneKosten
  /-- Abs 2: Anordnungen in Ansehung des Wohn- und Schlafraumes. -/
  | wohnUndSchlafraum
  /-- Abs 2: Anordnungen in Ansehung der Verpflegung. -/
  | verpflegung
  /-- Abs 2: Anordnungen in Ansehung der Arbeits- und Erholungszeit. -/
  | arbeitsUndErholungszeit
  deriving DecidableEq, Repr

/-- § 1157 Abs 1 und 2: Abs 1 gilt stets; Abs 2 nur, wenn der Dienstnehmer in die Hausgemeinschaft des Dienstgebers aufgenommen ist. -/
def pflichten1157 (inHausgemeinschaft : Bool) : List Fuersorge :=
  [.dienstleistungenRegeln, .raeumeUndGeraeteAufEigeneKosten] ++
    (if inHausgemeinschaft then [.wohnUndSchlafraum, .verpflegung, .arbeitsUndErholungszeit] else [])

/-- **Befund (§ 1157 Abs 1):** Die Pflichten des Abs 1 bestehen unabhängig von der Hausgemeinschaft. -/
theorem abs1_immer (h : Bool) :
    Fuersorge.dienstleistungenRegeln ∈ pflichten1157 h ∧ Fuersorge.raeumeUndGeraeteAufEigeneKosten ∈ pflichten1157 h := by
  cases h <;> decide

/-- **Befund (§ 1157 Abs 2):** Die Pflichten des Abs 2 bestehen genau bei Aufnahme in die Hausgemeinschaft. -/
theorem abs2_nur_bei_hausgemeinschaft (h : Bool) (p : Fuersorge)
    (hp : p = .wohnUndSchlafraum ∨ p = .verpflegung ∨ p = .arbeitsUndErholungszeit) :
    p ∈ pflichten1157 h ↔ h = true := by
  cases h <;> rcases hp with rfl | rfl | rfl <;> decide

/-- **Befund (§ 1157):** Ohne Hausgemeinschaft zwei Pflichten, mit Hausgemeinschaft fünf. -/
theorem anzahl_pflichten :
    (pflichten1157 false).length = 2 ∧ (pflichten1157 true).length = 5 := by
  decide

/-! ## Zeugnis (§ 1163) -/

/-- Zeitpunkt des Zeugnisverlangens. -/
inductive Zeugnisverlangen where
  /-- Bei Beendigung des Dienstverhältnisses (Abs 1 Satz 1). -/
  | beiBeendigung
  /-- Während der Dauer des Dienstverhältnisses (Abs 1 Satz 2). -/
  | waehrendDauer
  deriving DecidableEq, Repr

/-- Kostentragung für das Zeugnis. -/
inductive Kostentragung where
  /-- Auf Kosten des Dienstnehmers (Abs 1 Satz 2). -/
  | dienstnehmer
  /-- Das Gesetz sagt nichts (Abs 1 Satz 1). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1163 Abs 1 Satz 1 und 2: Anspruch auf ein schriftliches Zeugnis über Dauer und Art der Dienstleistung nur auf Verlangen; `none` heißt kein Anspruch. -/
def zeugnis1163 (verlangt : Bool) : Zeugnisverlangen → Option Kostentragung
  | .beiBeendigung => if verlangt then some .nichtGeregelt else none
  | .waehrendDauer => if verlangt then some .dienstnehmer else none

/-- § 1163 Abs 1 Satz 3: Eintragungen und Anmerkungen, durch die die Erlangung einer neuen Stellung erschwert wird, sind unzulässig. -/
def eintragungZulaessig (erschwertNeueStellung : Wertung) : Wertung := Wertung.nicht erschwertNeueStellung

/-- § 1163 Abs 2: Zeugnisse in Verwahrung des Dienstgebers sind auf Verlangen jederzeit auszufolgen. -/
def ausfolgung1163 (verlangt inVerwahrung : Bool) : Bool := verlangt && inVerwahrung

/-- **Befund (§ 1163 Abs 1, „auf sein Verlangen“):** Ohne Verlangen besteht kein Anspruch, zu keinem Zeitpunkt. -/
theorem zeugnis_nur_auf_verlangen (z : Zeugnisverlangen) : zeugnis1163 false z = none := by
  cases z <;> rfl

/-- **Befund (§ 1163 Abs 1 Satz 2):** Während der Dauer des Dienstverhältnisses gebührt das Zeugnis auf Kosten des Dienstnehmers; bei Beendigung sagt das Gesetz zur Kostentragung nichts. -/
theorem zeugnis_waehrend_dauer_auf_kosten :
    zeugnis1163 true .waehrendDauer = some .dienstnehmer ∧ zeugnis1163 true .beiBeendigung = some .nichtGeregelt := by
  decide

/-- **Befund (§ 1163 Abs 1 Satz 3):** Erschwert die Eintragung die neue Stellung, ist sie unzulässig; erschwert sie sie nicht, ist sie zulässig; bei offener Wertung bleibt es offen. -/
theorem erschwerende_eintragung_unzulaessig :
    eintragungZulaessig .ja = .nein ∧ eintragungZulaessig .nein = .ja ∧ eintragungZulaessig .offen = .offen := by
  decide

/-- **Befund (§ 1163 Abs 2):** Ausfolgung nur bei Verlangen und Verwahrung durch den Dienstgeber. -/
theorem ausfolgung_nur_bei_verwahrung (v w : Bool) :
    ausfolgung1163 v w = true ↔ (v = true ∧ w = true) := by
  cases v <;> cases w <;> simp [ausfolgung1163]

/-! ## Zwingende Vorschriften (§ 1164) -/

/-- Lexikografische Ordnung auf (Zahl, Buchstabe): `lexLe a b` heißt, `a` steht nicht nach `b`. -/
def lexLe (a b : Nat × Nat) : Bool := decide (a.1 < b.1 ∨ (a.1 = b.1 ∧ a.2 ≤ b.2))

/-- § 1164 Abs 1: Zwingend sind die Berechtigungen aus § 1154 Abs 3, § 1154b, §§ 1156 bis 1159b, § 1160 und §§ 1162a bis 1163. Der Paragraph steht als (Zahl, Buchstabe), Buchstabe 0 ohne, 1 für „a“, 2 für „b“; `absatz` ist der Absatz (0 für den ganzen Paragraphen). -/
def zwingend1164 (p : Nat × Nat) (absatz : Nat) : Bool :=
  (p == (1154, 0) && absatz == 3) || p == (1154, 2) ||
  (lexLe (1156, 0) p && lexLe p (1159, 2)) || p == (1160, 0) ||
  (lexLe (1162, 1) p && lexLe p (1163, 0))

/-- § 1164 Abs 1: Eine Abweichung durch Dienstvertrag oder Norm der kollektiven Rechtsgestaltung ist wirksam, wenn die Berechtigung nicht zwingend ist oder durch die Abweichung nicht aufgehoben oder beschränkt wird. -/
def abweichungWirksam1164 (zwingend : Bool) (beschraenkt : Wertung) : Wertung :=
  if zwingend then Wertung.nicht beschraenkt else .ja

/-- **Befund (§ 1164 Abs 1):** Die aufgezählten Paragraphen sind zwingend: § 1154 Abs 3, § 1154b, §§ 1156, 1157, 1158, 1159, 1159a, 1159b, § 1160, §§ 1162a, b, c, d und § 1163. -/
theorem zwingend_liste :
    zwingend1164 (1154, 0) 3 = true ∧ zwingend1164 (1154, 2) 0 = true ∧
    zwingend1164 (1156, 0) 0 = true ∧ zwingend1164 (1157, 0) 0 = true ∧ zwingend1164 (1159, 0) 0 = true ∧
    zwingend1164 (1159, 1) 0 = true ∧ zwingend1164 (1159, 2) 0 = true ∧ zwingend1164 (1160, 0) 0 = true ∧
    zwingend1164 (1162, 1) 0 = true ∧ zwingend1164 (1162, 4) 0 = true ∧ zwingend1164 (1163, 0) 0 = true := by
  decide

/-- **Befund (§ 1164 Abs 1, Grenzen):** Nicht zwingend im Sinn des § 1164 sind § 1154 Abs 1 und 2, § 1155, § 1161, § 1162 und § 1164a (dieser hat in Abs 6 eine eigene Regel). -/
theorem nicht_zwingend_liste :
    zwingend1164 (1154, 0) 1 = false ∧ zwingend1164 (1154, 0) 0 = false ∧ zwingend1164 (1154, 1) 0 = false ∧
    zwingend1164 (1155, 0) 0 = false ∧ zwingend1164 (1161, 0) 0 = false ∧ zwingend1164 (1162, 0) 0 = false ∧
    zwingend1164 (1164, 1) 0 = false ∧
    zwingend1164 (1159, 3) 0 = false ∧ zwingend1164 (1160, 1) 0 = false ∧ zwingend1164 (1163, 1) 0 = false := by
  decide

/-- **Befund (§ 1164 Abs 1, „1156 bis 1159b“):** Jeder Paragraph, der in der Reihenfolge von § 1156 bis § 1159b liegt, ist zwingend. -/
theorem bereich_1156_bis_1159b (p : Nat × Nat) (a : Nat)
    (h1 : lexLe (1156, 0) p = true) (h2 : lexLe p (1159, 2) = true) : zwingend1164 p a = true := by
  simp [zwingend1164, h1, h2]

/-- **Befund (§ 1164 Abs 1, „1162a bis 1163“):** Jeder Paragraph von § 1162a bis § 1163 ist zwingend, auch die Ausschlussfrist des § 1162d (zu RS0021731: nicht verkürzbar). -/
theorem frist_1162d_zwingend : zwingend1164 (1162, 4) 0 = true := by decide

/-- **Befund (§ 1164 Abs 1):** Bei zwingender Berechtigung ist eine beschränkende Abweichung unwirksam, eine nicht beschränkende wirksam; bei nicht zwingender Berechtigung ist jede Abweichung wirksam. -/
theorem zwingend_hebt_beschraenkung_auf :
    abweichungWirksam1164 true .ja = .nein ∧ abweichungWirksam1164 true .nein = .ja ∧
    abweichungWirksam1164 true .offen = .offen ∧
    (∀ b, abweichungWirksam1164 false b = .ja) := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  intro b
  rfl

/-! ## Dienstzettel für das freie Dienstverhältnis (§ 1164a) -/

/-- Angaben des Dienstzettels nach § 1164a Abs 1 (Z 1 bis 9) und Abs 2 (Z 1 bis 6). -/
inductive Angabe where
  | z1DienstgeberNameAnschriftSitz
  | z2DienstnehmerNameAnschrift
  | z3Beginn
  | z4Ende
  | z5KuendigungsfristTermin
  | z6Taetigkeit
  | z7EntgeltFaelligkeitAuszahlung
  | z8SozialversicherungUndBvKasse
  | z9KollektivvertragUndEinsicht
  | a1StaatUndDauer
  | a2Waehrung
  | a3Rueckfuehrung
  | a4ZusaetzlicheVerguetung
  | a5Aufwandersatz
  | a6WebsiteDesStaates
  deriving DecidableEq, Repr

/-- Tatsachen, von denen die erforderlichen Angaben abhängen. -/
structure Lage1164a where
  /-- Freies Dienstverhältnis auf bestimmte Zeit (Z 4). -/
  befristet : Bool
  /-- Auf den freien Dienstvertrag sind Normen der kollektiven Rechtsgestaltung anzuwenden (Z 9). -/
  normenAnzuwenden : Bool
  /-- Tätigkeit länger als einen Monat im Ausland (Abs 2). -/
  auslandLaengerEinMonat : Bool
  /-- Es gibt Bedingungen für die Rückführung nach Österreich (Abs 2 Z 3). -/
  rueckfuehrungsbedingungen : Bool
  /-- Es gibt eine zusätzliche Vergütung für die Auslandstätigkeit (Abs 2 Z 4). -/
  zusaetzlicheVerguetung : Bool
  /-- Es gibt einen Aufwandersatz (Abs 2 Z 5). -/
  aufwandersatz : Bool
  deriving DecidableEq, Repr

/-- § 1164a Abs 1 und 2: Die im Dienstzettel erforderlichen Angaben. -/
def erforderlich (l : Lage1164a) : List Angabe :=
  [.z1DienstgeberNameAnschriftSitz, .z2DienstnehmerNameAnschrift, .z3Beginn] ++
  (if l.befristet then [.z4Ende] else []) ++
  [.z5KuendigungsfristTermin, .z6Taetigkeit, .z7EntgeltFaelligkeitAuszahlung, .z8SozialversicherungUndBvKasse] ++
  (if l.normenAnzuwenden then [.z9KollektivvertragUndEinsicht] else []) ++
  (if l.auslandLaengerEinMonat then
    [.a1StaatUndDauer, .a2Waehrung] ++
    (if l.rueckfuehrungsbedingungen then [.a3Rueckfuehrung] else []) ++
    (if l.zusaetzlicheVerguetung then [.a4ZusaetzlicheVerguetung] else []) ++
    (if l.aufwandersatz then [.a5Aufwandersatz] else []) ++
    [.a6WebsiteDesStaates]
  else [])

/-- **Befund (§ 1164a Abs 1):** Z 1 bis 3 und Z 5 bis 8 sind stets anzugeben. -/
theorem angaben_grundbestand (l : Lage1164a) :
    Angabe.z1DienstgeberNameAnschriftSitz ∈ erforderlich l ∧ Angabe.z2DienstnehmerNameAnschrift ∈ erforderlich l ∧
    Angabe.z3Beginn ∈ erforderlich l ∧ Angabe.z5KuendigungsfristTermin ∈ erforderlich l ∧
    Angabe.z6Taetigkeit ∈ erforderlich l ∧ Angabe.z7EntgeltFaelligkeitAuszahlung ∈ erforderlich l ∧
    Angabe.z8SozialversicherungUndBvKasse ∈ erforderlich l := by
  obtain ⟨b, k, a, r, v, w⟩ := l
  cases b <;> cases k <;> cases a <;> cases r <;> cases v <;> cases w <;> decide

/-- **Befund (§ 1164a Abs 1 Z 4):** Das Ende ist genau bei einem Dienstverhältnis auf bestimmte Zeit anzugeben. -/
theorem z4_gdw_befristet (l : Lage1164a) : Angabe.z4Ende ∈ erforderlich l ↔ l.befristet = true := by
  obtain ⟨b, k, a, r, v, w⟩ := l
  cases b <;> cases k <;> cases a <;> cases r <;> cases v <;> cases w <;> decide

/-- **Befund (§ 1164a Abs 2):** Staat, Währung und Website des Staates sind genau bei Tätigkeit länger als einen Monat im Ausland anzugeben; die „allfälligen“ Angaben Z 3 bis 5 nur, wenn die Tatsache vorliegt. -/
theorem ausland_gdw (l : Lage1164a) :
    (Angabe.a1StaatUndDauer ∈ erforderlich l ↔ l.auslandLaengerEinMonat = true) ∧
    (Angabe.a2Waehrung ∈ erforderlich l ↔ l.auslandLaengerEinMonat = true) ∧
    (Angabe.a6WebsiteDesStaates ∈ erforderlich l ↔ l.auslandLaengerEinMonat = true) ∧
    (Angabe.a3Rueckfuehrung ∈ erforderlich l ↔ (l.auslandLaengerEinMonat = true ∧ l.rueckfuehrungsbedingungen = true)) ∧
    (Angabe.a4ZusaetzlicheVerguetung ∈ erforderlich l ↔ (l.auslandLaengerEinMonat = true ∧ l.zusaetzlicheVerguetung = true)) ∧
    (Angabe.a5Aufwandersatz ∈ erforderlich l ↔ (l.auslandLaengerEinMonat = true ∧ l.aufwandersatz = true)) := by
  obtain ⟨b, k, a, r, v, w⟩ := l
  cases b <;> cases k <;> cases a <;> cases r <;> cases v <;> cases w <;> decide

/-- Umfang der Pflicht zur Aushändigung eines Dienstzettels. -/
inductive Pflichtumfang where
  /-- Keine Verpflichtung (Abs 3). -/
  | keine
  /-- Nur ohne die Auslandsangaben (Lesart B zu Abs 3 Z 2). -/
  | ohneAuslandsangaben
  /-- Voller Dienstzettel. -/
  | voll
  deriving DecidableEq, Repr

/-- Lesart A zu § 1164a Abs 3: Nach dem Wortlaut entfällt der Dienstzettel ganz, wenn ein vollständiger schriftlicher Dienstvertrag ausgehändigt wurde (Z 1) oder bei Auslandstätigkeit die Auslandsangaben in anderen Unterlagen stehen (Z 2). -/
def pflichtA (vertragVollstaendig auslandstaetigkeit auslandAngabenAnderswo : Bool) : Pflichtumfang :=
  if vertragVollstaendig || (auslandstaetigkeit && auslandAngabenAnderswo) then .keine else .voll

/-- Lesart B zu § 1164a Abs 3: Z 2 entbindet nur von den Auslandsangaben, nicht vom übrigen Dienstzettel. -/
def pflichtB (vertragVollstaendig auslandstaetigkeit auslandAngabenAnderswo : Bool) : Pflichtumfang :=
  if vertragVollstaendig then .keine
  else if auslandstaetigkeit && auslandAngabenAnderswo then .ohneAuslandsangaben
  else .voll

/-- **Lesarten (§ 1164a Abs 3 Z 2):** Beide Lesarten stimmen überein, außer wenn kein vollständiger Dienstvertrag vorliegt und die Auslandsangaben in anderen Unterlagen stehen. -/
theorem lesarten_abs3_z2 (v a u : Bool) :
    pflichtA v a u ≠ pflichtB v a u ↔ (v = false ∧ a = true ∧ u = true) := by
  cases v <;> cases a <;> cases u <;> decide

/-- **Befund (§ 1164a Abs 3 Z 1):** Bei vollständigem schriftlichen Dienstvertrag besteht in beiden Lesarten keine Pflicht. -/
theorem vollstaendiger_vertrag_keine_pflicht (a u : Bool) :
    pflichtA true a u = .keine ∧ pflichtB true a u = .keine := by
  cases a <;> cases u <;> decide

/-- § 1164a Abs 4: Eine Änderung der Angaben ist spätestens am Tag ihres Wirksamwerdens mitzuteilen. -/
def aenderungRechtzeitig (mitteilung wirksamwerden : Datum) : Bool := Datum.le mitteilung wirksamwerden

/-- § 1164a Abs 4: Mitteilungspflichtig ist die Änderung, außer sie erfolgte durch Änderung von Gesetzen. -/
def aenderungMitzuteilen (durchGesetzesaenderung : Bool) : Bool := !durchGesetzesaenderung

/-- **Befund (§ 1164a Abs 4, Grenze):** Wird die Änderung am 1. 3. 2027 wirksam, ist die Mitteilung am 1. 3. rechtzeitig, am 2. 3. nicht; bei Gesetzesänderung besteht keine Mitteilungspflicht. -/
theorem aenderung_spaetestens_am_tag :
    aenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ aenderungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false ∧
    aenderungMitzuteilen false = true ∧ aenderungMitzuteilen true = false := by
  decide +kernel

/-- § 1164a Abs 6: Die Abs 1 bis 5 können durch den freien Dienstvertrag weder aufgehoben noch beschränkt werden. -/
def abweichungWirksam1164aAbs6 (beschraenkt : Wertung) : Wertung := Wertung.nicht beschraenkt

/-- **Befund (§ 1164a Abs 6):** Eine Beschränkung der Dienstzettelpflicht durch den freien Dienstvertrag ist unwirksam. -/
theorem dienstzettelpflicht_zwingend :
    abweichungWirksam1164aAbs6 .ja = .nein ∧ abweichungWirksam1164aAbs6 .nein = .ja ∧ abweichungWirksam1164aAbs6 .offen = .offen := by
  decide

end AustrianLawLean.ABGB.DienstvertragPflichten
