import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorbereitung der Fälschung, mittelbare unrichtige Beurkundung, Urkundenunterdrückung, Grenzzeichen und Ausweismissbrauch (§§ 227 bis 231 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 227 (`NOR40173709`), § 228 (`NOR40173710`), § 229 (`NOR40173711`), § 230 (`NOR12029779`), § 231 (`NOR12029780`).

Zitate:
* **§ 227 StGB:** „Wer mit dem Vorsatz, sich oder einem anderen eine Urkundenfälschung in Beziehung auf eine inländische öffentliche Urkunde oder eine ausländische öffentliche Urkunde, wenn sie durch Gesetz oder zwischenstaatlichen Vertrag inländischen öffentlichen Urkunden gleichgestellt ist (§ 224), oder eine Fälschung öffentlicher Beglaubigungszeichen (§ 225) zu ermöglichen, ein Mittel oder Werkzeug, das nach seiner besonderen Beschaffenheit ersichtlich zu einem solchen Zweck bestimmt ist, anfertigt, von einem anderen übernimmt, sich oder einem anderen verschafft, einem anderen überlässt oder sonst besitzt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig, bevor das Mittel oder Werkzeug zur Begehung einer der dort genannten strafbaren Handlungen gebraucht worden ist, durch dessen Vernichtung oder auf andere Art die Gefahr eines solchen Gebrauches beseitigt. § 226 Abs. 2 gilt entsprechend.“
* **§ 228 StGB:** „Wer bewirkt, daß gutgläubig ein Recht, ein Rechtsverhältnis oder eine Tatsache in einer inländischen öffentlichen Urkunde unrichtig beurkundet oder an einer Sache ein unrichtiges öffentliches Beglaubigungszeichen angebracht wird, ist, wenn er mit dem Vorsatz handelt, daß die Urkunde im Rechtsverkehr zum Beweis des Rechtes, des Rechtsverhältnisses oder der Tatsache gebraucht werde oder die Sache im Rechtsverkehr gebraucht werde, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Ebenso ist zu bestrafen, wer eine gutgläubig hergestellte unrichtige inländische öffentliche Urkunde, deren Unrichtigkeit von ihm oder einem Dritten vorsätzlich bewirkt wurde, im Rechtsverkehr zum Beweis des Rechtes, des Rechtsverhältnisses oder der Tatsache gebraucht, oder wer eine Sache, die gutgläubig mit einem unrichtigen öffentlichen Beglaubigungszeichen versehen wurde, dessen unrichtige Anbringung von ihm oder einem Dritten vorsätzlich bewirkt wurde, im Rechtsverkehr gebraucht. […] § 226 gilt entsprechend.“
* **§ 229 StGB:** „Wer eine Urkunde, über die er nicht oder nicht allein verfügen darf, vernichtet, beschädigt oder unterdrückt, ist, wenn er mit dem Vorsatz handelt, zu verhindern, daß sie im Rechtsverkehr zum Beweis eines Rechtes, eines Rechtsverhältnisses oder einer Tatsache gebraucht werde, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig die Unterdrückung der Urkunde, bevor diese im Rechtsverkehr gebraucht werden sollte, rückgängig macht oder auf andere Art bewirkt, daß die Tat den Beweis, dem die Urkunde dienen sollte, nicht behindert.“
* **§ 230 StGB:** „Wer ein zur Bezeichnung der Grenze oder des Wasserstands bestimmtes Zeichen mit dem Vorsatz, ein Beweismittel für eine Tatsache von rechtlicher Bedeutung zu schaffen oder zu unterdrücken, unrichtig setzt, verrückt, beseitigt oder unkenntlich macht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig das Zeichen, bevor es als Beweismittel herangezogen werden sollte oder herangezogen worden ist, berichtigt oder wiederherstellt oder auf andere Art bewirkt, daß die Tat den Beweis, dem das Zeichen dienen sollte, nicht behindert.“
* **§ 231 StGB:** „Wer einen amtlichen Ausweis, der für einen anderen ausgestellt ist, im Rechtsverkehr gebraucht, als wäre er für ihn ausgestellt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen. […] Ebenso ist zu bestrafen, wer einem anderen einen amtlichen Ausweis mit dem Vorsatz überläßt, daß er von einem Nichtberechtigten im Rechtsverkehr gebraucht werde, als wäre er für ihn ausgestellt. […] Nach Abs. 2 ist nicht zu bestrafen, wer freiwillig den Ausweis, bevor ihn ein Nichtberechtigter im Rechtsverkehr gebraucht hat, zurücknimmt oder auf andere Art die Gefahr beseitigt, daß der amtliche Ausweis in der im Abs. 2 bezeichneten Weise gebraucht werde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul beschreibt je Paragraph den Tatbestand, die Strafdrohung als `Rahmen` (lokal und schmal, kein allgemeiner Baustein) und die tätige Reue als eigenen Ausgang `nichtZuBestrafen`. „Tatbestand nicht erfüllt“ ist ein
eigener Ausgang und nie „straflos“; fehlende Angaben führen zu `offen`. Die Begriffe (Urkunde, öffentliche Urkunde, Rechtsverkehr, Freiwilligkeit, Gefahrenbeseitigung) sind Wertungen (Eingaben).
Es gibt keinen Rat zu Straftaten; das Modul bildet nur die Rechtslage ab.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 227 (9 Treffer, 9 gespeichert und gelesen), § 228 (35, 10), § 229 (62, 10), § 230 (1, 1), § 231 (8, 8). Nicht abgefragt: weitere Treffer, VwGH und VfGH. Eingeordnet:
* § 227, OGH **RS0095526** (`ECLI:AT:OGH0002:1978:RS0095526`, 12Os95/78; 1978-12-14): »Abs 1 pönalisiert Vorbereitungshandlungen als selbständiges Delikt.« § 227 Abs 1 bestraft Vorbereitungshandlungen als selbständiges Delikt (Tatbestand `tatbestand227`).
* § 227, OGH **RS0095522** (`ECLI:AT:OGH0002:1978:RS0095522`, 12Os95/78; 1978-12-14): »Die besondere Beschaffenheit des zur Fälschung bestimmten Mittels (Werkzeuge) muß objektiv gegeben sein.« Die besondere Beschaffenheit des Mittels muss objektiv gegeben sein (Wertung `mittelBeschaffen`).
* § 227, OGH **RS0095523** (`ECLI:AT:OGH0002:1978:RS0095523`, 12Os95/78; 1978-12-14): »Ungelochte Begutachtungsplaketten (§ 57 a KFG), besonders Urkundenpapier, Stempel, Stampiglie, Siegel sind Mittel im Sinne des § 227 StGB.« Beispiele für Mittel im Sinn von § 227 (Urkundenpapier, Stempel, Siegel; Wertung `mittelBeschaffen`).
* § 227, OGH **RS0095916** (`ECLI:AT:OGH0002:1995:RS0095916`, 14Os183/94; 1995-01-10): »Schutzobjekt der §§ 224, 227, 228, 311 StGB sind nur jene öffentlichen Urkunden, die dem Erfordernis des § 74 Z 7 StGB - Errichtung der Urkunde zur Begründung, Abänderung oder Aufhebung eines Rechtes oder Rechtsverhältnisses oder zum Beweis einer Tatsache von rechtlicher Bedeutung - entsprechen.« Schutzobjekt der §§ 224, 227, 228 sind nur öffentliche Urkunden, die dem Erfordernis des § 74 Z 7 StGB entsprechen (Wertungen `oeffentlicheUrkunde`, `schutzobjekt`).
* § 226, OGH **RS0090002** (`ECLI:AT:OGH0002:1977:RS0090002`, 10Os85/77; 12Os160/79; 12Os7/80; 12Os102/81; 11Os156/81; 12Os137/82; 9Os169/82; 12Os106/83 (12Os111/83); 10Os82/86; 12Os149/86; 12Os87/90 (12Os88/90); 13Os148/93; 15Os131/96; 1996-10-24): »Freiwilligkeit bedeutet frei von psychischem oder physischem Zwang.« Freiwilligkeit heißt frei von psychischem oder physischem Zwang (Wertung `freiwillig`).
* § 224, OGH **RS0095967** (`ECLI:AT:OGH0002:1982:RS0095967`, 12Os145/81; 13Os56/83; 13Os170/83; 13Os15/84; 9Os131/85; 13Os162/87; 13Os153/87; 12Os160/86; 15Os105/87; 13Os24/88; 14Os119/90; 13Os130/90; 12Os123/94; 14Os183/94; 11Os43/95; 13Os31/03 (13Os32/03); 17Os8/13z; 17Os2/14v; 11Os103/17g; 14Os40/19t; 14Os23/20v; 14Os48/20w; 11Os51/23v; 12Os15/24h; 14Os64/25f; 2025-11-11): »1.) Nicht jede von einem Beamten amtlich ausgestellte Urkunde ist eine "öffentliche" im Sinne §§ 224, 228, 311 StGB, sondern nur eine solche, der ihrer Art, ihrem Inhalt und ihrer (spezifischen) rechtlichen Zweckbestimmung nach eben deswegen, weil sie von einem Beamten kraft Amts ausgestellt wurde, erhöhte Bestandsgarantie (Beweisgarantie) zukommt. 2.) Für die Beurteilung einer Urkunde als "öffentliche" kommt es (abgesehen von einer ausdrücklichen Erklärung des Gesetzgebers) nicht allein auf formelle, in der rechtlichen Beschaffenheit des Ausstellers gelegene Kriterien an, sondern darüber hinaus auf die inhaltlich-materielle Bedeutung dessen, was beurkundet wird; erst darin liegt der Grund für den besonderen strafrechtlichen Schutz.« Nicht jede amtlich ausgestellte Urkunde ist eine öffentliche (Wertung `oeffentlicheUrkunde`).
* § 224, OGH **RS0130808** (`ECLI:AT:OGH0002:2016:RS0130808`, 17Os6/16k; 11Os103/17g; 14Os40/19t; 14Os23/20v; 14Os48/20w; 14Os64/25f; 2025-11-11): »Öffentliche Urkunden (mit qualifizierter Beweiskraft) sind nur solche, die ein Beamter innerhalb der Grenzen seiner hoheitlichen Amtsbefugnisse oder eine mit öffentlichem Glauben versehene Person innerhalb des ihr zugewiesenen Geschäftskreises in der vorgeschriebenen Form errichtet hat.« Öffentliche Urkunde: Beamter innerhalb hoheitlicher Amtsbefugnisse oder Person mit öffentlichem Glauben, in der vorgeschriebenen Form (Wertung `oeffentlicheUrkunde`).
* § 228, OGH **RS0132393** (`ECLI:AT:OGH0002:2018:RS0132393`, 13Os132/18p; 13Os43/23g; 2023-07-19): »§ 228 StGB dient dem Schutz inländischer öffentlicher Urkunden sowie inländischer öffentlicher Beglaubigungszeichen vor unrichtiger Beurkundung. Beurkundet werden die den Zweck der Errichtung bildenden Tatsachen, die den jeweils maßgebenden Vorschriften zu entnehmen sind.« § 228 schützt vor unrichtiger Beurkundung; beurkundet werden die den Zweck der Errichtung bildenden Tatsachen (Wertung `unrichtigBeurkundet`).
* § 228, OGH **RS0134466** (`ECLI:AT:OGH0002:2023:RS0134466`, 13Os43/23g; 11Os125/23a; 12Os15/24h; 15Os27/24w; 2024-04-17): »Der bei der automationsunterstützten theoretischen Fahrprüfung (§ 11 Abs 1 und 2, § 11a Abs 1 und 4 FSG) von der Aufsichtsperson (§ 3 Abs 5 FSG) erstellte Ergebnisausdruck (§ 3 Abs 5 FSG-PV) stellt als sogenannte […] (RIS-Justiz RS0095967) kein geeignetes Tatobjekt des § 228 Abs 1 StGB dar.« Eine schlichte amtliche Urkunde (Ergebnisausdruck der Fahrprüfung) ist kein geeignetes Tatobjekt nach § 228 Abs 1 (Wertung `oeffentlicheUrkunde`).
* § 228, OGH **RS0134465** (`ECLI:AT:OGH0002:2023:RS0134465`, 13Os43/23g; 11Os125/23a; 12Os15/24h; 15Os27/24w; 2024-04-17): »Die Beurkundung einer mit Bescheid erteilten Lenkberechtigung (§ 3 FSG), die ihrerseits unter vorangegangenem Einsatz unlauterer Mittel bei der automationsunterstützten theoretischen Fahrprüfung (§ 3 Abs 1 Z 4 FSG iVm §§ 10 f FSG) erwirkt worden ist, stellt keine Beurkundung einer inhaltlich unrichtigen, sondern der (richtigen) Tatsache der Erteilung einer Lenkberechtigung in einem Führerschein (§ 13 FSG) dar.« Die Beurkundung einer erwirkten Lenkberechtigung ist die Beurkundung einer richtigen Tatsache (Wertung `unrichtigBeurkundet`).
* § 229, OGH **RS0118718** (`ECLI:AT:OGH0002:2004:RS0118718`, 15Os176/03; 13Os92/04; 13Os145/04; 13Os53/06b; 11Os1/07t; 12Os69/09b; 11Os157/11i; 12Os5/13x; 14Os88/17y (14Os115/17v); 13Os14/24v; 14Os61/23m; 12Os62/25x; 2025-07-01): »Tatobjekt des Vergehens der Urkundenunterdrückung nach § 229 Abs 1 StGB ist jede einzelne Urkunde, über die der Täter nicht oder nicht allein verfügen darf. Für ein Begriffsverständnis als Gesamtmenge der durch die eine tatbestandliche Handlungseinheit erfassten Gegenstände besteht im Fall des § 229 Abs 1 StGB keine Grundlage. Werden durch ein und dieselbe Tat mehrere Urkunden unterdrückt, liegen ebenso viele Vergehen nach § 229 Abs 1 StGB in gleichartiger Idealkonkurrenz vor.« Tatobjekt der Urkundenunterdrückung ist jede einzelne Urkunde; bei mehreren Urkunden mehrere Vergehen (Konkurrenz nicht modelliert; Wertung `urkunde`).
* § 229, OGH **RS0095694** (`ECLI:AT:OGH0002:1976:RS0095694`, 12Os43/76; 13Os29/80; 13Os109/80; 9Os99/80; 12Os93/81; 10Os15/82; 10Os58/82; 9Os11/84; 10Os196/84; 11Os43/87; 13Os133/88; 13Os163/89; 11Os29/93; 11Os32/03; 13Os49/15b; 14Os8/22s; 2022-03-30): »Als "Unterdrücken" im Sinne des § 229 Abs 1 StGB ist jede (vorsätzliche) Handlung anzusehen, die die Urkunde zwar unversehrt erhält, den Berechtigten jedoch um die Möglichkeit bringt, sich ihrer zu bedienen.« Unterdrücken ist jede vorsätzliche Handlung, die die Urkunde erhält, aber dem Berechtigten die Verwendung nimmt (Wertung `unterdrueckt`).
* § 229, OGH **RS0095589** (`ECLI:AT:OGH0002:1982:RS0095589`, 10Os15/82; 12Os150/85; 13Os97/87; 16Os53/89 (16Os54/89); 12Os62/11a; 15Os99/19a; 2019-09-11): »Gegenstand einer Urkundenunterdrückung kann nur eine zur Tatzeit für den Errichtungszweck (noch) verwendbare Urkunde sein (EvBl 1981/107); hier: nicht eine Scheckkarte mit abgelaufener Gültigkeitsdauer.« Tatobjekt kann nur eine zur Tatzeit noch verwendbare Urkunde sein (Wertung `verwendbar`).
* § 229, OGH **RS0095608** (`ECLI:AT:OGH0002:1985:RS0095608`, 12Os150/85; 11Os140/86; 13Os97/87; 12Os62/11a; 15Os43/12f; 11Os83/13k (11Os84/13g, 11Os99/13p); 14Os126/14g; 15Os99/19a; 2019-09-11): »Als Tatobjekt des § 229 StGB kommt nur eine solche Urkunde in Betracht, die im Zeitpunkt ihres Unterdrückens - objektiv gesehen - die Eignung aufweist, im Rechtsverkehr rechtmäßig zum Beweis eines Rechtes, eines Rechtsverhältnisses oder einer Tatsache gebraucht zu werden, mit anderen Worten: die für ihren Errichtungszweck recte noch verwendbar ist (vgl EvBl 1981/107; EvBl 1982/191).« Die Urkunde muss zur Tatzeit objektiv geeignet sein, rechtmäßig zum Beweis gebraucht zu werden (Wertung `verwendbar`).
* § 229, OGH **RS0095588** (`ECLI:AT:OGH0002:1985:RS0095588`, 10Os196/84; 15Os71/11x; 14Os30/13p; 12Os32/17y; 13Os95/18x; 2018-12-18): »Urkundenunterdrückung ist ein Dauerdelikt. Es ist zwar bereits mit dem Zeitpunkt vollendet, mit dem das Unterdrücken beginnt; beendet ist die Tat aber erst mit der Rückgabe der Urkunde.« Urkundenunterdrückung ist ein Dauerdelikt, beendet erst mit der Rückgabe (nicht modelliert).
* § 230, OGH **RS0095645** (`ECLI:AT:OGH0002:1982:RS0095645`, 9Os165/81; 1982-01-12): »Gegenstand der Tathandlungen des Beseitigens und des Versetzens (scil: sowie des Unkenntlichmachens) können nur solche Grenzzeichen sein, die ihre Bestimmung, die Grenze zweier Grundstücke zu bezeichnen, durch einen die Beteiligten verpflichtenden - in der Regel behördlichen - Akt erhalten haben oder als solche von beiden Nachbarn ausdrücklich oder stillschweigend anerkannt wurden.« Taugliche Grenzzeichen: durch verpflichtenden Akt oder Anerkennung beider Nachbarn bestimmt (Wertung `grenzzeichenGueltig`).
* § 231, OGH **RS0095709** (`ECLI:AT:OGH0002:1977:RS0095709`, 13Os153/77; 15Os6/07g; 13Os125/08v; 13Os8/10s; 2010-03-04): »Ausweise nach § 231 StGB sind öffentliche Urkunden, die, von einer Behörde ausgestellt, zum Nachweis der Identität oder der persönlichen Verhältnisse (Daten) bestimmt sind.« Ausweise nach § 231 sind von einer Behörde ausgestellte öffentliche Urkunden zum Nachweis der Identität oder persönlicher Verhältnisse (Wertung `amtlicherAusweis`).
* § 231, OGH **RS0061360** (`ECLI:AT:OGH0002:1977:RS0061360`, 13Os153/77; 1977-11-22): »Der Gewerbeschein ist kein Ausweis im Sinne des § 231 StGB.« Der Gewerbeschein ist kein Ausweis nach § 231 (Wertung `amtlicherAusweis`).
* § 231, OGH **RS0093441** (`ECLI:AT:OGH0002:1977:RS0093441`, 10Os5/77; 10Os175/77; 10Os206/77 (10Os207/77); 13Os66/78 (13Os67/78); 10Os155/79; 10Os58/82; 9Os136/82; 12Os77/86; 1986-06-26): »Wer sich im Rahmen eines gegen ihn geführten polizeilichen Ermittlungsverfahrens mit einem Ausweis, der für einen anderen ausgestellt worden ist, legitimiert, als wäre der Ausweis für ihn ausgestellt, gebraucht den Ausweis "im Rechtsverkehr" im Sinne dieser Gesetzesstelle. Eine solche Handlungsweise stellt eine neue Rechtsgutverletzung dar, durch die die Grenzen der straflosen Verteidigung im Strafverfahren bereits überschritten werden. In Ermangelung eines über den Strafverfolgungsanspruch des Staates hinausgehenden konkreten Rechtes des Staates liegt jedoch in einem solchen Fall der Tatbestand der Täuschung nicht vor.« Das Legitimieren mit einem fremden Ausweis gegenüber der Polizei ist Gebrauch im Rechtsverkehr (Wertung `gebrauchtAlsEigener`).
* § 231, OGH **RS0090259** (`ECLI:AT:OGH0002:1986:RS0090259`, 12Os77/86; 1986-06-26): »Das Mitsichtragen eines fremden Führerscheins bei der Teilnahme am öffentlichen Verkehr mit einem Personenkraftwagen zu dem Zweck, sich mit diesem Führerschein bei einer Verkehrskontrolle auszuweisen, begründet strafbaren Versuch, wenn der betreffende Fahrzeuglenker tatsächlich entschlossen war, aus Anlaß von Kontrollen vom mitgeführten falschen Führerschein Gebrauch zu machen und solcherart die entsprechende Hemmstufe vor der Tatbegehung schon überwunden hatte.« Mitsichtragen eines fremden Führerscheins ist nur bei tatsächlicher Entschlossenheit zum Gebrauch ein Versuch (Wertung `gebrauchtAlsEigener`; Versuch nicht modelliert).
* § 231, OGH **RS0095780** (`ECLI:AT:OGH0002:1979:RS0095780`, 13Os60/79; 1979-04-26): »§ 223 Abs 1 StGB konsumiert § 231 Abs 2 StGB (späterer Gebrauch der Urkunde, auch wenn dieser Gebrauch durch eine vom Täter verschiedene Person geschehen soll).« § 223 Abs 1 konsumiert § 231 Abs 2 (Konkurrenz nicht modelliert).
* § 231, OGH **RS0095711** (`ECLI:AT:OGH0002:1982:RS0095711`, 10Os58/82; 1982-06-29): »§ 231 StGB schützt das Vertrauen der Allgemeinheit auf die bestimmungsgemäße Verwendung amtlicher Ausweispapiere.« Schutzzweck: Vertrauen der Allgemeinheit auf die bestimmungsgemäße Verwendung amtlicher Ausweispapiere.

Gelesen und gestrichen: Konkurrenz mit Betrug und anderen Delikten (RS0091260, RS0093543, RS0093293, RS0095631, RS0093343, RS0132568), Meldewesen (RS0067987, RS0119212), Einzelfälle und Gesetzgebungsgeschichte (RS0095911, RS0095920, RS0096052, RS0065537, RS0095527, RS0095536, RS0119423, RS0121508).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **§ 227 (`beispiele_227`):** ein Jahr oder 720 Tagessätze; tätige Reue vor dem Gebrauch.
* **§ 228 (`beispiele_228`):** ein Jahr oder 720 Tagessätze; Abs 3 verweist auf § 226 (nicht zu bestrafen bei tätiger Reue).
* **§ 229 (`beispiele_229`):** ein Jahr oder 720 Tagessätze; tätige Reue durch Rückgängigmachen.
* **§ 230 (`beispiele_230`):** zwei Jahre; tätige Reue durch Berichtigung.
* **§ 231 (`beispiele_231`):** sechs Monate oder 360 Tagessätze; Abs 3 gilt nur für Abs 2.

**Annahmen:**
* § 226 Abs 1 und 2 stehen im Modul `Urkundenfaelschung`; hier steht die tätige Reue je Paragraph als eigene Eingabe. Bei §§ 227 und 228 (Verweis auf § 226 „entsprechend“) mit den Merkmalen von § 226 Abs 1 und 2 (Reue226), bei §§ 229, 230 und 231 mit „freiwillig“ und „rechtzeitig beseitigt“ (Reue).
* § 231 Abs 3 nimmt nur Abs 2 aus (nicht Abs 1).

## Nicht modelliert

* Konkurrenz, Versuch, Beteiligung, Strafzumessung, Tagessatzhöhe (§ 19), Übergangsrecht; die Unterscheidung inländisch und ausländisch bei § 228 ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 227, 228, 229, 230, 231 StGB (Vorbereitung, unrichtige Beurkundung, Urkundenunterdrückung, Grenzzeichen, Ausweismissbrauch), OGH RS0095526, RS0095522, RS0095523, RS0095916, RS0090002, RS0095967, RS0130808, RS0132393 | `beispiele_227`, `beispiele_228`, `beispiele_229`, `beispiele_230`, `beispiele_231`

namespace AustrianLawLean.StGB.Urkundennebendelikte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung. -/
inductive Ergebnis where
  /-- Kein Tatbestand erfüllt (nicht: straflos). -/
  | keinTatbestand
  /-- Tatbestand erfüllt, aber die tätige Reue greift ein: nicht zu bestrafen. -/
  | nichtZuBestrafen
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Antwort auf „strafbar?“ als Wertung. -/
def Ergebnis.strafbarW : Ergebnis → Wertung
  | .strafbar _ => Wertung.ja
  | .keinTatbestand => Wertung.nein
  | .nichtZuBestrafen => Wertung.nein
  | .offen => Wertung.offen

/-- Zusammenführung: Tatbestand nein: kein Tatbestand; Ausschluss ja: nicht zu bestrafen; Tatbestand ja und Ausschluss nein: die Strafe; sonst offen. -/
def entscheide (tatbestand ausschluss : Wertung) (strafe : Ergebnis) : Ergebnis :=
  match tatbestand, ausschluss with
  | nein, _ => .keinTatbestand
  | _, ja => .nichtZuBestrafen
  | ja, nein => strafe
  | _, _ => .offen

/-- Strafdrohung bis zu einem Jahr oder 720 Tagessätze (§§ 227, 228, 229). -/
def rahmenEinJahr : Rahmen := ⟨12, some 720⟩

/-- Strafdrohung bis zu zwei Jahren (§ 230). -/
def rahmenZweiJahre : Rahmen := ⟨24, none⟩

/-- Strafdrohung bis zu sechs Monaten oder 360 Tagessätze (§ 231). -/
def rahmenSechsMonate : Rahmen := ⟨6, some 360⟩

/-- Tätige Reue (Eingabe für § 227 Abs 2, § 228 Abs 3, § 229 Abs 2, § 230 Abs 2, § 231 Abs 3): freiwillig und rechtzeitig die Gefahr beseitigt. -/
structure Reue where
  /-- Freiwilligkeit (RS0090002). -/
  freiwillig : Wertung := .offen
  /-- Die Gefahr (des Gebrauchs, der Behinderung des Beweises) wurde rechtzeitig beseitigt (vor dem Gebrauch). -/
  rechtzeitigBeseitigt : Wertung := .offen
  deriving Repr

/-- Die tätige Reue greift ein. -/
def Reue.greift (r : Reue) : Wertung := und r.freiwillig r.rechtzeitigBeseitigt

/-- Tätige Reue nach § 226 (Eingabe für § 227 Abs 2 Satz 2 und § 228 Abs 3, die § 226 beziehungsweise dessen Abs 2 „entsprechend“ anwenden): Abs 1 (freiwillig, rechtzeitig Gefahr beseitigt)
    oder Abs 2 (Gefahr bestand nicht oder wurde ohne Zutun beseitigt, der Täter bemüht sich in Unkenntnis freiwillig und ernstlich). -/
structure Reue226 where
  /-- Freiwilligkeit (RS0090002). -/
  freiwillig : Wertung := .offen
  /-- Die Gefahr wurde rechtzeitig (vor dem Gebrauch) beseitigt (Abs 1). -/
  rechtzeitigBeseitigt : Wertung := .offen
  /-- Die Gefahr bestand nicht oder wurde ohne Zutun des Täters beseitigt, und der Täter wusste das nicht (Abs 2). -/
  gefahrBestandNichtUnkenntnis : Wertung := .offen
  /-- Der Täter bemüht sich ernstlich, die Gefahr zu beseitigen (Abs 2). -/
  ernstlichBemueht : Wertung := .offen
  deriving Repr

/-- Die tätige Reue nach § 226 Abs 1 oder 2 greift ein.
    @key p227/abs2/satz2 -/
def Reue226.greift (r : Reue226) : Wertung :=
  oder (und r.freiwillig r.rechtzeitigBeseitigt) (und (und r.freiwillig r.ernstlichBemueht) r.gefahrBestandNichtUnkenntnis)

/-- Sachverhalt zu § 227. -/
structure Vorbereitung where
  /-- Vorsatz, sich oder einem anderen eine Fälschung einer inländischen öffentlichen Urkunde, einer gleichgestellten ausländischen öffentlichen Urkunde oder eines Beglaubigungszeichens zu ermöglichen. -/
  vorsatz : Wertung := .offen
  /-- Das Mittel oder Werkzeug ist nach seiner besonderen Beschaffenheit ersichtlich zu einem solchen Zweck bestimmt (RS0095522). -/
  mittelBeschaffen : Wertung := .offen
  /-- Anfertigen, Übernehmen, Verschaffen, Überlassen oder sonst Besitzen. -/
  handlung : Wertung := .offen
  /-- Tätige Reue (Abs 2 Satz 1: vor dem Gebrauch des Mittels; Satz 2: § 226 Abs 2 entsprechend). -/
  reue : Reue226 := {}
  deriving Repr

/-- Tatbestand § 227 Abs 1.
    @key p227/abs1 -/
def tatbestand227 (s : Vorbereitung) : Wertung :=
  und (und s.vorsatz s.mittelBeschaffen) s.handlung

/-- Ergebnis § 227, mit tätiger Reue nach Abs 2.
    @key p227/abs2/satz1 -/
def beurteile227 (s : Vorbereitung) : Ergebnis :=
  entscheide (tatbestand227 s) s.reue.greift (.strafbar rahmenEinJahr)

/-- Sachverhalt zu § 228. -/
structure Beurkundung where
  /-- Die Urkunde ist eine inländische öffentliche Urkunde oder ein Beglaubigungszeichen (RS0095916, RS0095967). -/
  oeffentlicheUrkunde : Wertung := .offen
  /-- Es wird bewirkt, dass gutgläubig etwas unrichtig beurkundet oder ein unrichtiges Zeichen angebracht wird (RS0132393, RS0134465). -/
  unrichtigBeurkundet : Wertung := .offen
  /-- Vorsatz, dass die Urkunde oder Sache im Rechtsverkehr gebraucht werde. -/
  gebrauchsvorsatz : Wertung := .offen
  /-- Abs 2: Gebrauch einer gutgläubig hergestellten unrichtigen Urkunde oder Sache, deren Unrichtigkeit vorsätzlich bewirkt wurde. -/
  gebraucht : Wertung := .offen
  /-- Tätige Reue (Abs 3: § 226 gilt entsprechend). -/
  reue : Reue226 := {}
  deriving Repr

/-- Tatbestand § 228 Abs 1 und 2.
    @key p228/abs1
    @key p228/abs2 -/
def tatbestand228 (s : Beurkundung) : Wertung :=
  und s.oeffentlicheUrkunde (oder (und s.unrichtigBeurkundet s.gebrauchsvorsatz) s.gebraucht)

/-- Ergebnis § 228 mit Verweis auf § 226.
    @key p228/abs3 -/
def beurteile228 (s : Beurkundung) : Ergebnis :=
  entscheide (tatbestand228 s) s.reue.greift (.strafbar rahmenEinJahr)

/-- Sachverhalt zu § 229. -/
structure Unterdrueckung where
  /-- Gegenstand ist eine Urkunde (RS0118718). -/
  urkunde : Wertung := .offen
  /-- Der Täter darf über die Urkunde nicht oder nicht allein verfügen. -/
  nichtAlleinVerfuegt : Wertung := .offen
  /-- Die Urkunde war zur Tatzeit noch verwendbar (RS0095589, RS0095608). -/
  verwendbar : Wertung := .offen
  /-- Vernichten, Beschädigen oder Unterdrücken (RS0095694). -/
  unterdrueckt : Wertung := .offen
  /-- Vorsatz, zu verhindern, dass die Urkunde im Rechtsverkehr zum Beweis gebraucht werde. -/
  verhinderungsvorsatz : Wertung := .offen
  /-- Tätige Reue (Abs 2): freiwillig rückgängig gemacht, bevor die Urkunde gebraucht werden sollte. -/
  reue : Reue := {}
  deriving Repr

/-- Tatbestand § 229 Abs 1.
    @key p229/abs1 -/
def tatbestand229 (s : Unterdrueckung) : Wertung :=
  und (und (und s.urkunde s.nichtAlleinVerfuegt) (und s.verwendbar s.unterdrueckt)) s.verhinderungsvorsatz

/-- Ergebnis § 229 mit tätiger Reue nach Abs 2.
    @key p229/abs2 -/
def beurteile229 (s : Unterdrueckung) : Ergebnis :=
  entscheide (tatbestand229 s) s.reue.greift (.strafbar rahmenEinJahr)

/-- Sachverhalt zu § 230. -/
structure Grenzzeichen where
  /-- Das Zeichen bezeichnet eine Grenze oder einen Wasserstand und ist anerkannt oder behördlich festgelegt (RS0095645). -/
  grenzzeichenGueltig : Wertung := .offen
  /-- Unrichtig setzen, verrücken, beseitigen oder unkenntlich machen. -/
  handlung : Wertung := .offen
  /-- Vorsatz, ein Beweismittel für eine Tatsache von rechtlicher Bedeutung zu schaffen oder zu unterdrücken. -/
  beweisvorsatz : Wertung := .offen
  /-- Tätige Reue (Abs 2): vor der Verwendung als Beweismittel oder danach berichtigt. -/
  reue : Reue := {}
  deriving Repr

/-- Tatbestand § 230 Abs 1.
    @key p230/abs1 -/
def tatbestand230 (s : Grenzzeichen) : Wertung :=
  und (und s.grenzzeichenGueltig s.handlung) s.beweisvorsatz

/-- Ergebnis § 230 mit tätiger Reue nach Abs 2 (Strafdrohung zwei Jahre).
    @key p230/abs2 -/
def beurteile230 (s : Grenzzeichen) : Ergebnis :=
  entscheide (tatbestand230 s) s.reue.greift (.strafbar rahmenZweiJahre)

/-- Die Tat nach § 231. -/
inductive Tat231 where
  /-- Gebrauch eines für einen anderen ausgestellten Ausweises, als wäre er für den Täter (Abs 1). -/
  | gebrauchen
  /-- Überlassen mit dem Vorsatz des Gebrauchs durch einen Nichtberechtigten (Abs 2). -/
  | ueberlassen
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 231. -/
structure Ausweis where
  /-- Die Tat. -/
  tat : Tat231
  /-- Der Gegenstand ist ein amtlicher Ausweis (RS0095709; Gewerbeschein nicht, RS0061360). -/
  amtlicherAusweis : Wertung := .offen
  /-- Der für einen anderen ausgestellte Ausweis wird im Rechtsverkehr gebraucht, als wäre er für den Täter ausgestellt (Abs 1; RS0093441). -/
  gebrauchtAlsEigener : Wertung := .offen
  /-- Der Ausweis wird einem anderen überlassen (Abs 2). -/
  ueberlassen : Wertung := .offen
  /-- Vorsatz, dass der Ausweis von einem Nichtberechtigten im Rechtsverkehr gebraucht werde, als wäre er für ihn ausgestellt (Abs 2). -/
  ueberlassungsvorsatz : Wertung := .offen
  /-- Tätige Reue (Abs 3, nur bei Abs 2): zurückgenommen oder die Gefahr sonst beseitigt, bevor ihn ein Nichtberechtigter gebraucht hat. -/
  reue : Reue := {}
  deriving Repr

/-- Tatbestand § 231 Abs 1 und 2.
    @key p231/abs1
    @key p231/abs2 -/
def tatbestand231 (s : Ausweis) : Wertung :=
  match s.tat with
  | .gebrauchen => und s.amtlicherAusweis s.gebrauchtAlsEigener
  | .ueberlassen => und s.amtlicherAusweis (und s.ueberlassen s.ueberlassungsvorsatz)

/-- Ergebnis § 231: Die tätige Reue gilt nur für Abs 2.
    @key p231/abs3 -/
def beurteile231 (s : Ausweis) : Ergebnis :=
  match s.tat with
  | .gebrauchen => entscheide (tatbestand231 s) nein (.strafbar rahmenSechsMonate)
  | .ueberlassen => entscheide (tatbestand231 s) s.reue.greift (.strafbar rahmenSechsMonate)

/-- Reue, die greift (Beispiel). -/
def reueJa : Reue := ⟨.ja, .ja⟩

/-- Keine Reue im Sinn von Abs 3 (Beispiel). -/
def beispielReue226NeinR : Reue := ⟨.nein, .nein⟩

/-- Reue nach § 226 Abs 1, die greift (Beispiel). -/
def beispielReue226Ja : Reue226 := ⟨.ja, .ja, .nein, .nein⟩

/-- Keine Reue nach § 226 (Beispiel). -/
def beispielReue226Nein : Reue226 := ⟨.nein, .nein, .nein, .nein⟩

/-- Befund (§ 227): Mit Vorsatz, geeignetem Mittel und Handlung ein Jahr; ohne Vorsatz kein Tatbestand; tätige Reue vor Gebrauch: nicht zu bestrafen; Freiwilligkeit fehlt: strafbar. -/
theorem beispiele_227 :
    beurteile227 ⟨.ja, .ja, .ja, {}⟩ = .offen ∧
    beurteile227 ⟨.ja, .ja, .ja, beispielReue226Nein⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile227 ⟨.nein, .ja, .ja, beispielReue226Nein⟩ = .keinTatbestand ∧
    beurteile227 ⟨.ja, .nein, .ja, beispielReue226Nein⟩ = .keinTatbestand ∧
    beurteile227 ⟨.ja, .ja, .nein, beispielReue226Nein⟩ = .keinTatbestand ∧
    beurteile227 ⟨.ja, .ja, .ja, beispielReue226Ja⟩ = .nichtZuBestrafen ∧
    beurteile227 ⟨.ja, .ja, .ja, ⟨.nein, .ja, .nein, .nein⟩⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile227 ⟨.ja, .ja, .ja, ⟨.ja, .nein, .nein, .nein⟩⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile227 ⟨.nein, .ja, .ja, beispielReue226Ja⟩ = .keinTatbestand ∧
    beurteile227 ⟨.ja, .ja, .ja, ⟨.ja, .nein, .ja, .ja⟩⟩ = .nichtZuBestrafen ∧
    beurteile227 ⟨.ja, .ja, .ja, ⟨.ja, .nein, .ja, .nein⟩⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile227 ⟨.ja, .ja, .ja, ⟨.ja, .nein, .nein, .ja⟩⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile227 ⟨.ja, .ja, .ja, ⟨.nein, .nein, .ja, .ja⟩⟩ = .strafbar ⟨12, some 720⟩ := by
  decide

/-- Befund (§ 228): Abs 1 mit Vorsatz oder Abs 2 mit Gebrauch; Reue nach Abs 3. -/
theorem beispiele_228 :
    beurteile228 ⟨.ja, .ja, .ja, .nein, beispielReue226Nein⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile228 ⟨.ja, .nein, .ja, .nein, beispielReue226Nein⟩ = .keinTatbestand ∧
    beurteile228 ⟨.ja, .ja, .nein, .nein, beispielReue226Nein⟩ = .keinTatbestand ∧
    beurteile228 ⟨.ja, .nein, .nein, .ja, beispielReue226Nein⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile228 ⟨.nein, .ja, .ja, .ja, beispielReue226Nein⟩ = .keinTatbestand ∧
    beurteile228 ⟨.ja, .ja, .ja, .nein, beispielReue226Ja⟩ = .nichtZuBestrafen ∧
    beurteile228 ⟨.ja, .ja, .ja, .nein, {}⟩ = .offen ∧
    beurteile228 ⟨.ja, .ja, .ja, .nein, ⟨.ja, .nein, .ja, .ja⟩⟩ = .nichtZuBestrafen ∧
    beurteile228 ⟨.ja, .ja, .ja, .nein, ⟨.ja, .nein, .ja, .nein⟩⟩ = .strafbar ⟨12, some 720⟩ := by
  decide

/-- Befund (§ 229): Alle Merkmale nötig; abgelaufene Urkunde ist kein Tatobjekt; tätige Reue. -/
theorem beispiele_229 :
    beurteile229 ⟨.ja, .ja, .ja, .ja, .ja, ⟨.nein, .nein⟩⟩ = .strafbar ⟨12, some 720⟩ ∧
    beurteile229 ⟨.nein, .ja, .ja, .ja, .ja, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile229 ⟨.ja, .nein, .ja, .ja, .ja, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile229 ⟨.ja, .ja, .nein, .ja, .ja, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile229 ⟨.ja, .ja, .ja, .nein, .ja, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile229 ⟨.ja, .ja, .ja, .ja, .nein, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile229 ⟨.ja, .ja, .ja, .ja, .ja, reueJa⟩ = .nichtZuBestrafen ∧
    beurteile229 ⟨.ja, .ja, .ja, .ja, .offen, ⟨.nein, .nein⟩⟩ = .offen := by
  decide

/-- Befund (§ 230): zwei Jahre; tätige Reue; ungültiges Zeichen kein Tatbestand. -/
theorem beispiele_230 :
    beurteile230 ⟨.ja, .ja, .ja, ⟨.nein, .nein⟩⟩ = .strafbar ⟨24, none⟩ ∧
    beurteile230 ⟨.nein, .ja, .ja, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile230 ⟨.ja, .nein, .ja, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile230 ⟨.ja, .ja, .nein, ⟨.nein, .nein⟩⟩ = .keinTatbestand ∧
    beurteile230 ⟨.ja, .ja, .ja, reueJa⟩ = .nichtZuBestrafen ∧
    beurteile230 ⟨.ja, .ja, .ja, ⟨.ja, .nein⟩⟩ = .strafbar ⟨24, none⟩ ∧
    beurteile230 ⟨.ja, .ja, .ja, ⟨.nein, .ja⟩⟩ = .strafbar ⟨24, none⟩ ∧
    beurteile230 ⟨.ja, .ja, .offen, ⟨.nein, .nein⟩⟩ = .offen := by
  decide

/-- Befund (§ 231): Gebrauch oder Überlassen sechs Monate oder 360 Tagessätze; tätige Reue nur bei Überlassen. -/
theorem beispiele_231 :
    beurteile231 { tat := .gebrauchen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .ja, ueberlassen := .nein, ueberlassungsvorsatz := .nein, reue := beispielReue226NeinR } = .strafbar ⟨6, some 360⟩ ∧
    beurteile231 { tat := .ueberlassen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .nein, ueberlassen := .ja, ueberlassungsvorsatz := .ja, reue := beispielReue226NeinR } = .strafbar ⟨6, some 360⟩ ∧
    beurteile231 { tat := .ueberlassen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .nein, ueberlassen := .ja, ueberlassungsvorsatz := .ja, reue := reueJa } = .nichtZuBestrafen ∧
    beurteile231 { tat := .gebrauchen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .ja, ueberlassen := .nein, ueberlassungsvorsatz := .nein, reue := reueJa } = .strafbar ⟨6, some 360⟩ ∧
    beurteile231 { tat := .gebrauchen, amtlicherAusweis := .nein, gebrauchtAlsEigener := .ja, ueberlassen := .nein, ueberlassungsvorsatz := .nein, reue := beispielReue226NeinR } = .keinTatbestand ∧
    beurteile231 { tat := .gebrauchen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .nein, ueberlassen := .ja, ueberlassungsvorsatz := .ja, reue := beispielReue226NeinR } = .keinTatbestand ∧
    beurteile231 { tat := .ueberlassen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .ja, ueberlassen := .nein, ueberlassungsvorsatz := .ja, reue := beispielReue226NeinR } = .keinTatbestand ∧
    beurteile231 { tat := .ueberlassen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .nein, ueberlassen := .ja, ueberlassungsvorsatz := .nein, reue := beispielReue226NeinR } = .keinTatbestand ∧
    beurteile231 { tat := .ueberlassen, amtlicherAusweis := .nein, gebrauchtAlsEigener := .nein, ueberlassen := .ja, ueberlassungsvorsatz := .ja, reue := beispielReue226NeinR } = .keinTatbestand ∧
    beurteile231 { tat := .gebrauchen, amtlicherAusweis := .offen, gebrauchtAlsEigener := .ja, ueberlassen := .nein, ueberlassungsvorsatz := .nein, reue := beispielReue226NeinR } = .offen ∧
    beurteile231 { tat := .ueberlassen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .nein, ueberlassen := .ja, ueberlassungsvorsatz := .offen, reue := beispielReue226NeinR } = .offen ∧
    beurteile231 { tat := .ueberlassen, amtlicherAusweis := .ja, gebrauchtAlsEigener := .nein, ueberlassen := .ja, ueberlassungsvorsatz := .ja } = .offen := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`). -/
theorem strafbarW_ausgaenge :
    Ergebnis.strafbarW .keinTatbestand = Wertung.nein ∧ Ergebnis.strafbarW .nichtZuBestrafen = Wertung.nein ∧
    Ergebnis.strafbarW (.strafbar rahmenEinJahr) = Wertung.ja ∧ Ergebnis.strafbarW .offen = Wertung.offen := by
  decide

end AustrianLawLean.StGB.Urkundennebendelikte
