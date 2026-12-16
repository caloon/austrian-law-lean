import AustrianLawLean.BVG.Gesetzgebung
import AustrianLawLean.BVG.Regierungsbildung
import AustrianLawLean.BVG.Vollziehung
import AustrianLawLean.GOGNR.Minderheitsrechte
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Die Bundesregierung: Zusammensetzung, Vertretung, Misstrauen, Teilnahme, Verantwortlichkeit, Ministerien, Staatssekretäre (Art 69, 73 bis 78 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 69 (`NOR40221573`), Art. 73 (`NOR40119807`), Art. 74 (`NOR40045794`), Art. 75 (`NOR40045795`), Art. 76 (`NOR40045796`), Art. 77 (`NOR12005888`), Art. 78 (`NOR40180897`).

Das Modul erfasst die Bundesregierung als Kollegialorgan: Zusammensetzung und Vorsitz (Art 69 Abs 1), die Vertretung des Bundeskanzlers (Art 69 Abs 2), die Beschlussfassung (Art 69 Abs 3: einstimmig, Umlauf, Beschlussfähigkeit), die Vertretung der Bundesminister und die Übertragung von Rat und Stimmrecht (Art 73), das Misstrauensvotum und die Enthebung (Art 74), das Recht auf Teilnahme an den Verhandlungen der Gesetzgebungskörper (Art 75), die Verantwortlichkeit und Anklage (Art 76), die Leitung der Bundesministerien (Art 77 Abs 3 und 4) und die Staatssekretäre (Art 78). Die Art 24 bis 55 (Nationalrat, Gesetzgebung) gehören zu einem anderen Paket: Die Mehrheit nach Art 31 und die Zahl der Mitglieder des Nationalrates werden aus den vorhandenen Modulen `BVG.Gesetzgebung` und `BVG.Verfassungsgesetz` genommen, die Minderheitsrechte der Geschäftsordnung aus `GOGNR.Minderheitsrechte`.

Zitate:
* **Art. 69 B-VG:**
  * Art 69 Abs 1 Satz 1: „Mit den obersten Verwaltungsgeschäften des Bundes sind, soweit diese nicht dem Bundespräsidenten übertragen sind, der Bundeskanzler, der Vizekanzler und die übrigen Bundesminister betraut.“
  * Art 69 Abs 1 Satz 2: „Sie bilden in ihrer Gesamtheit die Bundesregierung unter dem Vorsitz des Bundeskanzlers.“
  * Art 69 Abs 2 Satz 1: „Der Vizekanzler ist zur Vertretung des Bundeskanzlers in dessen gesamtem Wirkungsbereich berufen.“
  * Art 69 Abs 2 Satz 2: „Sind der Bundeskanzler und der Vizekanzler gleichzeitig verhindert, so wird der Bundeskanzler durch das dienstälteste, bei gleichem Dienstalter durch das an Jahren älteste, nicht verhinderte Mitglied der Bundesregierung vertreten.“
  * Art 69 Abs 3 Satz 1: „Die Bundesregierung fasst ihre Beschlüsse einstimmig.“
  * Art 69 Abs 3 Satz 2: „Eine Beschlussfassung im Umlaufweg ist zulässig.“
  * Art 69 Abs 3 Satz 3: „Tritt die Bundesregierung in persönlicher Anwesenheit ihrer Mitglieder zusammen, ist sie beschlussfähig, wenn mehr als die Hälfte ihrer Mitglieder anwesend ist.“
* **Art. 73 B-VG:**
  * Art 73 Abs 1 Satz 1: „Im Falle der zeitweiligen Verhinderung eines Bundesministers beauftragt dieser im Einvernehmen mit einem anderen Bundesminister diesen, einen ihm beigegebenen Staatssekretär oder einen leitenden Beamten des betreffenden Bundesministeriums mit seiner Vertretung; eine solche Beauftragung mit der Vertretung ist dem Bundespräsidenten und dem Bundeskanzler zur Kenntnis zu bringen.“
  * Art 73 Abs 1 Satz 2: „Ein Aufenthalt in einem anderen Mitgliedstaat der Europäischen Union gilt nicht als Verhinderung.“
  * Art 73 Abs 1 Satz 3: „Ist ein Bundesminister nicht in der Lage, einen Vertretungsauftrag im Sinne des ersten Satzes zu erteilen, so beauftragt der Bundeskanzler im Einvernehmen mit dem Vizekanzler einen anderen Bundesminister, einen dem verhinderten Bundesminister beigegebenen Staatssekretär oder einen leitenden Beamten des betreffenden Bundesministeriums mit dessen Vertretung; eine solche Beauftragung mit der Vertretung ist dem Bundespräsidenten zur Kenntnis zu bringen.“
  * Art 73 Abs 1 Satz 4: „Der Vertreter eines Bundesministers trägt die gleiche Verantwortung wie ein Bundesminister (Art. 76).“
  * Art 73 Abs 2: „Der zuständige Bundesminister kann die Befugnis, an den Tagungen des Rates teilzunehmen und in diesem Rahmen zu einem bestimmten Vorhaben die Verhandlungen zu führen und die Stimme abzugeben, einem anderen Bundesminister oder einem Staatssekretär übertragen.“
  * Art 73 Abs 3 Satz 1: „Ein Mitglied der Bundesregierung, das sich in einem anderen Mitgliedstaat der Europäischen Union aufhält, kann seine Angelegenheiten im Nationalrat oder Bundesrat durch einen ihm beigegebenen Staatssekretär oder einen anderen Bundesminister wahrnehmen lassen.“
  * Art 73 Abs 3 Satz 2: „Ein Mitglied der Bundesregierung, das nicht vertreten ist, kann sein Stimmrecht in der Bundesregierung einem anderen Bundesminister übertragen; seine Verantwortlichkeit wird dadurch nicht berührt.“
  * Art 73 Abs 3 Satz 3: „Das Stimmrecht kann nur einem Mitglied der Bundesregierung übertragen werden, das nicht bereits mit der Vertretung eines anderen Mitgliedes der Bundesregierung betraut ist und dem nicht schon ein Stimmrecht übertragen worden ist.“
* **Art. 74 B-VG:**
  * Art 74 Abs 1: „Versagt der Nationalrat der Bundesregierung oder einzelnen ihrer Mitglieder durch ausdrückliche Entschließung das Vertrauen, so ist die Bundesregierung oder der betreffende Bundesminister des Amtes zu entheben.“
  * Art 74 Abs 2 Satz 1: „Zu einem Beschluss des Nationalrates, mit dem das Vertrauen versagt wird, ist die Anwesenheit der Hälfte der Mitglieder des Nationalrates erforderlich.“
  * Art 74 Abs 2 Satz 2: „Doch ist, wenn es die im Bundesgesetz über die Geschäftsordnung des Nationalrates festgesetzte Anzahl der Mitglieder verlangt, die Abstimmung auf den zweitnächsten Werktag zu vertagen.“
  * Art 74 Abs 2 Satz 3: „Eine neuerliche Vertagung der Abstimmung kann nur durch Beschluss des Nationalrates erfolgen.“
  * Art 74 Abs 3: „Unbeschadet der dem Bundespräsidenten nach Art. 70 Abs. 1 sonst zustehenden Befugnis sind die Bundesregierung oder ihre einzelnen Mitglieder vom Bundespräsidenten in den gesetzlich bestimmten Fällen oder auf ihren Wunsch des Amtes zu entheben.“
* **Art. 75 B-VG:**
  * Art 75 Satz 1: „Die Mitglieder der Bundesregierung sowie die Staatssekretäre sind berechtigt, an allen Verhandlungen des Nationalrates, des Bundesrates und der Bundesversammlung sowie der Ausschüsse (Unterausschüsse) dieser Vertretungskörper teilzunehmen, jedoch an Verhandlungen des ständigen Unterausschusses des Hauptausschusses und der Untersuchungsausschüsse des Nationalrates nur auf besondere Einladung.“
  * Art 75 Satz 2: „Sie haben nach den näheren Bestimmungen des Bundesgesetzes über die Geschäftsordnung des Nationalrates sowie der Geschäftsordnung des Bundesrates das Recht, auf ihr Verlangen jedes Mal gehört zu werden.“
  * Art 75 Satz 3: „Der Nationalrat, der Bundesrat und die Bundesversammlung sowie deren Ausschüsse (Unterausschüsse) können die Anwesenheit der Mitglieder der Bundesregierung verlangen und diese um die Einleitung von Erhebungen ersuchen.“
* **Art. 76 B-VG:**
  * Art 76 Abs 1: „Die Mitglieder der Bundesregierung (Art. 69 und 71) sind dem Nationalrat gemäß Art. 142 verantwortlich.“
  * Art 76 Abs 2: „Zu einem Beschluss, mit dem eine Anklage gemäß Art. 142 erhoben wird, bedarf es der Anwesenheit von mehr als der Hälfte der Mitglieder.“
* **Art. 77 B-VG:**
  * Art 77 Abs 1: „Zur Besorgung der Geschäfte der Bundesverwaltung sind die Bundesministerien und die ihnen unterstellten Ämter berufen.“
  * Art 77 Abs 2: „Die Zahl der Bundesministerien, ihr Wirkungsbereich und ihre Einrichtung werden durch Bundesgesetz bestimmt.“
  * Art 77 Abs 3 Satz 1: „Mit der Leitung des Bundeskanzleramtes ist der Bundeskanzler, mit der Leitung der anderen Bundesministerien je ein Bundesminister betraut.“
  * Art 77 Abs 3 Satz 2: „Der Bundespräsident kann die sachliche Leitung bestimmter, zum Wirkungsbereich des Bundeskanzleramtes gehörender Angelegenheiten, und zwar auch einschließlich der Aufgaben der Personalverwaltung und der Organisation, unbeschadet des Fortbestandes ihrer Zugehörigkeit zum Bundeskanzleramt eigenen Bundesministern übertragen; solche Bundesminister haben bezüglich der betreffenden Angelegenheiten die Stellung eines zuständigen Bundesministers.“
  * Art 77 Abs 4: „Der Bundeskanzler und die übrigen Bundesminister können ausnahmsweise auch mit der Leitung eines zweiten Bundesministeriums betraut werden.“
* **Art. 78 B-VG:**
  * Art 78 Abs 1: „In besonderen Fällen können Bundesminister auch ohne gleichzeitige Betrauung mit der Leitung eines Bundesministeriums bestellt werden.“
  * Art 78 Abs 2 Satz 1: „Den Bundesministern können zur Unterstützung in der Geschäftsführung und zur parlamentarischen Vertretung Staatssekretäre beigegeben werden, die unter denselben Voraussetzungen und in gleicher Weise wie die Bundesminister bestellt werden und aus dem Amt scheiden.“
  * Art 78 Abs 2 Satz 2: „Der Bundeskanzler kann seine Angelegenheiten im Nationalrat und im Bundesrat im Einvernehmen mit dem Vizekanzler, der mit der Leitung eines Bundesministeriums betraut ist, durch einen Staatssekretär, der diesem beigegeben ist, wahrnehmen lassen.“
  * Art 78 Abs 2 Satz 3: „Der Vizekanzler, der mit der Leitung eines Bundesministeriums betraut ist, kann seine Angelegenheiten im Nationalrat und im Bundesrat im Einvernehmen mit dem Bundeskanzler durch einen Staatssekretär, der diesem beigegeben ist, wahrnehmen lassen.“
  * Art 78 Abs 3 Satz 1: „Der Bundesminister kann den Staatssekretär mit dessen Zustimmung auch mit der Besorgung bestimmter Aufgaben betrauen.“
  * Art 78 Abs 3 Satz 2: „Der Staatssekretär ist dem Bundesminister auch bei Erfüllung dieser Aufgaben unterstellt und an seine Weisungen gebunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: Art. 73, 75 und 78 je 0 Treffer (das heißt nur: unter dieser Norm ist nichts verzeichnet), Art. 69 (1 Treffer), Art. 74 und 76 (je 1 Treffer, derselbe Rechtssatz), Art. 77 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Art. 69, OGH **RS0053373** (`ECLI:AT:OGH0002:1984:RS0053373`, 1Ob35/84; 8ObA71/19b; 2020-04-24): »Verwaltungsrechtlich versteht man unter Einvernehmen, daß Entscheidungen nur im Einverständnis mit einem anderen Entscheidungsträger, dh nur mit dessen Zustimmung oder Genehmigung getroffen werden dürfen; zum Unterschied von der kollegialen Willensbildung und dem Vertragsabschluß wird die Maßnahme nach außen hin jedoch nur durch einen Entscheidungsträger gesetzt; es besteht also nur eine Bindung im Innenverhältnis unter den Entscheidungsträgern. Eine solche ist nur unter den obersten Organen der Vollziehung zulässig.« Das Modell: `Bundesregierung.einvernehmen_unter_obersten_organen` (das Einvernehmen des Art 73 Abs 1 verbindet oberste Organe der Vollziehung, bleibt im Innenverhältnis).
* Art. 74, OGH **RS0053524** (`ECLI:AT:OGH0002:1993:RS0053524`, 14Os125/92; 1993-10-12): »Zu den durch § 302 Abs 1 StGB geschützten Rechten zählen vor allem öffentliche Rechte. An einem solchen schädigt, wer eine konkrete (staatliche) Maßnahme vereitelt, wodurch die Erfüllung des bestimmten Zweckes hintangehalten werden soll, den der Staat (eine Gebietskörperschaft) mit der mißachteten Vorschrift erreichen will, und zwar gleichgültig, ob diese Vorschrift einen Parteienanspruch oder eine sonstige in der Rechtsordnung festgelegte staatliche Maßnahme betrifft. Hierher gehört jedenfalls auch das gesamte, dem Nationalrat zur rechtlichen Kontrolle der Vollziehung verfassungsgesetzlich garantierte Maßnahmenspektrum nach Art 74, 76, 142 und 143 B-VG.« Nicht modelliert: betrifft die Strafbarkeit nach § 302 StGB (Missbrauch der Amtsgewalt), nicht die Voraussetzungen des Art 74 oder 76; bei beiden Artikeln unter den Treffern.
* Art. 77, OGH **RS0014746** (`ECLI:AT:OGH0002:1979:RS0014746`, 5Ob766/78; 1Ob598/85; 1985-09-16): »Bedarf es bei Kaufverträgen über bewegliche Sachen gem einem BMF Erl. der Mitwirkung des BMF, handelt es sich um eine die interne Willensbildung regelnde Verwaltungsverordnung, die auf die gesetzlich festgelegte Vertretungsmacht des Bundeskanzlers ( BM ) ohne Einfluß ist, sodaß das rechte Können uneingeschränkt bleibt.« Nicht modelliert: betrifft die Vertretung des Bundes beim Kaufvertrag nach einem Erlass des Finanzministers; kein Beitrag zu den Voraussetzungen des Art 77.
* Art. 77, OGH **RS0033372** (`ECLI:AT:OGH0002:1979:RS0033372`, 5Ob766/78; 1Ob625/81; 1981-07-15): »Betrauung einer Person mit der Leitung der Staatsdruckerei durch den allein zuständigen Bundeskanzler als eines verantwortlichen Bundesministers (Art 77 B-VG) ist mangels besonderer gesetzlicher Regelung der Rechtsstellung dieses privatwirtschaftlichen Unternehmens der Republik Österreich als eine in den Rahmen der Privatwirtschaftsverwaltung gehörende privatrechtliche Bevollmächtigung zu beurteilen und zwar unbeschadet der beamtenrechtlichen Stellung des mit der Leitung des Unternehmens bestellten Generaldirektors. Generalhandlungsbevollmächtigter und nicht organschaftlicher Vertreter der Republik Österreich.« Nicht modelliert: betrifft die Rechtsstellung des Leiters der Staatsdruckerei in der Privatwirtschaftsverwaltung; kein Beitrag zu den Voraussetzungen des Art 77.

## Spannungen

Keine als Spannung geführt. Wortlautfragen ohne Rechtsprechung:
* Art 69 Abs 3 Satz 1 „einstimmig“: Ob eine Enthaltung die Einstimmigkeit hindert, sagt der Text nicht; das Modell führt beide Lesarten (`Bundesregierung.Lesart`, `Bundesregierung.beschluss_faelle`).
* Art 69 Abs 2 Satz 2 „dienstältestes“ Mitglied: Das Modell nimmt die Dauer der Mitgliedschaft in der Bundesregierung in Tagen (Annahme in `Bundesregierung.Mitglied`); bei gleichem Dienstalter das an Jahren älteste.
* Art 74 Abs 2 Satz 1 „die Hälfte der Mitglieder“: Das Modell liest „mindestens die Hälfte“ (91,5 aufgerundet auf 92 von 183; `Bundesregierung.vertrauenVersagt`, `Bundesregierung.vertrauen_grenzen`); die Mehrheit sagt Art 74 nicht, sie folgt unmittelbar aus Art 31 (Art 31 gilt, soweit das B-VG nichts anderes bestimmt; Art 74 Abs 2 bestimmt nur die Anwesenheit; den zweiten Vorbehalt des Art 31, die Geschäftsordnung, prüft das Modell nicht). Bei einer geraden Mitgliederzahl unterscheiden sich „die Hälfte“ und „mehr als die Hälfte“ (Art 76): `Bundesregierung.haelfte_gegen_mehr_als_haelfte`, mit der Mitgliederzahl als Parameter in `Bundesregierung.vertrauenVersagtBei`.
* Art 74 Abs 2 Satz 2 „Werktag“: Montag bis Samstag oder Montag bis Freitag (`Bundesregierung.WerktagLesart`, `Bundesregierung.werktag_lesarten`); der Feiertag ist Parameter.
* Art 76 Abs 2: Die Mehrheit nennt der Text nicht; sie folgt unmittelbar aus Art 31 (`Bundesregierung.anklageBeschlossen`, mit Mitgliederzahl als Parameter in `Bundesregierung.anklageBeschlossenBei`).
* Art 73 Abs 3 „Bundesminister“ gegenüber „Mitglied der Bundesregierung“: Das Modell folgt der Unterscheidung des Textes (`Bundesregierung.stimmrechtUebertragbar`).

## Befunde

* **Zusammensetzung und Vertretung (`Bundesregierung.mitgliedDerBundesregierung`, `Bundesregierung.vorsitz`, `Bundesregierung.zusammensetzung_faelle`, `Bundesregierung.vertreterDesBundeskanzlers`, `Bundesregierung.vertreter_faelle`, `Bundesregierung.vertreter_nicht_verhindert`):** Bundeskanzler, Vizekanzler und die übrigen Bundesminister bilden die Regierung, der Staatssekretär gehört nicht dazu; der Vizekanzler vertritt, sind beide verhindert, das dienstälteste, bei gleichem Dienstalter das an Jahren älteste nicht verhinderte Mitglied.
* **Beschlussfassung (`Bundesregierung.beschlussfaehig`, `Bundesregierung.einstimmig`, `Bundesregierung.beschlossen`, `Bundesregierung.beschluss_faelle`):** Beschlussfähig, wenn mehr als die Hälfte der Mitglieder anwesend ist (im Umlauf keine Anwesenheit nötig); einstimmig in zwei Lesarten.
* **Vertretung der Bundesminister (`Bundesregierung.auftragVoraussetzungen`, `Bundesregierung.auftrag_faelle`, `Bundesregierung.einvernehmen_unter_obersten_organen`, `Bundesregierung.kenntnisAn`, `Bundesregierung.vertreterVerantwortung`, `Bundesregierung.vertreter_wie_bundesminister`, `Bundesregierung.ratsbefugnisUebertragbar`, `Bundesregierung.wahrnehmungImParlament`, `Bundesregierung.stimmrechtUebertragbar`, `Bundesregierung.stimmrecht_faelle`, `Bundesregierung.uebertragung_faelle`):** Der Auftrag braucht Verhinderung, Einvernehmen und Kenntnisgabe; ein Aufenthalt in der Union ist keine Verhinderung; der Vertreter trägt dieselbe Verantwortung; das Stimmrecht ist nur einem Bundesminister übertragbar, der niemanden vertritt und noch keines erhalten hat.
* **Vertrauen (`Bundesregierung.vertrauenVersagt`, `Bundesregierung.vertrauenVersagtBei`, `Bundesregierung.anklageBeschlossenBei`, `Bundesregierung.haelfte_gegen_mehr_als_haelfte`, `Bundesregierung.einstimmig_und_anklage_faelle`, `Bundesregierung.vertrauen_grenzen`, `Bundesregierung.vertrauen_staerker_als_art31`, `Bundesregierung.enthebungGeboten`, `Bundesregierung.enthebungAufWunschOderGesetz`, `Bundesregierung.enthebung_faelle`, `Bundesregierung.istWerktag`, `Bundesregierung.naechsterWerktag`, `Bundesregierung.zweitnaechsterWerktag`, `Bundesregierung.vertagung`, `Bundesregierung.vertagung_faelle`):** Die Anwesenheit der Hälfte der Mitglieder und eine Mehrheit der Stimmen; die Abstimmung wird auf Verlangen eines Fünftels auf den zweitnächsten Werktag vertagt, eine zweite Vertagung nur durch Beschluss.
* **Teilnahme und Verantwortlichkeit (`Bundesregierung.teilnahmeberechtigt`, `Bundesregierung.anwesenheitVerlangbar`, `Bundesregierung.teilnahme_faelle`, `Bundesregierung.verantwortlichDemNationalrat`, `Bundesregierung.verantwortung_wie_art71`, `Bundesregierung.anklageBeschlossen`, `Bundesregierung.anklage_grenzen`):** Teilnahme an allen Verhandlungen, außer im ständigen Unterausschuss und in Untersuchungsausschüssen ohne Einladung; Anklage mit mehr als der Hälfte der Mitglieder anwesend.
* **Ministerien und Staatssekretäre (`Bundesregierung.leitungMoeglich`, `Bundesregierung.leitung_faelle`, `Bundesregierung.stellungZustaendigerMinister`, `Bundesregierung.sachliche_leitung_faelle`, `Bundesregierung.wahrnehmungDurchStaatssekretaer`, `Bundesregierung.aktFuerStaatssekretaer`, `Bundesregierung.staatssekretaer_wie_minister`, `Bundesregierung.betrauungMitAufgaben`, `Bundesregierung.weisungsgebunden`, `Bundesregierung.weisungsbindung_unveraendert`, `Bundesregierung.staatssekretaer_faelle`):** Ein Bundesminister leitet in der Regel ein Ministerium, zwei nur ausnahmsweise; die Übertragung der sachlichen Leitung lässt die Zugehörigkeit zum Bundeskanzleramt unberührt; der Staatssekretär wird wie ein Bundesminister bestellt und bleibt weisungsgebunden.

**Annahmen:** (1) Dienstalter ist die Dauer der Mitgliedschaft in Tagen. (2) Der Feiertag ist Parameter. (3) Wertungen sind `Wertung` oder `Option`; wo der Text schweigt, `offen` oder `none`.

**Mutationstest:** 178 Mutanten, 157 gültig, 153 getötet. Vier gleichbedeutende Überlebende: In `Bundesregierung.anklageBeschlossen` ersetzt ein Mutant den Aufruf durch `Bundesregierung.vertrauenVersagtBei`, das sich bei 183 Mitgliedern (ungerade) nicht unterscheidet; die Unterscheidung „die Hälfte“ gegen „mehr als die Hälfte“ ist deshalb an der geraden Zahl 10 geprüft (`Bundesregierung.haelfte_gegen_mehr_als_haelfte`). In `Bundesregierung.naechsterWerktag` ändert die Suchweite von 9 bis 11 Tagen nichts, weil höchstens drei Tage in Folge keine Werktage sind. `Bundesregierung.zweitnaechsterWerktag` hat keinen gültigen Mutanten (Verkettung von `Bundesregierung.naechsterWerktag`), geprüft durch `Bundesregierung.werktag_lesarten`. Der Satz `Bundesregierung.einvernehmen_unter_obersten_organen` hängt nur an `Vollziehung.einvernehmenZulaessig`, einer Definition eines anderen Moduls.

## Nicht modelliert

* @nicht-modelliert art75/t1/satz2: Das Recht auf Gehör richtet sich nach den näheren Bestimmungen der Geschäftsordnungen von Nationalrat und Bundesrat; der Inhalt steht nicht im B-VG.
* @nicht-modelliert art77/abs1: Einrichtung der Bundesministerien und der ihnen unterstellten Ämter: Organisationsnorm ohne Voraussetzung, Frist oder Ausnahme.
* @nicht-modelliert art77/abs2: Verweis an das Bundesgesetz für Zahl, Wirkungsbereich und Einrichtung der Bundesministerien (Bundesministeriengesetz); der Inhalt steht nicht im B-VG.
* Die Geschäftsordnung der Bundesregierung, das Bundesministeriengesetz, das Verfahren vor dem Verfassungsgerichtshof (Art 142) und die Strafbarkeit nach § 302 StGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 69, 73 bis 78 B-VG: Zusammensetzung, Vertretung, Beschlussfassung, Vertrauensversagung und Vertagung, Teilnahme an Verhandlungen, Anklage, Leitung der Ministerien, Staatssekretäre | `vertreter_faelle`, `beschluss_faelle`, `auftrag_faelle`, `vertrauen_grenzen`, `vertagung_faelle`, `anklage_grenzen`, `staatssekretaer_faelle`

namespace AustrianLawLean.BVG.Bundesregierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ### Art 69: Zusammensetzung, Vertretung des Bundeskanzlers, Beschlüsse -/

/-- Die Ämter, die Art 69 Abs 1 und Art 78 Abs 2 unterscheiden. -/
inductive Amt where
  | bundeskanzler
  | vizekanzler
  | bundesminister
  | staatssekretaer
  /-- Jedes andere Amt. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Art 69 Abs 1 Satz 1 und 2: Mit den obersten Verwaltungsgeschäften des Bundes sind, soweit sie nicht dem Bundespräsidenten übertragen sind, der Bundeskanzler, der Vizekanzler und die übrigen Bundesminister betraut; sie
    bilden in ihrer Gesamtheit die Bundesregierung. Ein Staatssekretär gehört nicht dazu: Art 69 Abs 1 nennt ihn nicht, und Art 78 Abs 2 gibt Staatssekretäre den Bundesministern „bei“ (`nein`); andere Ämter: `offen`.
    @key art69/abs1/satz1
    @key art69/abs1/satz2 -/
def mitgliedDerBundesregierung : Amt → Wertung
  | .bundeskanzler | .vizekanzler | .bundesminister => ja
  | .staatssekretaer => nein
  | .sonstiges => offen

/-- Art 69 Abs 1 Satz 2: Der Vorsitz in der Bundesregierung liegt beim Bundeskanzler.
    @key art69/abs1/satz2 -/
def vorsitz : Amt := .bundeskanzler

/-- Drei Ämter bilden die Regierung, der Staatssekretär nicht; der Vorsitz gehört dem Bundeskanzler. -/
theorem zusammensetzung_faelle :
    mitgliedDerBundesregierung .bundeskanzler = ja ∧ mitgliedDerBundesregierung .vizekanzler = ja ∧ mitgliedDerBundesregierung .bundesminister = ja ∧
    mitgliedDerBundesregierung .staatssekretaer = nein ∧ mitgliedDerBundesregierung .sonstiges = offen ∧ mitgliedDerBundesregierung vorsitz = ja ∧ vorsitz = .bundeskanzler := by decide

/-- Ein Mitglied der Bundesregierung für die Vertretung des Bundeskanzlers. `nr`: Kennung, `dienstalter`: Dauer der Mitgliedschaft in der Bundesregierung in Tagen (Annahme: „Dienstalter“ ist die Dauer
    im Amt), `lebensalter`: Alter in Tagen, `verhindert`: Ist das Mitglied verhindert. -/
structure Mitglied where
  nr : Nat
  dienstalter : Nat
  lebensalter : Nat
  verhindert : Bool
  deriving DecidableEq, Repr

/-- Wer den Bundeskanzler vertritt. -/
inductive Vertreter where
  /-- Der Bundeskanzler ist nicht verhindert. -/
  | keineVertretung
  /-- Der Vizekanzler (Art 69 Abs 2 Satz 1). -/
  | vizekanzler
  /-- Das Mitglied mit dieser Kennung (Art 69 Abs 2 Satz 2). -/
  | mitglied (nr : Nat)
  /-- Der Text bestimmt niemanden: kein nicht verhindertes Mitglied, oder mehrere mit gleichem Dienstalter und gleichem Lebensalter. -/
  | nichtBestimmt
  deriving DecidableEq, Repr

/-- Das Mitglied `a` geht dem Mitglied `b` vor: das größere Dienstalter, bei gleichem Dienstalter das größere Lebensalter („an Jahren älteste“). -/
def geht_vor (a b : Mitglied) : Bool :=
  decide (b.dienstalter < a.dienstalter ∨ (a.dienstalter = b.dienstalter ∧ b.lebensalter < a.lebensalter))

/-- Die nicht verhinderten Mitglieder, denen kein anderes nicht verhindertes Mitglied vorgeht. -/
def vorrangige (mitglieder : List Mitglied) : List Mitglied :=
  let frei := mitglieder.filter (fun m => !m.verhindert)
  frei.filter (fun m => frei.all (fun o => !geht_vor o m))

/-- Art 69 Abs 2: Der Vizekanzler ist zur Vertretung des Bundeskanzlers berufen. Sind beide gleichzeitig verhindert, vertritt das dienstälteste, bei gleichem Dienstalter das an Jahren älteste, nicht
    verhinderte Mitglied der Bundesregierung (`mitglieder`: die Mitglieder der Bundesregierung). Gibt es nicht genau ein solches Mitglied, bestimmt der Text niemanden (`nichtBestimmt`).
    @key art69/abs2/satz1
    @key art69/abs2/satz2 -/
def vertreterDesBundeskanzlers (bundeskanzlerVerhindert vizekanzlerVerhindert : Bool) (mitglieder : List Mitglied) : Vertreter :=
  if !bundeskanzlerVerhindert then .keineVertretung
  else if !vizekanzlerVerhindert then .vizekanzler
  else
    match vorrangige mitglieder with
    | [m] => .mitglied m.nr
    | _ => .nichtBestimmt

/-- Drei Mitglieder: Das dienstälteste vertritt (Nr 2 vor Nr 1); bei gleichem Dienstalter das ältere (Nr 3 vor Nr 1); ein verhindertes Mitglied zählt nicht; bei gleichem Dienstalter und Alter
    ist niemand bestimmt; ohne nicht verhindertes Mitglied auch nicht. -/
theorem vertreter_faelle :
    vertreterDesBundeskanzlers true false [] = .vizekanzler ∧ vertreterDesBundeskanzlers false true [] = .keineVertretung ∧
    vertreterDesBundeskanzlers true true [⟨1, 100, 20000, false⟩, ⟨2, 200, 18000, false⟩] = .mitglied 2 ∧
    vertreterDesBundeskanzlers true true [⟨1, 100, 20000, false⟩, ⟨3, 100, 21000, false⟩] = .mitglied 3 ∧
    vertreterDesBundeskanzlers true true [⟨1, 100, 20000, false⟩, ⟨2, 200, 18000, true⟩] = .mitglied 1 ∧
    vertreterDesBundeskanzlers true true [⟨1, 100, 20000, false⟩, ⟨2, 100, 20000, false⟩] = .nichtBestimmt ∧
    vertreterDesBundeskanzlers true true [⟨1, 100, 20000, true⟩] = .nichtBestimmt ∧
    vertreterDesBundeskanzlers true true [⟨1, 100, 20000, false⟩] = .mitglied 1 := by decide

/-- Wer vertritt, ist nicht verhindert und gehört zu den Mitgliedern. -/
theorem vertreter_nicht_verhindert (b v : Bool) (ms : List Mitglied) (n : Nat) (h : vertreterDesBundeskanzlers b v ms = .mitglied n) :
    ∃ m ∈ ms, m.nr = n ∧ m.verhindert = false := by
  unfold vertreterDesBundeskanzlers at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · rename_i m hm
        have hm' : m ∈ vorrangige ms := by rw [hm]; simp
        unfold vorrangige at hm'
        rw [List.mem_filter, List.mem_filter] at hm'
        refine ⟨m, hm'.1.1, ?_, ?_⟩
        · simpa using h
        · simpa using hm'.1.2
      · simp at h

/-- Die Art der Beschlussfassung der Bundesregierung. -/
inductive Beschlussform where
  /-- Die Mitglieder treten in persönlicher Anwesenheit zusammen (Satz 3). -/
  | zusammentritt
  /-- Beschlussfassung im Umlaufweg (Satz 2). -/
  | umlauf
  deriving DecidableEq, Repr

/-- Wie „einstimmig“ (Art 69 Abs 3 Satz 1) zu lesen ist (Wortlautfrage ohne Rechtsprechung). -/
inductive Lesart where
  /-- Keine Gegenstimme (und mindestens eine Ja-Stimme). -/
  | keineGegenstimme
  /-- Alle Abstimmenden, also alle Anwesenden bzw. beim Umlauf alle Mitglieder, stimmen dafür. -/
  | alleDafuer
  deriving DecidableEq, Repr

/-- Art 69 Abs 3 Satz 3: Tritt die Bundesregierung in persönlicher Anwesenheit zusammen, ist sie beschlussfähig, wenn mehr als die Hälfte ihrer Mitglieder (`mitglieder`) anwesend ist. Für den Umlauf
    nennt der Text kein Anwesenheitserfordernis.
    @key art69/abs3/satz2
    @key art69/abs3/satz3 -/
def beschlussfaehig (form : Beschlussform) (mitglieder anwesend : Nat) : Bool :=
  match form with
  | .zusammentritt => decide (mitglieder < 2 * anwesend)
  | .umlauf => true

/-- Art 69 Abs 3 Satz 1: Die Bundesregierung fasst ihre Beschlüsse einstimmig. `abstimmende`: beim Zusammentritt die Zahl der Anwesenden, beim Umlauf die der Mitglieder. Die Ja- und Nein-Stimmen
    zählen nur Abstimmende; der Rest enthält sich.
    @key art69/abs3/satz1 -/
def einstimmig (l : Lesart) (abstimmende ja nein : Nat) : Bool :=
  match l with
  | .keineGegenstimme => decide (0 < ja ∧ nein = 0)
  | .alleDafuer => decide (0 < abstimmende ∧ ja = abstimmende ∧ nein = 0)

/-- Beschluss der Bundesregierung: beschlussfähig und einstimmig. -/
def beschlossen (l : Lesart) (form : Beschlussform) (mitglieder anwesend ja nein : Nat) : Bool :=
  beschlussfaehig form mitglieder anwesend &&
    einstimmig l (match form with | .zusammentritt => anwesend | .umlauf => mitglieder) ja nein

/-- Bei 14 Mitgliedern: Mehr als die Hälfte heißt 8 Anwesende, 7 genügen nicht; beim Umlauf gibt es kein Anwesenheitserfordernis. Eine Enthaltung trennt die Lesarten: 8 Anwesende, 7 Ja, eine
    Enthaltung, keine Gegenstimme. -/
theorem beschluss_faelle :
    beschlossen .alleDafuer .zusammentritt 14 8 8 0 = true ∧ beschlossen .alleDafuer .zusammentritt 14 7 7 0 = false ∧
    beschlossen .alleDafuer .zusammentritt 14 8 7 0 = false ∧ beschlossen .keineGegenstimme .zusammentritt 14 8 7 0 = true ∧
    beschlossen .keineGegenstimme .zusammentritt 14 8 7 1 = false ∧ beschlossen .alleDafuer .umlauf 14 0 14 0 = true ∧
    beschlossen .alleDafuer .umlauf 14 0 13 0 = false ∧ beschlossen .keineGegenstimme .umlauf 14 0 13 0 = true := by decide

/-! ### Art 73: Vertretung der Bundesminister -/

/-- Der Grund der Abwesenheit des Bundesministers. -/
inductive Verhinderungsgrund where
  /-- Ein Aufenthalt in einem anderen Mitgliedstaat der Europäischen Union (Satz 2: keine Verhinderung). -/
  | aufenthaltInEU
  /-- Jede andere (zeitweilige) Verhinderung. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer beauftragt wird. -/
inductive Beauftragter where
  /-- Ein anderer Bundesminister. -/
  | andererBundesminister
  /-- Ein dem verhinderten Bundesminister beigegebener Staatssekretär. -/
  | beigegebenerStaatssekretaer
  /-- Ein leitender Beamter des betreffenden Bundesministeriums. -/
  | leitenderBeamter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer den Vertretungsauftrag erteilt. -/
inductive Beauftragender where
  /-- Der verhinderte Bundesminister selbst (Satz 1). -/
  | minister
  /-- Der Bundeskanzler, wenn der Minister dazu nicht in der Lage ist (Satz 3). -/
  | bundeskanzler
  deriving DecidableEq, Repr

/-- Der Vertretungsauftrag nach Art 73 Abs 1 Satz 1 und 3. `ministerKannBeauftragen`: Der Bundesminister ist in der Lage, den Auftrag zu erteilen. `einvernehmen`: im Einvernehmen mit einem anderen
    Bundesminister (Satz 1) bzw. mit dem Vizekanzler (Satz 3). `gehoertDazu`: Der Staatssekretär ist ihm beigegeben, der Beamte gehört zum betreffenden Bundesministerium. -/
structure Auftrag where
  beauftragender : Beauftragender
  grund : Verhinderungsgrund
  ministerKannBeauftragen : Bool
  einvernehmen : Bool
  beauftragter : Beauftragter
  gehoertDazu : Bool
  deriving DecidableEq, Repr

/-- Art 73 Abs 1 Satz 1 bis 3: Sind die Voraussetzungen des Vertretungsauftrags erfüllt? `ja`: alle; `nein`: eine fehlt (ein Aufenthalt in der Union ist keine Verhinderung; der Minister
    beauftragt nur, wenn er dazu in der Lage ist, der Bundeskanzler nur, wenn nicht; ohne Einvernehmen); `offen`: Der Beauftragte ist nicht einer der genannten oder gehört nicht dazu.
    Feststehend schlägt offen: Fehlt eine feststehende Voraussetzung, ist das Ergebnis `nein`, auch wenn der Beauftragte offen wäre.
    @key art73/abs1/satz1
    @key art73/abs1/satz2
    @key art73/abs1/satz3 -/
def auftragVoraussetzungen (a : Auftrag) : Wertung :=
  let verhindert := a.grund != .aufenthaltInEU
  let beauftragerPasst :=
    match a.beauftragender with
    | .minister => a.ministerKannBeauftragen
    | .bundeskanzler => !a.ministerKannBeauftragen
  if !verhindert || !beauftragerPasst || !a.einvernehmen then nein
  else
    match a.beauftragter with
    | .andererBundesminister => ja
    | .beigegebenerStaatssekretaer | .leitenderBeamter => if a.gehoertDazu then ja else offen
    | .sonstiger => offen

/-- Grenzfälle: Der Aufenthalt in der Union ist keine Verhinderung; ohne Einvernehmen ist der Auftrag unzulässig; der Bundeskanzler beauftragt nur, wenn der Minister nicht dazu in der Lage ist;
    ein Staatssekretär eines anderen Ministers bleibt offen. -/
theorem auftrag_faelle :
    auftragVoraussetzungen ⟨.minister, .sonstiger, true, true, .andererBundesminister, false⟩ = ja ∧
    auftragVoraussetzungen ⟨.minister, .aufenthaltInEU, true, true, .andererBundesminister, false⟩ = nein ∧
    auftragVoraussetzungen ⟨.minister, .sonstiger, true, false, .andererBundesminister, false⟩ = nein ∧
    auftragVoraussetzungen ⟨.minister, .sonstiger, false, true, .andererBundesminister, false⟩ = nein ∧
    auftragVoraussetzungen ⟨.bundeskanzler, .sonstiger, false, true, .leitenderBeamter, true⟩ = ja ∧
    auftragVoraussetzungen ⟨.bundeskanzler, .sonstiger, true, true, .leitenderBeamter, true⟩ = nein ∧
    auftragVoraussetzungen ⟨.minister, .sonstiger, true, true, .beigegebenerStaatssekretaer, false⟩ = offen ∧
    auftragVoraussetzungen ⟨.minister, .sonstiger, true, true, .sonstiger, true⟩ = offen ∧
    auftragVoraussetzungen ⟨.minister, .aufenthaltInEU, true, true, .sonstiger, true⟩ = nein := by decide

/-- OGH RS0053373: Ein Einvernehmen als Bindung im Innenverhältnis ist nur unter den obersten Organen der Vollziehung zulässig. Das Einvernehmen des Art 73 Abs 1 Satz 1 und 3 (Bundesminister mit einem anderen
    Bundesminister, Bundeskanzler mit dem Vizekanzler) liegt unter obersten Organen; ein Einvernehmen mit einem leitenden Beamten (kein oberstes Organ) wäre nach dem Rechtssatz unzulässig
    (`Vollziehung.einvernehmenZulaessig`). -/
theorem einvernehmen_unter_obersten_organen :
    Vollziehung.einvernehmenZulaessig .bundesminister .bundesminister = none ∧
    Vollziehung.einvernehmenZulaessig .bundesminister .sonstigesOrgan = some false := by decide

/-- Art 73 Abs 1 Satz 1 und 3: Dem Bundespräsidenten und dem Bundeskanzler (Satz 1) bzw. nur dem Bundespräsidenten (Satz 3) ist der Auftrag zur Kenntnis zu bringen: (Bundespräsident, Bundeskanzler).
    @key art73/abs1/satz1
    @key art73/abs1/satz3 -/
def kenntnisAn : Beauftragender → Bool × Bool
  | .minister => (true, true)
  | .bundeskanzler => (true, false)

/-- Art 73 Abs 1 Satz 4: Der Vertreter eines Bundesministers trägt die gleiche Verantwortung wie ein Bundesminister (Art 76): `ja` für den Vertreter, sonst `offen`.
    @key art73/abs1/satz4 -/
def vertreterVerantwortung (istVertreter : Bool) : Wertung :=
  if istVertreter then ja else offen

/-- Der Vertreter steht dem Bundesminister gleich. -/
theorem vertreter_wie_bundesminister :
    vertreterVerantwortung true = Regierungsbildung.ministerVerantwortung .bundesminister ∧ vertreterVerantwortung false = offen ∧
    kenntnisAn .minister = (true, true) ∧ kenntnisAn .bundeskanzler = (true, false) := ⟨rfl, rfl, rfl, rfl⟩

/-- Wem die Teilnahme am Rat oder die Stimme in der Bundesregierung übertragen wird. -/
inductive Empfaenger where
  /-- Ein anderer Bundesminister. -/
  | andererBundesminister
  /-- Ein Staatssekretär. -/
  | staatssekretaer
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art 73 Abs 2: Der zuständige Bundesminister kann die Befugnis, an den Tagungen des Rates teilzunehmen und zu einem bestimmten Vorhaben zu verhandeln und die Stimme abzugeben, einem anderen
    Bundesminister oder einem Staatssekretär übertragen (`ja`); sonst sagt der Text nichts (`offen`).
    @key art73/abs2 -/
def ratsbefugnisUebertragbar (zustaendigerMinister : Bool) : Empfaenger → Wertung
  | .andererBundesminister | .staatssekretaer => if zustaendigerMinister then ja else offen
  | .sonstiger => offen

/-- Art 73 Abs 3 Satz 1: Hält sich ein Mitglied der Bundesregierung in einem anderen Mitgliedstaat der Union auf, kann es seine Angelegenheiten im Nationalrat oder Bundesrat durch einen ihm
    beigegebenen Staatssekretär oder einen anderen Bundesminister wahrnehmen lassen (`ja`); andere Beauftragte nennt der Satz nicht (`offen`).
    @key art73/abs3/satz1 -/
def wahrnehmungImParlament (aufenthaltInAnderemMitgliedstaat : Bool) : Beauftragter → Wertung
  | .andererBundesminister | .beigegebenerStaatssekretaer => if aufenthaltInAnderemMitgliedstaat then ja else offen
  | .leitenderBeamter | .sonstiger => offen

/-- Art 73 Abs 3 Satz 2 und 3: Ein nicht vertretenes Mitglied kann sein Stimmrecht in der Bundesregierung einem anderen Bundesminister übertragen; nur einem Mitglied der Bundesregierung, das nicht bereits
    mit der Vertretung eines anderen Mitgliedes betraut ist und dem nicht schon ein Stimmrecht übertragen worden ist. Sind alle Voraussetzungen erfüllt? Die Verantwortlichkeit bleibt unberührt.
    @key art73/abs3/satz2
    @key art73/abs3/satz3 -/
def stimmrechtUebertragbar (uebertragendesMitgliedVertreten : Bool) (e : Empfaenger) (empfaengerVertrittAnderes empfaengerHatSchonStimmrecht : Bool) : Bool :=
  !uebertragendesMitgliedVertreten && e == .andererBundesminister && !empfaengerVertrittAnderes && !empfaengerHatSchonStimmrecht

/-- Jede Voraussetzung einzeln: ein nicht vertretenes Mitglied, ein Bundesminister (kein Staatssekretär), der niemanden vertritt und noch kein Stimmrecht erhalten hat. -/
theorem stimmrecht_faelle :
    stimmrechtUebertragbar false .andererBundesminister false false = true ∧ stimmrechtUebertragbar true .andererBundesminister false false = false ∧
    stimmrechtUebertragbar false .staatssekretaer false false = false ∧ stimmrechtUebertragbar false .andererBundesminister true false = false ∧
    stimmrechtUebertragbar false .andererBundesminister false true = false := by decide

/-- Die Fälle der Befugnis zum Rat und der Wahrnehmung im Parlament. -/
theorem uebertragung_faelle :
    ratsbefugnisUebertragbar true .staatssekretaer = ja ∧ ratsbefugnisUebertragbar true .sonstiger = offen ∧ ratsbefugnisUebertragbar false .andererBundesminister = offen ∧
    wahrnehmungImParlament true .beigegebenerStaatssekretaer = ja ∧ wahrnehmungImParlament false .beigegebenerStaatssekretaer = offen ∧
    wahrnehmungImParlament true .leitenderBeamter = offen := by decide

/-! ### Art 74: Misstrauen -/

/-- Art 74 Abs 2 Satz 1: Zu einem Beschluss des Nationalrates, mit dem das Vertrauen versagt wird, ist die Anwesenheit der Hälfte der Mitglieder erforderlich. „Die Hälfte“ lesen wir als mindestens die Hälfte
    (bei 183 Mitgliedern 92). Die Mehrheit regelt Art 74 nicht; es gilt Art 31 (mehr Ja- als Nein-Stimmen, siehe `Gesetzgebung.beschlussEinfach`), nur die Anwesenheit ist verschärft.
    @key art74/abs2/satz1 -/
def vertrauenVersagtBei (mitglieder anwesend ja nein : Nat) : Bool :=
  decide (mitglieder ≤ 2 * anwesend ∧ nein < ja ∧ ja + nein ≤ anwesend)

/-- Art 74 Abs 2 Satz 1 für den Nationalrat mit seiner Mitgliederzahl (`Verfassungsgesetz.mitglieder`). -/
def vertrauenVersagt (anwesend ja nein : Nat) : Bool :=
  vertrauenVersagtBei Verfassungsgesetz.mitglieder anwesend ja nein

/-- Grenzfälle bei 183 Mitgliedern: 91 Anwesende genügen nicht, 92 schon; gleich viele Ja- wie Nein-Stimmen genügen nicht. -/
theorem vertrauen_grenzen :
    vertrauenVersagt 92 50 42 = true ∧ vertrauenVersagt 91 50 41 = false ∧ vertrauenVersagt 92 46 46 = false ∧ vertrauenVersagt 92 47 45 = true ∧
    vertrauenVersagt 183 0 0 = false := by decide

/-- Wo Art 31 genügt, braucht Art 74 mehr Anwesenheit: Jede Vertrauensversagung erfüllt auch Art 31. -/
theorem vertrauen_staerker_als_art31 (a j n : Nat) (h : vertrauenVersagt a j n = true) : Gesetzgebung.beschlussEinfach a j n = true := by
  unfold vertrauenVersagt at h
  unfold Gesetzgebung.beschlussEinfach
  have h' := of_decide_eq_true h
  have hm : Verfassungsgesetz.mitglieder = 183 := rfl
  apply decide_eq_true
  rw [hm] at h' ⊢
  omega

/-- Art 74 Abs 1: Versagt der Nationalrat durch ausdrückliche Entschließung der Bundesregierung oder einzelnen Mitgliedern das Vertrauen, ist die Bundesregierung oder der Bundesminister des Amtes zu entheben
    (`some true`); ohne ausdrückliche Entschließung oder Beschluss greift der Absatz nicht (`none`).
    @key art74/abs1 -/
def enthebungGeboten (ausdruecklicheEntschliessung beschlossen : Bool) : Option Bool :=
  if ausdruecklicheEntschliessung && beschlossen then some true else none

/-- Art 74 Abs 3: Die Bundesregierung oder ihre Mitglieder sind in den gesetzlich bestimmten Fällen oder auf ihren Wunsch vom Bundespräsidenten des Amtes zu entheben (`some true`); sonst
    sagt der Absatz nichts (`none`).
    @key art74/abs3 -/
def enthebungAufWunschOderGesetz (wunsch gesetzlicherFall : Bool) : Option Bool :=
  if wunsch || gesetzlicherFall then some true else none

/-- Beide Gründe der Enthebung und das Fehlen jedes Grundes. -/
theorem enthebung_faelle :
    enthebungGeboten true true = some true ∧ enthebungGeboten false true = none ∧ enthebungGeboten true false = none ∧
    enthebungAufWunschOderGesetz true false = some true ∧ enthebungAufWunschOderGesetz false true = some true ∧ enthebungAufWunschOderGesetz false false = none := by decide

/-- Die Lesart von „Werktag“ in Art 74 Abs 2 Satz 2 (Wortlautfrage ohne Rechtsprechung). -/
inductive WerktagLesart where
  /-- Montag bis Samstag, ohne Feiertage. -/
  | montagBisSamstag
  /-- Montag bis Freitag, ohne Feiertage. -/
  | montagBisFreitag
  deriving DecidableEq, Repr

/-- Ein Werktag nach der Lesart; `feiertag` ist Parameter. `Datum.wochentag`: 0 Montag bis 6 Sonntag. -/
def istWerktag (l : WerktagLesart) (feiertag : Datum → Bool) (d : Datum) : Bool :=
  !feiertag d &&
    match l with
    | .montagBisSamstag => decide (Datum.wochentag d ≠ 6)
    | .montagBisFreitag => decide (Datum.wochentag d < 5)

/-- Der nächste Werktag nach `d` (`d` zählt nicht mit; höchstens zehn Tage Abstand). -/
def naechsterWerktag (l : WerktagLesart) (feiertag : Datum → Bool) (d : Datum) : Datum :=
  let k := ((List.range 10).find? fun i => istWerktag l feiertag (Datum.plusTage d (i + 1))).getD 0
  Datum.plusTage d (k + 1)

/-- Art 74 Abs 2 Satz 2: Der zweitnächste Werktag nach `d`, auf den die Abstimmung zu vertagen ist.
    @key art74/abs2/satz2 -/
def zweitnaechsterWerktag (l : WerktagLesart) (feiertag : Datum → Bool) (d : Datum) : Datum :=
  naechsterWerktag l feiertag (naechsterWerktag l feiertag d)

/-- Ein Verlangen am Donnerstag, dem 21. Oktober 2027: Der zweitnächste Werktag ist der Samstag (Montag bis Samstag) bzw. der Montag (Montag bis Freitag); am Freitag, dem 22. Oktober der Montag bzw. der Dienstag;
    mit einem Feiertag am Montag, dem 25. Oktober, ist es nach der zweiten Lesart der Mittwoch. -/
theorem werktag_lesarten :
    zweitnaechsterWerktag .montagBisSamstag (fun _ => false) ⟨2027, 10, 21⟩ = ⟨2027, 10, 23⟩ ∧
    zweitnaechsterWerktag .montagBisFreitag (fun _ => false) ⟨2027, 10, 21⟩ = ⟨2027, 10, 25⟩ ∧
    zweitnaechsterWerktag .montagBisSamstag (fun _ => false) ⟨2027, 10, 22⟩ = ⟨2027, 10, 25⟩ ∧
    zweitnaechsterWerktag .montagBisFreitag (fun _ => false) ⟨2027, 10, 22⟩ = ⟨2027, 10, 26⟩ ∧
    zweitnaechsterWerktag .montagBisFreitag (fun d => d.monat == 10 && d.tag == 25) ⟨2027, 10, 22⟩ = ⟨2027, 10, 27⟩ := by decide +kernel

/-- Die Vertagung der Abstimmung nach Art 74 Abs 2 Satz 2 und 3: Die erste Vertagung auf den zweitnächsten Werktag, wenn es die im Bundesgesetz über die Geschäftsordnung festgesetzte Anzahl verlangt
    (ein Fünftel der Abgeordneten, § 67 Abs 1 GOG-NR, `GOGNR.Minderheitsrechte`): `ja`; verlangt es eine kleinere Zahl, regelt der Satz nichts (`offen`). Eine neuerliche Vertagung kann nur durch
    Beschluss des Nationalrates erfolgen: ohne Beschluss `nein`, mit Beschluss `ja`.
    @key art74/abs2/satz2
    @key art74/abs2/satz3 -/
def vertagung (bisherigeVertagungen verlangende : Nat) (beschluss : Bool) : Wertung :=
  if bisherigeVertagungen = 0 then
    (if GOGNR.Minderheitsrechte.ausgeuebt .vertagung verlangende then ja else offen)
  else
    (if beschluss then ja else nein)

/-- Grenzfälle: Ein Fünftel von 183 sind 37 Abgeordnete (36 genügen nicht); die zweite Vertagung nur durch Beschluss, auch wenn mehr als ein Fünftel verlangt. -/
theorem vertagung_faelle :
    vertagung 0 37 false = ja ∧ vertagung 0 36 false = offen ∧ vertagung 0 36 true = offen ∧
    vertagung 1 183 false = nein ∧ vertagung 1 0 true = ja := by decide

/-! ### Art 75 und 76: Teilnahme, Verantwortlichkeit -/

/-- Die Gremien, an deren Verhandlungen die Mitglieder der Bundesregierung teilnehmen. -/
inductive Gremium where
  /-- Der Nationalrat, der Bundesrat oder die Bundesversammlung. -/
  | vertretungskoerper
  /-- Ein Ausschuss oder Unterausschuss dieser Körper, nicht der folgenden. -/
  | ausschuss
  /-- Der ständige Unterausschuss des Hauptausschusses. -/
  | staendigerUnterausschuss
  /-- Ein Untersuchungsausschuss des Nationalrates. -/
  | untersuchungsausschuss
  deriving DecidableEq, Repr

/-- Art 75 Satz 1: Die Mitglieder der Bundesregierung und die Staatssekretäre sind berechtigt, an allen Verhandlungen teilzunehmen, jedoch an denen des ständigen Unterausschusses des Hauptausschusses und
    der Untersuchungsausschüsse nur auf besondere Einladung.
    @key art75/t1/satz1 -/
def teilnahmeberechtigt (g : Gremium) (eingeladen : Bool) : Bool :=
  match g with
  | .vertretungskoerper | .ausschuss => true
  | .staendigerUnterausschuss | .untersuchungsausschuss => eingeladen

/-- Art 75 Satz 3: Nationalrat, Bundesrat, Bundesversammlung und ihre Ausschüsse (Unterausschüsse) können die Anwesenheit der Mitglieder der Bundesregierung verlangen (`ja`); ob das auch für den ständigen
    Unterausschuss und die Untersuchungsausschüsse gilt, die Satz 1 gesondert behandelt, sagt Satz 3 nicht (`offen`).
    @key art75/t1/satz3 -/
def anwesenheitVerlangbar : Gremium → Wertung
  | .vertretungskoerper | .ausschuss => ja
  | .staendigerUnterausschuss | .untersuchungsausschuss => offen

/-- Die Teilnahme ist überall berechtigt, außer im ständigen Unterausschuss und in Untersuchungsausschüssen ohne Einladung. -/
theorem teilnahme_faelle :
    teilnahmeberechtigt .vertretungskoerper false = true ∧ teilnahmeberechtigt .ausschuss false = true ∧
    teilnahmeberechtigt .staendigerUnterausschuss false = false ∧ teilnahmeberechtigt .staendigerUnterausschuss true = true ∧
    teilnahmeberechtigt .untersuchungsausschuss false = false ∧ teilnahmeberechtigt .untersuchungsausschuss true = true ∧
    anwesenheitVerlangbar .ausschuss = ja ∧ anwesenheitVerlangbar .untersuchungsausschuss = offen := by decide

/-- Art 76 Abs 1: Die Mitglieder der Bundesregierung (Art 69 und 71) sind dem Nationalrat gemäß Art 142 verantwortlich (`ja`); für andere sagt der Absatz nichts (`offen`). Das Modell nimmt die Rollen aus
    `Regierungsbildung.Rolle`.
    @key art76/abs1 -/
def verantwortlichDemNationalrat : Regierungsbildung.Rolle → Wertung
  | .bundesminister | .fortfuehrungBeauftragter => ja
  | .sonstiger => offen

/-- Art 71 Satz 4 verweist auf Art 76: Dieselbe Verantwortung. -/
theorem verantwortung_wie_art71 (r : Regierungsbildung.Rolle) : verantwortlichDemNationalrat r = Regierungsbildung.ministerVerantwortung r := by
  cases r <;> rfl

/-- Art 76 Abs 2: Zu einem Beschluss, mit dem eine Anklage gemäß Art 142 erhoben wird, bedarf es der Anwesenheit von mehr als der Hälfte der Mitglieder. Die Mehrheit nennt Art 76 nicht; es gilt Art 31
    (mehr Ja- als Nein-Stimmen, Art 31).
    @key art76/abs2 -/
def anklageBeschlossenBei (mitglieder anwesend ja nein : Nat) : Bool :=
  decide (mitglieder < 2 * anwesend ∧ nein < ja ∧ ja + nein ≤ anwesend)

/-- Art 76 Abs 2 für den Nationalrat mit seiner Mitgliederzahl (`Verfassungsgesetz.mitglieder`). -/
def anklageBeschlossen (anwesend ja nein : Nat) : Bool :=
  anklageBeschlossenBei Verfassungsgesetz.mitglieder anwesend ja nein

/-- Bei einer geraden Mitgliederzahl (10) unterscheiden sich „die Hälfte“ (Art 74 Abs 2: 5 Anwesende genügen) und „mehr als die Hälfte“ (Art 76 Abs 2: 5 genügen nicht, 6 schon). Die Mehrheit ist
    in beiden Fällen dieselbe (mehr Ja- als Nein-Stimmen). -/
theorem haelfte_gegen_mehr_als_haelfte :
    vertrauenVersagtBei 10 5 3 2 = true ∧ vertrauenVersagtBei 10 4 3 1 = false ∧
    anklageBeschlossenBei 10 5 3 2 = false ∧ anklageBeschlossenBei 10 6 4 2 = true ∧
    vertrauenVersagtBei 10 5 2 3 = false ∧ anklageBeschlossenBei 10 6 3 3 = false := by decide

/-- Grenzfälle bei 183 Mitgliedern: 91 Anwesende genügen nicht, 92 schon (mehr als die Hälfte). -/
theorem anklage_grenzen :
    anklageBeschlossen 92 50 42 = true ∧ anklageBeschlossen 91 50 41 = false ∧ anklageBeschlossen 92 46 46 = false := by decide

/-! ### Art 77 und 78: Bundesministerien, Staatssekretäre -/

/-- Art 77 Abs 3 Satz 1, Abs 4 und Art 78 Abs 1: Wie viele Bundesministerien ein Bundesminister leitet. Ein Ministerium: `ja` (Regelfall); keines: nur in besonderen Fällen (Art 78 Abs 1); zwei: nur ausnahmsweise (Art 77 Abs 4);
    `ausnahmefall` entscheidet in beiden Fällen (Wertung ohne Voreinstellung); mehr als zwei sagt der Text nicht (`offen`).
    @key art77/abs3/satz1
    @key art77/abs4
    @key art78/abs1 -/
def leitungMoeglich (anzahlLeitungen : Nat) (ausnahmefall : Wertung) : Wertung :=
  match anzahlLeitungen with
  | 0 | 2 => ausnahmefall
  | 1 => ja
  | _ => offen

/-- Ein Ministerium ist der Regelfall, null oder zwei hängen vom Ausnahmefall ab, drei sagt der Text nicht. -/
theorem leitung_faelle (w : Wertung) :
    leitungMoeglich 1 w = ja ∧ leitungMoeglich 0 w = w ∧ leitungMoeglich 2 w = w ∧ leitungMoeglich 3 w = offen := ⟨rfl, rfl, rfl, rfl⟩

/-- Art 77 Abs 3 Satz 2: Der Bundespräsident kann die sachliche Leitung bestimmter Angelegenheiten des Bundeskanzleramtes einem eigenen Bundesminister übertragen; dieser hat bezüglich der Angelegenheiten die
    Stellung eines zuständigen Bundesministers (`some true`), die Angelegenheit bleibt beim Bundeskanzleramt (`some false` für ihre Zugehörigkeit zum Ministerium des Ministers). Ohne Übertragung sagt der Satz nichts (`none`).
    @key art77/abs3/satz2 -/
def stellungZustaendigerMinister (uebertragen : Bool) : Option (Bool × Bool) :=
  if uebertragen then some (true, false) else none

/-- Die Übertragung der sachlichen Leitung lässt die Zugehörigkeit zum Bundeskanzleramt unberührt. -/
theorem sachliche_leitung_faelle : stellungZustaendigerMinister true = some (true, false) ∧ stellungZustaendigerMinister false = none := ⟨rfl, rfl⟩

/-- Wer den Bundeskanzler oder den Vizekanzler im Parlament wahrnimmt. -/
inductive Seite where
  /-- Der Bundeskanzler lässt seine Angelegenheiten wahrnehmen (Art 78 Abs 2 Satz 2). -/
  | bundeskanzler
  /-- Der Vizekanzler lässt seine Angelegenheiten wahrnehmen (Satz 3). -/
  | vizekanzler
  deriving DecidableEq, Repr

/-- Art 78 Abs 2 Satz 2 und 3: Der Bundeskanzler kann seine Angelegenheiten im Nationalrat und im Bundesrat im Einvernehmen mit dem Vizekanzler, der ein Bundesministerium leitet, durch einen dem Vizekanzler
    beigegebenen Staatssekretär wahrnehmen lassen, und umgekehrt der Vizekanzler im Einvernehmen mit dem Bundeskanzler durch einen dem Bundeskanzler beigegebenen Staatssekretär. `ja`: alle Voraussetzungen
    erfüllt (die andere Seite leitet ein Ministerium, Einvernehmen, der Staatssekretär ist dem anderen beigegeben); sonst `offen` (andere Wege, etwa Art 73 Abs 3, bleiben unberührt).
    @key art78/abs2/satz2
    @key art78/abs2/satz3 -/
def wahrnehmungDurchStaatssekretaer (s : Seite) (andereSeiteLeitetMinisterium einvernehmen staatssekretaerDerAnderenSeiteBeigegeben : Bool) : Wertung :=
  match s with
  | .bundeskanzler | .vizekanzler => if andereSeiteLeitetMinisterium && einvernehmen && staatssekretaerDerAnderenSeiteBeigegeben then ja else offen

/-- Art 78 Abs 2 Satz 1: Staatssekretäre werden unter denselben Voraussetzungen und in gleicher Weise wie die Bundesminister bestellt und scheiden aus dem Amt: Der Akt der Bestellung ist die Ernennung eines Mitglieds, der
    des Ausscheidens die Entlassung eines einzelnen Mitglieds (`Regierungsbildung.Akt`).
    @key art78/abs2/satz1 -/
def aktFuerStaatssekretaer (bestellung : Bool) : Regierungsbildung.Akt :=
  if bestellung then .ernennungMitglied else .entlassungMitglied

/-- Vorschlag und Gegenzeichnung sind dieselben wie beim einzelnen Bundesminister: Die Bestellung auf Vorschlag des Bundeskanzlers mit Gegenzeichnung, die Entlassung auf Vorschlag des Bundeskanzlers ohne Gegenzeichnung. -/
theorem staatssekretaer_wie_minister :
    aktFuerStaatssekretaer true = .ernennungMitglied ∧ aktFuerStaatssekretaer false = .entlassungMitglied ∧
    Regierungsbildung.vorschlagFuer (aktFuerStaatssekretaer true) = .bundeskanzler ∧
    Regierungsbildung.gegenzeichnungFuer (aktFuerStaatssekretaer true) = .bundeskanzlerOderMinister ∧
    Regierungsbildung.vorschlagFuer (aktFuerStaatssekretaer false) = .bundeskanzler ∧
    Regierungsbildung.gegenzeichnungFuer (aktFuerStaatssekretaer false) = .nichtErforderlich := ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art 78 Abs 3 Satz 1 und 2: Der Bundesminister kann den Staatssekretär mit dessen Zustimmung mit der Besorgung bestimmter Aufgaben betrauen (`ja`; ohne Zustimmung `offen`); der Staatssekretär bleibt
    dem Bundesminister unterstellt und an dessen Weisungen gebunden, auch bei diesen Aufgaben.
    @key art78/abs3/satz1 -/
def betrauungMitAufgaben (zustimmung : Bool) : Wertung := if zustimmung then ja else offen

/-- Art 78 Abs 3 Satz 2: Der Staatssekretär ist weisungsgebunden, gleich ob er mit bestimmten Aufgaben betraut ist.
    @key art78/abs3/satz2 -/
def weisungsgebunden (_betrautMitAufgaben : Bool) : Bool := true

/-- Die Betrauung ändert die Weisungsbindung nicht. -/
theorem weisungsbindung_unveraendert (b : Bool) : weisungsgebunden true = weisungsgebunden false ∧ weisungsgebunden b = true := by
  cases b <;> exact ⟨rfl, rfl⟩

/-- Die Voraussetzungen der Wahrnehmung durch den Staatssekretär (jede einzeln) und die Betrauung (beide Seiten). -/
theorem staatssekretaer_faelle :
    wahrnehmungDurchStaatssekretaer .bundeskanzler true true true = ja ∧ wahrnehmungDurchStaatssekretaer .vizekanzler true true true = ja ∧
    wahrnehmungDurchStaatssekretaer .bundeskanzler false true true = offen ∧ wahrnehmungDurchStaatssekretaer .bundeskanzler true false true = offen ∧
    wahrnehmungDurchStaatssekretaer .vizekanzler true true false = offen ∧ betrauungMitAufgaben true = ja ∧ betrauungMitAufgaben false = offen := by decide

/-- Grenzfälle der Einstimmigkeit und der Anklage: Eine einzige Ja-Stimme genügt, wenn keine Gegenstimme da ist; ohne Stimme gibt es keinen Beschluss; haben mehr Mitglieder abgestimmt, als anwesend sind,
    gibt es keine Anklage (die Summe der Stimmen darf die Anwesenheit nicht übersteigen). -/
theorem einstimmig_und_anklage_faelle :
    einstimmig .keineGegenstimme 5 1 0 = true ∧ einstimmig .keineGegenstimme 5 0 0 = false ∧
    einstimmig .alleDafuer 1 1 0 = true ∧ einstimmig .alleDafuer 0 0 0 = false ∧
    anklageBeschlossen 92 70 30 = false ∧ anklageBeschlossen 92 60 30 = true := by decide

end AustrianLawLean.BVG.Bundesregierung
