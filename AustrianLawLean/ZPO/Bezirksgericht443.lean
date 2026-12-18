import AustrianLawLean.ZPO.Bezirksgericht431
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bezirksgerichtliches Verfahren: Protokollierung, Handelssachen, Rechtsmittelhinweis, Mahnverfahren (§§ 443 bis 448 ZPO)

Das Modul setzt den Dritten Theil der ZPO (Verfahren vor den Bezirksgerichten) hinter `Bezirksgericht438` fort: die Protokollierung des Vorbringens in der Regel nach § 211 (§ 443), den Beisatz im Urteil bei einem Wechsel zwischen der Gerichtsbarkeit in Handelsrechtssachen und der allgemeinen Gerichtsbarkeit (§ 446), den Hinweis auf die Anwaltspflicht in den Urteilsausfertigungen (§ 447) und die Besonderheiten des bezirksgerichtlichen Mahnverfahrens (§ 448: Einspruch ohne Anwalt, einfache Ausfertigung, Protokoll beim Aufenthaltsgericht, Zustellung an den Kläger, Vorgehen nach §§ 440 ff). Die Folgen eines fehlenden Hinweises rechnet `Bezirksgericht431` (`wirkungDesBelehrungsmangels`). § 444 und § 445 stehen nicht in der Liste der Stellen dieses Pakets.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 443 (`NOR12020582`), § 446 (`NOR12020585`), § 447 (`NOR12020586`), § 448 (`NOR40030268`).

Zitate:
* **§ 443 ZPO:**
  * § 443 Satz 1: „Die Protokollirung des thatsächlichen und Beweisvorbringens der Parteien hat, falls nicht vorbereitende Schriftsätze vorliegen (§.“
  * § 443 Satz 2: „210 Absatz 1), in der Regel auf die in §.“
  * § 443 Satz 3: „211 bezeichnete Art zu geschehen.“
* **§ 446 ZPO:**
  * § 446: „Wenn ein nicht ausschließlich zur Ausübung der Gerichtsbarkeit in Handelssachen berufenes Bezirksgericht ein Urteil der Gerichtsbarkeit in Handelsrechtssachen oder ein besonderes Bezirksgericht für Handelssachen ein Urteil der allgemeinen Gerichtsbarkeit fällt, hat es dies auf Antrag (§ 259 Absatz 3) im Urteil anzuführen.“
* **§ 447 ZPO:**
  * § 447: „In den Ausfertigungen der Urtheile ist insbesondere hervorzuheben, dass für die Ergreifung eines Rechtsmittels gegen das Urtheil, sowie für das Rechtsmittelverfahren überhaupt die Vertretung durch einen Rechtsanwalt erforderlich ist.“
* **§ 448 ZPO:**
  * § 448 Satz 1: „Für das bezirksgerichtliche Mahnverfahren gelten folgende Besonderheiten:“
  * § 448 Z 1 Satz 1: „Für die Erhebung des Einspruchs bedarf es nicht der Vertretung durch einen Rechtsanwalt; Gleiches gilt für die Zurücknahme des Einspruchs.“
  * § 448 Z 1 Satz 2: „Schriftliche Einsprüche können auch in einfacher Ausfertigung und ohne Beibringung von Rubriken überreicht werden; es genügt, dass aus dem Schriftstück die Absicht, Einspruch zu erheben, deutlich hervorgeht.“
  * § 448 Z 2: „Der Beklagte, der nicht durch einen Rechtsanwalt vertreten ist, kann Einsprüche und Anträge auf Bewilligung der Wiedereinsetzung in den vorigen Stand auch beim Bezirksgericht seines Aufenthalts mündlich zu Protokoll geben; dieses hat das Protokoll dem Prozessgericht unverzüglich zu übersenden.“
  * § 448 Z 3: „Ist der Einspruch begründet, so ist dem Kläger eine Ausfertigung oder eine Abschrift des Schriftsatzes oder des ihn ersetzenden Protokolls zuzustellen.“
  * § 448 Z 4: „Ist ordnungsgemäß Einspruch erhoben worden, so hat das Gericht nach den §§ 440 ff vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 443 (0 Treffer), § 446 (5 Treffer), § 447 (5 Treffer), § 448 (49 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 446, OGH **RS0039856** (`ECLI:AT:OGH0002:1975:RS0039856`, 1Ob218/75; 4Ob658/75; 1Ob642/79; 3Ob543/80; 3Ob548/80; 4Ob557/82; 1Ob650/88; 8Ob5/15s; 3Ob173/17p; 2017-10-25): »Enthält das Urteil eines Bezirksgerichtes nicht den Beisatz, es entscheide in Ausübung der Gerichtsbarkeit in Handelssachen, und hatte auch keine der Parteien den Antrag gestellt, dies im Urteil anzuführen, hat das Berufungsgericht durch einen mit drei Berufsrichtern besetzten Senat zu entscheiden.« Einordnung: Fehlt im Urteil eines Bezirksgerichts der Beisatz über die Gerichtsbarkeit in Handelssachen und hat keine Partei den Antrag gestellt, ihn anzuführen, entscheidet das Berufungsgericht in einem mit drei Berufsrichtern besetzten Senat; Besetzung des Berufungsgerichts, nicht modelliert, der Beisatz auf Antrag steht in `beisatzImUrteilAnzufuehren`.
* § 446, OGH **RS0039865** (`ECLI:AT:OGH0002:1987:RS0039865`, 4Ob348/87; 1987-06-17): »Entscheidet in erster Instanz nicht der Richter eines besonderen Gerichtes in Handelssachen (HG Wien; BGHS Wien), so kann er aussprechen, daß er in Ausübung der besonderen Gerichtsbarkeit in Handelsrechtssachen tätig geworden ist, nicht aber, daß er in Ausübung der allgemeinen Gerichtsbarkeit entschieden hätte. Dies gilt auch dann, wenn der Einzelrichter nach der Geschäftsverteilung etwa nur für Handelssachen im Sinne des § 51 JN zuständig ist. Auch in einem solchen Fall muß der Einzelrichter in seinen Urteilen oder Beschlüssen zum Ausdruck bringen, daß es in Ausübung der Kausalgerichtsbarkeit entschieden habe, soll in der zweiten Instanz ein Handelssenat im Sinne der §§ 7 Abs 2, 8 Abs 2 JN tätig werden. Ohne solchen Beisatz könnte im Berufungsverfahren nur dann der Fachsenat einschreiten, wenn eine Partei erfolgreich einen Antrag nach § 479 a ZPO gestellt hat.« Einordnung: Ein Richter, der nicht an einem besonderen Gericht in Handelssachen entscheidet, kann nur den Beisatz zur Handelsgerichtsbarkeit wählen, nicht den zur allgemeinen; modelliert in `beisatzImUrteilAnzufuehren` (Satz `beisatz446_beispiele`).
* § 446, OGH **RS0041525** (`ECLI:AT:OGH0002:1980:RS0041525`, 7Ob748/79; 1980-05-29): »Für Beschlüsse sieht § 446 ZPO einen Beisatz "in Ausübung der Gerichtsbarkeit in Handelssachen" nicht vor. Eine Zuständigkeit des Handelsgerichtes Wien zur Entscheidung über Rekurse gegen Entscheidungen von Allgemeinen Bezirksgerichten im Gerichtssprengel Wien kommt mangels eines solchen Beisatzes daher nicht in Betracht.« Einordnung: Für Beschlüsse sieht § 446 keinen Beisatz vor, deshalb geht ein Rekurs gegen die Entscheidung eines allgemeinen Bezirksgerichts nicht an das Handelsgericht; modelliert in `beisatzImUrteilAnzufuehren` (Entscheidungsart Beschluss: `nichtGeregelt`).
* § 447, OGH **RS0041478** (`ECLI:AT:OGH0002:1984:RS0041478`, 3Ob512/84; 3Ob187/14t; 4Ob194/14d; 9Ob41/17w; 3Ob150/17f; 2018-01-24): »Durch eine unrichtige Rechtsmittelbelehrung wird ein Rechtsmittel, das vom Gesetz ausgeschlossen ist, nicht zulässig.« Einordnung: Eine unrichtige Rechtsmittelbelehrung macht ein vom Gesetz ausgeschlossenes Rechtsmittel nicht zulässig; modelliert in `Bezirksgericht431.wirkungDesBelehrungsmangels` (Wirkung `ausgeschlossenesRechtsmittelWirdZulaessig`: `ausgeschlossen`).
* § 447, OGH **RS0109747** (`ECLI:AT:OGH0002:1956:RS0109747`, 2Ob97/56; 5Ob220/62; 6Ob258/63; 5Ob409/63; 6Ob588/78; 5Ob751/81; 6Ob310/02k; 3Ob224/04v; 7Ob290/04d; 10ObS43/07g; 6Ob250/10y; 6Ob26/15i; 2Ob163/16h (2Ob209/16y); 4Ob203/23s; 2023-11-21): »Sollte entgegen der Vorschrift der §§ 432 Abs 2 und 447 ZPO dem Beklagten keine Rechtsmittelbelehrung erteilt worden sein, würde diese Unterlassung an der Verspätung der Berufung nichts ändern, doch könnte dies allenfalls einen Wiedereinsetzungsgrund bilden.« Einordnung: Fehlt die Rechtsmittelbelehrung nach §§ 432 Abs 2 und 447, ändert das an der Verspätung der Berufung nichts, es kann aber ein Wiedereinsetzungsgrund sein; modelliert in `fehlenderHinweisVerlaengertFristNicht` und `Bezirksgericht431.belehrungsmangelWiedereinsetzungsgrund`.
* § 447, OGH **RS0110450** (`ECLI:AT:OGH0002:1998:RS0110450`, 1Ob154/98y; 6Ob10/10d; 2010-02-18): »Rechtsunkundigen, anwaltlich nicht vertretenen Parteien ist jedenfalls Rechtsmittelbelehrung zu erteilen; deren Unterbleiben ist als rechtswidriges Organverhalten zu beurteilen. Die fehlende Rechtsmittelbelehrung bildet in der Regel einer Wiedereinsetzungsgrund.« Einordnung: Rechtsunkundigen, anwaltlich nicht vertretenen Parteien ist jedenfalls Rechtsmittelbelehrung zu erteilen, ihr Fehlen ist rechtswidriges Organverhalten und in der Regel ein Wiedereinsetzungsgrund; modelliert in `Bezirksgericht431.belehrungsmangelWiedereinsetzungsgrund` (Wertung).
* § 448, OLG Wien (zweite Instanz, Rechtssatz RW0000058; nicht OGH) **RW0000058** (`ECLI:AT:OLGW009:2000:RW0000058`, 14R137/00w; 2000-07-05): »In Amtshaftungssachen finden die Vorschriften über das Mahnverfahren keine Anwendung« Einordnung: In Amtshaftungssachen finden die Vorschriften über das Mahnverfahren keine Anwendung; zweite Instanz, modelliert in `besonderheitenDesMahnverfahrensGelten` (Feld `amtshaftungssache`: `ausgeschlossen`).

Gelesen und als nicht einschlägig gestrichen: Rechtssätze zum Rechtszug in Schifffahrts- und Binnenschifffahrtssachen (RS0041521, RS0041535), zum Rechtsweg bei Streit unter Mitmietern (RS0042034) und zum Nichtigkeitsgrund nach § 477 Abs 1 Z 4 (RS0042114) ohne Bezug zu § 446 und § 447; Rechtssätze zu Reiseveranstaltungsverträgen (RS0021714), zur Zusammenrechnung und Bagatellgrenze (RS0037926, RS0039629, RS0041602), zur Bewertung des Streitgegenstands (RS0041576, RS0041580), zu § 23 Abs 6 RATG (RS0112598), zur Auslandszustellung eines Zahlungsbefehls (RS0112764) und zur Unzuständigkeit nach Zahlungsbefehl eines Gerichtshofs (RW0000384) ohne Bezug zu den Besonderheiten des § 448.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„In der Regel“ (§ 443):** Ob eine Ausnahme von der Protokollierung nach § 211 vorliegt, ist eine Wertung der Eingabe (`protokollierungNachParagraph211`: `offen` bleibt `offen`); der Text nennt keine Ausnahmen.
* **Beisatz „auf Antrag“ (§ 446):** Der Text verweist auf § 259 Abs 3; ob der Beisatz auch ohne Antrag zulässig ist, sagt er nicht, das Modell setzt ohne Antrag `nichtGeregelt` (`beisatzImUrteilAnzufuehren`).
* **Beide Hinweise (§ 447):** „Insbesondere“ hervorzuheben sind die Anwaltspflicht für die Ergreifung des Rechtsmittels und für das Rechtsmittelverfahren; das Modell verlangt beide (`hinweisAufAnwaltspflichtInAusfertigung`).
* **„Begründet“ (§ 448 Z 3):** Gemeint ist wohl ‚mit Begründung versehen‘, nicht ‚berechtigt‘; das Modell entscheidet das nicht: Die Lesart ist ein Pflichtparameter ohne Standardwert (`Lesart448Z3`), die Tatfrage (Begründung vorhanden) und die Rechtsfrage (berechtigt, eine Wertung) stehen getrennt, und `lesarten_z3_verschieden` zeigt den Unterschied (`zustellungAnKlaeger`).
* **Anwaltliche Vertretung (§ 448 Z 2):** Der Text spricht vom Beklagten, der nicht durch einen Rechtsanwalt vertreten ist; für anwaltlich vertretene Beklagte regelt er nichts (`protokollBeimAufenthaltsgericht`: `nichtGeregelt`).

## Befunde

Das Modul `Bezirksgericht443` bildet § 443 bis § 448 in 16 Definitionen und Typen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Protokollierung (`protokollierung443_beispiele`, `protokollierung_monoton`):** Ohne vorbereitende Schriftsätze gilt in der Regel die Art des § 211; nimmt das Gericht eine Ausnahme an, oder liegen Schriftsätze vor, regelt § 443 nichts.
* **Beisatz im Urteil (`beisatz446_beispiele`):** Der Beisatz ist auf Antrag anzuführen, wenn ein nicht ausschließlich zur Handelsgerichtsbarkeit berufenes Bezirksgericht in Handelsrechtssachen oder ein besonderes Bezirksgericht für Handelssachen allgemein entschieden hat; für Beschlüsse sieht die Vorschrift nichts vor.
* **Hinweis auf die Anwaltspflicht (`hinweis447_beispiele`):** Fehlt einer der beiden Hinweise, ist die Ausfertigung unvollständig; die Rechtsmittelfrist verlängert das nicht.
* **Mahnverfahren (`mahnverfahren448_beispiele`, `einspruch_ohne_anwalt_unabhaengig`, `einspruch_ausfertigung_unabhaengig`, `mahnverfahren_monoton`):** Erhebung und Zurücknahme des Einspruchs bedürfen keiner Anwaltsvertretung; schriftliche Einsprüche genügen in einfacher Ausfertigung und ohne Rubriken, wenn die Absicht deutlich hervorgeht; nicht anwaltlich vertretene Beklagte können Einspruch und Wiedereinsetzungsantrag beim Aufenthaltsgericht zu Protokoll geben, das Protokoll ist unverzüglich zu übersenden; begründete Einsprüche sind dem Kläger zuzustellen, bei ordnungsgemäßem Einspruch gelten §§ 440 ff. In Amtshaftungssachen gilt das Mahnverfahren nicht.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* ‚In der Regel‘, ‚begründet‘ und ‚ordnungsgemäß‘ sind Wertungen der Eingabe; das Modell setzt keinen Standardwert (offene Eingaben bleiben `offen`).
* Der Beisatz nach § 446 gilt nur für Urteile, nicht für Beschlüsse (RS0041525).
* Der Hinweis nach § 447 verlangt beide Inhalte; fehlt einer, ist die Ausfertigung unvollständig (`ausgeschlossen`).

## Nicht modelliert

Nicht abgebildet sind die Besetzung des Berufungsgerichts bei fehlendem Beisatz (RS0039856), die Rechtsmittelzulässigkeit im Einzelnen (RS0041478 ist als Wirkung des Belehrungsmangels in `Bezirksgericht431` gerechnet), die Bewertung des Streitgegenstands und die Bagatellgrenzen sowie das Mahnverfahren der Gerichtshöfe (§§ 244 ff).

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 15 Mutanten, 15 gültig, 15 getötet, 0 überlebt, 0 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (4 von 8):** `protokollierung_monoton`, `einspruch_ohne_anwalt_unabhaengig`, `einspruch_ausfertigung_unabhaengig`, `mahnverfahren_monoton`. Jeder ist durch mindestens einen Handmutanten gebrochen (gezielte Handmutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (2, Stand des ersten Laufs):** `einspruchOhneAnwaltsvertretung`, `vorgehenNachParagraph440ff`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; offene Wertungen entscheiden; Zweige und Literale ändern), siehe unten: alle gebildet, gültig und getötet, 0 überlebt.
* **Überlebende (0):** –
* **Gezielte Handmutanten (12 des ersten Laufs, alle gültig und getötet; zu den beiden nach dem Review geänderten Definitionen siehe den Nachlauf):**
  * `protokollierungNachParagraph211`: offen als Ausnahme; offen als keine Ausnahme: bricht `protokollierung443_beispiele`, `protokollierung_monoton`.
  * `einspruchOhneAnwaltsvertretung`: Erheben nur ohne Anwalt; Zurücknahme nur mit Anwalt; Zurücknahme nicht geregelt; andere besteht: bricht `einspruch_ohne_anwalt_unabhaengig`, `mahnverfahren448_beispiele`.
  * `schriftlicherEinspruchGenuegt`: einfache Ausfertigung wirksam; Rubriken wirksam: bricht `einspruch_ausfertigung_unabhaengig`, `einspruch_ohne_anwalt_unabhaengig`.
  * `vorgehenNachParagraph440ff`: offen als nicht geregelt; offen als besteht: bricht `mahnverfahren448_beispiele`, `mahnverfahren_monoton`.

* **Nachlauf nach dem Review (18. Dezember 2026, `tools/mutiere.py --def fehlenderHinweisVerlaengertFristNicht --def zustellungAnKlaeger`, `-j 2`):** Beide Definitionen wurden nach dem Review geändert (Eingabe `hinweisFehlt`; Lesart `Lesart448Z3` mit getrennter Tat- und Rechtsfrage): 4 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 0 ungültig; jede Definition hat gültige Mutanten und einen Killer. Gezielte Handmutanten dazu (alle gültig und getötet): `fehlenderHinweisVerlaengertFristNicht`: Wirkung ohne Fallunterscheidung: bricht `hinweis447_beispiele`. `zustellungAnKlaeger`: bei offener Wertung `nichtGeregelt`: bricht `mahnverfahren448_beispiele`, `mahnverfahren_monoton`; Lesart ‚berechtigt‘ liest die Tatfrage: bricht `lesarten_z3_verschieden`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 443, 446, 447, 448 ZPO, OGH RS0039865, RS0041525, RS0041478, RS0109747, RS0110450, OLG Wien RW0000058 | `protokollierung443_beispiele`, `protokollierung_monoton`, `beisatz446_beispiele`, `hinweis447_beispiele`, `mahnverfahren448_beispiele`, `einspruch_ohne_anwalt_unabhaengig`, `einspruch_ausfertigung_unabhaengig`, `mahnverfahren_monoton`

namespace AustrianLawLean.ZPO.Bezirksgericht443

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bezirksgericht431 (wirkungDesBelehrungsmangels Wirkung432)

/-! ## Protokollierung des Vorbringens (§ 443) -/

/-- **§ 443 Satz 1 bis 3:** Die Protokollierung des tatsächlichen und Beweisvorbringens der Parteien hat, falls nicht vorbereitende Schriftsätze vorliegen (§ 210 Abs 1), in der Regel auf die in § 211
    bezeichnete Art zu geschehen. Liegen vorbereitende Schriftsätze vor, regelt der Satz nichts (`nichtGeregelt`); sonst gilt die Art des § 211 (`besteht`), außer das Gericht nimmt eine Ausnahme an (Wertung
    ‚in der Regel‘: `ja` ⇒ Ausnahme ⇒ `nichtGeregelt`, `offen` ⇒ `offen`). (Im Rechtsinformationssystem ist der Satz hinter den Abkürzungen „§.“ in drei Teile zerlegt.)
    * @key p443/t1/satz1
    * @key p443/t1/satz2
    * @key p443/t1/satz3 -/
def protokollierungNachParagraph211 (vorbereitendeSchriftsaetzeLiegenVor : Bool) (ausnahmeVonDerRegel : Wertung) : Ausgang :=
  if vorbereitendeSchriftsaetzeLiegenVor then .nichtGeregelt else Ausgang.ausWertung (Wertung.nicht ausnahmeVonDerRegel)

/-! ## Gerichtsbarkeit in Handelssachen (§ 446) -/

/-- Die Art des Bezirksgerichts nach § 446. -/
inductive Gerichtsart446 where
  /-- Ein nicht ausschließlich zur Ausübung der Gerichtsbarkeit in Handelssachen berufenes Bezirksgericht. -/
  | nichtAusschliesslichHandelssachen
  /-- Ein besonderes Bezirksgericht für Handelssachen. -/
  | besonderesBezirksgerichtFuerHandelssachen
  deriving DecidableEq, Repr

/-- Die Gerichtsbarkeit, in der das Urteil gefällt wird. -/
inductive Gerichtsbarkeit446 where
  /-- Gerichtsbarkeit in Handelsrechtssachen. -/
  | handelsrechtssachen
  /-- Allgemeine Gerichtsbarkeit. -/
  | allgemein
  deriving DecidableEq, Repr

/-- Die Art der Entscheidung. -/
inductive Entscheidungsart446 where
  /-- Ein Urteil. -/
  | urteil
  /-- Ein Beschluss. -/
  | beschluss
  deriving DecidableEq, Repr

/-- **§ 446:** Fällt ein nicht ausschließlich zur Handelsgerichtsbarkeit berufenes Bezirksgericht ein Urteil der Gerichtsbarkeit in Handelsrechtssachen oder ein besonderes Bezirksgericht für Handelssachen
    ein Urteil der allgemeinen Gerichtsbarkeit, hat es dies auf Antrag (§ 259 Abs 3) im Urteil anzuführen: `besteht` im Fall mit Antrag, `nichtGeregelt` ohne Antrag oder in den anderen Fällen. Für Beschlüsse
    sieht die Vorschrift einen Beisatz nicht vor (OGH RS0041525: `nichtGeregelt`; ein Rekurs gegen die Entscheidung eines allgemeinen Bezirksgerichts geht deshalb nicht an das Handelsgericht).
    * @key p446/t1 -/
def beisatzImUrteilAnzufuehren (g : Gerichtsart446) (b : Gerichtsbarkeit446) (e : Entscheidungsart446) (antragNach259Abs3 : Bool) : Ausgang :=
  match e with
  | .beschluss => .nichtGeregelt
  | .urteil =>
    if !antragNach259Abs3 then .nichtGeregelt
    else match g, b with
      | .nichtAusschliesslichHandelssachen, .handelsrechtssachen => .besteht
      | .besonderesBezirksgerichtFuerHandelssachen, .allgemein => .besteht
      | _, _ => .nichtGeregelt

/-! ## Rechtsmittelhinweis im Urteil (§ 447) -/

/-- **§ 447:** In den Ausfertigungen der Urteile ist insbesondere hervorzuheben, dass für die Ergreifung eines Rechtsmittels gegen das Urteil sowie für das Rechtsmittelverfahren überhaupt die Vertretung
    durch einen Rechtsanwalt erforderlich ist: `besteht`, wenn beides hervorgehoben ist, sonst fehlt etwas (`ausgeschlossen`).
    * @key p447/t1 -/
def hinweisAufAnwaltspflichtInAusfertigung (fuerDieErgreifungHervorgehoben fuerDasRechtsmittelverfahrenHervorgehoben : Bool) : Ausgang :=
  if fuerDieErgreifungHervorgehoben && fuerDasRechtsmittelverfahrenHervorgehoben then .besteht else .ausgeschlossen

/-- Ein fehlender Hinweis verlängert die Rechtsmittelfrist nicht: Er ändert nichts an der Verspätung der Berufung (OGH RS0109747); die Rechtsfolge entspricht `Bezirksgericht431.wirkungDesBelehrungsmangels`
    (`ausgeschlossen`, wenn der Hinweis fehlt). Der Rechtssatz betrifft den Fall, dass die Belehrung unterblieben ist; ist der Hinweis erteilt, sagt er nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 447. -/
def fehlenderHinweisVerlaengertFristNicht (hinweisFehlt : Bool) : Ausgang :=
  if hinweisFehlt then wirkungDesBelehrungsmangels .rechtsmittelfristVerlaengerung else .nichtGeregelt

/-! ## Bezirksgerichtliches Mahnverfahren (§ 448) -/

/-- Eine Handlung des Beklagten im Mahnverfahren. -/
inductive Handlung448 where
  /-- Einspruch erheben. -/
  | einspruchErheben
  /-- Einspruch zurücknehmen. -/
  | einspruchZuruecknehmen
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Ein Anbringen, das der Beklagte beim Aufenthaltsgericht zu Protokoll geben kann. -/
inductive Anbringen448 where
  /-- Ein Einspruch. -/
  | einspruch
  /-- Ein Antrag auf Bewilligung der Wiedereinsetzung in den vorigen Stand. -/
  | wiedereinsetzungsantrag
  /-- Ein anderes Anbringen. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 448 Satz 1:** Für das bezirksgerichtliche Mahnverfahren gelten die nachfolgenden Besonderheiten (`besteht`); in Amtshaftungssachen finden die Vorschriften über das Mahnverfahren keine Anwendung
    (OLG Wien RW0000058: `ausgeschlossen`); sonst regelt der Satz nichts.
    * @key p448/t1/satz1 -/
def besonderheitenDesMahnverfahrensGelten (bezirksgerichtlichesMahnverfahren amtshaftungssache : Bool) : Ausgang :=
  if !bezirksgerichtlichesMahnverfahren then .nichtGeregelt
  else if amtshaftungssache then .ausgeschlossen
  else .besteht

/-- **§ 448 Z 1 Satz 1:** Für die Erhebung des Einspruchs bedarf es nicht der Vertretung durch einen Rechtsanwalt; Gleiches gilt für die Zurücknahme des Einspruchs: `besteht` für beide Handlungen, gleich ob der
    Beklagte vertreten ist (Satz `einspruch_ohne_anwalt_unabhaengig`); für andere Handlungen regelt die Ziffer nichts.
    * @key p448/z1/satz1 -/
def einspruchOhneAnwaltsvertretung (h : Handlung448) (_anwaltlichVertreten : Bool) : Ausgang :=
  match h with
  | .einspruchErheben => .besteht
  | .einspruchZuruecknehmen => .besteht
  | .andere => .nichtGeregelt

/-- **§ 448 Z 1 Satz 2:** Schriftliche Einsprüche können auch in einfacher Ausfertigung und ohne Beibringung von Rubriken überreicht werden; es genügt, dass aus dem Schriftstück die Absicht, Einspruch zu erheben,
    deutlich hervorgeht: `besteht`, wenn die Absicht deutlich hervorgeht (einfache Ausfertigung und fehlende Rubrik ändern nichts, Satz `einspruch_ausfertigung_unabhaengig`); sonst regelt der Satz nichts.
    * @key p448/z1/satz2 -/
def schriftlicherEinspruchGenuegt (absichtDeutlich : Bool) (_nurEinfacheAusfertigung _ohneRubriken : Bool) : Ausgang :=
  if absichtDeutlich then .besteht else .nichtGeregelt

/-- **§ 448 Z 2 erster Teil:** Der Beklagte, der nicht durch einen Rechtsanwalt vertreten ist, kann Einsprüche und Anträge auf Bewilligung der Wiedereinsetzung auch beim Bezirksgericht seines Aufenthalts
    mündlich zu Protokoll geben (`besteht`); bei anwaltlicher Vertretung oder für ein anderes Anbringen regelt die Ziffer nichts.
    * @key p448/z2 -/
def protokollBeimAufenthaltsgericht (a : Anbringen448) (beklagterAnwaltlichVertreten : Bool) : Ausgang :=
  match a with
  | .anderes => .nichtGeregelt
  | _ => if beklagterAnwaltlichVertreten then .nichtGeregelt else .besteht

/-- **§ 448 Z 2 zweiter Teil:** Dieses Gericht hat das Protokoll dem Prozessgericht unverzüglich zu übersenden (`besteht`, wenn beim Aufenthaltsgericht zu Protokoll gegeben wurde).
    * @key p448/z2 -/
def protokollUnverzueglichUebersenden (beimAufenthaltsgerichtZuProtokoll : Bool) : Ausgang :=
  if beimAufenthaltsgerichtZuProtokoll then .besteht else .nichtGeregelt

/-- Die Lesart des Wortes „begründet“ in Z 3: Der Text sagt nicht, ob der Einspruch ‚mit einer Begründung versehen‘ sein muss (eine Tatfrage) oder ‚berechtigt‘ sein muss (eine Rechtsfrage und Wertung des Gerichts).
    Pflichtparameter ohne Standardwert; das Modell entscheidet nicht (Satz `lesarten_z3_verschieden`).
    * Wortlautfrage, keine Stelle des Gesetzes. -/
inductive Lesart448Z3 where
  /-- Der Einspruch enthält eine Begründung (Tatfrage, ob und was der Schriftsatz begründet). -/
  | mitBegruendungVersehen
  /-- Der Einspruch ist berechtigt (Wertung des Gerichts). -/
  | berechtigt
  deriving DecidableEq, Repr

/-- **§ 448 Z 3:** Ist der Einspruch begründet, ist dem Kläger eine Ausfertigung oder Abschrift des Schriftsatzes oder des ihn ersetzenden Protokolls zuzustellen. Die Wortlautfrage, was ‚begründet‘ heißt, führt die
    Lesart `l` (`Lesart448Z3`) als Eingabe, und Tat- und Rechtsfrage stehen getrennt: Nach der Lesart ‚mit Begründung versehen‘ entscheidet die Tatsache `einspruchMitBegruendung` (`besteht`, sonst `nichtGeregelt`), nach
    der Lesart ‚berechtigt‘ die Wertung `einspruchBerechtigt` (`ja` ⇒ `besteht`, `offen` ⇒ `offen`, `nein` ⇒ `nichtGeregelt`); die jeweils andere Eingabe wird nicht gelesen.
    * @key p448/z3 -/
def zustellungAnKlaeger (l : Lesart448Z3) (einspruchMitBegruendung : Bool) (einspruchBerechtigt : Wertung) : Ausgang :=
  match l with
  | .mitBegruendungVersehen => if einspruchMitBegruendung then .besteht else .nichtGeregelt
  | .berechtigt => Ausgang.ausWertung einspruchBerechtigt

/-- **§ 448 Z 4:** Ist ordnungsgemäß Einspruch erhoben worden, hat das Gericht nach den §§ 440 ff vorzugehen. ‚Ordnungsgemäß‘ ist eine Wertung (`ja` ⇒ `besteht`, `offen` ⇒ `offen`, `nein` ⇒ `nichtGeregelt`).
    * @key p448/z4 -/
def vorgehenNachParagraph440ff (ordnungsgemaessErhoben : Wertung) : Ausgang := Ausgang.ausWertung ordnungsgemaessErhoben

/-! ## Sätze und Beispiele -/

/-- Protokollierung: Ohne vorbereitende Schriftsätze gilt § 211, außer das Gericht nimmt eine Ausnahme an; mit Schriftsätzen regelt § 443 nichts. -/
theorem protokollierung443_beispiele :
    protokollierungNachParagraph211 false .nein = .besteht ∧ protokollierungNachParagraph211 false .ja = .nichtGeregelt ∧
    protokollierungNachParagraph211 false .offen = .offen ∧ protokollierungNachParagraph211 true .nein = .nichtGeregelt ∧
    protokollierungNachParagraph211 true .offen = .nichtGeregelt ∧ protokollierungNachParagraph211 true .ja = .nichtGeregelt := by decide

/-- Die Regel des § 443 ist monoton in der Wertung ‚Ausnahme‘ (Verfeinerung der offenen Wertung ändert nie ein feststehendes Ergebnis). -/
theorem protokollierung_monoton (v : Bool) : Monoton (protokollierungNachParagraph211 v) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases v <;> cases z <;> cases z' <;> revert h <;> decide

/-- Beisatz im Urteil: nur auf Antrag und nur im Fall eines Wechsels der Gerichtsbarkeit; für Beschlüsse sieht § 446 nichts vor. -/
theorem beisatz446_beispiele :
    beisatzImUrteilAnzufuehren .nichtAusschliesslichHandelssachen .handelsrechtssachen .urteil true = .besteht ∧
    beisatzImUrteilAnzufuehren .besonderesBezirksgerichtFuerHandelssachen .allgemein .urteil true = .besteht ∧
    beisatzImUrteilAnzufuehren .nichtAusschliesslichHandelssachen .handelsrechtssachen .urteil false = .nichtGeregelt ∧
    beisatzImUrteilAnzufuehren .nichtAusschliesslichHandelssachen .allgemein .urteil true = .nichtGeregelt ∧
    beisatzImUrteilAnzufuehren .besonderesBezirksgerichtFuerHandelssachen .handelsrechtssachen .urteil true = .nichtGeregelt ∧
    beisatzImUrteilAnzufuehren .nichtAusschliesslichHandelssachen .handelsrechtssachen .beschluss true = .nichtGeregelt ∧
    beisatzImUrteilAnzufuehren .besonderesBezirksgerichtFuerHandelssachen .allgemein .beschluss true = .nichtGeregelt := by decide

/-- Hinweis auf die Anwaltspflicht in der Urteilsausfertigung: beides muss hervorgehoben sein; das Fehlen verlängert die Frist nicht. -/
theorem hinweis447_beispiele :
    hinweisAufAnwaltspflichtInAusfertigung true true = .besteht ∧ hinweisAufAnwaltspflichtInAusfertigung true false = .ausgeschlossen ∧
    hinweisAufAnwaltspflichtInAusfertigung false true = .ausgeschlossen ∧ hinweisAufAnwaltspflichtInAusfertigung false false = .ausgeschlossen ∧
    fehlenderHinweisVerlaengertFristNicht true = .ausgeschlossen ∧ fehlenderHinweisVerlaengertFristNicht false = .nichtGeregelt := by decide

/-- Mahnverfahren: Geltung der Besonderheiten. -/
theorem mahnverfahren448_beispiele :
    besonderheitenDesMahnverfahrensGelten true false = .besteht ∧ besonderheitenDesMahnverfahrensGelten true true = .ausgeschlossen ∧
    besonderheitenDesMahnverfahrensGelten false false = .nichtGeregelt ∧ besonderheitenDesMahnverfahrensGelten false true = .nichtGeregelt ∧
    einspruchOhneAnwaltsvertretung .einspruchErheben false = .besteht ∧ einspruchOhneAnwaltsvertretung .einspruchZuruecknehmen false = .besteht ∧
    einspruchOhneAnwaltsvertretung .andere false = .nichtGeregelt ∧
    schriftlicherEinspruchGenuegt true false false = .besteht ∧ schriftlicherEinspruchGenuegt false true true = .nichtGeregelt ∧
    protokollBeimAufenthaltsgericht .einspruch false = .besteht ∧ protokollBeimAufenthaltsgericht .wiedereinsetzungsantrag false = .besteht ∧
    protokollBeimAufenthaltsgericht .einspruch true = .nichtGeregelt ∧ protokollBeimAufenthaltsgericht .anderes false = .nichtGeregelt ∧
    protokollUnverzueglichUebersenden true = .besteht ∧ protokollUnverzueglichUebersenden false = .nichtGeregelt ∧
    zustellungAnKlaeger .berechtigt false .ja = .besteht ∧ zustellungAnKlaeger .berechtigt false .nein = .nichtGeregelt ∧ zustellungAnKlaeger .berechtigt false .offen = .offen ∧
    zustellungAnKlaeger .mitBegruendungVersehen true .nein = .besteht ∧ zustellungAnKlaeger .mitBegruendungVersehen false .ja = .nichtGeregelt ∧
    vorgehenNachParagraph440ff .ja = .besteht ∧ vorgehenNachParagraph440ff .nein = .nichtGeregelt ∧ vorgehenNachParagraph440ff .offen = .offen := by decide

/-- Der Einspruch und seine Zurücknahme bedürfen keiner Anwaltsvertretung: das Ergebnis hängt nicht davon ab, ob der Beklagte anwaltlich vertreten ist. -/
theorem einspruch_ohne_anwalt_unabhaengig (h : Handlung448) :
    einspruchOhneAnwaltsvertretung h true = einspruchOhneAnwaltsvertretung h false := by
  cases h <;> rfl

/-- Einfache Ausfertigung und fehlende Rubriken ändern nichts: Es genügt, dass die Absicht deutlich hervorgeht. -/
theorem einspruch_ausfertigung_unabhaengig (a b c d : Bool) :
    schriftlicherEinspruchGenuegt a b c = schriftlicherEinspruchGenuegt a d d := rfl

/-- Die beiden Lesarten von „begründet“ führen zu verschiedenen Ergebnissen: Ein Einspruch mit Begründung, den das Gericht nicht für berechtigt hält, ist nach der Lesart ‚mit Begründung versehen‘ `besteht`, nach der
    Lesart ‚berechtigt‘ `nichtGeregelt`; ein berechtigter, aber unbegründeter Einspruch (etwa mündlich zu Protokoll) umgekehrt. Das Modell entscheidet nicht. -/
theorem lesarten_z3_verschieden :
    zustellungAnKlaeger .mitBegruendungVersehen true .nein = .besteht ∧ zustellungAnKlaeger .berechtigt true .nein = .nichtGeregelt ∧
    zustellungAnKlaeger .mitBegruendungVersehen false .ja = .nichtGeregelt ∧ zustellungAnKlaeger .berechtigt false .ja = .besteht := by decide

/-- Die Zustellungs- und die Vorgehensregel sind monoton in der Wertung. -/
theorem mahnverfahren_monoton (l : Lesart448Z3) (b : Bool) :
    Monoton (zustellungAnKlaeger l b) ∧ Monoton vorgehenNachParagraph440ff := by
  constructor <;> (intro z z' h; simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *; cases l <;> cases b <;> cases z <;> cases z' <;> revert h <;> decide)

end AustrianLawLean.ZPO.Bezirksgericht443
