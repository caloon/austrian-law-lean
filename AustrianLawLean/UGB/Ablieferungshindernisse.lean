import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Lagergeschaeft
import AustrianLawLean.UGB.Frachtgeschaeft
import AustrianLawLean.UGB.Warenkauf
import AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung

/-!
# Ablieferungshindernisse, Erlöschen der Ansprüche, Verjährung und CMR im Inland (§§ 437 bis 439a UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 437 (`NOR40070061`), § 438 (`NOR40070062`), § 439 (`NOR40070063`), § 439a (`NOR12022004`).

Viertes Buch, Sechster Abschnitt „Frachtgeschäft“, vierter Teil. Modelliert ist, was der Frachtführer bei einem Ablieferungshindernis tun muss und darf: den Absender in Kenntnis setzen, das Gut hinterlegen oder bei Verderb verkaufen lassen und beide Beteiligten benachrichtigen, mit Schadenersatz bei Unterlassung (§ 437); wann alle Ansprüche gegen den Frachtführer mit Annahme des Gutes und Zahlung erlöschen, die Ausnahmen für amtlich festgestellte und verdeckte Mängel mit der Wochenfrist des Antrags auf Feststellung und der Ausschluss der Berufung bei Vorsatz und grober Fahrlässigkeit (§ 438); die Verjährung der Ansprüche nach den Regeln des § 414 (§ 439); und wann die Art 2 bis 30 und 32 bis 41 der CMR auch für eine Beförderung auf der Straße zwischen zwei inländischen Orten gelten (§ 439a). Fristen rechnen nach `Grundlagen.Datum` (Woche über 7 Tage) und `Grundlagen.Fristende` (Art 5 EuFrÜb als Voreinstellung des Zivilrechts, Karfreitag offen); die Verjährung ist die des Spediteurs (`SpeditionFesteSpesenVerjaehrung`). Der Frachtvertrag selbst steht in `Frachtgeschaeft`, die Verfügungsrechte in `VerfuegungsrechtEmpfaenger`, das Pfandrecht und der Ladeschein in `PfandrechtFrachtfuehrer` und `Ladeschein`. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung der Vorschrift fehlt feststehend.

Zitate:
* **§ 437 UGB:**
  * § 437 Abs 1: „Ist der Empfänger des Gutes nicht zu ermitteln oder verweigert er die Annahme oder ergibt sich ein sonstiges Ablieferungshindernis, so hat der Frachtführer den Absender unverzüglich hiervon in Kenntnis zu setzen und dessen Anweisungen einzuholen.“
  * § 437 Abs 2 Satz 1: „Ist dies den Umständen nach nicht tunlich oder der Absender mit der Erteilung der Anweisung säumig oder die Anweisung nicht ausführbar, so ist der Frachtführer befugt, das Gut in einem öffentlichen Lagerhaus oder sonst in sicherer Weise zu hinterlegen.“
  * § 437 Abs 2 Satz 2: „Er kann, falls das Gut dem Verderben ausgesetzt und Gefahr im Verzug ist, das Gut auch gemäß § 373 Abs. 2 bis 4 verkaufen lassen.“
  * § 437 Abs 3: „Von der Hinterlegung und dem Verkaufe des Gutes hat der Frachtführer den Absender und den Empfänger unverzüglich zu benachrichtigen, es sei denn, daß dies untunlich ist; im Falle der Unterlassung ist er zum Schadensersatze verpflichtet.“
* **§ 438 UGB:**
  * § 438 Abs 1: „Ist die Fracht nebst den sonst auf dem Gute haftenden Forderungen bezahlt und das Gut angenommen, so sind alle Ansprüche gegen den Frachtführer aus dem Frachtvertrag erloschen.“
  * § 438 Abs 2: „Diese Vorschrift findet keine Anwendung, soweit die Beschädigung oder Minderung des Gutes vor dessen Annahme durch amtlich bestellte Sachverständige festgestellt ist.“
  * § 438 Abs 3 Satz 1: „Wegen einer Beschädigung oder Minderung des Gutes, die bei der Annahme äußerlich nicht erkennbar ist, kann der Frachtführer auch nach der Annahme des Gutes und der Bezahlung der Fracht in Anspruch genommen werden, wenn der Mangel in der Zeit zwischen der Übernahme des Gutes durch den Frachtführer und der Ablieferung entstanden ist und die Feststellung des Mangels durch amtlich bestellte Sachverständige unverzüglich nach der Entdeckung und spätestens binnen einer Woche nach der Annahme beantragt wird.“
  * § 438 Abs 3 Satz 2: „Ist dem Frachtführer der Mangel unverzüglich nach der Entdeckung und binnen der bezeichneten Frist angezeigt, so genügt es, wenn die Feststellung unverzüglich nach dem Zeitpunkte beantragt wird, bis zu welchem der Eingang einer Antwort des Frachtführers unter regelmäßigen Umständen erwartet werden darf.“
  * § 438 Abs 4: „Die Kosten einer von dem Empfangsberechtigten beantragten Feststellung sind von dem Frachtführer zu tragen, wenn ein Verlust oder eine Beschädigung ermittelt wird, für welche der Frachtführer Ersatz leisten muß.“
  * § 438 Abs 5: „Der Frachtführer kann sich auf diese Vorschriften nicht berufen, wenn er den Schaden durch Vorsatz oder grobe Fahrlässigkeit herbeigeführt hat.“
* **§ 439 UGB:**
  * § 439 Satz 1: „Auf die Verjährung der Ansprüche gegen den Frachtführer wegen Verlustes, Minderung, Beschädigung oder verspäteter Ablieferung des Gutes finden die Vorschriften des § 414 entsprechende Anwendung.“
  * § 439 Satz 2: „Dies gilt nicht für die im § 432 Abs. 3 bezeichneten Ansprüche.“
* **§ 439a UGB:**
  * § 439a Abs 1: „Auf den Abschluß und die Ausführung des Vertrages über die entgeltliche Beförderung von Gütern auf der Straße - ausgenommen Umzugsgut - mittels Fahrzeugen, die Haftung des Frachtführers, Reklamationen und das Rechtsverhältnis zwischen aufeinanderfolgenden Frachtführern sind die Art. 2 bis 30 und 32 bis 41 des Übereinkommens vom 19. Mai 1956, BGBl. Nr. 138/1961, über den Beförderungsvertrag im internationalen Straßengüterverkehr (CMR) in der Fassung des Protokolls vom 5. Juli 1978, BGBl. Nr. 192/1981, in der für Österreich jeweils geltenden Fassung auch dann anzuwenden, wenn der vertragliche Ort der Übernahme und der vertragliche Ort der Ablieferung des Gutes im Inland liegen.“
  * § 439a Abs 2: „Im Sinne des Abs. 1 sind unter Fahrzeugen Kraftfahrzeuge, Sattelkraftfahrzeuge, Anhänger und Sattelanhänger gemäß Art. I lit. p, q, r und u des Übereinkommens über den Straßenverkehr, BGBl. Nr. 289/1982, zu verstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 437 (0 Treffer), § 438 (0 Treffer), § 439 (1 Treffer, gelesen), § 439a (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Gelesen wurden nur die Rechtssatztexte, nicht die Entscheidungen. Zu § 437 und § 438 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §437“ und „UGB §438“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft). Rechtssätze im Wortlaut:
* § 439, OGH **RS0132093** (`ECLI:AT:OGH0002:2018:RS0132093`, 7Ob116/17k; 2018-04-20): »Die Vereinbarung der Verjährungsfrist des § 64 AÖSp ist eine dem § 662 UGB widersprechende und daher unzulässige Begünstigung des Frächters. Für Schäden im Anwendungsbereich des § 663 Abs 2 Z 2 UGB ist eine Verkürzung der Verjährungsfrist gemäß § 64 AÖSp zulässig und wirksam.« Einordnung: Der Rechtssatz betrifft die Vereinbarung einer verkürzten Verjährungsfrist (§ 64 AÖSp) und ihre Zulässigkeit; § 662 UGB regelt die Unabdingbarkeit der Verfrachterhaftung beim Konnossement (Seefrachtrecht, nicht Gegenstand dieses Pakets), nicht die Verjährung selbst; die Verjährungsvereinbarung ist der Gegenstand. Der zweite Satz des Rechtssatzes (§ 663 Abs 2 Z 2 UGB: Pflichten des Verfrachters in der Zeit vor der Einladung und nach der Ausladung) betrifft die Landphasen der Beförderung, für die nach dem Network-System (RS0126556) die Haftungsordnung der Landstrecke in Betracht kommt, also auch die §§ 425 ff; das Modell leitet daraus nichts ab. Der Rechtssatz sagt nichts zum Wortlaut des § 439 und wird für § 439 nicht herangezogen (keine Modellaussage daraus).
* § 439a, OGH **RS0126558** (`ECLI:AT:OGH0002:2011:RS0126558`, 7Ob145/10i; 7Ob98/10b; 7Ob2/16v; 7Ob183/25z; 2025-12-17): »Mit § 439a UGB wollte der Gesetzgeber nur den Transport für das österreichische Inland regeln, sodass der nicht grenzüberschreitende Transport im Ausland bei Anwendbarkeit österreichischen Rechts auch unter Berücksichtigung dieser Bestimmung nicht der CMR unterliegt.« Modelliert in `cmrKraftPara439aAnwendbar` (liegt einer der beiden vertraglichen Orte im Ausland, gilt § 439a nicht: `nein`).
* § 439a, OGH **RS0131136** (`ECLI:AT:OGH0002:2016:RS0131136`, 7Ob2/16v; 2016-11-30): »Im Fall eines Distanzschadens ist zur Beurteilung der schadenstiftenden Handlung nach den am betreffenden Ort geltenden Verhaltenspflichten auf den Handlungsort als unmittelbaren Ausgangspunkt und erstes Element des Schadens abzustellen. Ist das direkt den späteren Schaden auslösende Verhalten (die „Grundursache“) eines Distanzschadens im Rahmen eines multimodalen Transports einer ganz bestimmten Teilstrecke zuzuordnen, dann gilt für die Beurteilung der schadenauslösenden Handlung das für diese Teilstrecke maßgebliche Haftungsregime.« Einordnung: ergänzt den Rechtssatz RS0126556 (§ 425, Schadensort), der bei bekanntem Schadensort auf die Teilstrecke abstellt, auf der der Schaden eingetreten ist; bei einem Distanzschaden zählt nach diesem Rechtssatz die Teilstrecke der Grundursache. Modelliert in `massgeblicherSchadensort` und `frachtrechtPara425ffBeiDistanzschaden`.
* § 439a, OGH **RS0128577** (`ECLI:AT:OGH0002:2012:RS0128577`, 7Ob174/12g; 2012-12-19): »Mit § 439a HGB (nunmehr UGB) wurde allein die Beförderung im Straßengüterverkehr für innerösterreichische Transporte, nicht jedoch die Haftung der Frachtführer schlechthin ‑ also nicht auch dann, wenn gar keine Beförderung von Gütern auf der Straße erfolgt ‑ den Regeln der CMR unterstellt.« Modelliert in `cmrKraftPara439aAnwendbar` (ohne Beförderung auf der Straße: `nein`).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: RS0126558 und RS0128577 bestätigen den Wortlaut des § 439a Abs 1 („auch dann … im Inland“, „Güter auf der Straße“); RS0131136 ergänzt § 425 für Distanzschäden (siehe Einordnung); RS0132093 betrifft die Vereinbarung der Verjährung beim Seefrachtrecht (§ 662, § 663 Abs 2 Z 2 UGB).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 437 Abs 2 Satz 2 sagt, der Frachtführer könne das Gut bei Verderb und Gefahr im Verzug „auch“ verkaufen lassen. Ob dazu zusätzlich die Voraussetzungen des Satzes 1 vorliegen müssen (Anweisung nicht tunlich, Absender säumig oder Anweisung nicht ausführbar), sagt der Text nicht; das Modell führt beide Lesarten (`VerkaufLesart`) und entscheidet nicht, welche gilt. Dass ein Ablieferungshindernis nach Abs 1 vorliegt, setzen beide Lesarten voraus (der Satz steht im Zusammenhang des Hindernisses).
* § 437 Abs 2 Satz 2 nennt „dem Verderben ausgesetzt“ und „Gefahr im Verzug“ als zwei Voraussetzungen; das Modell führt jede als eigene Wertung (`verderbAusgesetzt`, `gefahrImVerzug`). Bei § 437 Abs 2 Satz 2 sagt der Text nichts zum Fall ohne Verderb oder ohne Gefahr im Verzug (`offen`); wenn die Anweisung einholbar ist, gehen Abs 1 und Abs 2 Satz 1 vor; als Lesart nennt das der Kopf nicht, im Modell entscheidet `VerkaufLesart`.
* § 437 Abs 2 Satz 2 verweist auf § 373 Abs 2 bis 4: Das Modell übernimmt aus Abs 2 die zulässige Verkaufsart und die Androhung (`verkaufswegZulaessig`, wie `Warenkauf.verkaufsartZulaessig` und `Warenkauf.androhungGenuegt`); die Abs 3 und 4 des § 373 (Mitbieten und Rechnung des Verkaufs) sind nicht auf Frachtführer und Absender übertragen, weil die Rollen („Verkäufer“, „Käufer“) nicht eindeutig zugeordnet sind.
* § 437 Abs 3 nennt für die Ersatzpflicht bei Unterlassung kein Verschulden („im Falle der Unterlassung ist er zum Schadensersatze verpflichtet“): Das Modell führt beide Lesarten (`Verschuldenslesart` aus `Lagergeschaeft`): ohne Verschulden genügt die Unterlassung, mit Verschulden braucht es zusätzlich ein Verschulden.
* § 438 Abs 1 lässt die Ansprüche erlöschen, wenn „die Fracht nebst den sonst auf dem Gute haftenden Forderungen bezahlt und das Gut angenommen“ ist: Das Modell prüft nur, ob beides vorliegt (Eingaben), nicht, in welcher Reihenfolge oder bei Teilzahlung. Bezahlung und Annahme sind eine hinreichende Bedingung des Erlöschens („sind erloschen, wenn“): Fehlt eines von beiden, tritt das Erlöschen nach Abs 1 nicht ein, ob die Ansprüche aus einem anderen Grund erloschen sind, sagt § 438 nicht (`offen`, nicht `nein`; `erloschenNachAbs1`).
* § 438 Abs 2 gilt „soweit“ die Beschädigung oder Minderung durch amtlich bestellte Sachverständige festgestellt ist, und Abs 3 gilt „wegen einer Beschädigung oder Minderung“: Beides ist ein Teil-Bezug, der Wortlaut ist hier nicht offen. Das Modell rechnet darum je Beschädigung oder Minderung (`Mangel`) und je festgestelltem Teil in Cent: Die Ausnahme des Abs 2 nimmt nur den festgestellten Teil des Mangels aus (`Mangel.festgestellterTeil`), die des Abs 3 gilt je Mangel (`Mangel.ausnahmeAbs3`). Ergebnis ist der nach § 438 erloschene Betrag in Cent (`erloschenerBetragNachPara438`, `erloschenerGesamtbetrag`); fehlt der Bezug (`festgestellterTeil = none`) und hängt das Ergebnis davon ab, ist der Betrag unbestimmt (`none`).
* § 438 Abs 3 Satz 1 verlangt, dass der Antrag „spätestens binnen einer Woche nach der Annahme“ gestellt wird: Das Modell rechnet die Woche als 7 Tage nach dem Annahmetag und das Ende nach Art 5 EuFrÜb (Handlung, die vor Ablauf der Frist vorzunehmen ist); ob der Karfreitag als freier Tag gilt, ist offen und führt zu `offen` zwischen den beiden Enden (`Grundlagen.Fristende`). Die Regel zum Fristende ist Eingabe (`Regel`, Voreinstellung `Regel.zivilrecht`); dieselbe Voreinstellung rechnen alle Fristen dieses Pakets einheitlich (`Lagergeschaeft`, `Frachtgeschaeft`, `PfandrechtFrachtfuehrer`); das UGB ordnet zum Samstag nichts an.
* § 438 Abs 3 Satz 1 nennt die Entdeckung „unverzüglich“; „unverzüglich“ ist eine Wertung der Eingabe, nicht aus Tagen berechnet.
* § 438 Abs 4 sagt, die Kosten „sind von dem Frachtführer zu tragen, wenn“ ein ersatzpflichtiger Verlust oder eine ersatzpflichtige Beschädigung ermittelt wird: nur die Bedingung für die Kostentragung durch den Frachtführer; sonst sagt der Text nicht, wer die Kosten trägt (`offen`).
* § 438 Abs 5 sagt, der Frachtführer könne sich „auf diese Vorschriften“ nicht berufen; das Modell bezieht das auf das Erlöschen (Abs 1 bis 3) und lässt die Frage, ob auch Formerfordernisse des Abs 3 (Antrag, Anzeige) gegen den Frachtführer wirken, aus, weil sie den Anspruchsteller betreffen. Abs 5 sagt nur, wann er sich nicht berufen kann; das Modell führt es als Frage, ob Abs 5 der Berufung entgegensteht (`berufungNichtAusgeschlossenNachAbs5`), nicht als Aussage, dass er sich sonst berufen kann.
* § 439 Satz 1 verweist für Verlust, Minderung, Beschädigung und verspätete Ablieferung auf § 414 „entsprechend“; das Modell übernimmt die Regeln des Spediteurs unverändert (`SpeditionFesteSpesenVerjaehrung`), nur der Frachtführer steht anstelle des Spediteurs. Satz 2 nimmt die Ansprüche nach § 432 Abs 3 (Rückgriff unter den Frachtführern) aus; was für sie gilt, sagt der Text nicht (`offen`).
* § 439a Abs 2 sagt, „unter Fahrzeugen“ seien die vier genannten Arten „zu verstehen“; ob die Aufzählung abschließend ist, sagt der Text nicht (andere Arten: `offen`). Die Begriffe Art I lit p, q, r und u des Übereinkommens über den Straßenverkehr (BGBl. Nr. 289/1982) sind nicht gelesen; das Modell kennt nur die Namen der Arten.
* § 439a Abs 1 nennt „Umzugsgut“ ohne Begriffsbestimmung (Wertung der Eingabe); die CMR-Artikel ohne Nummern 1, 31 und 42 ff. gelten kraft § 439a nicht; ob sie auf anderem Weg gelten (Art 1 CMR unmittelbar), sagt § 439a nicht und das Modell lässt es offen (`nein` heißt nur: nicht kraft § 439a).

## Befunde

* **Hindernis und Information (`hindernis_beispiele`, `informationspflicht_beispiele`):** Nicht zu ermitteln, Annahmeverweigerung oder sonstiges Hindernis lösen die Pflicht aus, den Absender zu informieren; ohne Hindernis besteht sie nicht.
* **Hinterlegung und Verkauf (`hinterlegung_beispiele`, `verkauf_lesarten`, `verkaufsweg_beispiele`):** Bei einem Hindernis darf hinterlegt werden, wenn die Anweisung nicht tunlich, der Absender säumig oder die Anweisung nicht ausführbar ist, in einem öffentlichen Lagerhaus oder sonst sicher; verkauft werden darf bei Verderb und Gefahr im Verzug (ob zusätzlich die Voraussetzungen des Satzes 1 nötig sind, hängt von der Lesart ab).
* **Benachrichtigung und Schadenersatz (`benachrichtigung_beispiele`, `schadenersatz_lesarten`):** Nach Hinterlegung oder Verkauf sind Absender und Empfänger unverzüglich zu benachrichtigen, es sei denn, das ist untunlich; bei Unterlassung folgt Ersatz dem Grunde nach (mit oder ohne Verschulden je nach Lesart).
* **Erlöschen (`erloschen_beispiele`, `ausnahme_beispiele`, `anspruch_erloschen_beispiele`, `mehrere_maengel`, `berufung_beispiele`):** Mit Bezahlung und Annahme erlöschen die Ansprüche nach Abs 1 (fehlt eines von beiden, `offen`); das gilt je Beschädigung oder Minderung nur für den Teil, der nicht vor der Annahme durch amtlich bestellte Sachverständige festgestellt ist (Abs 2 „soweit“), nicht bei verdecktem Mangel mit rechtzeitigem Antrag (Abs 3, je Mangel), und nicht gegenüber einem Frachtführer, der vorsätzlich oder grob fahrlässig gehandelt hat (Abs 5). Ergebnis ist der erloschene Betrag in Cent; fehlt der Bezug, ist er unbestimmt.
* **Wochenfrist (`wochenfrist_beispiele`, `wochenfrist_wochenende`, `wochenfrist_karfreitag`, `antrag_beispiele`):** Der Antrag auf Feststellung ist innerhalb einer Woche nach der Annahme zu stellen (ein Ende am Wochenende rückt nach der Regel, Voreinstellung `Regel.zivilrecht`, auf den nächsten Werktag, mit offenem Karfreitag; `wochenfrist_regel_unterscheidet`), und unverzüglich nach der Entdeckung; bei Anzeige an den Frachtführer genügt der Antrag unverzüglich nach dem Zeitpunkt der erwartbaren Antwort.
* **Kosten (`kosten_beispiele`):** Der Frachtführer trägt die Kosten der beantragten Feststellung, wenn ein von ihm zu ersetzender Verlust oder eine Beschädigung ermittelt wird.
* **Verjährung (`verjaehrung_beispiele`, `verjaehrung_wie_spediteur`, `verjaehrung_ausnahme_432`, `aufrechnung_beispiele`):** Die Verjährung beginnt und endet wie beim Spediteur (§ 414, ein Jahr, Beginn bei Beschädigung mit der Ablieferung, bei Verlust mit dem Tag, an dem die Ablieferung hätte erfolgen müssen); die Ansprüche nach § 432 Abs 3 sind ausgenommen.
* **CMR im Inland (`fahrzeug_beispiele`, `cmr_beispiele`, `cmr_artikel_beispiele`, `distanzschaden_beispiele`):** Die CMR gilt kraft § 439a nur für entgeltliche Beförderung von Gütern auf der Straße mit Fahrzeugen, ohne Umzugsgut, zwischen zwei inländischen Orten; die Artikel 1, 31 und 42 ff. sind ausgenommen; bei Distanzschäden entscheidet die Teilstrecke der Grundursache; ob dort die §§ 425 ff gelten, hängt zusätzlich davon ab, ob ein Sonderrecht (etwa die CMR) greift.

**Annahmen:**
* Geld in ganzen Cent; Tage sind Kalendertage; Fristen rechnen nach `Grundlagen.Datum` und `Grundlagen.Fristende`.
* „Unverzüglich“, „untunlich“, „säumig“, „ausführbar“, „sicher“, „äußerlich erkennbar“ und „Umzugsgut“ sind Wertungen der Eingabe.
* Die Verjährung des Frachtführers rechnet mit den Regeln des § 414 in der Fassung des Moduls `SpeditionFesteSpesenVerjaehrung` (zwölf Monate, Verlängerung durch Vertrag, kürzere Vereinbarung ungeregelt).

## Nicht modelliert

* Das Verfahren der Hinterlegung und des Verkaufs im Einzelnen (Auswahl des Lagerhauses, Versteigerung, Mitbieten, Verrechnung des Erlöses) und die Anwendung von § 373 Abs 3 und 4 auf Frachtführer und Absender; der Inhalt der CMR-Artikel selbst und der Begriffe Art I lit p, q, r und u des Übereinkommens über den Straßenverkehr; die Rechtsfolgen der Haftung nach der CMR.
* Die Höhe des Schadenersatzes nach § 437 Abs 3 (nur dem Grunde nach) und der Umfang des Verkaufs oder der Hinterlegung bei Teilmengen.
* Die Verjährung für Ansprüche aus Seefrachtgeschäften (§ 662 UGB) und die Allgemeinen Österreichischen Spediteurbedingungen (RS0132093 wird nicht angewendet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 437 bis 439a UGB (Ablieferungshindernis mit Hinterlegung, Verkauf und Benachrichtigung, Erlöschen der Ansprüche mit Wochenfrist, Verjährung wie § 414, CMR im Inland, OGH RS0126558, RS0131136, RS0128577) | `hindernis_beispiele`, `hinterlegung_beispiele`, `verkauf_lesarten`, `benachrichtigung_beispiele`, `schadenersatz_lesarten`, `erloschen_beispiele`, `wochenfrist_beispiele`, `wochenfrist_wochenende`, `anspruch_erloschen_beispiele`, `mehrere_maengel`, `verjaehrung_beispiele`, `cmr_beispiele`, `cmr_artikel_beispiele`, `distanzschaden_beispiele`

namespace AustrianLawLean.UGB.Ablieferungshindernisse

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende)
open AustrianLawLean.UGB.Lagergeschaeft (Verschuldenslesart haftungDemGrunde)
open AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung (Schadensart)
open AustrianLawLean.UGB.Frachtgeschaeft (Befoerderungsweg)

/-! ## § 437: Ablieferungshindernisse -/

/-- § 437 Abs 1 (Voraussetzung): Ein Ablieferungshindernis liegt vor, wenn der Empfänger nicht zu ermitteln ist, er die Annahme verweigert oder sich ein sonstiges Ablieferungshindernis ergibt (Kleene-Oder der drei Wertungen). -/
def ablieferungshindernis (empfaengerNichtZuErmitteln annahmeVerweigert sonstigesHindernis : Wertung) : Wertung :=
  Wertung.oder empfaengerNichtZuErmitteln (Wertung.oder annahmeVerweigert sonstigesHindernis)

/-- § 437 Abs 1: Bei einem Ablieferungshindernis hat der Frachtführer den Absender unverzüglich in Kenntnis zu setzen und dessen Anweisungen einzuholen: die Pflicht besteht bei einem Hindernis (`ja`), ohne ein solches nicht (`nein`).
    @key p437/abs1 -/
def informationspflicht (empfaengerNichtZuErmitteln annahmeVerweigert sonstigesHindernis : Wertung) : Wertung :=
  ablieferungshindernis empfaengerNichtZuErmitteln annahmeVerweigert sonstigesHindernis

theorem hindernis_beispiele :
    ablieferungshindernis .ja .nein .nein = .ja ∧ ablieferungshindernis .nein .ja .nein = .ja ∧ ablieferungshindernis .nein .nein .ja = .ja ∧
    ablieferungshindernis .nein .nein .nein = .nein ∧ ablieferungshindernis .nein .offen .nein = .offen ∧ ablieferungshindernis .offen .nein .ja = .ja := by decide

theorem informationspflicht_beispiele :
    informationspflicht .ja .nein .nein = .ja ∧ informationspflicht .nein .nein .nein = .nein ∧ informationspflicht .nein .offen .nein = .offen := by decide

/-- § 437 Abs 2 Satz 1 (Voraussetzung): „Ist dies den Umständen nach nicht tunlich oder der Absender mit der Erteilung der Anweisung säumig oder die Anweisung nicht ausführbar“: eines der drei genügt (Kleene-Oder).
    @key p437/abs2/satz1 -/
def anweisungNichtEinholbar (nichtTunlich absenderSaeumig anweisungNichtAusfuehrbar : Wertung) : Wertung :=
  Wertung.oder nichtTunlich (Wertung.oder absenderSaeumig anweisungNichtAusfuehrbar)

/-- § 437 Abs 2 Satz 1: Der Frachtführer ist befugt, das Gut in einem öffentlichen Lagerhaus oder sonst in sicherer Weise zu hinterlegen, wenn ein Ablieferungshindernis besteht und die Anweisung nicht einholbar ist; der Ort wird wie in § 373 Abs 1 beurteilt (`Warenkauf.hinterlegungBefugt`: öffentliches Lagerhaus, sonst eine sichere Weise).
    @key p437/abs2/satz1 -/
def hinterlegungBefugt (hindernis anweisungNichtEinholbar : Wertung) (ort : Warenkauf.Ort) : Wertung :=
  Warenkauf.hinterlegungBefugt (Wertung.und hindernis anweisungNichtEinholbar) ort

theorem hinterlegung_beispiele :
    hinterlegungBefugt .ja .ja .oeffentlichesLagerhaus = .ja ∧ hinterlegungBefugt .ja .ja (.sonstigeWeise .ja) = .ja ∧
    hinterlegungBefugt .ja .ja (.sonstigeWeise .nein) = .nein ∧ hinterlegungBefugt .ja .nein .oeffentlichesLagerhaus = .nein ∧
    hinterlegungBefugt .nein .ja .oeffentlichesLagerhaus = .nein ∧ hinterlegungBefugt .ja .offen .oeffentlichesLagerhaus = .offen ∧
    anweisungNichtEinholbar .ja .nein .nein = .ja ∧ anweisungNichtEinholbar .nein .ja .nein = .ja ∧ anweisungNichtEinholbar .nein .nein .ja = .ja ∧
    anweisungNichtEinholbar .nein .nein .nein = .nein := by decide

/-- Die beiden Lesarten zu § 437 Abs 2 Satz 2: Der Verkauf bei Verderb ist unabhängig von den Voraussetzungen des Satzes 1 befugt (`ohneVoraussetzungenSatz1`), oder auch sie müssen vorliegen (`mitVoraussetzungenSatz1`). Das Modell entscheidet nicht, welche gilt. -/
inductive VerkaufLesart where
  /-- Verderb und Gefahr im Verzug genügen (neben dem Hindernis). -/
  | ohneVoraussetzungenSatz1
  /-- Zusätzlich muss die Anweisung nicht einholbar sein (Satz 1). -/
  | mitVoraussetzungenSatz1
  deriving DecidableEq, Repr

/-- § 437 Abs 2 Satz 2: Der Frachtführer kann, falls das Gut dem Verderben ausgesetzt und Gefahr im Verzug ist, das Gut auch verkaufen lassen: bei einem Hindernis (und je nach Lesart zusätzlich bei nicht einholbarer Anweisung) `ja`; steht fest, dass das Gut nicht dem Verderben ausgesetzt oder keine Gefahr im Verzug ist, sagt der Satz nichts (`offen`). „Dem Verderben ausgesetzt“ und „Gefahr im Verzug“ sind zwei Wertungen (Kleene-„und“); ergibt die Lesart schon `nein` (kein Hindernis), bleibt es `nein`.
    @key p437/abs2/satz2 -/
def verkaufBefugt (l : VerkaufLesart) (hindernis anweisungNichtEinholbar : Wertung) (verderbAusgesetzt gefahrImVerzug : Wertung) : Wertung :=
  let lesart := match l with
    | .ohneVoraussetzungenSatz1 => hindernis
    | .mitVoraussetzungenSatz1 => Wertung.und hindernis anweisungNichtEinholbar
  match Wertung.und verderbAusgesetzt gefahrImVerzug with
  | .nein => .offen
  | w => Wertung.und w lesart

/-- § 437 Abs 2 Satz 2 (Verweis auf § 373 Abs 2): Der Verkauf geschieht in einer nach § 373 Abs 2 zulässigen Art (öffentliche Versteigerung, oder freihändig bei Börsen- oder Marktpreis zum laufenden Preis) und nach Androhung; die Androhung ist bei Verderb und Gefahr im Verzug entbehrlich, oder wenn sie untunlich ist (`Warenkauf.androhungGenuegt`; die Entbehrlichkeit rechnet das Modell wie `Warenkauf.androhungEntbehrlich`, aber mit zwei Wertungen statt einer `Bool`).
    @key p437/abs2/satz2 -/
def verkaufswegZulaessig (art : Warenkauf.Verkaufsart) (hatBoersenOderMarktpreis zumLaufendenPreis androhungErfolgt : Bool)
    (verderbAusgesetzt gefahrImVerzug androhungUntunlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (Warenkauf.verkaufsartZulaessig hatBoersenOderMarktpreis zumLaufendenPreis art))
    (Warenkauf.androhungGenuegt androhungErfolgt (Wertung.oder (Wertung.und verderbAusgesetzt gefahrImVerzug) androhungUntunlich))

/-- Beispiele: Bei Verderb und Gefahr im Verzug ist der Verkauf bei Hindernis `ja`; ohne Verderb `offen`; ist die Anweisung einholbar, unterscheiden sich die Lesarten (ohne Voraussetzungen `ja`, mit Voraussetzungen `nein`); ist sie nicht einholbar, stimmen sie überein; ist sie offen, ist es nur die Lesart mit Voraussetzungen. -/
theorem verkauf_lesarten :
    verkaufBefugt .ohneVoraussetzungenSatz1 .ja .nein .ja .ja = .ja ∧ verkaufBefugt .mitVoraussetzungenSatz1 .ja .nein .ja .ja = .nein ∧
    verkaufBefugt .ohneVoraussetzungenSatz1 .ja .ja .ja .ja = .ja ∧ verkaufBefugt .mitVoraussetzungenSatz1 .ja .ja .ja .ja = .ja ∧
    verkaufBefugt .ohneVoraussetzungenSatz1 .ja .offen .ja .ja = .ja ∧ verkaufBefugt .mitVoraussetzungenSatz1 .ja .offen .ja .ja = .offen ∧
    verkaufBefugt .ohneVoraussetzungenSatz1 .ja .ja .nein .ja = .offen ∧ verkaufBefugt .mitVoraussetzungenSatz1 .ja .ja .ja .nein = .offen ∧
    verkaufBefugt .ohneVoraussetzungenSatz1 .nein .ja .ja .ja = .nein ∧ verkaufBefugt .mitVoraussetzungenSatz1 .nein .ja .ja .ja = .nein ∧
    verkaufBefugt .ohneVoraussetzungenSatz1 .ja .ja .offen .ja = .offen ∧ verkaufBefugt .ohneVoraussetzungenSatz1 .nein .ja .ja .offen = .nein := by decide

theorem verkaufsweg_beispiele :
    verkaufswegZulaessig .oeffentlicheVersteigerung false false true .nein .nein .nein = .ja ∧
    verkaufswegZulaessig .oeffentlicheVersteigerung false false false .ja .ja .nein = .ja ∧
    verkaufswegZulaessig .oeffentlicheVersteigerung false false false .ja .nein .nein = .nein ∧
    verkaufswegZulaessig .oeffentlicheVersteigerung false false false .nein .ja .nein = .nein ∧
    verkaufswegZulaessig .oeffentlicheVersteigerung false false false .nein .nein .nein = .nein ∧
    verkaufswegZulaessig .oeffentlicheVersteigerung false false false .nein .nein .ja = .ja ∧
    verkaufswegZulaessig .freihaendig true true true .nein .nein .nein = .ja ∧ verkaufswegZulaessig .freihaendig true false true .nein .nein .nein = .nein ∧
    verkaufswegZulaessig .freihaendig false true true .nein .nein .nein = .nein := by decide

/-- § 437 Abs 3 Satz 1: Von der Hinterlegung und dem Verkauf hat der Frachtführer den Absender und den Empfänger unverzüglich zu benachrichtigen, es sei denn, dass dies untunlich ist: die Pflicht besteht, wenn hinterlegt oder verkauft wurde und die Benachrichtigung nicht untunlich ist; ohne Hinterlegung und Verkauf `nein`.
    @key p437/abs3 -/
def benachrichtigungGeschuldet (hinterlegtOderVerkauft : Bool) (untunlich : Wertung) : Wertung :=
  if hinterlegtOderVerkauft then Wertung.nicht untunlich else .nein

/-- § 437 Abs 3: Die Benachrichtigung wurde versäumt: Sie ist geschuldet und nicht an beide (Absender und Empfänger) unverzüglich erfolgt.
    @key p437/abs3 -/
def benachrichtigungVersaeumt (hinterlegtOderVerkauft : Bool) (untunlich absenderBenachrichtigt empfaengerBenachrichtigt : Wertung) : Wertung :=
  Wertung.und (benachrichtigungGeschuldet hinterlegtOderVerkauft untunlich) (Wertung.nicht (Wertung.und absenderBenachrichtigt empfaengerBenachrichtigt))

/-- § 437 Abs 3 (Halbsatz nach dem Semikolon): Im Falle der Unterlassung ist der Frachtführer zum Schadenersatz verpflichtet, dem Grunde nach: ohne Schaden besteht die Pflicht nach dieser Vorschrift nicht (`nein`), sonst folgt sie dem Versäumnis unter der Lesart zum Verschulden (`Lagergeschaeft.haftungDemGrunde`).
    @key p437/abs3 -/
def schadenersatzpflichtig (hinterlegtOderVerkauft : Bool) (untunlich absenderBenachrichtigt empfaengerBenachrichtigt : Wertung) (schaden : Bool)
    (l : Verschuldenslesart) (verschulden : Wertung) : Wertung :=
  haftungDemGrunde (benachrichtigungVersaeumt hinterlegtOderVerkauft untunlich absenderBenachrichtigt empfaengerBenachrichtigt) schaden l verschulden

theorem benachrichtigung_beispiele :
    benachrichtigungGeschuldet true .nein = .ja ∧ benachrichtigungGeschuldet true .ja = .nein ∧ benachrichtigungGeschuldet true .offen = .offen ∧
    benachrichtigungGeschuldet false .nein = .nein ∧
    benachrichtigungVersaeumt true .nein .ja .ja = .nein ∧ benachrichtigungVersaeumt true .nein .ja .nein = .ja ∧
    benachrichtigungVersaeumt true .nein .nein .ja = .ja ∧ benachrichtigungVersaeumt true .ja .nein .nein = .nein ∧
    benachrichtigungVersaeumt false .nein .nein .nein = .nein := by decide

/-- Beide Lesarten: Wurde der Empfänger nicht benachrichtigt und ist ein Schaden entstanden, haftet der Frachtführer ohne Verschuldenserfordernis `ja`; mit Verschuldenserfordernis folgt die Haftung dem Verschulden (`nein` bei nachgewiesener Schuldlosigkeit); ohne Schaden besteht sie nicht. -/
theorem schadenersatz_lesarten :
    schadenersatzpflichtig true .nein .ja .nein true .ohneVerschulden .nein = .ja ∧
    schadenersatzpflichtig true .nein .ja .nein true .mitVerschulden .nein = .nein ∧
    schadenersatzpflichtig true .nein .ja .nein true .mitVerschulden .ja = .ja ∧
    schadenersatzpflichtig true .nein .ja .nein true .mitVerschulden .offen = .offen ∧
    schadenersatzpflichtig true .nein .ja .nein false .ohneVerschulden .ja = .nein ∧
    schadenersatzpflichtig true .nein .ja .ja true .ohneVerschulden .ja = .nein ∧
    schadenersatzpflichtig false .nein .nein .nein true .ohneVerschulden .ja = .nein := by decide

/-! ## § 438: Erlöschen der Ansprüche gegen den Frachtführer -/

/-- § 438 Abs 1: Sind die Fracht samt den sonst auf dem Gut haftenden Forderungen bezahlt und das Gut angenommen, sind alle Ansprüche gegen den Frachtführer aus dem Frachtvertrag erloschen: Das Erlöschen nach Abs 1 tritt dann ein (`ja`). Fehlt Bezahlung oder Annahme, tritt es nach Abs 1 nicht ein; ob die Ansprüche aus einem anderen Grund erloschen sind, sagt § 438 nicht (`offen`, nicht `nein`: „wenn“ nennt eine hinreichende Bedingung).
    @key p438/abs1 -/
def erloschenNachAbs1 (frachtUndForderungenBezahlt gutAngenommen : Bool) : Wertung :=
  if frachtUndForderungenBezahlt && gutAngenommen then .ja else .offen

/-- Eine Beschädigung oder Minderung des Gutes (ein Mangel): Bezugsgröße für § 438 Abs 2 („soweit“ die Beschädigung oder Minderung festgestellt ist) und Abs 3 („wegen einer Beschädigung oder Minderung“). -/
structure Mangel where
  /-- Der Betrag des Anspruchs wegen dieses Mangels in Cent. -/
  betrag : Nat
  /-- Der Teil des Mangels in Cent, der vor der Annahme durch amtlich bestellte Sachverständige festgestellt ist (Abs 2); `none`: nicht bekannt, welcher Teil (der Bezug fehlt). -/
  festgestellterTeil : Option Nat
  /-- Besteht für diesen Mangel die Ausnahme des Abs 3 (verdeckter Mangel mit rechtzeitigem Antrag, `ausnahmeVerdeckterMangel`)? -/
  ausnahmeAbs3 : Wertung
  deriving DecidableEq, Repr

/-- § 438 Abs 2: Diese Vorschrift findet keine Anwendung, soweit die Beschädigung oder Minderung des Gutes vor dessen Annahme durch amtlich bestellte Sachverständige festgestellt ist: der Teil des Mangels in Cent, den die Ausnahme ausnimmt (höchstens der Betrag des Mangels); ist der festgestellte Teil nicht bekannt, `none`.
    @key p438/abs2 -/
def ausnahmeFeststellungVorAnnahme (m : Mangel) : Option Nat :=
  m.festgestellterTeil.map fun t => min t m.betrag

/-- Das Ende der Wochenfrist nach der Annahme: sieben Tage nach dem Annahmetag, mit Fristende nach der Regel `r` aus `Grundlagen.Fristende` (Voreinstellung `Regel.zivilrecht`, Art 5 EuFrÜb: die Handlung, hier der Antrag, ist vor Ablauf der Frist vorzunehmen; das UGB ordnet zum Samstag nichts an), Karfreitag offen.
    @key p438/abs3/satz1 -/
def wochenfristEnde (annahme : Datum) (r : Regel := Regel.zivilrecht) : Ende :=
  r.ende (argKalender .offen) (Datum.plusTage annahme 7).toTag

/-- § 438 Abs 3 Satz 1 („spätestens binnen einer Woche nach der Annahme“): Ist der Antrag am Tag `antrag` noch innerhalb der Woche gestellt? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen`.
    @key p438/abs3/satz1 -/
def antragInnerhalbWoche (annahme antrag : Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  (wochenfristEnde annahme r).rechtzeitig antrag.toTag

/-- § 438 Abs 3 Satz 1: Der Antrag auf Feststellung durch amtlich bestellte Sachverständige genügt, wenn er unverzüglich nach der Entdeckung und spätestens binnen einer Woche nach der Annahme beantragt wird.
    @key p438/abs3/satz1 -/
def antragGenuegtNachSatz1 (annahme antrag : Datum) (antragUnverzueglichNachEntdeckung : Wertung) (r : Regel := Regel.zivilrecht) : Wertung :=
  Wertung.und antragUnverzueglichNachEntdeckung (antragInnerhalbWoche annahme antrag r)

/-- § 438 Abs 3 Satz 2 (Voraussetzung): Der Mangel ist dem Frachtführer unverzüglich nach der Entdeckung und binnen der bezeichneten Frist (einer Woche nach der Annahme) angezeigt; ohne Anzeige `nein`.
    @key p438/abs3/satz2 -/
def anzeigeRechtzeitig (annahme : Datum) (anzeige : Option Datum) (anzeigeUnverzueglichNachEntdeckung : Wertung) (r : Regel := Regel.zivilrecht) : Wertung :=
  match anzeige with
  | none => .nein
  | some a => Wertung.und anzeigeUnverzueglichNachEntdeckung (antragInnerhalbWoche annahme a r)

/-- § 438 Abs 3 Satz 2: Bei rechtzeitiger Anzeige genügt es, wenn die Feststellung unverzüglich nach dem Zeitpunkt beantragt wird, bis zu dem der Eingang einer Antwort des Frachtführers unter regelmäßigen Umständen erwartet werden darf.
    @key p438/abs3/satz2 -/
def antragGenuegtNachSatz2 (annahme : Datum) (anzeige : Option Datum) (anzeigeUnverzueglichNachEntdeckung antragUnverzueglichNachAntwortzeitpunkt : Wertung)
    (r : Regel := Regel.zivilrecht) : Wertung :=
  Wertung.und (anzeigeRechtzeitig annahme anzeige anzeigeUnverzueglichNachEntdeckung r) antragUnverzueglichNachAntwortzeitpunkt

/-- § 438 Abs 3 Satz 1 und 2: Der Antrag genügt nach Satz 1 oder nach Satz 2 (Kleene-Oder).
    @key p438/abs3/satz1, p438/abs3/satz2 -/
def antragGenuegt (annahme antrag : Datum) (anzeige : Option Datum) (antragUnverzueglichNachEntdeckung anzeigeUnverzueglichNachEntdeckung antragUnverzueglichNachAntwortzeitpunkt : Wertung)
    (r : Regel := Regel.zivilrecht) : Wertung :=
  Wertung.oder (antragGenuegtNachSatz1 annahme antrag antragUnverzueglichNachEntdeckung r)
    (antragGenuegtNachSatz2 annahme anzeige anzeigeUnverzueglichNachEntdeckung antragUnverzueglichNachAntwortzeitpunkt r)

/-- § 438 Abs 3 Satz 1: Wegen einer Beschädigung oder Minderung, die bei der Annahme äußerlich nicht erkennbar ist, kann der Frachtführer auch nach der Annahme und der Bezahlung in Anspruch genommen werden, wenn der Mangel zwischen Übernahme und Ablieferung entstanden ist und der Antrag genügt: die Ausnahme besteht, wenn alle Voraussetzungen vorliegen; fehlt eine feststehend, besteht sie nicht.
    @key p438/abs3/satz1 -/
def ausnahmeVerdeckterMangel (beschaedigungOderMinderung : Bool) (aeusserlichNichtErkennbar mangelZwischenUebernahmeUndAblieferungEntstanden antragGenuegt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool beschaedigungOderMinderung)
    (Wertung.und aeusserlichNichtErkennbar (Wertung.und mangelZwischenUebernahmeUndAblieferungEntstanden antragGenuegt))

/-- § 438 Abs 5: Der Frachtführer kann sich auf diese Vorschriften nicht berufen, wenn er den Schaden durch Vorsatz oder grobe Fahrlässigkeit herbeigeführt hat. Abs 5 sagt nur, wann er sich nicht berufen kann; ob er sich sonst berufen kann, folgt aus Abs 1 bis 3. Die Frage hier: Steht Abs 5 der Berufung nicht entgegen? `ja`, wenn Vorsatz und grobe Fahrlässigkeit feststehend fehlen (Verneinung der Wertung), `nein` bei Vorsatz oder grober Fahrlässigkeit, `offen` sonst.
    @key p438/abs5 -/
def berufungNichtAusgeschlossenNachAbs5 (vorsatzOderGrobeFahrlaessigkeit : Wertung) : Wertung :=
  Wertung.nicht vorsatzOderGrobeFahrlaessigkeit

/-- § 438 Abs 1 bis 3 und 5, je Beschädigung oder Minderung (`Mangel`): Der Betrag in Cent, der nach § 438 erloschen ist. Er ist der Teil des Mangels, den Abs 2 nicht ausnimmt (Betrag abzüglich des festgestellten Teils), wenn Abs 1 zutrifft (`erloschenAbs1`), die Ausnahme des Abs 3 für diesen Mangel nicht besteht und Abs 5 der Berufung nicht entgegensteht (`abs5StehtNichtEntgegen`, `berufungNichtAusgeschlossenNachAbs5`). Steht fest, dass § 438 nicht wirkt (eine Voraussetzung fehlt feststehend, oder der ganze Mangel ist festgestellt), ist es `some 0` (‚nach § 438 nichts erloschen‘: das sagt nichts über andere Erlöschensgründe). Hängt das Ergebnis von einer offenen Wertung ab oder fehlt der Bezug (`festgestellterTeil = none`), ist der Betrag unbestimmt (`none`).
    @key p438/abs1, p438/abs2, p438/abs3/satz1, p438/abs5 -/
def erloschenerBetragNachPara438 (erloschenAbs1 abs5StehtNichtEntgegen : Wertung) (m : Mangel) : Option Nat :=
  match Wertung.und erloschenAbs1 (Wertung.und (Wertung.nicht m.ausnahmeAbs3) abs5StehtNichtEntgegen) with
  | .nein => some 0
  | w =>
    match m.festgestellterTeil with
    | none => none
    | some t => if m.betrag ≤ t then some 0 else (match w with | .ja => some (m.betrag - t) | _ => none)

/-- § 438 für mehrere Beschädigungen oder Minderungen: die Summe der nach § 438 erloschenen Beträge; ist der Betrag eines Mangels unbestimmt, ist es auch die Summe (`none`). -/
def erloschenerGesamtbetrag (erloschenAbs1 abs5StehtNichtEntgegen : Wertung) (ms : List Mangel) : Option Nat :=
  ms.foldr (fun m acc => do
    let a ← erloschenerBetragNachPara438 erloschenAbs1 abs5StehtNichtEntgegen m
    let b ← acc
    pure (a + b)) (some 0)

/-- § 438 Abs 4: Die Kosten einer von dem Empfangsberechtigten beantragten Feststellung sind von dem Frachtführer zu tragen, wenn ein Verlust oder eine Beschädigung ermittelt wird, für welche der Frachtführer Ersatz leisten muss: dann `ja`; sonst sagt der Text nicht, wer die Kosten trägt (`offen`).
    @key p438/abs4 -/
def frachtfuehrerTraegtKosten (verlustOderBeschaedigungErmittelt frachtfuehrerErsatzpflichtig : Wertung) : Wertung :=
  if Wertung.und verlustOderBeschaedigungErmittelt frachtfuehrerErsatzpflichtig = .ja then .ja else .offen

theorem erloschen_beispiele :
    erloschenNachAbs1 true true = .ja ∧ erloschenNachAbs1 true false = .offen ∧ erloschenNachAbs1 false true = .offen ∧ erloschenNachAbs1 false false = .offen ∧
    ausnahmeFeststellungVorAnnahme ⟨1000, some 400, .nein⟩ = some 400 ∧ ausnahmeFeststellungVorAnnahme ⟨1000, some 0, .nein⟩ = some 0 ∧
    ausnahmeFeststellungVorAnnahme ⟨1000, some 1000, .nein⟩ = some 1000 ∧ ausnahmeFeststellungVorAnnahme ⟨1000, some 1500, .nein⟩ = some 1000 ∧
    ausnahmeFeststellungVorAnnahme ⟨1000, none, .nein⟩ = none := by decide

/-- Beispiele (Annahme Montag, 12. 4. 2027, Ende Montag, 19. 4. 2027): Antrag am 19. 4. noch rechtzeitig, am 20. 4. nicht mehr. -/
theorem wochenfrist_beispiele :
    antragInnerhalbWoche ⟨2027, 4, 12⟩ ⟨2027, 4, 12⟩ = .ja ∧ antragInnerhalbWoche ⟨2027, 4, 12⟩ ⟨2027, 4, 18⟩ = .ja ∧
    antragInnerhalbWoche ⟨2027, 4, 12⟩ ⟨2027, 4, 19⟩ = .ja ∧ antragInnerhalbWoche ⟨2027, 4, 12⟩ ⟨2027, 4, 20⟩ = .nein := by decide +kernel

/-- Fällt das Ende der Woche auf einen Samstag (Annahme Samstag, 17. 4. 2027, Ende Samstag, 24. 4.), rückt es auf Montag, 26. 4. 2027: der Antrag am Montag ist rechtzeitig, am Dienstag nicht mehr (der Karfreitag spielt hier keine Rolle). -/
theorem wochenfrist_wochenende :
    antragInnerhalbWoche ⟨2027, 4, 17⟩ ⟨2027, 4, 24⟩ = .ja ∧ antragInnerhalbWoche ⟨2027, 4, 17⟩ ⟨2027, 4, 26⟩ = .ja ∧
    antragInnerhalbWoche ⟨2027, 4, 17⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

/-- Fällt das Ende der Woche auf den Karfreitag (Annahme Freitag, 19. 3. 2027, Ende Freitag, 26. 3. 2027), bleibt offen, ob er als freier Tag gilt: am Karfreitag rechtzeitig, bis Dienstag, 30. 3. (nach Ostermontag) `offen`, danach nicht mehr. -/
theorem wochenfrist_karfreitag :
    antragInnerhalbWoche ⟨2027, 3, 19⟩ ⟨2027, 3, 26⟩ = .ja ∧ antragInnerhalbWoche ⟨2027, 3, 19⟩ ⟨2027, 3, 27⟩ = .offen ∧
    antragInnerhalbWoche ⟨2027, 3, 19⟩ ⟨2027, 3, 30⟩ = .offen ∧ antragInnerhalbWoche ⟨2027, 3, 19⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

/-- Die Regel ist Eingabe: Fällt das Ende der Woche auf einen Samstag (Annahme Samstag, 17. 4. 2027, Ende Samstag, 24. 4.), rückt es unter `Regel.zivilrecht` auf Montag, 26. 4.; unter `Regel.abgb903` (Samstag nicht erwähnt) bleibt es am Samstag, der Antrag am Montag ist zu spät. Fällt es auf einen Sonntag (Annahme Sonntag, 18. 4., Ende 25. 4.), rückt es unter beiden auf Montag, 26. 4. -/
theorem wochenfrist_regel_unterscheidet :
    antragInnerhalbWoche ⟨2027, 4, 17⟩ ⟨2027, 4, 24⟩ Regel.abgb903 = .ja ∧ antragInnerhalbWoche ⟨2027, 4, 17⟩ ⟨2027, 4, 26⟩ Regel.abgb903 = .nein ∧
    antragInnerhalbWoche ⟨2027, 4, 17⟩ ⟨2027, 4, 26⟩ Regel.zivilrecht = .ja ∧
    antragInnerhalbWoche ⟨2027, 4, 18⟩ ⟨2027, 4, 26⟩ Regel.abgb903 = .ja ∧ antragInnerhalbWoche ⟨2027, 4, 18⟩ ⟨2027, 4, 27⟩ Regel.abgb903 = .nein := by decide +kernel

/-- Der Antrag genügt nach Satz 1 (unverzüglich und binnen einer Woche), nach Satz 2 nur bei rechtzeitiger Anzeige und unverzüglichem Antrag nach dem Antwortzeitpunkt: Am 3. 5. 2027 (zu spät nach Satz 1) genügt er bei Anzeige am 15. 4. und unverzüglichem Antrag nach der Antwortfrist. -/
theorem antrag_beispiele :
    antragGenuegt ⟨2027, 4, 12⟩ ⟨2027, 4, 15⟩ none .ja .nein .nein = .ja ∧ antragGenuegt ⟨2027, 4, 12⟩ ⟨2027, 4, 15⟩ none .nein .nein .nein = .nein ∧
    antragGenuegt ⟨2027, 4, 12⟩ ⟨2027, 5, 3⟩ none .ja .nein .nein = .nein ∧
    antragGenuegt ⟨2027, 4, 12⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 4, 15⟩) .nein .ja .ja = .ja ∧
    antragGenuegt ⟨2027, 4, 12⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 4, 15⟩) .nein .ja .nein = .nein ∧
    antragGenuegt ⟨2027, 4, 12⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 4, 25⟩) .nein .ja .ja = .nein ∧
    antragGenuegt ⟨2027, 4, 12⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 4, 15⟩) .nein .nein .ja = .nein ∧
    antragGenuegtNachSatz2 ⟨2027, 4, 12⟩ none .ja .ja = .nein ∧ anzeigeRechtzeitig ⟨2027, 4, 12⟩ (some ⟨2027, 4, 19⟩) .ja = .ja ∧
    anzeigeRechtzeitig ⟨2027, 4, 12⟩ (some ⟨2027, 4, 20⟩) .ja = .nein := by decide +kernel

theorem ausnahme_beispiele :
    ausnahmeVerdeckterMangel true .ja .ja .ja = .ja ∧ ausnahmeVerdeckterMangel false .ja .ja .ja = .nein ∧
    ausnahmeVerdeckterMangel true .nein .ja .ja = .nein ∧ ausnahmeVerdeckterMangel true .ja .nein .ja = .nein ∧
    ausnahmeVerdeckterMangel true .ja .ja .nein = .nein ∧ ausnahmeVerdeckterMangel true .ja .ja .offen = .offen := by decide

theorem berufung_beispiele :
    berufungNichtAusgeschlossenNachAbs5 .ja = .nein ∧ berufungNichtAusgeschlossenNachAbs5 .nein = .ja ∧ berufungNichtAusgeschlossenNachAbs5 .offen = .offen := by decide

/-- Beispiele (Betrag je Mangel 1000 Cent, Abs 1 trifft zu, Abs 5 steht nicht entgegen): Ist nichts festgestellt, ist alles erloschen; ist ein Teil festgestellt, nur der Rest (beidseitig an der Grenze: 999 festgestellt lässt 1 Cent, 1000 festgestellt nichts); die Ausnahme des Abs 3 nimmt den ganzen Mangel aus; fehlt der Bezug, ist der Betrag unbestimmt, außer wenn feststeht, dass § 438 nicht wirkt. -/
theorem anspruch_erloschen_beispiele :
    erloschenerBetragNachPara438 .ja .ja ⟨1000, some 0, .nein⟩ = some 1000 ∧ erloschenerBetragNachPara438 .ja .ja ⟨1000, some 400, .nein⟩ = some 600 ∧
    erloschenerBetragNachPara438 .ja .ja ⟨1000, some 999, .nein⟩ = some 1 ∧ erloschenerBetragNachPara438 .ja .ja ⟨1000, some 1000, .nein⟩ = some 0 ∧
    erloschenerBetragNachPara438 .ja .ja ⟨1000, some 0, .ja⟩ = some 0 ∧ erloschenerBetragNachPara438 .ja .ja ⟨1000, some 0, .offen⟩ = none ∧
    erloschenerBetragNachPara438 .nein .ja ⟨1000, some 0, .nein⟩ = some 0 ∧ erloschenerBetragNachPara438 .offen .ja ⟨1000, some 0, .nein⟩ = none ∧
    erloschenerBetragNachPara438 .ja .nein ⟨1000, some 0, .nein⟩ = some 0 ∧ erloschenerBetragNachPara438 .ja .offen ⟨1000, some 0, .nein⟩ = none ∧
    erloschenerBetragNachPara438 .ja .ja ⟨1000, none, .nein⟩ = none ∧ erloschenerBetragNachPara438 .nein .ja ⟨1000, none, .nein⟩ = some 0 ∧
    erloschenerBetragNachPara438 .ja .ja ⟨1000, none, .ja⟩ = some 0 ∧
    erloschenerBetragNachPara438 .offen .ja ⟨1000, some 1000, .nein⟩ = some 0 ∧ erloschenerBetragNachPara438 .offen .ja ⟨1000, some 999, .nein⟩ = none := by decide

/-- Zwei Beschädigungen, von denen nur eine vor der Annahme festgestellt wurde (600 Cent ganz festgestellt, 400 Cent nicht): Nach § 438 ist nur der Anspruch wegen der anderen erloschen (400 Cent), nicht der ganze Anspruch; fehlt bei einer der Bezug, ist die Summe unbestimmt. -/
theorem mehrere_maengel :
    erloschenerGesamtbetrag .ja .ja [⟨600, some 600, .nein⟩, ⟨400, some 0, .nein⟩] = some 400 ∧
    erloschenerGesamtbetrag .ja .ja [⟨600, some 600, .nein⟩, ⟨400, some 0, .ja⟩] = some 0 ∧
    erloschenerGesamtbetrag .ja .ja [⟨600, some 100, .nein⟩, ⟨400, some 0, .nein⟩] = some 900 ∧
    erloschenerGesamtbetrag .ja .ja [⟨600, none, .nein⟩, ⟨400, some 0, .nein⟩] = none ∧
    erloschenerGesamtbetrag .ja .ja [] = some 0 := by decide

/-- Beim vorsätzlich oder grob fahrlässig handelnden Frachtführer ist nach § 438 nichts erloschen (Abs 5), welche Wertungen zu Abs 1 und 3 auch gelten. -/
theorem vorsatz_verhindert_erloeschen (a : Wertung) (m : Mangel) :
    erloschenerBetragNachPara438 a (berufungNichtAusgeschlossenNachAbs5 .ja) m = some 0 := by
  obtain ⟨b, f, w⟩ := m
  cases a <;> cases w <;> rfl

theorem kosten_beispiele :
    frachtfuehrerTraegtKosten .ja .ja = .ja ∧ frachtfuehrerTraegtKosten .ja .nein = .offen ∧ frachtfuehrerTraegtKosten .nein .ja = .offen ∧
    frachtfuehrerTraegtKosten .ja .offen = .offen := by decide

/-! ## § 439: Verjährung der Ansprüche gegen den Frachtführer -/

/-- § 439 Satz 1 und 2 (Ende der Verjährung): Auf die Verjährung der Ansprüche gegen den Frachtführer wegen Verlustes, Minderung, Beschädigung oder verspäteter Ablieferung finden die Vorschriften des § 414 entsprechende Anwendung (das Ende der Verjährung wie beim Spediteur); nicht für die in § 432 Abs 3 bezeichneten Ansprüche (`none`, der Text sagt nicht, was dafür gilt).
    @key p439/t1/satz1, p439/t1/satz2 -/
def verjaehrungsende (art : Schadensart) (ablieferung ablieferungHaetteSeinMuessen : Datum) (vereinbarteMonate : Option Nat) (anspruchNachPara432Abs3 : Bool) : Option Ende :=
  if anspruchNachPara432Abs3 then none
  else SpeditionFesteSpesenVerjaehrung.endeDerVerjaehrung art ablieferung ablieferungHaetteSeinMuessen vereinbarteMonate

/-- § 439 (mit § 414 Abs 1 und 4): Ist der Anspruch am Tag `tag` verjährt? Wie beim Spediteur (`SpeditionFesteSpesenVerjaehrung.verjaehrt`), bei Vorsatz des Frachtführers und bei Ansprüchen nach § 432 Abs 3 `offen`.
    @key p439/t1/satz1, p439/t1/satz2 -/
def anspruchVerjaehrt (art : Schadensart) (ablieferung ablieferungHaetteSeinMuessen : Datum) (vereinbarteMonate : Option Nat)
    (frachtfuehrerHandeltVorsaetzlich anspruchNachPara432Abs3 : Bool) (tag : Datum) : Wertung :=
  if anspruchNachPara432Abs3 then .offen
  else SpeditionFesteSpesenVerjaehrung.verjaehrt art ablieferung ablieferungHaetteSeinMuessen vereinbarteMonate frachtfuehrerHandeltVorsaetzlich tag

/-- § 439 (mit § 414 Abs 3): Die Aufrechnung nach Vollendung der Verjährung ist ausgeschlossen: wie beim Spediteur; bei Ansprüchen nach § 432 Abs 3 oder ungeregelter Dauer (`none`) offen.
    @key p439/t1/satz1, p439/t1/satz2 -/
def aufrechnungAusgeschlossen (e : Option Ende) (frachtfuehrerHandeltVorsaetzlich : Bool) (aufrechnungstag : Datum) (anzeigeTag : Option Datum) : Wertung :=
  match e with
  | none => .offen
  | some e => SpeditionFesteSpesenVerjaehrung.aufrechnungAusgeschlossen e frachtfuehrerHandeltVorsaetzlich aufrechnungstag anzeigeTag

/-- Beispiele (Beschädigung, Ablieferung am Montag, 15. 3. 2027): Die Verjährung endet am Mittwoch, 15. 3. 2028: am Ende selbst nicht verjährt, am Tag danach verjährt; der Verlust (Ablieferung hätte am 1. 4. 2027 erfolgen müssen) verjährt erst danach; bei Vorsatz und bei Ansprüchen nach § 432 Abs 3 `offen`. -/
theorem verjaehrung_beispiele :
    anspruchVerjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false false ⟨2028, 3, 15⟩ = .nein ∧
    anspruchVerjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false false ⟨2028, 3, 16⟩ = .ja ∧
    anspruchVerjaehrt .verlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false false ⟨2028, 3, 16⟩ = .nein ∧
    anspruchVerjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none true false ⟨2028, 3, 16⟩ = .offen ∧
    anspruchVerjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false true ⟨2028, 3, 16⟩ = .offen ∧
    anspruchVerjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some 24) false false ⟨2029, 3, 15⟩ = .nein ∧
    anspruchVerjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some 24) false false ⟨2029, 3, 16⟩ = .ja ∧
    anspruchVerjaehrt .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some 11) false false ⟨2028, 3, 16⟩ = .offen := by decide +kernel

/-- Für andere Ansprüche als die nach § 432 Abs 3 verjähren die Ansprüche gegen den Frachtführer wie die gegen den Spediteur (§ 439 Satz 1: „entsprechende Anwendung“ von § 414). -/
theorem verjaehrung_wie_spediteur (art : Schadensart) (abl haette : Datum) (m : Option Nat) (v : Bool) (tag : Datum) :
    anspruchVerjaehrt art abl haette m v false tag = SpeditionFesteSpesenVerjaehrung.verjaehrt art abl haette m v tag := rfl

/-- Für die Ansprüche nach § 432 Abs 3 gilt § 414 nicht (§ 439 Satz 2): die Verjährung ist `offen`, ein Ende gibt es nicht. -/
theorem verjaehrung_ausnahme_432 (art : Schadensart) (abl haette : Datum) (m : Option Nat) (v : Bool) (tag : Datum) :
    anspruchVerjaehrt art abl haette m v true tag = .offen ∧ verjaehrungsende art abl haette m true = none := by
  simp [anspruchVerjaehrt, verjaehrungsende]

theorem aufrechnung_beispiele :
    aufrechnungAusgeschlossen none false ⟨2028, 3, 16⟩ none = .offen ∧
    aufrechnungAusgeschlossen (verjaehrungsende .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false) false ⟨2028, 3, 16⟩ none = .ja ∧
    aufrechnungAusgeschlossen (verjaehrungsende .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false) false ⟨2028, 3, 16⟩ (some ⟨2028, 3, 15⟩) = .nein ∧
    aufrechnungAusgeschlossen (verjaehrungsende .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none false) false ⟨2028, 3, 15⟩ none = .nein ∧
    aufrechnungAusgeschlossen (verjaehrungsende .beschaedigung ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none true) false ⟨2028, 3, 16⟩ none = .offen := by decide +kernel

/-! ## § 439a: CMR im Inland -/

/-- Die Arten von Fahrzeugen, die § 439a Abs 2 nennt, und sonstige. -/
inductive Fahrzeugart where
  /-- Kraftfahrzeug (Art I lit p des Übereinkommens über den Straßenverkehr). -/
  | kraftfahrzeug
  /-- Sattelkraftfahrzeug. -/
  | sattelkraftfahrzeug
  /-- Anhänger. -/
  | anhaenger
  /-- Sattelanhänger. -/
  | sattelanhaenger
  /-- Eine andere Art von Fahrzeug. -/
  | andere
  deriving DecidableEq, Repr

/-- § 439a Abs 2: Im Sinne des Abs 1 sind unter Fahrzeugen Kraftfahrzeuge, Sattelkraftfahrzeuge, Anhänger und Sattelanhänger zu verstehen: diese vier sind Fahrzeuge (`ja`); ob eine andere Art auch eines ist, sagt der Text nicht (`offen`).
    @key p439a/abs2 -/
def istFahrzeug : Fahrzeugart → Wertung
  | .andere => .offen
  | _ => .ja

theorem fahrzeug_beispiele :
    istFahrzeug .kraftfahrzeug = .ja ∧ istFahrzeug .sattelkraftfahrzeug = .ja ∧ istFahrzeug .anhaenger = .ja ∧ istFahrzeug .sattelanhaenger = .ja ∧
    istFahrzeug .andere = .offen := by decide

/-- § 439a Abs 1 (Voraussetzungen): Die CMR gilt kraft § 439a für den Vertrag über die entgeltliche Beförderung von Gütern auf der Straße mittels Fahrzeugen (Abs 2), ausgenommen Umzugsgut, wenn der vertragliche Ort der Übernahme und der der Ablieferung im Inland liegen. Liegt einer im Ausland, oder erfolgt keine Beförderung auf der Straße, gilt § 439a nicht (`nein`, RS0126558, RS0128577); ob die CMR dann auf anderem Weg gilt, ist nicht geregelt.
    @key p439a/abs1, p439a/abs2 -/
def cmrKraftPara439aAnwendbar (entgeltlich befoerdertAufDerStrasse : Bool) (fahrzeug : Fahrzeugart) (umzugsgut : Wertung)
    (uebernahmeortImInland ablieferungsortImInland : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool entgeltlich)
    (Wertung.und (Wertung.ofBool befoerdertAufDerStrasse)
      (Wertung.und (istFahrzeug fahrzeug)
        (Wertung.und (Wertung.nicht umzugsgut) (Wertung.ofBool (uebernahmeortImInland && ablieferungsortImInland)))))

/-- § 439a Abs 1: Die Art 2 bis 30 und 32 bis 41 der CMR sind anzuwenden: der Artikel `artikel` gilt kraft § 439a, wenn die Voraussetzungen vorliegen und er in einem dieser Bereiche liegt; die Art 1, 31 und 42 ff. nennt § 439a nicht (`nein`: nicht kraft § 439a).
    @key p439a/abs1 -/
def cmrArtikelKraftPara439a (artikel : Nat) (voraussetzungen : Wertung) : Wertung :=
  if (2 ≤ artikel && artikel ≤ 30) || (32 ≤ artikel && artikel ≤ 41) then voraussetzungen else .nein

/-- Rechtssatz RS0131136: Bei einem Distanzschaden im multimodalen Transport ist für die schadenauslösende Handlung die Teilstrecke der Grundursache maßgeblich, sonst die Teilstrecke, auf der der Schaden eintrat (RS0126556).
    @key p439a/abs1 -/
def massgeblicherSchadensort (distanzschaden : Bool) (grundursache schadenseintritt : Option Befoerderungsweg) : Option Befoerderungsweg :=
  if distanzschaden then grundursache else schadenseintritt

/-- Rechtssatz RS0131136 mit RS0126556: Gelten für den Schaden die §§ 425 ff UGB, wenn die Teilstrecke nach `massgeblicherSchadensort` bestimmt wird? Auf einer Land- oder Binnenstrecke nur, wenn kein Sonderrecht (etwa die CMR, siehe `cmrKraftPara439aAnwendbar`) greift (`sonderrechtGreift = .nein`), sonst `offen`; auf einer See- oder Luftstrecke nicht (`nein`); ist die Teilstrecke nicht bekannt, sagen die Rechtssätze nichts (`offen`). Siehe `Frachtgeschaeft.frachtrechtPara425ffMassgeblich`.
    @key p439a/abs1 -/
def frachtrechtPara425ffBeiDistanzschaden (distanzschaden : Bool) (grundursache schadenseintritt : Option Befoerderungsweg) (sonderrechtGreift : Wertung) : Wertung :=
  Frachtgeschaeft.frachtrechtPara425ffMassgeblich (massgeblicherSchadensort distanzschaden grundursache schadenseintritt) sonderrechtGreift

/-- Beispiele (Straße, Kraftfahrzeug, entgeltlich, kein Umzugsgut, beide Orte im Inland): die CMR gilt kraft § 439a; fehlt eine Voraussetzung feststehend, nicht; ist das Umzugsgut offen, bleibt es offen; ein anderes Fahrzeug ist offen. -/
theorem cmr_beispiele :
    cmrKraftPara439aAnwendbar true true .kraftfahrzeug .nein true true = .ja ∧
    cmrKraftPara439aAnwendbar true true .sattelkraftfahrzeug .nein true true = .ja ∧
    cmrKraftPara439aAnwendbar false true .kraftfahrzeug .nein true true = .nein ∧
    cmrKraftPara439aAnwendbar true false .kraftfahrzeug .nein true true = .nein ∧
    cmrKraftPara439aAnwendbar true true .kraftfahrzeug .ja true true = .nein ∧
    cmrKraftPara439aAnwendbar true true .kraftfahrzeug .nein false true = .nein ∧
    cmrKraftPara439aAnwendbar true true .kraftfahrzeug .nein true false = .nein ∧
    cmrKraftPara439aAnwendbar true true .kraftfahrzeug .nein false false = .nein ∧
    cmrKraftPara439aAnwendbar true true .kraftfahrzeug .offen true true = .offen ∧
    cmrKraftPara439aAnwendbar true true .andere .nein true true = .offen := by decide

/-- Grenzfälle der Artikel (§ 439a Abs 1, beidseitig): 1 gilt nicht, 2 bis 30 gelten, 31 gilt nicht, 32 bis 41 gelten, 42 gilt nicht; ohne Voraussetzungen gilt keiner. -/
theorem cmr_artikel_beispiele :
    cmrArtikelKraftPara439a 0 .ja = .nein ∧ cmrArtikelKraftPara439a 1 .ja = .nein ∧ cmrArtikelKraftPara439a 2 .ja = .ja ∧
    cmrArtikelKraftPara439a 29 .ja = .ja ∧ cmrArtikelKraftPara439a 30 .ja = .ja ∧ cmrArtikelKraftPara439a 31 .ja = .nein ∧
    cmrArtikelKraftPara439a 32 .ja = .ja ∧ cmrArtikelKraftPara439a 40 .ja = .ja ∧ cmrArtikelKraftPara439a 41 .ja = .ja ∧
    cmrArtikelKraftPara439a 42 .ja = .nein ∧ cmrArtikelKraftPara439a 2 .nein = .nein ∧ cmrArtikelKraftPara439a 2 .offen = .offen ∧
    cmrArtikelKraftPara439a 33 .offen = .offen := by decide

/-- Distanzschaden: Die Handlung geschah auf der Landstrecke, der Schaden trat auf der Seestrecke ein: bei Distanzschaden zählt die Landstrecke (Handlungsort), ohne Sonderrecht gelten dort die §§ 425 ff (`ja`); greift die CMR (hier kraft § 439a im Inland auf der Straße), ist es `offen`; ohne Distanzschaden zählt die Seestrecke (`nein`); ist die Grundursache unbekannt, `offen`. -/
theorem distanzschaden_beispiele :
    frachtrechtPara425ffBeiDistanzschaden true (some .zuLande) (some .zurSee) .nein = .ja ∧
    frachtrechtPara425ffBeiDistanzschaden false (some .zuLande) (some .zurSee) .nein = .nein ∧
    frachtrechtPara425ffBeiDistanzschaden true (some .zurSee) (some .zuLande) .nein = .nein ∧
    frachtrechtPara425ffBeiDistanzschaden true none (some .zuLande) .nein = .offen ∧
    frachtrechtPara425ffBeiDistanzschaden true (some .zuLande) (some .zurSee) (cmrKraftPara439aAnwendbar true true .kraftfahrzeug .nein true true) = .offen ∧
    frachtrechtPara425ffBeiDistanzschaden true (some .zuLande) (some .zurSee) .offen = .offen ∧
    massgeblicherSchadensort true (some .luft) none = some .luft ∧ massgeblicherSchadensort false (some .luft) (some .zuLande) = some .zuLande := by decide

end AustrianLawLean.UGB.Ablieferungshindernisse
