import AustrianLawLean.ZPO.Gutachtenserstattung357
import AustrianLawLean.ZPO.ZeugenLadung327
import AustrianLawLean.ZPO.Urkundenbeweis292
import AustrianLawLean.ZPO.UrkundenVorlage299
import AustrianLawLean.ZPO.UrkundenVorlageVerweigerung305

/-!
# Beweis durch Augenschein (§§ 368 bis 370 ZPO)

Das Modul erfasst den Beweis durch Augenschein: die Anordnung auf Antrag oder von Amts wegen, die Zuziehung von Sachverständigen und die Einordnung von Lichtbildern und Tonbändern (§ 368 Abs 1), die Vornahme durch den beauftragten oder ersuchten Richter samt Rechtsmittelausschluss (§ 368 Abs 2), den Kostenvorschuss mit dem Verweis auf § 332 Abs 2 (§ 368 Abs 3), die Sache im Besitz der Gegenpartei, einer Behörde oder eines Notars (§ 369) und den Rechtsmittelausschluss sowie das Protokoll (§ 370). Wo der Text einen unbestimmten Begriff nennt („erheblichen Schwierigkeiten“, „voraussichtlich“), ist er eine Wertung der Eingabe.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 368 (`NOR12020504`), § 369 (`NOR12020505`), § 370 (`NOR12020506`).

Zitate:
* **§ 368 ZPO:**
  * § 368 Abs 1: „Zur Aufklärung der Sache kann das Gericht auf Antrag oder von amtswegen die Vornahme eines Augenscheines, nöthigenfalls mit Zuziehung eines oder mehrerer Sachverständigen, anordnen.“
  * § 368 Abs 2 Satz 1: „Wenn der zu besichtigende Gegenstand nicht vor das erkennende Gericht gebracht werden kann, oder die Vornahme des Augenscheines vor demselben aus anderen Gründen erheblichen Schwierigkeiten unterliegen würde, so kann dieselbe durch einen beauftragten oder durch einen ersuchten Richter erfolgen.“
  * § 368 Abs 2 Satz 2: „In diesem Falle kann dem mit der Vornahme des Augenscheines betrauten Richter die Entscheidung über die Zuziehung der Sachverständigen und die Ernennung derselben überlassen werden.“
  * § 368 Abs 2 Satz 3: „Gegen diese Beschlüsse ist ein Rechtsmittel nicht zulässig.“
  * § 368 Abs 3 Satz 1: „Wenn die Vornahme des Augenscheines voraussichtlich einen Kostenaufwand verursachen wird, kann der Vorsitzende oder der beauftragte oder ersuchte Richter anordnen, dass der Beweisführer einen entsprechenden Betrag zur Deckung dieses Aufwandes vorschussweise erlege (§.“
  * § 368 Abs 3 Satz 2: „332 Absatz 2).“
* **§ 369 ZPO:**
  * § 369 Satz 1: „Ist eine Sache zu besichtigen, welche sich nach den Angaben des Beweisführers in dem Besitze der Gegenpartei oder in der Verwahrung einer öffentlichen Behörde oder eines Notars befindet, so sind die Bestimmungen der §§.“
  * § 369 Satz 2: „301 und 303 bis 307 mit der Maßgabe anzuwenden, dass die Beurtheilung, welchen Einfluss die Verweigerung der Vorzeigung und Herausgabe der Sache seitens des Gegners, die absichtliche oder doch durch den Gegner veranlasste Beseitigung oder Beschädigung der Sache oder die Verweigerung einer Aussage darüber habe, dem durch sorgfältige Würdigung aller Umstände geleiteten richterlichen Ermessen überlassen bleibt.“
* **§ 370 ZPO:**
  * § 370 Abs 1 Satz 1: „Gegen Beschlüsse und Verfügungen bei der Vornahme des Augenscheines findet ein abgesondertes Rechtsmittel nicht statt.“
  * § 370 Abs 1 Satz 2: „Dies gilt auch von dem Beschlusse, durch welchen ein Antrag auf Zuziehung von Sachverständigen verworfen wurde.“
  * § 370 Abs 2: „Das Ergebnis des Augenscheines ist in dem Verhandlungsprotokolle, wenn aber der Augenschein außerhalb der Verhandlungstagsatzung vorgenommen wird, in einem besonderen Protokolle, und zwar in der Regel unmittelbar nach der Vornahme des Augenscheines, aufzuzeichnen.“
  * § 370 Abs 3: „In dem Protokolle ist zu bemerken, ob die Parteien und welche derselben bei Vornahme des Augenscheines anwesend waren, sowie ob und welche Einwendungen von ihnen bei der Vornahme des Augenscheines oder gegen das Protokoll erhoben wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 368 (9 Treffer), § 369 (2 Treffer), § 370 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 368, OGH **RS0110197** (`ECLI:AT:OGH0002:1998:RS0110197`, 2Ob2382/96z; 5Ob204/24x; 2024-12-18): »Lichtbilder sind nur dann Urkunden, wenn sie schriftliche Aufzeichnungen festhalten, sonst Augenscheinsgegenstände, wenn sie keinen Gedankeninhalt vermitteln, sondern bloß die äußere Erscheinung von Personen oder Sachen darstellen.« Einordnung: Lichtbilder sind nur Urkunden, wenn sie schriftliche Aufzeichnungen festhalten, sonst Augenscheinsgegenstände; modelliert in `Urkundenbeweis292.lichtbildAlsUrkunde` und, für die Einordnung als Augenscheinsgegenstand, in `alsAugenscheinsgegenstand` (Satz `lichtbild_urkunde_oder_augenschein`).
* § 368, OGH **RS0005273** (`ECLI:AT:OGH0002:1956:RS0005273`, 1Ob215/56; 8Ob132/08g; 2008-12-16): »Der Lokalaugenschein ist kein parates Bescheinigungsmittel.« Einordnung: Der Lokalaugenschein ist kein parates Bescheinigungsmittel; modelliert in `lokalaugenscheinAlsBescheinigungsmittel`.
* § 368, OGH **RS0039883** (`ECLI:AT:OGH0002:1973:RS0039883`, 4Ob514/73; 1Ob2031/96z; 4Ob9/96; 3Ob197/07b; 1Ob172/07m; 2008-01-29): »Die Verwendung einer Tonbandaufnahme als Beweismittel im Rechtsstreit ist als Augenscheinsbeweis aufzufassen.« Einordnung: Die Verwendung einer Tonbandaufnahme als Beweismittel ist als Augenscheinsbeweis aufzufassen; modelliert in `alsAugenscheinsgegenstand`.
* § 368, OGH **RS0110196** (`ECLI:AT:OGH0002:1998:RS0110196`, 2Ob2382/96z; 3Ob197/07b; 2007-12-19): »Urkunden im Sinne der Zivilprozessordnung sind schriftliche Aufzeichnungen von Gedanken, die im Regelfall Tatsachen festhalten. Augenscheinsgegenstände stellen mangels Aufzeichnung von Gedanken keine Urkunden dar.« Einordnung: Urkunden sind schriftliche Aufzeichnungen von Gedanken; Augenscheinsgegenstände stellen mangels Aufzeichnung von Gedanken keine Urkunden dar; modelliert in `alsAugenscheinsgegenstand`.
* § 368, OGH **RS0110198** (`ECLI:AT:OGH0002:1998:RS0110198`, 2Ob2382/96z; 1998-03-19): »Art XLIII EGZPO ist analog auch auf gemeinschaftliche Augenscheinsgegenstände anzuwenden.« Einordnung: Art XLIII EGZPO gilt analog auch für gemeinschaftliche Augenscheinsgegenstände (Vorlagepflicht gemeinschaftlicher Gegenstände); Vorlagepflicht, nicht modelliert.
* § 368, OGH **RS0040561** (`ECLI:AT:OGH0002:1994:RS0040561`, 1Ob618/94 (1Ob619/94); 1994-10-25): »Selbst dann, wenn der Augenschein ausnahmsweise von einem beauftragten oder ersuchten Richter durchgeführt wird, sind die Parteien zur Beweisaufnahme zu laden; sie sind in jedem Fall berechtigt, den Richter bzw den von diesem beigezogenen Sachverständigen auf konkrete Umstände hinzuweisen und eine bestimmte Vorgangsweise anzuregen.« Einordnung: Die Parteien sind auch dann zur Beweisaufnahme zu laden, wenn der Augenschein von einem beauftragten oder ersuchten Richter durchgeführt wird; sie dürfen auf konkrete Umstände hinweisen und eine Vorgangsweise anregen; modelliert in `parteienZuLaden` (das Anregungsrecht selbst nicht).
* § 368, OGH **RS0040569** (`ECLI:AT:OGH0002:1973:RS0040569`, 4Ob514/73; 1Ob618/94 (1Ob619/94); 1994-10-25): »Die Überprüfung eines Augenscheinsbeweises - den das Erstgericht nur unzulänglich durchgeführt haben soll - kann nicht durch Zeugeneinvernahme darüber, welche Wahrnehmungen der Zeuge am Augenscheinsgegenstand gemacht habe, erfolgen. Dies wäre ein Verstoß gegen die Unmittelbarkeit der Beweisaufnahme. In Frage kommt nur die Wiederholung des Augenscheinsbeweises, allenfalls unter Beiziehung eines Sachverständigen, durch das Berufungsgericht selbst.« Einordnung: Die Überprüfung eines nur unzulänglich durchgeführten Augenscheinsbeweises kann nicht durch Zeugeneinvernahme erfolgen (Verstoß gegen die Unmittelbarkeit); nur die Wiederholung des Augenscheins kommt in Frage; modelliert in `ueberpruefungDurchZeugen`.
* § 368, OGH **RS0036260** (`ECLI:AT:OGH0002:1937:RS0036260`, 1Ob1049/37; 2Ob617/38; 1938-10-18): »Die Kosten der Zureise des klagenden Kindes und der Kindesmutter zur Vornahme der Blutprobe sind, wenn die Parteien das Armenrecht genießen, vorläufig aus dem Staatsschatze zu leisten. Der armen Partei kann der vorschußweise Erlag dieser Kosten nach § 368 Abs 3 ZPO nicht aufgetreten werden (entgegengesetzt: RZ 1936,120).« Einordnung: Der armen Partei (Armenrecht) kann der vorschussweise Erlag der Reisekosten zur Blutprobe nach § 368 Abs 3 nicht aufgetragen werden (die Kosten sind vorläufig aus dem Staatsschatz zu leisten); modelliert in `vorschussAnordenbar` (Übertragung auf die Verfahrenshilfe als Eingabe, nicht als Annahme).
* § 369, OLG Wien **RW0000912** (`ECLI:AT:OLG0009:2018:RW0000912`, 129R63/18k; 2018-07-16): »§82 ZPO ist analog auf Augenscheinsgegenstände anzuwenden, auf welche eine Prozesspartei in einem Schriftsatz Bezug genommen hat, wenn sich die Augenscheinsgegenstände (wie hier: Lichtbilder) zur Vorlage bei Gericht eignen.« Einordnung: § 82 ZPO gilt analog für Augenscheinsgegenstände, auf die in einem Schriftsatz Bezug genommen wird, wenn sie sich zur Vorlage eignen (hier Lichtbilder); Schriftsatzbeilagen, nicht modelliert.
* § 369, OGH **RS0040503** (`ECLI:AT:OGH0002:1952:RS0040503`, 3Ob743/51; 1952-01-09): »Für das Begehren auf Gestattung des Augenscheines in einem zwischen dem Kläger und einem Dritten anhängigen Prozeß ist der Rechtsweg zulässig.« Einordnung: Für das Begehren auf Gestattung des Augenscheins in einem Prozess zwischen dem Kläger und einem Dritten ist der Rechtsweg zulässig; deckt den Fall des Besitzes eines Dritten, den § 369 nicht regelt (`urkundenbestimmungenAnwendbar`: `nichtGeregelt`); die Klage selbst nicht modelliert.
* § 370, OGH **RS0040596** (`ECLI:AT:OGH0002:1964:RS0040596`, 7Ob277/64; 1964-10-23): »"Bei" der Vornahme des Augenscheins kann nur ein solcher Beschluß gefaßt sein, der frühestens dem dem Beginn dieser Amtshandlung erlassen wird.« Einordnung: „Bei“ der Vornahme des Augenscheins kann nur ein Beschluss gefasst sein, der frühestens mit dem Beginn dieser Amtshandlung erlassen wird; modelliert in `abgesondertesRechtsmittel370`.

Gelesen und als nicht einschlägig gestrichen (Rechtssatz zu den Säumnisfolgen bei verspäteter Klagebeantwortung (Versäumungsurteil), ohne Bezug auf den Augenschein): RW0000694.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung in diesem Abschnitt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„Diese Beschlüsse“ (§ 368 Abs 2 Satz 3):** Der Text nennt nicht, welche Beschlüsse gemeint sind; das Modell nimmt die Beschlüsse nach Satz 1 (Vornahme durch den beauftragten oder ersuchten Richter) und nach Satz 2 (Überlassung der Entscheidung über Zuziehung und Ernennung) an (`rechtsmittelGegenBeschluss`).
* **Verfahrenshilfe (§ 368 Abs 3):** Der Text und der in Bezug genommene § 332 Abs 2 nennen die Verfahrenshilfe nicht; der Rechtssatz RS0036260 (zum früheren Armenrecht, Gegenansicht RZ 1936/120) schließt den Vorschuss bei der armen Partei aus. Das Modell entscheidet die Lesart nicht: Ob der Rechtssatz auf die heutige Verfahrenshilfe übertragbar ist, geht als Eingabe ein (`vorschussAnordenbar`, Parameter ‚vorschussAusgeschlossenBeiVerfahrenshilfe‘, ohne Voreinstellung); `ja` schließt den Vorschuss aus, `nein` lässt die Befugnis, `offen` bleibt offen (Beispiele beider Lesarten in `vorschuss_368_beispiele`).
* **Verweis auf § 332 Abs 2 (§ 368 Abs 3):** Der Text sagt „§ 332 Absatz 2“ ohne „sinngemäß“; das Modell übernimmt Folge und Anfechtung der Zielnorm unverändert (`folgeNichtRechtzeitigerErlagAugenschein`, `vorschussbeschlussAnfechtbarAugenschein`, Satz `vorschuss_wie_beim_zeugen`).
* **Satzteilung (§ 368 Abs 3 und § 369):** Der RIS-Text zerlegt § 368 Abs 3 Satz 1 und 2 sowie § 369 Satz 1 und 2 an der Abkürzung „§.“; die Teile sind derselben Definition zugeordnet.
* **Besitz eines Dritten (§ 369):** § 369 nennt nur Besitz der Gegenpartei und Verwahrung durch Behörde oder Notar; für den Besitz eines Dritten regelt er nichts (‚nicht geregelt‘: `urkundenbestimmungenAnwendbar`).
* **Verweisung (§ 369):** Die Verweisung auf die §§ 301 und 303 bis 307 übernimmt die Voraussetzungen der Zielnormen und ist modelliert, nicht nur zitiert: Auftrag der Vorlage (§ 303 Abs 1) oder Ersuchen an die Behörde (§ 301) in `vorlageNachVerweis`, Verweigerungsgründe (§ 305) in `vorlageVerweigerbarBeiAugenschein`, Würdigung der Verweigerung (§ 307) in `wuerdigungBeiVerweigerung`; Zielnormen sind `UrkundenVorlage299` und `UrkundenVorlageVerweigerung305`. Nicht einzeln nachgebildet sind die übrigen Folgen der Zielnormen (etwa Frist- und Kostenregeln), die das Modul nicht aufruft.
* **Das Ermessen (§ 369 Satz 2):** Der Text nennt keine Maßstäbe über „sorgfältige Würdigung aller Umstände“ hinaus; das Modell sagt nur, dass die Beurteilung dem Ermessen überlassen ist, nicht, was daraus folgt (`einflussDemErmessenUeberlassen`).
* **Zeitpunkt der Aufzeichnung (§ 370 Abs 2):** „in der Regel unmittelbar nach der Vornahme“: Der Text nennt kein Maß für die Ausnahme; das Modell lässt die Abweichung als Wertung der Eingabe (`aufzeichnungRechtzeitig`).
* **„Bei“ der Vornahme (§ 370 Abs 1 Satz 1):** Der Zeitpunkt folgt dem Rechtssatz RS0040596 (frühestens mit dem Beginn der Amtshandlung); davor regelt Satz 1 nichts (`abgesondertesRechtsmittel370`).

## Befunde

Das Modul `Augenschein368` bildet die Paragraphen 368 bis 370 in 21 Definitionen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Anordnung und Einordnung (`anordnung_368_beispiele`, `lichtbild_urkunde_oder_augenschein`):** Auf Antrag und von Amts wegen ist die Anordnung Befugnis; ein Lichtbild ist nie zugleich Urkunde und Augenscheinsgegenstand (`Urkundenbeweis292.lichtbildAlsUrkunde`).
* **Richter und Vorschuss (`richter_368_beispiele`, `vorschuss_368_beispiele`, `ohne_verfahrenshilfe_lesart_unerheblich`):** Die zwei Voraussetzungen für den Augenschein durch den beauftragten Richter sind alternativ, ein `ja` genügt auch bei offener anderer; der Vorschuss bei Verfahrenshilfe folgt der Lesart der Eingabe (beide Lesarten und `offen` im Beispiel); Folge des Nichterlags und Anfechtung übernehmen § 332 Abs 2 (Delegation, der Satz `vorschuss_wie_beim_zeugen` entfaltet nur die Definition); die Grenze von 4 000 Euro beidseitig geprüft (400 000 und 400 001 Cent).
* **Besitz und Ermessen (`sache_369_beispiele`):** Gegenpartei, Behörde oder Notar ja, Dritter nicht geregelt; die Folgen der Verweisung (Auftrag, Verweigerung, Würdigung); die drei Umstände, deren Einfluss im Ermessen liegt.
* **Rechtsmittelausschluss und Protokoll (`protokoll_370_beispiele`, `zuziehung_verworfen_unabhaengig_vom_zeitpunkt`):** Beschluss bei der Vornahme erst ab Beginn; die Verwerfung des Antrags auf Zuziehung zu jedem Zeitpunkt.

**Annahmen:**

* Die Zerlegung des RIS-Textes ist nicht künstlich; jeder Absatz und Satz ist einer eigenen Stelle zugeordnet. § 368 Abs 3 Satz 1 und 2 und § 369 Satz 1 und 2 sind im RIS-Text je ein Satz, der an der Abkürzung „§.“ geteilt ist; beide Teile sind derselben Definition zugeordnet.
* Kodierung wie in `Sachverstaendige351`: Pflicht erfüllt = `besteht`, verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* „kann“ in § 368 Abs 2 (Zuziehung „nöthigenfalls“, Augenschein durch den beauftragten Richter) und Abs 3 (Vorschuss) ist eine Befugnis (`befugnis`) mit der genannten Voraussetzung; fehlt sie, ist die Befugnis ausgeschlossen. Anders § 368 Abs 1 Satz 1 („zur Aufklärung der Sache“): Das ist ein Zweck, keine Bedingung; fehlt er, regelt der Text nichts (`Ausgang.ausWertung`).
* Das Armenrecht des Rechtssatzes RS0036260 wird nicht mit der Verfahrenshilfe gleichgesetzt; die Übertragung ist eine Eingabe (`vorschussAnordenbar`).
* § 369 verweist auf die §§ 301 und 303 bis 307; das Modul ruft die Zielnormen auf (`vorlageNachVerweis`, `vorlageVerweigerbarBeiAugenschein`, `wuerdigungBeiVerweigerung`), wenn die Sache bei der Gegenpartei, einer Behörde oder einem Notar ist (`urkundenbestimmungenAnwendbar`); ihre übrigen Folgen stehen in `UrkundenVorlage299` und `UrkundenVorlageVerweigerung305`.

## Nicht modelliert

Nicht abgebildet sind die Vorlagepflicht gemeinschaftlicher Augenscheinsgegenstände (OGH RS0110198), die Schriftsatzbeilagen nach § 82 (OLG Wien RW0000912), die Klage auf Gestattung des Augenscheins gegen einen Dritten (RS0040503), das Anregungsrecht der Parteien beim Augenschein (RS0040561) und die Würdigung des Augenscheins im Berufungsverfahren über das Verbot der Zeugeneinvernahme hinaus (RS0040569).

## Mutationstest

Prüfung mit `tools/mutiere.py` (17. Dezember 2026, `-j 2`): 27 Mutanten, 26 gültig, 25 getötet, 1 überlebt, 1 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (3 von 8):** `lichtbild_urkunde_oder_augenschein`, `sache_369_beispiele`, `zuziehung_verworfen_unabhaengig_vom_zeitpunkt`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (8):** `augenscheinAnordenbar`, `sachverstaendigeZuziehbar`, `alsAugenscheinsgegenstand`, `rechtsmittelGegenBeschluss`, `parteienZuLaden`, `vorschussbeschlussAnfechtbarAugenschein`, `urkundenbestimmungenAnwendbar`, `einflussDemErmessenUeberlassen`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen und Bool-Literale tauschen; `befugnis`, `nurWenn` und `Ausgang.ausWertung` gegeneinander tauschen): 13 gebildet, 11 gültig, 11 getötet, 0 überlebt; Definitionen ohne Literal und ohne Tausch (Delegation, Gleichsetzung) durch den gezielten Mutanten unten.
* **Nach dem Review (17. Dezember 2026), geänderte Definitionen erneut geprüft** (`augenscheinAnordenbar`, `vorschussAnordenbar`, `vorlageNachVerweis`, `vorlageVerweigerbarBeiAugenschein`, `wuerdigungBeiVerweigerung`; `-j 2`): 11 Mutanten, 11 gültig, 10 getötet, 1 überlebt (gleichwertig: Vertauschung zweier Wertungen in der symmetrischen `oder`-Kette der Verweigerungsgründe von `vorlageVerweigerbarBeiAugenschein`). Dazu sieben gezielte Handmutanten, alle getötet: `Ausgang.ausWertung` → `befugnis` in `augenscheinAnordenbar`; die Negation der Lesart in `vorschussAnordenbar` entfernt; der Zweig ohne Verfahrenshilfe `.ja` → `.nein`; `vorlageAuftragbar … true` → `false` und `ersuchenAnBehoerdeZulaessig true` → `false` in `vorlageNachVerweis`; `| _ => .nichtGeregelt` → `.ausgeschlossen` in `vorlageVerweigerbarBeiAugenschein`; `wuerdigungNachAbs2 ungerechtfertigt` → `.besteht` in `wuerdigungBeiVerweigerung`.
* **Überlebende:**
  * `augenscheinDurchRichter` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
* **Gezielte Handmutanten (je einer, alle getötet):**
  * `abgesondertesRechtsmittel370`: `| .zuziehungVerworfen => .ausgeschlossen` → `| .zuziehungVerworfen => if erlassenFruehestensMitBeginnDesAugenscheins then .ausgeschlossen else .besteht` bricht `protokoll_370_beispiele`, `zuziehung_verworfen_unabhaengig_vom_zeitpunkt`.
  * `sachverstaendigeZuziehbar`: `befugnis zuziehungNoetig` → `Ausgang.ausWertung zuziehungNoetig` bricht `anordnung_368_beispiele`.
  * `vorschussbeschlussAnfechtbarAugenschein`: `g gesamtbetragCent` → `g (gesamtbetragCent + 1)` bricht `vorschuss_368_beispiele`, `vorschuss_wie_beim_zeugen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 368, 369, 370 ZPO, OGH RS0110197, RS0039883, RS0040561, RS0040569, RS0036260, RS0040596 | `anordnung_368_beispiele`, `richter_368_beispiele`, `vorschuss_368_beispiele`, `sache_369_beispiele`, `protokoll_370_beispiele`

namespace AustrianLawLean.ZPO.Augenschein368

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.ZeugnisVerweigerung320 (Organ)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Anordnung des Augenscheins (§ 368 Abs 1) -/

/-- Aus welchem Anlass das Gericht den Augenschein anordnet. -/
inductive Anlass368 where
  /-- Auf Antrag einer Partei. -/
  | antrag
  /-- Von Amts wegen. -/
  | amtswegen
  /-- Aus einem anderen Anlass, den der Text nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Kann das Gericht die Vornahme eines Augenscheines anordnen? Eine Befugnis „zur Aufklärung der Sache“ (Wertung): `ja` besteht, `offen` offen; sie besteht auf Antrag und von Amts wegen. „Zur Aufklärung der Sache“ nennt den Zweck, keine Bedingung; dient der Augenschein der Aufklärung nicht, sagt Abs 1 nichts (`nichtGeregelt`, kein Umkehrschluss auf `ausgeschlossen`). Aus einem anderen Anlass regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p368/abs1 -/
def augenscheinAnordenbar (a : Anlass368) (dientDerAufklaerungDerSache : Wertung) : Ausgang :=
  match a with
  | .antrag | .amtswegen => Ausgang.ausWertung dientDerAufklaerungDerSache
  | .andere => .nichtGeregelt

/-- Kann das Gericht „nöthigenfalls“ Sachverständige zum Augenschein zuziehen? Eine Befugnis, deren Voraussetzung die Notwendigkeit der Zuziehung ist (Wertung): `ja` besteht, `nein` ausgeschlossen, `offen` offen.
    * @key p368/abs1 -/
def sachverstaendigeZuziehbar (zuziehungNoetig : Wertung) : Ausgang :=
  befugnis zuziehungNoetig

/-- Was als Augenscheinsgegenstand behandelt wird. -/
inductive Beweisstueck where
  /-- Ein Lichtbild, das schriftliche Aufzeichnungen festhält (eine Urkunde, OGH RS0110197). -/
  | lichtbildMitSchriftlicherAufzeichnung
  /-- Ein Lichtbild, das nur die äußere Erscheinung von Personen oder Sachen darstellt (OGH RS0110197, RS0110196). -/
  | lichtbildNurAeussereErscheinung
  /-- Eine Tonbandaufnahme (OGH RS0039883). -/
  | tonbandaufnahme
  /-- Ein anderes Beweisstück. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ist das Beweisstück ein Augenscheinsgegenstand? Ja (`besteht`) für das Lichtbild ohne schriftliche Aufzeichnung (es vermittelt keinen Gedankeninhalt; OGH RS0110197, RS0110196) und für die Tonbandaufnahme (OGH RS0039883); nein (`ausgeschlossen`) für das Lichtbild mit schriftlicher Aufzeichnung (eine Urkunde); für andere Stücke regeln die Rechtssätze nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 368. -/
def alsAugenscheinsgegenstand (b : Beweisstueck) : Ausgang :=
  match b with
  | .lichtbildMitSchriftlicherAufzeichnung => .ausgeschlossen
  | .lichtbildNurAeussereErscheinung | .tonbandaufnahme => .besteht
  | .anderes => .nichtGeregelt

/-- Ist der Lokalaugenschein ein parates Bescheinigungsmittel? Nein (`ausgeschlossen`; OGH RS0005273), wenn es um den Lokalaugenschein geht; für andere Beweismittel regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 368. -/
def lokalaugenscheinAlsBescheinigungsmittel (esGehtUmDenLokalaugenschein : Bool) : Ausgang :=
  if esGehtUmDenLokalaugenschein then .ausgeschlossen else .nichtGeregelt

/-! ## Augenschein durch den beauftragten oder ersuchten Richter (§ 368 Abs 2) -/

/-- Kann der Augenschein durch einen beauftragten oder ersuchten Richter erfolgen? Eine Befugnis mit der Voraussetzung, dass der Gegenstand nicht vor das erkennende Gericht gebracht werden kann oder die Vornahme vor diesem aus anderen Gründen erheblichen Schwierigkeiten unterliegen würde (Wertung); die beiden Voraussetzungen sind alternativ (`Wertung.oder`): Ein `ja` entscheidet, ein `nein` nur zusammen mit `nein`.
    * @key p368/abs2/satz1 -/
def augenscheinDurchRichter (gegenstandNichtVorGerichtBringbar : Bool) (erheblicheSchwierigkeiten : Wertung) : Ausgang :=
  befugnis (Wertung.oder (Wertung.ofBool gegenstandNichtVorGerichtBringbar) erheblicheSchwierigkeiten)

/-- Kann dem mit der Vornahme betrauten Richter die Entscheidung über die Zuziehung der Sachverständigen und deren Ernennung überlassen werden? Ja (`besteht`), wenn der Augenschein durch einen beauftragten oder ersuchten Richter erfolgt („in diesem Falle“); sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p368/abs2/satz2 -/
def entscheidungUeberZuziehungUeberlassbar (augenscheinDurchBeauftragtenOderErsuchtenRichter : Bool) : Ausgang :=
  if augenscheinDurchBeauftragtenOderErsuchtenRichter then .besteht else .nichtGeregelt

/-- Ein Beschluss nach Abs 2. -/
inductive Beschluss368 where
  /-- Der Beschluss, den Augenschein durch einen beauftragten oder ersuchten Richter vornehmen zu lassen (Satz 1). -/
  | augenscheinDurchRichter
  /-- Der Beschluss, ihm die Entscheidung über Zuziehung und Ernennung der Sachverständigen zu überlassen (Satz 2). -/
  | ueberlassungDerEntscheidung
  /-- Ein anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist ein Rechtsmittel gegen den Beschluss zulässig? Nein (`ausgeschlossen`) gegen „diese Beschlüsse“, das sind die Beschlüsse nach Satz 1 und Satz 2 (Annahmen); für andere Beschlüsse regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p368/abs2/satz3 -/
def rechtsmittelGegenBeschluss (b : Beschluss368) : Ausgang :=
  match b with
  | .augenscheinDurchRichter | .ueberlassungDerEntscheidung => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- Sind die Parteien zum Augenschein zu laden? Ja (`besteht`), auch wenn der Augenschein ausnahmsweise von einem beauftragten oder ersuchten Richter durchgeführt wird (OGH RS0040561); sie sind in jedem Fall berechtigt, den Richter oder den beigezogenen Sachverständigen auf konkrete Umstände hinzuweisen und eine bestimmte Vorgangsweise anzuregen.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 368. -/
def parteienZuLaden (o : Organ) : Ausgang :=
  match o with
  | .erkennendesGericht | .beauftragterRichter | .ersuchterRichter => .besteht

/-- Kann das Berufungsgericht einen unzulänglich durchgeführten Augenscheinsbeweis durch die Einvernahme von Zeugen über deren Wahrnehmungen am Augenscheinsgegenstand überprüfen? Nein (`ausgeschlossen`; OGH RS0040569: Verstoß gegen die Unmittelbarkeit, nur die Wiederholung des Augenscheins kommt in Frage); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 368. -/
def ueberpruefungDurchZeugen (durchZeugenversuchtImBerufungsverfahren : Bool) : Ausgang :=
  if durchZeugenversuchtImBerufungsverfahren then .ausgeschlossen else .nichtGeregelt

/-! ## Kostenvorschuss (§ 368 Abs 3) -/

/-- Kann der Vorsitzende oder der beauftragte oder ersuchte Richter den vorschussweisen Erlag eines entsprechenden Betrags anordnen? Eine Befugnis, wenn die Vornahme des Augenscheins voraussichtlich einen Kostenaufwand verursachen wird (Wertung). Ist dem Beweisführer die Verfahrenshilfe bewilligt, nennt der Text (§ 368 Abs 3 und der in Bezug genommene § 332 Abs 2) sie nicht; nur der Rechtssatz OGH RS0036260 von 1937 zum früheren Armenrecht (mit ausdrücklicher Gegenansicht, RZ 1936/120) schließt dort den Vorschuss aus. Ob das für die heutige Verfahrenshilfe gilt, ist eine offene Lesart und Eingabe (`vorschussAusgeschlossenBeiVerfahrenshilfe`: `ja` schließt aus, `nein` lässt die Befugnis, `offen` bleibt offen; es gibt keine Voreinstellung); sie wirkt nur, wenn die Verfahrenshilfe bewilligt ist (Satz `ohne_verfahrenshilfe_lesart_unerheblich`).
    * @key p368/abs3/satz1
    * @key p368/abs3/satz2 -/
def vorschussAnordenbar (kostenaufwandVoraussichtlich : Wertung) (verfahrenshilfeBewilligt : Bool) (vorschussAusgeschlossenBeiVerfahrenshilfe : Wertung) : Ausgang :=
  befugnis (Wertung.und kostenaufwandVoraussichtlich
    (if verfahrenshilfeBewilligt then Wertung.nicht vorschussAusgeschlossenBeiVerfahrenshilfe else .ja))

/-- Was gilt bei nicht rechtzeitigem Erlag des Vorschusses? Wie beim Zeugen nach § 332 Abs 2 Satz 1, auf den Abs 3 ausdrücklich verweist (`ZeugenLadung327.folgeNichtRechtzeitigerErlag`).
    * @key p368/abs3/satz2 -/
def folgeNichtRechtzeitigerErlagAugenschein (vorschussAngeordnet rechtzeitigErlegt antragDesGegners : Bool) : AustrianLawLean.ZPO.ZeugenLadung327.FolgeErlag :=
  AustrianLawLean.ZPO.ZeugenLadung327.folgeNichtRechtzeitigerErlag vorschussAngeordnet rechtzeitigErlegt antragDesGegners

/-- Ist der Beschluss über den Vorschuss anfechtbar? Wie nach § 332 Abs 2 Satz 2, auf den Abs 3 ausdrücklich verweist (`ZeugenLadung327.vorschussbeschlussAnfechtbar`).
    * @key p368/abs3/satz2 -/
def vorschussbeschlussAnfechtbarAugenschein (g : AustrianLawLean.ZPO.ZeugenLadung327.Anfechtungsgegenstand) (gesamtbetragCent : Nat) : Ausgang :=
  AustrianLawLean.ZPO.ZeugenLadung327.vorschussbeschlussAnfechtbar g gesamtbetragCent

/-! ## Sache im Besitz des Gegners, einer Behörde oder eines Notars (§ 369) -/

/-- Wo sich die zu besichtigende Sache nach den Angaben des Beweisführers befindet. -/
inductive Verbleib where
  /-- Im Besitz der Gegenpartei. -/
  | besitzDerGegenpartei
  /-- In der Verwahrung einer öffentlichen Behörde oder eines Notars. -/
  | verwahrungBehoerdeOderNotar
  /-- Im Besitz eines Dritten (nicht Gegenpartei, Behörde oder Notar). -/
  | besitzEinesDritten
  deriving DecidableEq, Repr

/-- Sind die Bestimmungen der §§ 301 und 303 bis 307 anzuwenden? Ja (`besteht`), wenn die Sache sich nach den Angaben des Beweisführers im Besitz der Gegenpartei oder in der Verwahrung einer öffentlichen Behörde oder eines Notars befindet; befindet sie sich bei einem Dritten, regelt § 369 nichts (`nichtGeregelt`; für den Anspruch auf Gestattung des Augenscheins gegen einen Dritten ist der Rechtsweg zulässig, OGH RS0040503).
    * @key p369/t1/satz1 -/
def urkundenbestimmungenAnwendbar (v : Verbleib) : Ausgang :=
  match v with
  | .besitzDerGegenpartei | .verwahrungBehoerdeOderNotar => .besteht
  | .besitzEinesDritten => .nichtGeregelt

/-- Kann die Vorlage der Sache durch den Gegner oder die Behörde oder den Notar nach der Verweisung aufgetragen oder erreicht werden? Die Verweisnorm übernimmt die Voraussetzungen der Zielnormen: Bei Besitz der Gegenpartei ist es der Auftrag nach § 303 Abs 1 (`UrkundenVorlage299.vorlageAuftragbar` für den Gegner, mit behaupteter Erheblichkeit und Antrag), bei Verwahrung durch eine Behörde oder einen Notar das Ersuchen nach § 301 (`UrkundenVorlage299.ersuchenAnBehoerdeZulaessig`); befindet sich die Sache bei einem Dritten, regelt § 369 nichts (`nichtGeregelt`).
    * @key p369/t1/satz1 -/
def vorlageNachVerweis (v : Verbleib) (erheblich : Wertung) (antragGestellt unmittelbareAusfolgungNichtErreicht imAntragBehauptet imAntragBescheinigt : Bool) : Ausgang :=
  match v with
  | .besitzDerGegenpartei => AustrianLawLean.ZPO.UrkundenVorlage299.vorlageAuftragbar .gegner true erheblich antragGestellt
  | .verwahrungBehoerdeOderNotar => AustrianLawLean.ZPO.UrkundenVorlage299.ersuchenAnBehoerdeZulaessig true unmittelbareAusfolgungNichtErreicht imAntragBehauptet imAntragBescheinigt
  | .besitzEinesDritten => .nichtGeregelt

/-- Kann der Gegner die Vorlage der Sache verweigern? Nach der Verweisung auf § 305 mit den Gründen und der Wertung der Zielnorm (`UrkundenVorlageVerweigerung305.vorlageVerweigerbar`); befindet sich die Sache nicht bei der Gegenpartei, der Behörde oder dem Notar, regelt § 369 nichts (`nichtGeregelt`).
    * @key p369/t1/satz1 -/
def vorlageVerweigerbarBeiAugenschein (v : Verbleib) (andereUrkunde : Bool) (familienleben ehrenpflicht schande gefahrStrafverfolgung verschwiegenheitspflicht kunstgeheimnis geschaeftsgeheimnisVerletzt gleichwichtigeGruende : Wertung) : Ausgang :=
  match urkundenbestimmungenAnwendbar v with
  | .besteht => AustrianLawLean.ZPO.UrkundenVorlageVerweigerung305.vorlageVerweigerbar andereUrkunde familienleben ehrenpflicht schande gefahrStrafverfolgung verschwiegenheitspflicht kunstgeheimnis geschaeftsgeheimnisVerletzt gleichwichtigeGruende
  | _ => .nichtGeregelt

/-- Unterliegt die Verweigerung der Vorzeigung der freien Würdigung? Nach der Verweisung auf § 307 Abs 1 und 2 mit der Wertung `ungerechtfertigt` der Zielnorm (`UrkundenVorlageVerweigerung305.wuerdigungNachAbs2`); bei Besitz eines Dritten `nichtGeregelt`.
    * @key p369/t1/satz2 -/
def wuerdigungBeiVerweigerung (v : Verbleib) (ungerechtfertigt : Wertung) : Ausgang :=
  match urkundenbestimmungenAnwendbar v with
  | .besteht => AustrianLawLean.ZPO.UrkundenVorlageVerweigerung305.wuerdigungNachAbs2 ungerechtfertigt
  | _ => .nichtGeregelt

/-- Die Umstände, deren Einfluss im richterlichen Ermessen liegt. -/
inductive Umstand369 where
  /-- Die Verweigerung der Vorzeigung und Herausgabe der Sache durch den Gegner. -/
  | verweigerungDerVorzeigung
  /-- Die absichtliche oder durch den Gegner veranlasste Beseitigung oder Beschädigung der Sache. -/
  | beseitigungOderBeschaedigung
  /-- Die Verweigerung einer Aussage über die Sache. -/
  | verweigerungDerAussage
  /-- Ein anderer Umstand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Bleibt die Beurteilung des Einflusses dem durch sorgfältige Würdigung aller Umstände geleiteten richterlichen Ermessen überlassen? Ja (`besteht`) für die drei genannten Umstände; sonst regelt Satz 2 nichts (`nichtGeregelt`). Das Ergebnis des Ermessens steht nicht im Modell.
    * @key p369/t1/satz2 -/
def einflussDemErmessenUeberlassen (u : Umstand369) : Ausgang :=
  match u with
  | .verweigerungDerVorzeigung | .beseitigungOderBeschaedigung | .verweigerungDerAussage => .besteht
  | .sonstiger => .nichtGeregelt

/-! ## Rechtsmittel und Protokoll (§ 370) -/

/-- Ein Beschluss oder eine Verfügung im Zusammenhang mit dem Augenschein. -/
inductive Beschluss370 where
  /-- Ein Beschluss oder eine Verfügung bei der Vornahme des Augenscheins. -/
  | beiDerVornahme
  /-- Der Beschluss, durch den ein Antrag auf Zuziehung von Sachverständigen verworfen wurde. -/
  | zuziehungVerworfen
  /-- Ein anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist ein abgesondertes Rechtsmittel statthaft? Nein (`ausgeschlossen`) gegen Beschlüsse und Verfügungen „bei der Vornahme“ des Augenscheins, das sind nur solche, die frühestens mit dem Beginn dieser Amtshandlung erlassen wurden (OGH RS0040596; davor `nichtGeregelt`), und gegen den Beschluss, durch den ein Antrag auf Zuziehung von Sachverständigen verworfen wurde; für andere regelt § 370 Abs 1 nichts (`nichtGeregelt`).
    * @key p370/abs1/satz1
    * @key p370/abs1/satz2 -/
def abgesondertesRechtsmittel370 (b : Beschluss370) (erlassenFruehestensMitBeginnDesAugenscheins : Bool) : Ausgang :=
  match b with
  | .beiDerVornahme => if erlassenFruehestensMitBeginnDesAugenscheins then .ausgeschlossen else .nichtGeregelt
  | .zuziehungVerworfen => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- In welchem Protokoll das Ergebnis des Augenscheins aufzuzeichnen ist. -/
inductive Protokoll where
  /-- Im Verhandlungsprotokoll. -/
  | verhandlungsprotokoll
  /-- In einem besonderen Protokoll. -/
  | besonderesProtokoll
  deriving DecidableEq, Repr

/-- Das Protokoll, in dem das Ergebnis des Augenscheins aufzuzeichnen ist: im Verhandlungsprotokoll, wenn der Augenschein in der Verhandlungstagsatzung vorgenommen wird, sonst (außerhalb der Verhandlungstagsatzung) in einem besonderen Protokoll.
    * @key p370/abs2 -/
def vorgeschriebenesProtokoll (ausserhalbDerVerhandlungstagsatzung : Bool) : Protokoll :=
  if ausserhalbDerVerhandlungstagsatzung then .besonderesProtokoll else .verhandlungsprotokoll

/-- Ist das Ergebnis rechtzeitig aufgezeichnet? In der Regel unmittelbar nach der Vornahme (`besteht`); eine spätere Aufzeichnung ist als Ausnahme zulässig, wenn sie gerechtfertigt ist (Wertung `abweichungGerechtfertigt`: `ja` besteht, `nein` ausgeschlossen, `offen` offen); „in der Regel“ nennt kein Maß.
    * @key p370/abs2 -/
def aufzeichnungRechtzeitig (unmittelbarNachDerVornahme : Bool) (abweichungGerechtfertigt : Wertung) : Ausgang :=
  if unmittelbarNachDerVornahme then .besteht else befugnis abweichungGerechtfertigt

/-- Enthält das Protokoll die geforderten Bemerkungen? Pflicht erfüllt (`besteht`), wenn vermerkt ist, ob und welche Parteien bei der Vornahme anwesend waren, sowie ob und welche Einwendungen erhoben wurden; sonst verfehlt (`ausgeschlossen`).
    * @key p370/abs3 -/
def protokollInhaltVollstaendig (anwesenheitDerParteienVermerkt einwendungenVermerkt : Bool) : Ausgang :=
  if anwesenheitDerParteienVermerkt && einwendungenVermerkt then .besteht else .ausgeschlossen

/-! ## Beispiele und Sätze -/

/-- § 368 Abs 1: Anordnung auf Antrag und von Amts wegen, Zuziehung der Sachverständigen, die Einordnung der Beweisstücke. -/
theorem anordnung_368_beispiele :
    augenscheinAnordenbar .antrag .ja = .besteht ∧
    augenscheinAnordenbar .amtswegen .ja = .besteht ∧
    augenscheinAnordenbar .amtswegen .nein = .nichtGeregelt ∧
    augenscheinAnordenbar .antrag .offen = .offen ∧
    augenscheinAnordenbar .andere .ja = .nichtGeregelt ∧
    sachverstaendigeZuziehbar .ja = .besteht ∧
    sachverstaendigeZuziehbar .nein = .ausgeschlossen ∧
    sachverstaendigeZuziehbar .offen = .offen ∧
    alsAugenscheinsgegenstand .lichtbildMitSchriftlicherAufzeichnung = .ausgeschlossen ∧
    alsAugenscheinsgegenstand .lichtbildNurAeussereErscheinung = .besteht ∧
    alsAugenscheinsgegenstand .tonbandaufnahme = .besteht ∧
    alsAugenscheinsgegenstand .anderes = .nichtGeregelt ∧
    lokalaugenscheinAlsBescheinigungsmittel true = .ausgeschlossen ∧
    lokalaugenscheinAlsBescheinigungsmittel false = .nichtGeregelt ∧
    parteienZuLaden .erkennendesGericht = .besteht ∧
    parteienZuLaden .beauftragterRichter = .besteht ∧
    parteienZuLaden .ersuchterRichter = .besteht ∧
    ueberpruefungDurchZeugen true = .ausgeschlossen ∧
    ueberpruefungDurchZeugen false = .nichtGeregelt := by decide

/-- **Satz:** Ein Lichtbild ist entweder Urkunde (hält es schriftliche Aufzeichnungen fest) oder Augenscheinsgegenstand, nie beides: `Urkundenbeweis292.lichtbildAlsUrkunde` und `alsAugenscheinsgegenstand` schließen einander aus. -/
theorem lichtbild_urkunde_oder_augenschein (schriftlich : Bool) :
    AustrianLawLean.ZPO.Urkundenbeweis292.lichtbildAlsUrkunde schriftlich = .besteht ↔
      alsAugenscheinsgegenstand (if schriftlich then .lichtbildMitSchriftlicherAufzeichnung else .lichtbildNurAeussereErscheinung) = .ausgeschlossen := by
  cases schriftlich <;> decide

/-- § 368 Abs 2: Augenschein durch den beauftragten oder ersuchten Richter, Überlassung der Entscheidung, Rechtsmittelausschluss. -/
theorem richter_368_beispiele :
    augenscheinDurchRichter true .nein = .besteht ∧
    augenscheinDurchRichter false .ja = .besteht ∧
    augenscheinDurchRichter false .nein = .ausgeschlossen ∧
    augenscheinDurchRichter false .offen = .offen ∧
    augenscheinDurchRichter true .offen = .besteht ∧
    entscheidungUeberZuziehungUeberlassbar true = .besteht ∧
    entscheidungUeberZuziehungUeberlassbar false = .nichtGeregelt ∧
    rechtsmittelGegenBeschluss .augenscheinDurchRichter = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .ueberlassungDerEntscheidung = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .sonstiger = .nichtGeregelt := by decide

/-- § 368 Abs 3: Der Vorschuss nur bei voraussichtlichem Kostenaufwand und ohne Verfahrenshilfe; Folge des Nichterlags und Anfechtung wie beim Zeugen, Grenze bei 4 000 Euro. -/
theorem vorschuss_368_beispiele :
    vorschussAnordenbar .ja false .nein = .besteht ∧
    vorschussAnordenbar .nein false .nein = .ausgeschlossen ∧
    vorschussAnordenbar .offen false .nein = .offen ∧
    vorschussAnordenbar .ja true .ja = .ausgeschlossen ∧
    vorschussAnordenbar .ja true .nein = .besteht ∧
    vorschussAnordenbar .ja true .offen = .offen ∧
    vorschussAnordenbar .nein true .offen = .ausgeschlossen ∧
    vorschussAnordenbar .offen true .nein = .offen ∧
    (folgeNichtRechtzeitigerErlagAugenschein true false true).verhandlungFortzusetzen = .besteht ∧
    (folgeNichtRechtzeitigerErlagAugenschein true true true).verhandlungFortzusetzen = .nichtGeregelt ∧
    vorschussbeschlussAnfechtbarAugenschein .hoehe 400000 = .ausgeschlossen ∧
    vorschussbeschlussAnfechtbarAugenschein .hoehe 400001 = .nichtGeregelt := by decide

/-- **Satz:** Ohne bewilligte Verfahrenshilfe spielt die Lesart des Rechtssatzes zum Armenrecht keine Rolle: Der Vorschuss hängt allein vom voraussichtlichen Kostenaufwand ab. -/
theorem ohne_verfahrenshilfe_lesart_unerheblich (k l : Wertung) :
    vorschussAnordenbar k false l = befugnis k := by
  cases k <;> cases l <;> decide

/-- **Satz** (Definition ausgesprochen, Beweis `rfl`): Folge des Nichterlags und Anfechtung des Vorschussbeschlusses sind für den Augenschein dieselben wie für den Zeugen (§ 368 Abs 3 verweist auf § 332 Abs 2). -/
theorem vorschuss_wie_beim_zeugen (a b c : Bool) (g : AustrianLawLean.ZPO.ZeugenLadung327.Anfechtungsgegenstand) (n : Nat) :
    folgeNichtRechtzeitigerErlagAugenschein a b c = AustrianLawLean.ZPO.ZeugenLadung327.folgeNichtRechtzeitigerErlag a b c ∧
    vorschussbeschlussAnfechtbarAugenschein g n = AustrianLawLean.ZPO.ZeugenLadung327.vorschussbeschlussAnfechtbar g n := ⟨rfl, rfl⟩

/-- § 369: Die Bestimmungen über Urkunden gelten bei Besitz der Gegenpartei oder Verwahrung durch eine Behörde oder einen Notar; der Einfluss liegt im Ermessen. -/
theorem sache_369_beispiele :
    urkundenbestimmungenAnwendbar .besitzDerGegenpartei = .besteht ∧
    urkundenbestimmungenAnwendbar .verwahrungBehoerdeOderNotar = .besteht ∧
    urkundenbestimmungenAnwendbar .besitzEinesDritten = .nichtGeregelt ∧
    vorlageNachVerweis .besitzDerGegenpartei .ja true false false false = .besteht ∧
    vorlageNachVerweis .besitzDerGegenpartei .ja false false false false = .nichtGeregelt ∧
    vorlageNachVerweis .besitzDerGegenpartei .offen true false false false = .offen ∧
    vorlageNachVerweis .verwahrungBehoerdeOderNotar .nein false true true true = .besteht ∧
    vorlageNachVerweis .verwahrungBehoerdeOderNotar .nein false true true false = .ausgeschlossen ∧
    vorlageNachVerweis .besitzEinesDritten .ja true true true true = .nichtGeregelt ∧
    vorlageVerweigerbarBeiAugenschein .besitzDerGegenpartei true .ja .nein .nein .nein .nein .nein .nein .nein = .besteht ∧
    vorlageVerweigerbarBeiAugenschein .besitzDerGegenpartei true .nein .nein .nein .nein .nein .nein .nein .nein = .nichtGeregelt ∧
    vorlageVerweigerbarBeiAugenschein .besitzEinesDritten true .ja .nein .nein .nein .nein .nein .nein .nein = .nichtGeregelt ∧
    wuerdigungBeiVerweigerung .besitzDerGegenpartei .ja = .besteht ∧
    wuerdigungBeiVerweigerung .verwahrungBehoerdeOderNotar .offen = .offen ∧
    wuerdigungBeiVerweigerung .besitzEinesDritten .ja = .nichtGeregelt ∧
    einflussDemErmessenUeberlassen .verweigerungDerVorzeigung = .besteht ∧
    einflussDemErmessenUeberlassen .beseitigungOderBeschaedigung = .besteht ∧
    einflussDemErmessenUeberlassen .verweigerungDerAussage = .besteht ∧
    einflussDemErmessenUeberlassen .sonstiger = .nichtGeregelt := by decide

/-- § 370: Rechtsmittelausschluss einschließlich des Zeitpunkts, Protokoll, Zeitpunkt der Aufzeichnung, Inhalt. -/
theorem protokoll_370_beispiele :
    abgesondertesRechtsmittel370 .beiDerVornahme true = .ausgeschlossen ∧
    abgesondertesRechtsmittel370 .beiDerVornahme false = .nichtGeregelt ∧
    abgesondertesRechtsmittel370 .zuziehungVerworfen false = .ausgeschlossen ∧
    abgesondertesRechtsmittel370 .sonstiger true = .nichtGeregelt ∧
    vorgeschriebenesProtokoll false = .verhandlungsprotokoll ∧
    vorgeschriebenesProtokoll true = .besonderesProtokoll ∧
    aufzeichnungRechtzeitig true .nein = .besteht ∧
    aufzeichnungRechtzeitig false .ja = .besteht ∧
    aufzeichnungRechtzeitig false .nein = .ausgeschlossen ∧
    aufzeichnungRechtzeitig false .offen = .offen ∧
    protokollInhaltVollstaendig true true = .besteht ∧
    protokollInhaltVollstaendig true false = .ausgeschlossen ∧
    protokollInhaltVollstaendig false true = .ausgeschlossen := by decide

/-- **Satz:** Gegen die zur Zuziehung von Sachverständigen verworfenen Anträge gilt der Rechtsmittelausschluss unabhängig vom Zeitpunkt (Satz 2 nennt den Zeitpunkt nicht, im Unterschied zum Beschluss „bei der Vornahme“ des Satzes 1). -/
theorem zuziehung_verworfen_unabhaengig_vom_zeitpunkt (b : Bool) :
    abgesondertesRechtsmittel370 .zuziehungVerworfen b = abgesondertesRechtsmittel370 .zuziehungVerworfen (!b) := by
  cases b <;> rfl

end AustrianLawLean.ZPO.Augenschein368
